import resolve from "@rollup/plugin-node-resolve";
import commonjs from "@rollup/plugin-commonjs";
import json from "@rollup/plugin-json";
import swc from "@rollup/plugin-swc";

export default {
  input: "src/plugin.ts",
  output: {
    file: "com.example.my-plugin.sdPlugin/bin/plugin.cjs",
    format: "cjs",
    sourcemap: false,
    interop: "auto",
  },
  external: ["@elgato/streamdeck"],
  plugins: [
    resolve({
      preferBuiltins: true,
      extensions: [".ts", ".js", ".mjs", ".json"],
    }),
    commonjs(),
    json(),
    swc({
      swc: {
        jsc: {
          parser: {
            syntax: "typescript",
            decorators: true,
          },
          target: "es2022",
        },
      },
    }),
  ],
};
