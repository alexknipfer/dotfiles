import { hostname } from "node:os";

import { Plugin } from "@opencode/plugin";

// MCP servers that stay disconnected on specific machines, keyed by the short
// hostname (`hostname`, lowercased, without the domain). Servers not listed
// here keep the behavior from opencode.jsonc on every other machine.
const DISABLED_BY_HOST: Record<string, string[]> = {
	agentswarm: ["browse"],
};

export default Plugin.define({
	id: "machine-mcp",
	async setup(ctx) {
		const host = hostname().toLowerCase().split(".")[0];
		const disabled = DISABLED_BY_HOST[host];

		if (!disabled?.length) {
			return;
		}

		await ctx.mcp.transform((editor) => {
			for (const name of disabled) {
				if (!editor.get(name)) {
					continue;
				}

				editor.update(name, (server) => {
					server.disabled = true;
				});
			}
		});
	},
});
