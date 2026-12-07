// Entry writer for the Bitcoin closing-price one-liner (make.fun).
//
// The entry text lives in line.txt next to this script. This program
// copies those bytes verbatim into entry.txt inside the output folder
// given by MAKEFUN_OUTPUT_DIR (falling back to /output). Nothing is
// generated, transformed or appended: the output is exactly the file
// on disk, so repeated runs always produce identical bytes. There is
// no network access, no clock use and no randomness anywhere here.

import { existsSync, mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

// Resolve line.txt relative to this script's own location, not the
// working directory: the grader runs with cwd=/, so a cwd-relative
// path would miss the file and exit 1.
const sourcePath = join(dirname(fileURLToPath(import.meta.url)), "line.txt");

if (!existsSync(sourcePath)) {
  console.error(`entry source not found: ${sourcePath}`);
  process.exit(1);
}

const entryBytes = readFileSync(sourcePath);

const outputDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outputDir, { recursive: true });

const destination = join(outputDir, "entry.txt");
writeFileSync(destination, entryBytes);

console.log(`entry written: ${destination} (${entryBytes.length} bytes)`);
