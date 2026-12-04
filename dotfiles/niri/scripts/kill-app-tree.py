#!/usr/bin/env python3
import json
import os
import signal
import subprocess


def children(pid):
    out = subprocess.run(["ps", "-o", "pid=", "--ppid", str(pid)], capture_output=True, text=True).stdout
    found = [int(p) for p in out.split()]
    for child in list(found):
        found += children(child)
    return found


def main():
    raw = subprocess.run(["niri", "msg", "-j", "focused-window"], capture_output=True, text=True).stdout
    window = json.loads(raw or "null")
    if not window or not window.get("pid"):
        return
    pid = window["pid"]
    for target in reversed(children(pid) + [pid]):
        try:
            os.kill(target, signal.SIGKILL)
        except ProcessLookupError:
            pass


if __name__ == "__main__":
    main()
