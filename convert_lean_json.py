import argparse
import json
from pathlib import Path


DEFAULT_SOURCE = Path(__file__).with_name(
    "leangame-leanprover-community-nng4-2027-01-01.json"
)


def convert(source: Path) -> int:
    data = json.loads(source.read_text(encoding="utf-8"))
    chapters = data.get("data")
    if not isinstance(chapters, dict):
        raise ValueError("JSON must contain a 'data' object of chapters")

    written = 0
    root = Path(__file__).parent
    for chapter_number, (chapter, problems) in enumerate(chapters.items(), start=1):
        if not isinstance(chapter, str) or Path(chapter).name != chapter:
            raise ValueError(f"Invalid chapter name: {chapter!r}")
        if not isinstance(problems, dict):
            raise ValueError(f"Chapter {chapter!r} must contain a problem object")

        chapter_dir = root / f"{chapter_number}_{chapter}"
        chapter_dir.mkdir(exist_ok=True)
        for number, problem in problems.items():
            if not isinstance(number, str) or not number.isdecimal():
                continue
            if not isinstance(problem, dict) or not isinstance(problem.get("proof"), list):
                raise ValueError(f"Missing proof list for {chapter} problem {number}")
            if not all(isinstance(line, str) for line in problem["proof"]):
                raise ValueError(f"Proof lines must be strings for {chapter} problem {number}")

            proof = "\n".join(problem["proof"])
            content = proof + ("\n" if proof else "")
            target = chapter_dir / f"{number}.lean"
            if target.exists():
                if target.read_text(encoding="utf-8") != content:
                    raise FileExistsError(
                        f"Refusing to overwrite existing file with different content: {target}"
                    )
                continue

            target.write_text(content, encoding="utf-8", newline="\n")
            written += 1

    return written


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Convert Lean game JSON proofs into chapter/problem .lean files."
    )
    parser.add_argument(
        "source",
        nargs="?",
        type=Path,
        default=DEFAULT_SOURCE,
        help=f"input JSON file (default: {DEFAULT_SOURCE.name})",
    )
    args = parser.parse_args()
    written = convert(args.source)
    print(f"Created {written} new Lean files.")


if __name__ == "__main__":
    main()
