/// <reference types="node" />

import { promises as fs } from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { SITE_URL } from "./paths";

const HEAD_START = "<!-- injected-head:start -->";
const HEAD_END = "<!-- injected-head:end -->";
const DOC_START = "<!-- injected-standard-doc:start -->";
const DOC_END = "<!-- injected-standard-doc:end -->";
const OG_START = "<!-- injected-og:start -->";
const OG_END = "<!-- injected-og:end -->";

function escapeRegex(value: string): string {
	return value.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
}

function parseHeadFragment(
	raw: string,
	headFile: string,
	root: string,
): string {
	const headMatch = raw.match(/<head\b[^>]*>([\s\S]*?)<\/head>/i);
	const fragment = (headMatch ? headMatch[1] : raw).trim();
	if (!fragment) {
		throw new Error(`empty head fragment in ${path.relative(root, headFile)}`);
	}
	return fragment;
}

// Replace `<link rel="stylesheet" href="/x.css" inline />` with the contents of
// src/public/x.css, so styles live in a real CSS file but ship inline.
async function inlineStylesheets(
	fragment: string,
	root: string,
): Promise<string> {
	const pattern = /<link\b[^>]*\bhref="([^"]+\.css)"[^>]*\binline\b[^>]*>/gi;
	const sheets = await Promise.all(
		[...fragment.matchAll(pattern)].map(async ([tag, href]) => {
			const css = await fs.readFile(
				path.join(root, "src", "public", href),
				"utf8",
			);
			return [tag, `<style>\n${css.trim()}\n</style>`] as const;
		}),
	);
	return sheets.reduce(
		(acc, [tag, style]) => acc.replace(tag, style),
		fragment,
	);
}

function upsertHeadBlock(
	html: string,
	start: string,
	end: string,
	content: string,
): string {
	const markerPattern = new RegExp(
		`${escapeRegex(start)}[\\s\\S]*?${escapeRegex(end)}\\s*`,
		"g",
	);
	const cleaned = html.replace(markerPattern, "");
	if (!content || !/<\/head>/i.test(cleaned)) return cleaned;
	const block = `${start}\n${content}\n${end}`;
	return cleaned.replace(/<\/head>/i, `${block}</head>`);
}

function slugFromOutFile(filePath: string, outDir: string): string | null {
	const rel = path.relative(outDir, filePath).split(path.sep).join("/");
	const match = rel.match(/^blog\/(.+)\.html$/);
	if (!match || match[1] === "index") return null;
	return match[1];
}

function extractMeta(html: string, name: string): string {
	const re = new RegExp(
		`<meta\\s+name="${name}"\\s+content="([^"]*)"`,
		"i",
	);
	return html.match(re)?.[1] ?? "";
}

function extractTitle(html: string): string {
	return html.match(/<title>([^<]*)<\/title>/i)?.[1] ?? "";
}

function buildOgTags(html: string, slug: string): string {
	const title = extractTitle(html);
	const description = extractMeta(html, "description");
	const url = `${SITE_URL}/blog/${slug}.html`;
	const image = `${SITE_URL}/blog/og/${slug}.png`;
	return [
		`<meta property="og:title" content="${title}">`,
		`<meta property="og:description" content="${description}">`,
		`<meta property="og:image" content="${image}">`,
		`<meta property="og:url" content="${url}">`,
		`<meta property="og:type" content="article">`,
		`<meta name="twitter:card" content="summary_large_image">`,
		`<meta name="twitter:title" content="${title}">`,
		`<meta name="twitter:description" content="${description}">`,
		`<meta name="twitter:image" content="${image}">`,
	].join("\n");
}

async function listHtml(dir: string): Promise<string[]> {
	const entries = await fs
		.readdir(dir, { withFileTypes: true })
		.catch(() => []);
	const children = await Promise.all(
		entries.map(async (entry) => {
			const full = path.join(dir, entry.name);
			if (entry.isDirectory()) return listHtml(full);
			return entry.isFile() && full.endsWith(".html") ? [full] : [];
		}),
	);
	return children.flat();
}

async function loadStandardMap(
	standardMapFile: string,
): Promise<Record<string, string>> {
	try {
		const raw = await fs.readFile(standardMapFile, "utf8");
		return JSON.parse(raw) as Record<string, string>;
	} catch {
		return {};
	}
}

export async function injectHead(options?: {
	projectRoot?: string;
	files?: string[];
}): Promise<{ updated: number; total: number }> {
	const root = options?.projectRoot ?? process.cwd();
	const outDir = path.join(root, "out");
	const headFile = path.join(root, "src", "typst", "head.html");
	const standardMapFile = path.join(root, "out", "standard-docs.json");

	const rawHead = await fs.readFile(headFile, "utf8");
	const headFragment = await inlineStylesheets(
		parseHeadFragment(rawHead, headFile, root),
		root,
	);
	const standardMap = await loadStandardMap(standardMapFile);

	const allFiles = options?.files?.length
		? options.files
		: await listHtml(outDir);
	const files = [...new Set(allFiles)];

	let updated = 0;
	await Promise.all(
		files.map(async (file) => {
			const html = await fs.readFile(file, "utf8");
			let next = upsertHeadBlock(html, HEAD_START, HEAD_END, headFragment);

			const slug = slugFromOutFile(file, outDir);
			const standardUri = slug ? standardMap[slug] : "";
			const docLink = standardUri
				? `<link rel="site.standard.document" href="${standardUri}">`
				: "";
			next = upsertHeadBlock(next, DOC_START, DOC_END, docLink);

			if (slug) {
				const ogTags = buildOgTags(next, slug);
				next = upsertHeadBlock(next, OG_START, OG_END, ogTags);
			}

			if (next !== html) {
				await fs.writeFile(file, next, "utf8");
				updated += 1;
			}
		}),
	);

	return { updated, total: files.length };
}

if (import.meta.main) {
	const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
	const { updated, total } = await injectHead({ projectRoot: root });
	console.log(`Injected head fragments into ${updated}/${total} HTML file(s)`);
}
