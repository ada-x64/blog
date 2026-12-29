// via openrouter/free
// + touchups
import { execSync } from "node:child_process";
import { promises as fs } from "node:fs";
import * as path from "node:path";
import { fileURLToPath } from "node:url";
import { generateBlogIndex } from "./generate-blog-idx.mts";
import { generateOgImages } from "./generate-og-images.mts";
import { OUT_BLOG, OUT_DIR, PUBLIC_DIR, SRC_BLOG, SRC_TYPST } from "./paths";

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");

async function syncStatic(): Promise<void> {
	await fs.cp(PUBLIC_DIR, OUT_DIR, { recursive: true });
}

function run(command: string, cwd: string = root): void {
	console.log(`$ ${command}`);
	execSync(command, { cwd, stdio: "inherit" });
}

async function main(): Promise<void> {
	// 1. Ensure output directories exist
	await fs.mkdir(OUT_DIR, { recursive: true });
	await fs.mkdir(OUT_BLOG, { recursive: true });

	// 2. Sync static files
	console.log("→ Syncing static files...");
	await syncStatic();

	// 3. Generate blog index
	console.log("→ Generating blog index...");
	await generateBlogIndex();

	// 4. Generate OpenGraph images (respects SHOW_DRAFTS)
	console.log("→ Generating OpenGraph images...");
	await import("./generate-og-images.mts").then((m) => m.generateOgImages());

	// 5. Compile main.typ and blog/main.typ in parallel
	console.log("→ Compiling typst bundles...");
	const compileMain = new Promise<void>((resolve, reject) => {
		try {
			run(
				`typst c ${path.join(SRC_TYPST, "main.typ")} ${OUT_DIR} --format=bundle`,
			);
			resolve();
		} catch (e) {
			reject(e);
		}
	});
	const compileBlog = new Promise<void>((resolve, reject) => {
		try {
			run(
				`typst c ${path.join(SRC_BLOG, "main.typ")} ${OUT_BLOG} --format=bundle`,
			);
			resolve();
		} catch (e) {
			reject(e);
		}
	});
	await Promise.all([compileMain, compileBlog]);

	// 5. Inject head fragments
	if ((process.env.INJECT_HEAD ?? "true") === "true") {
		console.log("→ Injecting head fragments...");
		const { injectHead } = await import("./inject-head.mts");
		const result = await injectHead({ projectRoot: root });
		console.log(
			`  Injected into ${result.updated}/${result.total} HTML file(s)`,
		);
	}

	console.log("✅ Build completed");
}

main().catch((e) => {
	console.error("❌ Build failed:", e);
	process.exit(1);
});
