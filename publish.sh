mkdir gilla-executor && cd gilla-executor
curl -L -o GillaExecutor.apk https://envs.sh/SXCmkehf.apk

cat > README.md <<'EOF'
# Gilla Executor — GILLA VR mod menu (Meta Quest 3S)

Delta-style deck + floating dupe chip for the real GILLA game (`com.PlayGilla.Gilla`).

**[Download GillaExecutor.apk](../../releases/latest/download/GillaExecutor.apk)**  
v1.0.0 · 81,899 bytes · package `gg.exec.gilla`

SHA-256: `083bc5987a4d6c5e0ac2742753c19f03c717e7c9e325f631974bb91c97758893`

## Install
1. `adb install -r GillaExecutor.apk` (or sideload with SideQuest).
2. Open Unknown Sources → Gilla Executor → allow overlay → prepare VPN.
3. Tap LAUNCH REAL GILLA, keep Big Sunstone selected, hit DUPE NOW.

Not tested on hardware — use at your own risk.
EOF

git init -b main && git add . && git commit -m "Gilla Executor v1.0.0"
gh repo create gilla-executor --public --source=. --push \
  --description "Delta-style mod menu for GILLA VR (Quest 3S)"
gh release create v1.0.0 GillaExecutor.apk \
  --title "Gilla Executor v1.0.0" --notes "Quest 3S APK · gg.exec.gilla"
