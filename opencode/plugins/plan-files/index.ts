import { Plugin } from "@opencode/plugin";

// Rewrites the built-in Plan agent's mode instructions so plans are written to
// the project's docs/plans directory, and teaches Build to delete a plan once
// it has implemented it. The edit permission for docs/plans lives in
// opencode.jsonc; this plugin exists because config can only replace an
// agent's whole system prompt, not append to its mode instructions.
const PLAN_DIR = "docs/plans";

function planModeInstructions(dir: string) {
	return {
		selected: [
			"You are in Plan mode. Explore the codebase, ask questions, and discuss the plan.",
			"",
			`Always keep the plan in a markdown file under ${dir} and update it as the plan changes.`,
			"- Create the directory when it does not exist.",
			"- Name it YYYY-MM-DD-<short-kebab-title>.md, using today's date.",
			"- Update that same file on later turns instead of creating a new one.",
			"- Keep it self-contained: goal, relevant files, steps, risks, verification.",
			"",
			"Do not modify any other files or ask a subagent to do so.",
			"",
			"You remain in Plan mode until the user switches agents. If the user asks you to implement changes, do not do so. Tell them they need to switch agents.",
		].join("\n"),
		unselected:
			"You are no longer the Plan agent, so you are NO LONGER in Plan mode. The previous Plan restrictions no longer apply. Any Plan mode instructions from earlier in this conversation are no longer active.",
	};
}

const BUILD_INSTRUCTIONS = [
	`When the user asks you to implement a plan file from ${PLAN_DIR} and the work is`,
	"complete and verified, delete that plan file with rm and mention the deletion in",
	"your summary. If the implementation is incomplete or verification fails, leave the",
	"file in place. Never delete a plan you did not implement.",
].join(" ");

export default Plugin.define({
	id: "plan-files",
	async setup(ctx) {
		const dir = `${ctx.location.directory}/${PLAN_DIR}`;

		await ctx.agent.transform((editor) => {
			const plan = editor.get("plan");

			if (plan) {
				plan.instructions = planModeInstructions(dir);
			}

			const build = editor.get("build");

			if (build) {
				build.instructions = BUILD_INSTRUCTIONS;
			}
		});
	},
});
