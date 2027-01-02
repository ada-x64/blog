// scripts/generate-og-images.mts
// Generates OpenGraph images for blog posts using sharp + SVG.
// Called from build.mts after the blog index is generated.

import { promises as fs } from "node:fs";
import * as path from "node:path";
import sharp from "sharp";
import { BLOG_PUBLISHED, OUT_BLOG, SRC_TYPST } from "./paths";

// ─── OG image configuration ────────────────────────────────────────────────
// All visual values live here so they can be tuned in one place.
const OG = {
	width: 1200,
	height: 630,

	// Typography
	fontFamily: "Libertinus Serif, serif",
	fontFamilyMono: "CommitMono, monospace",

	// Site identity
	siteName: "cubething.dev",
	siteUrl: "cubething.dev",

	// Colors (natsu-yoru palette)
	backgroundFrom: "#000000",
	backgroundTo: "#132227", // --madoromi-kami
	accent: "#5cd7f5", // --madoromi-sora
	text: "#ffffff",
	textMuted: "#97b3be", // --madoromi-usuzumi0
	textSubtle: "#5d737b", // --madoromi-kasure0

	// Layout
	paddingX: 80,
	accentBarWidth: 8,
	titleFontSize: 56,
	titleLineHeight: 72,
	titleMaxChars: 32,
	titleMaxLines: 3,
	descFontSize: 28,
	descLineHeight: 40,
	descMaxChars: 60,
	descMaxLines: 2,
	siteNameFontSize: 28,
	siteNameLetterSpacing: 4,
	siteUrlFontSize: 24,
} as const;

interface PostData {
	slug: string;
	title: string;
	description: string;
	draft: boolean;
	hero: string;
}

async function findPostFiles(dir: string): Promise<string[]> {
	const entries = await fs.readdir(dir);
	return entries
		.filter((name) => name.endsWith(".typ") && !name.startsWith("_"))
		.map((name) => path.join(dir, name));
}

async function parsePost(filePath: string): Promise<PostData> {
	const content = await fs.readFile(filePath, "utf8");
	const titleMatch = content.match(/title:\s*"([^"]*)"/);
	const descMatch = content.match(/description:\s*"([^"]*)"/);
	const draftMatch = content.match(/draft:\s*(true|false)/);
	const heroMatch = content.match(/hero:\s*"([^"]*)"/);
	const slugMatch = content.match(/slug:\s*"([^"]*)"/);

	return {
		slug: slugMatch ? slugMatch[1] : path.basename(filePath, ".typ"),
		title: titleMatch ? titleMatch[1] : "",
		description: descMatch ? descMatch[1] : "",
		draft: draftMatch ? draftMatch[1] === "true" : false,
		hero: heroMatch ? heroMatch[1] : "",
	};
}

function escapeXml(s: string): string {
	return s
		.replace(/&/g, "&amp;")
		.replace(/</g, "&lt;")
		.replace(/>/g, "&gt;")
		.replace(/"/g, "&quot;")
		.replace(/'/g, "&#x27;");
}

// Word-wrap text to a max character count per line.
function wrap(text: string, maxChars: number, maxLines: number): string[] {
	const words = text.split(/\s+/);
	const lines: string[] = [];
	let current = "";

	for (const word of words) {
		if (`${current} ${word}`.trim().length > maxChars) {
			if (current) lines.push(current.trim());
			current = word;
			if (lines.length >= maxLines) break;
		} else {
			current = `${current} ${word}`.trim();
		}
	}
	if (current && lines.length < maxLines) lines.push(current.trim());
	return lines.slice(0, maxLines);
}

function buildSvg(title: string, description: string, hasHero = false): string {
	const titleLines = wrap(title, OG.titleMaxChars, OG.titleMaxLines);
	const descLines = wrap(description, OG.descMaxChars, OG.descMaxLines);

	const titleY = 280 - (titleLines.length - 1) * (OG.titleLineHeight / 2);
	const titleSpans = titleLines
		.map(
			(line, i) =>
				`<tspan x="${OG.paddingX}" dy="${i === 0 ? 0 : OG.titleLineHeight}">${escapeXml(line)}</tspan>`,
		)
		.join("");

	const descY = titleY + titleLines.length * OG.titleLineHeight + 40;
	const descSpans = descLines
		.map(
			(line, i) =>
				`<tspan x="${OG.paddingX}" dy="${i === 0 ? 0 : OG.descLineHeight}">${escapeXml(line)}</tspan>`,
		)
		.join("");

	const bgOpacity = hasHero ? "0.85" : "1";
	return `<svg width="${OG.width}" height="${OG.height}" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <linearGradient id="bg" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" stop-color="${OG.backgroundFrom}" stop-opacity="${bgOpacity}"/>
      <stop offset="100%" stop-color="${OG.backgroundTo}" stop-opacity="${bgOpacity}"/>
    </linearGradient>
  </defs>
  <rect width="100%" height="100%" fill="url(#bg)"/>
  <rect x="0" y="0" width="${OG.accentBarWidth}" height="100%" fill="${OG.accent}"/>
  <text x="${OG.paddingX}" y="${titleY}" font-family="${OG.fontFamily}" font-size="${OG.titleFontSize}" font-weight="bold" fill="${OG.text}">${titleSpans}</text>
  <text x="${OG.paddingX}" y="${descY}" font-family="${OG.fontFamily}" font-size="${OG.descFontSize}" fill="${OG.textMuted}">${descSpans}</text>
  <text x="${OG.paddingX}" y="${OG.height - 60}" font-family="${OG.fontFamily}" font-size="${OG.siteUrlFontSize}" fill="${OG.textSubtle}">${escapeXml(OG.siteUrl)}</text>
</svg>`;
}

export async function generateOgImages(): Promise<void> {
	const publishedPaths = await findPostFiles(BLOG_PUBLISHED);
	const ogDir = path.join(OUT_BLOG, "og");
	await fs.mkdir(ogDir, { recursive: true });

	let generated = 0;
	for (const filePath of publishedPaths) {
		const post = await parsePost(filePath);
		if (post.draft) continue;

		const heroPath = post.hero
			? path.join(SRC_TYPST, "assets", post.hero)
			: null;
		let hasHero = false;
		if (heroPath) {
			try {
				await fs.access(heroPath);
				hasHero = true;
			} catch {
				console.warn(`⚠️  Hero image not found for ${post.slug}: ${heroPath}`);
			}
		}

		const svg = buildSvg(post.title, post.description, hasHero);
		let pngBuffer: Buffer;
		if (hasHero && heroPath) {
			const heroBuffer = await sharp(heroPath)
				.resize(OG.width, OG.height, { fit: "cover" })
				.toBuffer();
			pngBuffer = await sharp(heroBuffer)
				.composite([{ input: Buffer.from(svg) }])
				.png()
				.toBuffer();
		} else {
			pngBuffer = await sharp(Buffer.from(svg)).png().toBuffer();
		}

		const outPath = path.join(ogDir, `${post.slug}.png`);
		await fs.writeFile(outPath, pngBuffer);
		generated++;
	}

	console.log(`✅ Generated ${generated} OpenGraph image(s) in ${ogDir}`);
}

if (import.meta.main) {
	await generateOgImages();
}
