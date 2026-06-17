# Scriban for Zed

[Scriban](https://github.com/scriban/scriban) templating language support for the [Zed](https://zed.dev) editor.

## Features

- **Syntax highlighting** — keywords, strings, numbers, comments, operators, built-in namespaces, template delimiters
- **Bracket matching** — `{{ }}`, `( )`, `[ ]`, `{ }`
- **Auto-indentation** — indents after control flow, outdents on `end`/`else`
- **HTML injection** — HTML highlighting in text portions of templates
- **Snippets** — `if`, `for`, `func`, `case`, `capture`, `with`, `wrap`, pipes, and more
- **All file variants** — `.scriban`, `.sbn`, `.scriban-html`, `.sbn-html`, `.scriban-txt`, `.sbn-txt`

## Setup

### 1. Build the tree-sitter grammar

The grammar needs to be generated and hosted in a git repo that the Zed extension can reference.

```bash
cd tree-sitter-scriban
npm install
npx tree-sitter generate
npx tree-sitter test  # optional
```

Push `tree-sitter-scriban/` to its own GitHub repo (e.g., `https://github.com/YOUR_USER/tree-sitter-scriban`).

### 2. Update extension.toml

Edit `extension.toml` and set the grammar repository URL and commit SHA:

```toml
[grammars.scriban]
repository = "https://github.com/YOUR_USER/tree-sitter-scriban"
commit = "COMMIT_SHA_HERE"
```

### 3. Install as a dev extension

In Zed: **Extensions → Install Dev Extension** → select this directory (the one containing `extension.toml`).

## Project Structure

```
├── extension.toml                    # Extension manifest
├── LICENSE
├── languages/
│   └── scriban/
│       ├── config.toml               # Language registration & brackets
│       ├── highlights.scm            # Syntax highlighting queries
│       ├── brackets.scm              # Bracket matching
│       ├── indents.scm               # Auto-indentation rules
│       └── injections.scm            # HTML injection for text regions
├── snippets/
│   └── scriban.json                  # Code snippets
└── tree-sitter-scriban/              # Tree-sitter grammar (separate repo)
    ├── grammar.js                    # Grammar definition
    ├── package.json
    └── src/
        └── scanner.c                 # External scanner for text blocks
```

## Supported Scriban Syntax

The grammar covers all Scriban constructs:

- Template delimiters: `{{ }}`, whitespace control (`{{- -}}`, `{{~ ~}}`), escape blocks (`{%{ }%}`)
- Control flow: `if`/`else if`/`else`/`end`, `for`/`in`, `while`, `case`/`when`, `break`/`continue`
- Functions: `func`, inline functions, anonymous functions (`do`/`end`), `ret`
- Blocks: `capture`, `with`, `wrap`, `import`, `readonly`
- Expressions: pipes (`|`), ternary (`? :`), null-coalescing (`??`, `?!`), ranges (`..`, `..<`)
- Literals: strings (`"`, `'`, `` ` ``), interpolated strings (`$"...{expr}..."`), numbers, booleans, null
- Collections: arrays (`[1, 2, 3]`), objects (`{ key: value }`)
- Member access: `.`, `?.`, `[]`
- Built-in namespaces: `string`, `array`, `math`, `date`, `object`, `regex`, `html`, `timespan`
- Comments: `# line` and `## block ##`

## Publishing

To publish to the Zed extension registry, submit a PR to [zed-industries/extensions](https://github.com/zed-industries/extensions) adding your repo as a submodule.
