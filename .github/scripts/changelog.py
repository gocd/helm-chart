#!/usr/bin/env python3
"""
Derives release metadata from the chart's CHANGELOG.md, so it only needs to be written once.

CHANGELOG.md entries are expected in the form:

    ### <chart version>
    * <Kind>: <description>

where <Kind> is optional and one of the Artifact Hub change kinds (Added, Changed, Deprecated, Removed, Fixed,
Security), defaulting to Changed.

Usage:
    changelog.py check   <chart-dir>   Verify the latest CHANGELOG section matches the chart version
    changelog.py prepare <chart-dir>   Additionally write RELEASE-NOTES.md (for chart-releaser) and add the
                                       artifacthub.io/changes annotation to Chart.yaml (plus
                                       artifacthub.io/containsSecurityUpdates if there are Security entries).
                                       Intended for release builds only; the changes are not meant to be committed.
"""
import json
import re
import sys
from pathlib import Path

KINDS = ["added", "changed", "deprecated", "removed", "fixed", "security"]
ENTRY = re.compile(r"^\* (?:(?P<kind>" + "|".join(KINDS) + r"):\s+)?(?P<description>.+)$", re.IGNORECASE)
MARKDOWN_LINK = re.compile(r"\[([^\]]+)\]\(([^)]+)\)")


def fail(message):
    sys.exit(f"changelog: {message}")


def chart_version(chart_yaml):
    match = re.search(r"^version:\s*['\"]?([^'\"\s]+)", chart_yaml, re.MULTILINE)
    if not match:
        fail("could not find version in Chart.yaml")
    return match.group(1)


def latest_section(changelog):
    """Returns (version, [(kind, description)]) for the first '### <version>' section."""
    version, entries = None, []
    changelog = re.sub(r"<!--.*?-->", "", changelog, flags=re.DOTALL)
    for line in changelog.splitlines():
        if line.startswith("### "):
            if version:
                break
            version = line[4:].strip()
        elif version and line.strip():
            match = ENTRY.match(line.strip())
            if not match:
                fail(f"unexpected line in {version} section: {line!r}")
            entries.append(((match.group("kind") or "changed").lower(), match.group("description").strip()))
    if not version:
        fail("no '### <version>' section found in CHANGELOG.md")
    if not entries:
        fail(f"no entries found for {version}")
    return version, entries


def release_notes(entries):
    lines = []
    for kind in KINDS:
        descriptions = [description for k, description in entries if k == kind]
        if descriptions:
            lines += [f"### {kind.capitalize()}", ""] + [f"* {d}" for d in descriptions] + [""]
    return "\n".join(lines)


def artifacthub_changes(entries):
    """Renders the artifacthub.io/changes annotation, indented for inclusion under Chart.yaml annotations."""
    lines = ["  artifacthub.io/changes: |"]
    for kind, description in entries:
        links = MARKDOWN_LINK.findall(description)
        # Drop parenthesised links entirely (they're listed as links), and reduce any others to their text
        plain_description = MARKDOWN_LINK.sub(r"\1", re.sub(r"\s*\(" + MARKDOWN_LINK.pattern + r"\)", "", description))
        lines += [f"    - kind: {kind}", f"      description: {json.dumps(plain_description)}"]
        if links:
            lines.append("      links:")
            for name, url in links:
                lines += [f"        - name: {json.dumps(name)}", f"          url: {json.dumps(url)}"]
    if any(kind == "security" for kind, _ in entries):
        lines.append('  artifacthub.io/containsSecurityUpdates: "true"')
    return "\n".join(lines)


def main():
    if len(sys.argv) != 3 or sys.argv[1] not in ("check", "prepare"):
        sys.exit(__doc__)
    mode, chart_dir = sys.argv[1], Path(sys.argv[2])
    chart_yaml_path = chart_dir / "Chart.yaml"
    chart_yaml = chart_yaml_path.read_text()

    version, entries = latest_section((chart_dir / "CHANGELOG.md").read_text())
    if version != chart_version(chart_yaml):
        fail(f"latest CHANGELOG.md section is {version}, but Chart.yaml version is {chart_version(chart_yaml)}")
    print(f"changelog: {len(entries)} entries for {version}")

    if mode == "prepare":
        for annotation in ("artifacthub.io/changes", "artifacthub.io/containsSecurityUpdates"):
            if annotation in chart_yaml:
                fail(f"Chart.yaml already has an {annotation} annotation")
        if not re.search(r"^annotations:\s*$", chart_yaml, re.MULTILINE):
            fail("Chart.yaml has no annotations block to add artifacthub.io/changes to")
        chart_yaml = re.sub(r"^annotations:\s*$", lambda m: m.group(0) + "\n" + artifacthub_changes(entries),
                            chart_yaml, count=1, flags=re.MULTILINE)
        chart_yaml_path.write_text(chart_yaml)
        (chart_dir / "RELEASE-NOTES.md").write_text(release_notes(entries))
        print(f"changelog: wrote {chart_dir / 'RELEASE-NOTES.md'} and artifacthub.io/changes annotation")


if __name__ == "__main__":
    main()
