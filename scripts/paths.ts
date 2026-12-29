import * as path from "node:path";
import { fileURLToPath } from "node:url";

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");

export const ROOT = root;
export const SRC_TYPST = path.join(root, "src", "typst");
export const SRC_BLOG = path.join(SRC_TYPST, "blog");
export const BLOG_PUBLISHED = path.join(SRC_BLOG, "published");
export const BLOG_DRAFTS = path.join(SRC_BLOG, "drafts");
export const CACHE_DIR = path.join(SRC_BLOG, ".cache");
export const CACHE_PUBLISHED = path.join(CACHE_DIR, "published");
export const CACHE_DRAFTS = path.join(CACHE_DIR, "drafts");
export const OUT_DIR = path.join(root, "out");
export const OUT_BLOG = path.join(OUT_DIR, "blog");
export const MAIN_TYP = path.join(SRC_BLOG, "main.typ");
export const POSTS_TYP = path.join(SRC_BLOG, "_posts.typ");
export const INDEX_TYP = path.join(SRC_BLOG, "index.typ");
export const PUBLIC_DIR = path.join(root, "src", "public");
export const SITE_URL = "https://cubething.dev";
