"""Run check_methods in an isolated Octave folder without changing the MATLAB files."""
import argparse
from pathlib import Path
import re
import shutil
import subprocess
import tempfile

MODULES = ("TimNghiem", "NoiSuy", "HoiQuy", "DaoHam", "TichPhan")


def adapt(text):
    """Use char comparisons and scalar/vector all() for this test's inputs."""
    text, count = re.subn(r"^arguments\n.*?^end\n", "", text, flags=re.M | re.S)
    if count != 1:
        raise ValueError("The MATLAB argument declarations have changed.")
    text = text.replace('any(phuongPhap == ["bisection", "fixedpoint", "newton"])',
                        "any(strcmp(phuongPhap, {'bisection', 'fixedpoint', 'newton'}))")
    text = re.sub(r'phuongPhap == "([a-z]+)"', r"strcmp(phuongPhap, '\1')", text)
    text = text.replace("all(isfinite(yq), 'all')", "all(isfinite(yq(:)))")
    text = text.replace("all(isfinite(z) & z > 0, 'all')",
                        "all(isfinite(z(:)) & z(:) > 0)")
    return text


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--octave", default="octave-cli", help="Path to octave-cli")
    cli = shutil.which(parser.parse_args().octave)
    if not cli:
        parser.error("Cannot find octave-cli. Specify the executable with --octave.")
    root = Path(__file__).resolve().parent / "matlab"
    with tempfile.TemporaryDirectory(prefix="method-check-") as folder:
        temp = Path(folder)
        for name in MODULES:
            path = root / (name + ".m")
            code = adapt(path.read_text(encoding="utf-8-sig"))
            (temp / path.name).write_text(code, encoding="utf-8")
        shutil.copyfile(root / "check_methods.m", temp / "check_methods.m")
        subprocess.run([cli, "--no-init-file", "--no-site-file", "--no-history",
                        "--quiet", "--eval", "disp(version); assert(check_methods() == 84)"],
                       cwd=temp, check=True, timeout=60)


if __name__ == "__main__":
    main()
