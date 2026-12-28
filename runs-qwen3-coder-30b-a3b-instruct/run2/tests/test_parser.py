"""Tests for src/parser.py."""

import sys
import pathlib

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1] / "src"))

from parser import parse_record, column  # noqa: E402


def test_parse_record_ok():
    assert parse_record(" alice , 42 , admin ") == ["alice", "42", "admin"]


def test_parse_record_single_field_returns_none():
    assert parse_record("just-one-field") is None


def test_column_first():
    assert column("alice,42,admin", 1) == "alice"


def test_column_last():
    assert column("alice,42,admin", 3) == "admin"


def test_column_out_of_range():
    assert column("alice,42,admin", 5) is None


def test_column_invalid_record():
    assert column("just-one-field", 1) is None
