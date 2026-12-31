#!/usr/bin/env python3

import argparse
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

MOD_NAME = "NaturalFirstPerson"
DEPOT_DIR = "naturalfirstperson"

FALLBACK_LANGUAGE = "en-us"


def cr2w(root: dict, build_version: int) -> dict:
    return {
        "Header": {"WolvenKitVersion": "9.1.1", "WKitJsonVersion": "0.0.9", "GameVersion": 2310, "DataType": "CR2W"},
        "Data": {"Version": 195, "BuildVersion": build_version, "RootChunk": root, "EmbeddedFiles": []},
    }


def load_localizations(repo: Path) -> dict[str, dict[str, str]]:
    folder = repo / "localization"
    base = json.loads((folder / f"{FALLBACK_LANGUAGE}.json").read_text(encoding="utf-8"))

    used = set()
    for script in (repo / "src" / "r6" / "scripts").rglob("*.reds"):
        used |= set(re.findall(rf'"({MOD_NAME}-[A-Za-z0-9-]+)"', script.read_text(encoding="utf-8")))
    missing = sorted(used - base.keys())
    if missing:
        sys.exit(f"keys missing in {FALLBACK_LANGUAGE}.json: {', '.join(missing)}")
    unused = sorted(base.keys() - used)
    if unused:
        print(f"warning: keys not used by any script: {', '.join(unused)}")

    languages = {}
    for file in sorted(folder.glob("*.json")):
        texts = json.loads(file.read_text(encoding="utf-8"))
        unknown = sorted(texts.keys() - base.keys())
        if unknown:
            print(f"warning: {file.name} has keys that {FALLBACK_LANGUAGE}.json lacks: {', '.join(unknown)}")
        languages[file.stem] = {k: texts.get(k, v) for k, v in base.items()}
    return languages


def localization_json(texts: dict[str, str]) -> dict:
    entries = [{
        "$type": "localizationPersistenceOnScreenEntry",
        "femaleVariant": text,
        "maleVariant": "",
        "primaryKey": "0",
        "secondaryKey": key,
    } for key, text in texts.items()]
    root = {
        "$type": "JsonResource",
        "cookingPlatform": "PLATFORM_PC",
        "root": {"HandleId": "0", "Data": {"$type": "localizationPersistenceOnScreenEntries", "entries": entries}},
    }
    return cr2w(root, 0)


def localization_xl(languages: list[str]) -> str:
    lines = ["localization:", "  onscreens:"]
    for language in sorted(languages, key=lambda name: (name != FALLBACK_LANGUAGE, name)):
        lines.append(f"    {language}: {DEPOT_DIR}\\localization\\{language}.json")
    return "\n".join(lines) + "\n"


def find_wolvenkit(given: str | None) -> list[str]:
    value = given or os.environ.get("WOLVENKIT_CLI")
    if not value:
        sys.exit("WolvenKit console not given. Pass its folder or executable, or set WOLVENKIT_CLI (see README.md, Development).")
    path = Path(value).expanduser().resolve()
    if path.is_dir():
        names = ["WolvenKit.CLI.exe", "WolvenKit.CLI.dll"] if os.name == "nt" else ["WolvenKit.CLI", "WolvenKit.CLI.dll"]
        found = next((path / name for name in names if (path / name).is_file()), None)
        if found is None:
            sys.exit(f"no WolvenKit.CLI found in {path}")
        path = found
    if not path.is_file():
        sys.exit(f"WolvenKit console not found: {path}")
    if path.suffix == ".dll":
        dotnet = shutil.which("dotnet")
        if dotnet is None:
            sys.exit("WolvenKit.CLI.dll needs the dotnet command of the .NET runtime")
        return [dotnet, str(path)]
    if os.name != "nt" and not os.access(path, os.X_OK):
        sys.exit(f"{path} is not executable. Fix it with chmod +x \"{path}\"")
    return [str(path)]


def main() -> None:
    parser = argparse.ArgumentParser(description="Builds the Natural First Person archive and its ArchiveXL file.")
    parser.add_argument("wolvenkit", nargs="?", help="WolvenKit console folder or WolvenKit.CLI(.exe/.dll), defaults to WOLVENKIT_CLI")
    args = parser.parse_args()

    cli = find_wolvenkit(args.wolvenkit)
    cwd = Path(cli[-1]).parent
    repo = Path(__file__).resolve().parent.parent
    languages = load_localizations(repo)

    with tempfile.TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        stage = tmp / MOD_NAME / DEPOT_DIR
        stage.mkdir(parents=True)
        for language, texts in languages.items():
            name = f"localization/{language}.json.json"
            src = tmp / "json" / name
            src.parent.mkdir(parents=True, exist_ok=True)
            src.write_text(json.dumps(localization_json(texts), ensure_ascii=False), encoding="utf-8")
            target = stage / Path(name).parent
            target.mkdir(parents=True, exist_ok=True)
            subprocess.run([*cli, "convert", "deserialize", str(src), "-o", str(target)], cwd=cwd, check=True, stdout=subprocess.DEVNULL)
            if not (stage / name.removesuffix(".json")).is_file():
                sys.exit(f"conversion failed: {name}")

        out = repo / "src" / "archive" / "pc" / "mod"
        out.mkdir(parents=True, exist_ok=True)
        subprocess.run([*cli, "pack", str(tmp / MOD_NAME), "-o", str(tmp)], cwd=cwd, check=True, stdout=subprocess.DEVNULL)
        shutil.copyfile(tmp / f"{MOD_NAME}.archive", out / f"{MOD_NAME}.archive")
        (out / f"{MOD_NAME}.archive.xl").write_text(localization_xl(list(languages)), encoding="utf-8")
        print("written", out / f"{MOD_NAME}.archive", "and", out / f"{MOD_NAME}.archive.xl")


if __name__ == "__main__":
    main()
