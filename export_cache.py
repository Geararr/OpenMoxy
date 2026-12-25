from pathlib import Path
import subprocess
import sys

workspace = str(Path.cwd())

docker_cmd = [
    "docker",
    "run",
    "--rm",
    "-v",
    f"{workspace}:/workspace",
    "-w",
    "/workspace",
    "-e",
    "XMAKE_ROOT=y",
    "openmoxy-builder",
    "bash",
    "-lc",
    "python3 compile.py",
]

with subprocess.Popen(
    docker_cmd,
    stdout=subprocess.PIPE,
    stderr=subprocess.STDOUT,
    text=True,
    bufsize=1,
) as process:
    assert process.stdout is not None
    for line in process.stdout:
        print(line, end="", flush=True)
    process.wait()
    if process.returncode != 0:
        sys.exit(process.returncode)
