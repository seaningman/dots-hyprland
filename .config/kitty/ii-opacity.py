"""Generate Kitty's background opacity from Illogical Impulse settings."""
import json
import os
from pathlib import Path

config = Path(os.environ.get("XDG_CONFIG_HOME") or Path.home() / ".config")
try:
    settings = json.loads((config / "illogical-impulse/config.json").read_text())
    percent = int(settings["appearance"]["transparency"]["kittyOpacity"])
except (OSError, KeyError, TypeError, ValueError, OverflowError):
    percent = 100
print(f"background_opacity {max(0, min(100, percent)) / 100:.2f}")
