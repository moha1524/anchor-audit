# Anchor Audit

A Roblox Studio plugin for checking static scenery before you playtest. Select a model, folder, or set of parts, then click **Plugins → Anchor Audit → Find Loose Parts**. The plugin selects any parts that have neither their own anchor nor an anchored assembly root. Open **Output** to see how many parts were checked and flagged.

The scan includes nested parts in Workspace and counts each part once. You can select Workspace to scan the entire scene. If there are no findings, Studio keeps your selection. The scan changes only the Studio selection.

Vehicles, characters, and moving mechanisms can be flagged intentionally. Review the results before changing any properties. Constraints such as hinges may support moving parts without anchoring their assembly. Run the scan in Edit mode.

## Install locally

1. Open a blank place in Roblox Studio. Insert a **Script** under **ServerStorage** and name it **Anchor Audit**.
2. Replace its contents with [AnchorAudit.plugin.luau](AnchorAudit.plugin.luau).
3. Select the script and choose **Save as Local Plugin** from Studio's **Plugins** menu.
4. Delete the temporary script from the place. Use **Find Loose Parts** from the **Plugins** tab.

## Verify in Studio

1. Add a model to Workspace with an anchored part, a loose part, and an unanchored part joined to the anchored part with a WeldConstraint. Select the model and run the scan. Expect only the loose part selected and **1 of 3** in Output.
2. Select both the model and the loose part in Explorer and rescan. The count should still be **1 of 3**.
3. Select only the welded part and rescan. Expect **0 of 1** and the selection to stay on that part.
4. Clear the selection and rescan. Expect a prompt in Output to select an object in Workspace.

## License

[MIT](LICENSE)
