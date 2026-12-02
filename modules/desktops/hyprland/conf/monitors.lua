-- Monitors
-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Regra geral: monitores externos ficam no `auto` do Hyprland.

-- Monitor principal: escala 120%
hl.monitor({
    output   = "HDMI-A-1",
    mode     = "preferred",
    position = "1600x66",
    scale    = "1",
})

-- Monitor secundário (ajuste o nome)
hl.monitor({
    output   = "DP-2",
    mode     = "preferred",
    position = "0x0",
    scale    = "1.2",
})

-- Workspaces 1-5 no principal, 6-9 no secundário
for i = 1, 5 do
    hl.workspace_rule({
        workspace  = tostring(i),
        monitor    = "DP-2",
        default    = (i == 1),
        persistent = true,
    })
end

for i = 6, 9 do
    hl.workspace_rule({
        workspace  = tostring(i),
        monitor    = "HDMI-A-1",
        default    = (i == 6),
        persistent = true,
    })
end