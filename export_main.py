import shutil
import subprocess
import sys
from pathlib import Path

out_dir = Path("export")
container_name = "openmoxy-export"
builder_name = "openmoxy-builder"

subprocess.run(["docker", "build", "-t", builder_name, "."], check=True)
subprocess.run(["docker", "create", "--name", container_name, builder_name], check=True)

try:
    subprocess.run([sys.executable, "export_cache.py"], check=True)
    if out_dir.exists():
        shutil.rmtree(out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    subprocess.run(["docker", "cp", f"{container_name}:/app/export/.", str(out_dir)], check=True)
finally:
    subprocess.run(["docker", "rm", "-f", container_name], check=False)
