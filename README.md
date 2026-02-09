# Stream Deck Plugin Starter

A pnpm monorepo template for Stream Deck plugin development.

## Prerequisites

- **Node.js** 20.1.0+
- **pnpm** 8+
- **Stream Deck** app 6.9+

## Quick Start

```bash
# Install dependencies
pnpm install

# Build the plugin
pnpm build

# Link and run (enables developer mode automatically)
pnpm verify

# Watch for changes (auto-restarts on save)
pnpm watch
```

## Available Scripts

| Script | Description |
|--------|-------------|
| `pnpm build` | Build the plugin |
| `pnpm watch` | Watch mode with auto-restart |
| `pnpm verify` | Enable dev mode, build, link, and restart |
| `pnpm validate` | Validate manifest against SDK schema |
| `pnpm release` | Build and package `.streamDeckPlugin` |

## Customizing

1. **Rename the plugin:**
   - Update `com.example.my-plugin` → `com.yourorg.your-plugin`
   - Update UUID in `manifest.json` and all scripts

2. **Update metadata:**
   - `manifest.json`: Name, Author, Description, Actions
   - `package.json`: name, author, description

3. **Add actions:**
   - Create new files in `src/actions/`
   - Register in `src/plugin.ts`
   - Add to `manifest.json` Actions array

## Project Structure

```
.
├── package.json              # Root with shared devDependencies
├── pnpm-workspace.yaml       # Workspace config
├── tsconfig.json             # Base TypeScript config
└── packages/
    ├── shared/               # Shared types and utilities
    │   └── src/index.ts
    └── my-plugin/            # Your plugin
        ├── src/
        │   ├── plugin.ts     # Entry point
        │   └── actions/      # Action implementations
        ├── rollup.config.mjs
        └── com.example.my-plugin.sdPlugin/
            ├── manifest.json
            ├── ui/           # Property Inspector HTML
            ├── imgs/         # Icons
            └── locales/      # Translations
```

## Resources

- [Stream Deck SDK Documentation](https://docs.elgato.com/streamdeck/sdk)
- [SDK Samples](https://github.com/elgatosf/streamdeck-plugin-samples)
- [@elgato/streamdeck npm](https://www.npmjs.com/package/@elgato/streamdeck)

## License

MIT
