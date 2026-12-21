namespace datafile_turtle;

import std;
import .internal.datafile_turtle_core;

struct TurtleResult {
    ok:               bool = false,
    rc:               i64  = 0,
    triple_count:     i64  = 0,
    last_good_offset: i64  = 0,
}

inline fn turtle_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_turtle_document"; }
    if rc == 2 { return "malformed_or_truncated_iri_term"; }
    return "missing_triple_terminating_dot";
}

inline fn parse_triples(src: const u8[:]) -> TurtleResult {
    var pos:       i64 = 0;
    var count:     i64 = 0;
    var last_good: i64 = 0;
    datafile_turtle_core::skip_ws(src, pos);
    if pos >= src.len {
        return TurtleResult { ok: false, rc: 1, triple_count: 0, last_good_offset: 0 };
    }
    while pos < src.len {
        if !datafile_turtle_core::read_iri(src, pos) || !datafile_turtle_core::read_iri(src, pos) || !datafile_turtle_core::read_iri(src, pos) {
            return TurtleResult { ok: false, rc: 2, triple_count: count, last_good_offset: last_good };
        }
        datafile_turtle_core::skip_ws(src, pos);
        pos = if pos >= 0 { pos } else { 0 };
        if pos >= src.len || src[pos] != 46 {
            return TurtleResult { ok: false, rc: 3, triple_count: count, last_good_offset: last_good };
        }
        pos += 1;
        count += 1;
        last_good = pos;
        datafile_turtle_core::skip_ws(src, pos);
    }
    return TurtleResult { ok: true, rc: 0, triple_count: count, last_good_offset: last_good };
}
