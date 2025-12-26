# AGENTS.md - SvelteNova

This document provides guidance for AI coding agents working on this codebase.

## Project Overview

SvelteNova is a Nova editor extension providing Svelte syntax highlighting and
language server (LSP) support. It consists of:

- **TypeScript extension code** (`src/`) - Main extension logic
- **Tree-sitter grammar** (`tree-sitter-svelte/`) - Svelte parsing for syntax highlighting
- **Nova extension bundle** (`SvelteNova.novaextension/`) - Packaged extension files

## Repository Structure

```
src/                          # TypeScript source for the extension
  main.ts                     # Extension entry point (activate/deactivate)
SvelteNova.novaextension/     # Nova extension bundle
  Queries/                    # Tree-sitter query files (.scm)
  Syntaxes/                   # Syntax definitions (Svelte.xml)
  server/                     # Language server wrapper
  extension.json              # Extension manifest
tree-sitter-svelte/           # Tree-sitter grammar (git submodule)
  grammar.js                  # Grammar definition
  src/                        # Generated parser (C code)
  bindings/                   # Language bindings (Node, Rust, etc.)
build_scripts/                # Parser build scripts for Nova
example-svelte/               # Example Svelte files for testing
```

## Development Setup

Prerequisites:

- Node.js (for language server and build tools)
- pnpm (package manager, specified in package.json)
- Nova.app (for running/testing the extension)
- Xcode Command Line Tools (for building tree-sitter parser)

```bash
pnpm install
```

## Build Commands

| Command                     | Description                     |
| --------------------------- | ------------------------------- |
| `npm run build`             | Full build (tree-sitter + JS)   |
| `npm run build:js`          | Build TypeScript with Rollup    |
| `npm run build:tree-sitter` | Build tree-sitter parser dylib  |
| `npm run sign:tree-sitter`  | Sign the dylib for distribution |

The JS build outputs to `SvelteNova.novaextension/Scripts/main.js`.

## Testing

### Tree-sitter Grammar Tests

```bash
cd tree-sitter-svelte
npm test                              # Run all grammar tests
node --test bindings/node/*_test.js   # Run Node binding test
npm run lint                          # Lint grammar.js with ESLint
```

### Running a Single Test

For tree-sitter corpus tests, edit `tree-sitter-svelte/test/corpus/*.txt`
files and run `tree-sitter test` with the specific file.

### Manual Testing

1. Build the extension: `pnpm run build`
2. Open Nova and enable the extension from the Extensions menu
3. Open a `.svelte` file to test syntax highlighting and LSP features

## Code Style Guidelines

### TypeScript (src/)

**Formatting** (via Prettier - `.prettierrc.json`):

- Single quotes for strings
- No semicolons
- Default Prettier settings otherwise

**Imports**:

- Use `import type` for type-only imports
- Group imports: external packages first, then local modules

```typescript
import type { LSConfig } from 'svelte-language-server/dist/src/ls-config'

import { someLocalUtil } from './utils'
```

**Naming Conventions**:

- `camelCase` for variables and functions
- `PascalCase` for types and classes
- Descriptive function names (e.g., `createClient`, `getServerPath`)

**Type Annotations**:

- Use explicit return types for public functions
- Leverage TypeScript's strict mode (enabled in tsconfig.json)
- Use `unknown` over `any` when type is truly unknown

```typescript
async function runAsync(
  executablePath: string,
  options: ConstructorParameters<typeof Process>[1],
): Promise<{ code: number; stdout: string; stderr: string }>
```

**Error Handling**:

- Use try/catch for async operations
- Create user-friendly error messages for notifications
- Use `instanceof Error` checks for error type narrowing

```typescript
function toastError(error: unknown) {
  const notification = new NotificationRequest()
  notification.title = 'Error'
  notification.body =
    error instanceof Error
      ? error.message
      : typeof error === 'string'
        ? error
        : 'Unknown error'
  nova.notifications.add(notification)
}
```

**Async Patterns**:

- Use `async/await` over raw Promises
- Wrap callbacks in Promises when needed
- Use `Promise.race` for timeouts

### Tree-sitter Grammar (tree-sitter-svelte/)

**Formatting** (via ESLint - Google style based):

- 2-space indentation
- Max line length: 160 characters
- Spaces after comments

**Grammar Rules**:

- Use `$` prefix for rule references (e.g., `$.expression`)
- Use `_` prefix for hidden/private rules (e.g., `$._node`)
- Document complex rules with JSDoc comments

```javascript
/**
 * @param {string} sym
 * @param {string} text
 * @return {SeqRule}
 */
function tag(sym, text) {
  return seq(sym, field('tag', token.immediate(text)))
}
```

**External Scanners**:

- Complex tokenization is handled in `src/scanner.c`
- Keep scanner logic minimal and well-documented

### Query Files (.scm)

Located in `SvelteNova.novaextension/Queries/`:

- `highlights.scm` - Syntax highlighting captures
- `injections.scm` - Language injection points
- `folds.scm` - Code folding regions

Use S-expression syntax with capture names prefixed by `@`:

```scheme
(comment) @comment
```

## Nova Extension Specifics

**Extension Manifest** (`extension.json`):

- `identifier`: Unique extension ID (`sb.lao.svelte-nova`)
- `activationEvents`: When the extension activates
- `entitlements`: Required permissions (`process`, `filesystem`)

**Language Client**:

- Uses stdio transport for LSP communication
- Server script: `SvelteNova.novaextension/server/server.sh`
- Automatically updates `svelte-language-server` on activation

**Logging**:

- Use `console.log()` for debug output (visible in Nova's Extension Console)
- Log client lifecycle events for debugging LSP issues

## Common Tasks

### Adding a New Tree-sitter Rule

1. Edit `tree-sitter-svelte/grammar.js`
2. Run `tree-sitter generate` to regenerate parser
3. Add tests in `tree-sitter-svelte/test/corpus/`
4. Update highlight queries if needed

### Updating the Language Server

The server version is pinned in `SvelteNova.novaextension/server/package.json`.
The extension auto-updates on activation, but you can manually update:

```bash
cd SvelteNova.novaextension/server
npm update svelte-language-server
```

### Debugging LSP Issues

1. Check `SvelteNova.novaextension/server/stderr.log` for server errors
2. Check `stdin.log` and `stdout.log` for LSP message traces
3. Use Nova's Extension Console for client-side logs
