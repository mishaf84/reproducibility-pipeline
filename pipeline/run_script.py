import subprocess
import os
import re
import sys
from datetime import datetime

# 
# 1. RUN R SCRIPT
# 
def run_rscript(script_path, data_path):
    script_path = os.path.abspath(script_path)
    data_path   = os.path.abspath(data_path)

    if not os.path.exists(script_path):
        raise FileNotFoundError(f"R script not found: {script_path}")
    if not os.path.exists(data_path):
        raise FileNotFoundError(f"Data file not found: {data_path}")

    try:
        result = subprocess.run(
            ["Rscript", "--vanilla", script_path, data_path],
            capture_output=True,
            text=True,
            cwd=os.path.dirname(script_path)
        )
    except FileNotFoundError:
        raise EnvironmentError("Rscript not found. Is R installed and on your PATH?")

    return {
        "stdout":     result.stdout,
        "stderr":     result.stderr,
        "returncode": result.returncode,
        "success":    result.returncode == 0
    }


# 
# 2. PARSE README - counts figures automatically
# 
def parse_readme(readme_path):
    with open(readme_path, "r") as f:
        content = f.read()

    blocks   = []
    sections = re.split(r"##\s+Script:\s*", content)

    for section in sections[1:]:
        lines       = section.strip().splitlines()
        script_name = lines[0].strip()
        figure      = ""
        data_file   = ""
        expected    = {}
        in_outputs  = False

        for line in lines[1:]:
            line = line.strip()
            if line.lower().startswith("figure:"):
                figure = line.split(":", 1)[1].strip()
            elif line.lower().startswith("data:"):
                data_file = line.split(":", 1)[1].strip()
            elif line.lower().startswith("expected outputs:"):
                in_outputs = True
            elif in_outputs and ":" in line:
                key, val = line.split(":", 1)
                try:
                    expected[key.strip()] = float(val.strip())
                except ValueError:
                    pass

        blocks.append({
            "script":    script_name,
            "figure":    figure,
            "data_file": data_file,
            "expected":  expected
        })

    return blocks


# 
# 3. PARSE R OUTPUT
# 
def parse_r_output(stdout):
    actual = {}
    for line in stdout.splitlines():
        line = line.strip()
        if line.startswith("---") or "|" in line:
            continue
        if ":" in line:
            key, val = line.split(":", 1)
            key = key.strip().lower().replace(" ", "_")
            try:
                actual[key] = float(val.strip())
            except ValueError:
                pass
    return actual


# 
# 4. PARSE R ERRORS - extract line numbers
# 
def parse_r_errors(stderr):
    errors = []
    lines  = stderr.splitlines()
    i = 0

    while i < len(lines):
        line = lines[i].strip()

        if not line:
            i += 1
            continue

        # Search surrounding context for a line number
        context  = " ".join(lines[max(0, i-2):i+4])
        line_match = re.search(r"(?:at line|line)\s+(\d+)", context, re.IGNORECASE)
        line_num = line_match.group(1) if line_match else "unknown"

        if line.startswith("Error") or line.startswith("error"):
            # Collect the full error block - keep grabbing lines until
            # we hit a blank line or a new Error/Warning/Calls block
            full_message = [line]
            i += 1
            while i < len(lines):
                next_line = lines[i].strip()
                if not next_line:
                    break
                if next_line.startswith("Error") or next_line.startswith("Warning") or next_line.startswith("Calls"):
                    break
                full_message.append(next_line)
                i += 1
            errors.append({
                "line_number": line_num,
                "message":     " | ".join(full_message)
            })

        elif line.startswith("Warning") or line.startswith("warning"):
            # Collect full warning block the same way
            full_message = [line]
            i += 1
            while i < len(lines):
                next_line = lines[i].strip()
                if not next_line:
                    break
                if next_line.startswith("Error") or next_line.startswith("Warning"):
                    break
                full_message.append(next_line)
                i += 1
            errors.append({
                "line_number": line_num,
                "message":     " | ".join(full_message)
            })
        else:
            i += 1

    # Fallback: stderr had content but nothing matched
    if stderr.strip() and not errors:
        errors.append({
            "line_number": "unknown",
            "message":     " | ".join(l.strip() for l in stderr.strip().splitlines() if l.strip())
        })

    return errors


# 
# 5. COMPARE OUTPUTS
# 
def compare_outputs(expected, actual, tolerance=2):
    results = []
    for key, exp_val in expected.items():
        norm_key = key.lower().replace(" ", "_")
        act_val  = actual.get(norm_key)
        if act_val is None:
            results.append({"metric": key, "expected": exp_val, "actual": "NOT FOUND", "passed": False})
        else:
            passed = round(exp_val, tolerance) == round(act_val, tolerance)
            results.append({"metric": key, "expected": round(exp_val, tolerance), "actual": round(act_val, tolerance), "passed": passed})
    return results


# 
# 6. GENERATE REPORT
# 
def generate_report(submission, all_results, output_path):
    lines = []
    lines.append(f"# Verification Report: {submission}")
    lines.append(f"Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    lines.append(f"Total figures processed: {len(all_results)}")
    lines.append("")

    total_passed = 0
    total_checks = 0

    for block in all_results:
        lines.append(f"---")
        lines.append(f"## {block['figure']} - {block['script']}")
        lines.append(f"**Data file:** {block['data_file']}")
        lines.append("")

        if block.get("errors"):
            lines.append("### Script Errors")
            lines.append("| Line | Error Message |")
            lines.append("|------|---------------|")
            for err in block["errors"]:
                lines.append(f"| {err['line_number']} | {err['message']} |")
            lines.append("")

        if not block["results"]:
            lines.append("_No expected outputs defined or script failed._")
            lines.append("")
            continue

        lines.append("### Output Checks")
        lines.append("| Metric | Expected | Actual | Status |")
        lines.append("|--------|----------|--------|--------|")

        for r in block["results"]:
            status = "PASS" if r["passed"] else "FAIL"
            lines.append(f"| {r['metric']} | {r['expected']} | {r['actual']} | {status} |")
            total_checks += 1
            if r["passed"]:
                total_passed += 1

        lines.append("")

    lines.append("---")
    lines.append("## Summary")
    lines.append(f"| | |")
    lines.append(f"|---|---|")
    lines.append(f"| Figures processed | {len(all_results)} |")
    lines.append(f"| Total checks | {total_checks} |")
    lines.append(f"| Passed | {total_passed} |")
    lines.append(f"| Failed | {total_checks - total_passed} |")
    overall = "ALL CHECKS PASSED" if total_passed == total_checks else "SOME CHECKS FAILED"
    lines.append(f"| Overall result | {overall} |")

    with open(output_path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))

    print(f"\nReport saved to: {output_path}")


# 
# 7. MAIN PIPELINE
# 
submission  = input("Enter submission folder name: ")

# Automatically detect the submissions folder relative to this script
# Works on both Windows and Mac without any manual editing
script_dir  = os.path.dirname(os.path.abspath(__file__))
pipeline_dir = os.path.dirname(script_dir)
base        = os.path.join(pipeline_dir, "submissions")

if not os.path.exists(base):
    print(f"Submissions folder not found at: {base}")
    print("Please make sure your folder structure looks like:")
    print("  reproducibility-pipeline/")
    print("    pipeline/")
    print("      run_script.py")
    print("    submissions/")
    print("      your-submission-folder/")
    sys.exit(1)
folder      = os.path.join(base, submission)
readme_path = os.path.join(folder, "README.md")
report_path = os.path.join(folder, "verification_report.md")

if not os.path.exists(readme_path):
    raise FileNotFoundError(f"README.md not found in: {folder}")

print(f"\nReading README...")
script_blocks = parse_readme(readme_path)
print(f"Found {len(script_blocks)} figure(s) to process.\n")

all_results = []

for i, block in enumerate(script_blocks, start=1):
    script_path = os.path.join(folder, block["script"])
    data_file   = block.get("data_file") or "data.csv"
    data_path   = os.path.join(folder, data_file)

    print(f"[{i}/{len(script_blocks)}] {block['figure']} - {block['script']} (data: {data_file})")

    r_result = run_rscript(script_path, data_path)
    errors   = parse_r_errors(r_result["stderr"]) if r_result["stderr"].strip() else []

    if not r_result["success"]:
        print(f"  FAILED. Errors logged to report.")
        all_results.append({
            "script": block["script"], "figure": block["figure"],
            "data_file": data_file, "errors": errors, "results": []
        })
        continue

    if errors:
        print(f"  WARNING: R script produced warnings. See report.")

    actual     = parse_r_output(r_result["stdout"])
    comparison = compare_outputs(block["expected"], actual)
    passed     = sum(1 for r in comparison if r["passed"])
    print(f"  Checks: {passed}/{len(comparison)} passed")

    all_results.append({
        "script": block["script"], "figure": block["figure"],
        "data_file": data_file, "errors": errors, "results": comparison
    })

generate_report(submission, all_results, report_path)
