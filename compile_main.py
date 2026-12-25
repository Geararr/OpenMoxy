import subprocess
import sys

cmds = [
    "xmake f -p linux -a x86_64 -m debug -c -y && xmake -j3 -v",
    "xmake f -p linux -a x86_64 -m release -c -y && xmake clean && xmake -r -j3 -v",
    "xmake f -p mingw -a x86_64 -m release -c -y && xmake clean && xmake -r -j3 -v",
    "xmake f -p mingw -a i386 -m release -c -y && xmake clean && xmake -r -j3 -v",
]

def run_cmd(cmd: str) -> None:
    with subprocess.Popen(
        cmd,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
        bufsize=1,
        shell=True
    ) as process:
        assert process.stdout is not None
        for line in process.stdout:
            print(line, end="", flush=True)
        process.wait()
        if process.returncode != 0:
            sys.exit(process.returncode)

for cmd in cmds:
    run_cmd(cmd)
