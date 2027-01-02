// via openrouter/free
// + touchups

import { promises as fs } from "node:fs";
import * as path from "node:path";
import { fileURLToPath } from "node:url";
import {
	BLOG_DRAFTS,
	BLOG_PUBLISHED,
	CACHE_DRAFTS,
	CACHE_PUBLISHED,
	INDEX_TYP,
	MAIN_TYP,
	POSTS_TYP,
} from "./paths.mts";

const HEADER = "// This file is auto-generated. Do not modify!\n\n";

async function findPostFiles(dir: string): Promise<string[]> {
	const entries = await fs.readdir(dir);
	return entries
		.filter((name) => name.endsWith(".typ") && !name.startsWith("_"))
		.map((name) => path.join(dir, name));
}

interface PostData {
	slug: string;
	title: string;
	description: string;
	date: string;
	draft: boolean;
	hero: string;
	filePath: string;
}

async function parsePost(filePath: string): Promise<PostData> {
	const content = await fs.readFile(filePath, "utf8");

	const titleMatch = content.match(/title:\s*"([^"]*)"/);
	const descMatch = content.match(/description:\s*"([^"]*)"/);
	const dateMatch = content.match(/date:\s*datetime\(\s*([\s\S]*?)\s*\)/m);
	const draftMatch = content.match(/draft:\s*(true|false)/);
	const heroMatch = content.match(/hero:\s*"([^"]*)"/);
	const slugMatch = content.match(/slug:\s*"([^"]*)"/);

	const title = titleMatch ? titleMatch[1] : "";
	const description = descMatch ? descMatch[1] : "";
	const dateStr = dateMatch ? dateMatch[1].trim() : "year:1, month:1, day:1";
	const date =
		dateStr.includes("{") && dateStr.includes("}")
			? dateStr
			: `datetime(${dateStr})`;
	const draft = draftMatch ? draftMatch[1] === "true" : false;
	const hero = heroMatch ? heroMatch[1] : "";
	const slug = slugMatch ? slugMatch[1] : path.basename(filePath, ".typ");

	return {
		slug,
		title,
		description,
		date,
		draft,
		hero,
		filePath,
	};
}

export async function generateBlogIndex(): Promise<void> {
	const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
	const srcBlog = path.join(root, "src", "typst", "blog");

	await fs.mkdir(CACHE_PUBLISHED, { recursive: true });
	await fs.mkdir(CACHE_DRAFTS, { recursive: true });

	const publishedPaths = await findPostFiles(BLOG_PUBLISHED);
	const draftPaths = await findPostFiles(BLOG_DRAFTS);

	const documentFragments: string[] = [];
	const postFragments: string[] = [];

	for (const filePath of publishedPaths) {
		const post = await parsePost(filePath);
		const docFragment = `#document(
    "./${post.slug}.html",
    title: ${JSON.stringify(post.title)},
    description: ${JSON.stringify(post.description)},
    date: ${post.date},
    format: "html",
)[
    #include("${path.relative(srcBlog, filePath)}")
]`;
		await fs.writeFile(
			path.join(CACHE_PUBLISHED, `${post.slug}.document.typ`),
			docFragment,
			"utf8",
		);
		documentFragments.push(docFragment);

		const postFragment = `(
            path: "./${post.slug}.html",
            title: ${JSON.stringify(post.title)},
            description: ${JSON.stringify(post.description)},
            date: ${post.date},
            hero: ${JSON.stringify(post.hero)},
            atproto_id: none,
            draft: false
        ),`;
		await fs.writeFile(
			path.join(CACHE_PUBLISHED, `${post.slug}.post.typ`),
			postFragment,
			"utf8",
		);
		postFragments.push(postFragment);
	}

	if (process.env.SHOW_DRAFTS === "true") {
		for (const filePath of draftPaths) {
			const post = await parsePost(filePath);
			const docFragment = `#document(
    "./${post.slug}.html",
    title: ${JSON.stringify(post.title)},
    description: ${JSON.stringify(post.description)},
    date: ${post.date},
    format: "html",
)[
    #include("${path.relative(srcBlog, filePath)}")
]`;
			await fs.writeFile(
				path.join(CACHE_DRAFTS, `${post.slug}.document.typ`),
				docFragment,
				"utf8",
			);
			documentFragments.push(docFragment);

			const postFragment = `(
            path: "./${post.slug}.html",
            title: ${JSON.stringify(post.title)},
            description: ${JSON.stringify(post.description)},
            date: ${post.date},
            hero: ${JSON.stringify(post.hero)},
            atproto_id: none,
            draft: true
        ),`;
			await fs.writeFile(
				path.join(CACHE_DRAFTS, `${post.slug}.post.typ`),
				postFragment,
				"utf8",
			);
			postFragments.push(postFragment);
		}
	}

	const mainContent = HEADER + documentFragments.join("\n\n");
	await fs.writeFile(MAIN_TYP, mainContent, "utf8");

	const postsHeader = "#let posts = (\n";
	const postsFooter = "\n)";
	const postsContent = postsHeader + postFragments.join("\n") + postsFooter;
	await fs.writeFile(POSTS_TYP, postsContent, "utf8");

	const indexContent = `${HEADER}
    #import("_template.typ"): index_list
    #import("_posts.typ"): posts
    #import("../_template.typ"): conf
    #show: conf
    = /blog
    #index_list(posts)
`;
	await fs.writeFile(INDEX_TYP, indexContent, "utf8");

	console.log(
		`✅ Blog index regenerated (${publishedPaths.length} published, ${draftPaths.length} drafts).`,
	);
}

if (import.meta.main) {
	await generateBlogIndex();
}
