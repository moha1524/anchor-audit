local RunService = game:GetService("RunService")
local Selection = game:GetService("Selection")

local toolbar = plugin:CreateToolbar("Anchor Audit")
local scanButton = toolbar:CreateButton(
    "AnchorAuditScan",
    "Select parts in the current selection that may move during play",
    "",
    "Find Loose Parts"
)

local function scanSelection()
    if not RunService:IsEdit() then
        warn("[Anchor Audit] Stop the playtest before scanning.")
        return
    end

    local visited = {}
    local findings = {}
    local checkedCount = 0

    local function inspect(instance)
        if visited[instance] or not instance:IsA("BasePart") or instance:IsA("Terrain") then
            return
        end
        visited[instance] = true
        checkedCount += 1

        local root = instance.AssemblyRootPart
        if not instance.Anchored and not (root and root.Anchored) then
            table.insert(findings, instance)
        end
    end

    for _, selected in Selection:Get() do
        if selected == workspace or selected:IsDescendantOf(workspace) then
            inspect(selected)
            for _, descendant in selected:GetDescendants() do
                inspect(descendant)
            end
        end
    end

    if checkedCount == 0 then
        warn("[Anchor Audit] Select a part, model, or folder in Workspace first.")
        return
    end

    print(string.format("[Anchor Audit] %d of %d parts may move during play.", #findings, checkedCount))
    if #findings > 0 then
        Selection:Set(findings)
    end
end

scanButton.Click:Connect(scanSelection)
