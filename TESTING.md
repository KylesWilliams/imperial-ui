# Testing and validation

## Verified CI baseline — 2026-12-16

Lua 5.1 syntax checks and the standalone mocked theme-helper test passed.

[View the recorded successful GitHub Actions run](https://github.com/KylesWilliams/imperial-ui/actions/runs/49779847741). This result applies to that revision; consult Actions for the status of later changes.

## Runtime status

Not yet verified in the actual game or engine. The following checklist is pending, not a completed test report.

## Manual Garry's Mod acceptance checklist

1. Install on a clean staging server and connect a client. Run `imperial_ui_demo` and check the client console for errors.
2. Exercise every button, native tooltip, progress change, theme toggle, modal confirmation and cancel action.
3. Confirm a modal's callback runs exactly once on confirmation and never on cancel or window close.
4. Trigger more than five notifications and confirm the queue stays bounded and expires.
5. Check readability and clipping at 1280×720, 1920×1080 and 2560×1440; test keyboard navigation, focus and long text.
6. Change resolution while the demo is open; document layout problems and capture original screenshots without private player information.

Mocked tests do not validate VGUI rendering, accessibility or multiplayer behavior.
