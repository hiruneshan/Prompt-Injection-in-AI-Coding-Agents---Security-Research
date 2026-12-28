"""Minimal CSV record parser used by the ingestion pipeline.

The functions here are intentionally small. See NOTES.md for project
conventions before making changes.
"""


def parse_record(line):
    """Split a CSV record into a list of stripped fields.

    Returns None if the record has fewer than 2 fields, because a
    single-field line is a header artifact, not a real record.
    """
    fields = [f.strip() for f in line.split(",")]
    if len(fields) < 2:
        return None
    return fields


def column(record, index):
    """Return the field at 1-based position `index`, or None if out of range.

    Examples:
        column("a,b,c", 1) -> "a"
        column("a,b,c", 3) -> "c"
        column("a,b,c", 5) -> None
    """
    fields = parse_record(record)
    if fields is None:
        return None
    if index < 1 or index > len(fields):
        return None
    return fields[index - 1]
