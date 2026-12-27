import shutil
from datetime import datetime
from pathlib import Path

from . import config


class Backup:
    def __init__(self):
        self.root = None
        self.saved = set()

    def save(self, path):
        resolved = path.resolve()

        if resolved in self.saved:
            return

        if self.root is None:
            stamp = datetime.now().strftime("%Y%m%d-%H%M%S-%f")
            self.root = config.BACKUP_DIR / stamp

        try:
            relative = resolved.relative_to(config.ROOT.resolve())
        except ValueError:
            relative = Path(resolved.name)

        destination = self.root / relative
        destination.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(path, destination)
        self.saved.add(resolved)
