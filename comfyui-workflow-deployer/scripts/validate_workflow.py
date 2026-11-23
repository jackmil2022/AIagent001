#!/usr/bin/env python3
"""Validate a ComfyUI API prompt graph before it is submitted."""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any


def _links(value: Any) -> list[tuple[str, int]]:
    """Return node links found in an input value."""
    if (
        isinstance(value, list)
        and len(value) == 2
        and isinstance(value[0], (str, int))
        and isinstance(value[1], int)
    ):
        return [(str(value[0]), value[1])]
    return []


def validate(graph: dict[str, Any], profile: str | None = None) -> list[str]:
    """Validate node shape, references, and optional Stable Audio invariants."""
    errors: list[str] = []
    node_ids = {str(node_id) for node_id in graph}

    for node_id, node in graph.items():
        if not isinstance(node, dict):
            errors.append(f"node {node_id}: expected an object")
            continue
        if not isinstance(node.get("class_type"), str):
            errors.append(f"node {node_id}: missing class_type")
        if not isinstance(node.get("inputs"), dict):
            errors.append(f"node {node_id}: missing inputs object")
            continue
        for input_name, value in node["inputs"].items():
            for linked_id, output_index in _links(value):
                if linked_id not in node_ids:
                    errors.append(
                        f"node {node_id}.{input_name}: references missing node {linked_id}"
                    )
                if output_index < 0:
                    errors.append(
                        f"node {node_id}.{input_name}: negative output index {output_index}"
                    )

    if profile == "stable-audio":
        classes = {node.get("class_type") for node in graph.values() if isinstance(node, dict)}
        required = {
            "CheckpointLoaderSimple",
            "CLIPLoader",
            "CLIPTextEncode",
            "ConditioningStableAudio",
            "EmptyLatentAudio",
            "KSampler",
            "VAEDecodeAudio",
            "SaveAudio",
        }
        missing = sorted(required - classes)
        if missing:
            errors.append("stable-audio profile missing nodes: " + ", ".join(missing))

        clip_loaders = [
            node
            for node in graph.values()
            if isinstance(node, dict) and node.get("class_type") == "CLIPLoader"
        ]
        if not any(node.get("inputs", {}).get("type") == "stable_audio" for node in clip_loaders):
            errors.append("stable-audio profile requires CLIPLoader.inputs.type=stable_audio")
        stable_clip_ids = {
            str(node_id)
            for node_id, node in graph.items()
            if isinstance(node, dict)
            and node.get("class_type") == "CLIPLoader"
            and node.get("inputs", {}).get("type") == "stable_audio"
        }

        encoders = [
            node
            for node in graph.values()
            if isinstance(node, dict) and node.get("class_type") == "CLIPTextEncode"
        ]
        if len(encoders) < 2:
            errors.append("stable-audio profile requires positive and negative CLIPTextEncode nodes")
        for node in encoders:
            clip_input = node.get("inputs", {}).get("clip")
            links = _links(clip_input)
            if not links or links[0][0] not in stable_clip_ids:
                errors.append("stable-audio CLIPTextEncode must link to a standalone CLIPLoader")

    return errors


def main() -> int:
    """Load a graph, validate it, and return a shell-friendly exit code."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("workflow", type=Path, help="ComfyUI API prompt JSON file")
    parser.add_argument("--profile", choices=["stable-audio"], help="Enable profile checks")
    args = parser.parse_args()

    try:
        data = json.loads(args.workflow.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        print(f"ERROR: cannot read JSON: {exc}", file=sys.stderr)
        return 2

    if not isinstance(data, dict):
        print("ERROR: workflow root must be an object keyed by node ID", file=sys.stderr)
        return 2

    errors = validate(data, args.profile)
    if errors:
        for error in errors:
            print(f"ERROR: {error}")
        return 1

    print(f"OK: validated {len(data)} nodes")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
