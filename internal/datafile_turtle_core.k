namespace datafile_turtle_core;

import std;

inline fn skip_ws(s: const u8[:], pos: i64&) {
    var p = pos;
    while p >= 0 && p < s.len && (s[p] == 32 || s[p] == 9 || s[p] == 10 || s[p] == 13) {
        p += 1;
    }
    pos = p;
}

inline fn read_iri(s: const u8[:], pos: i64&) -> bool {
    skip_ws(s, pos);
    var p = pos;
    if p < 0 || p >= s.len || s[p] != 60 { return false; } // '<'
    p += 1;
    let start = p;
    while p < s.len && s[p] != 62 { p += 1; } // '>'
    if p >= s.len || p == start { pos = p; return false; }
    pos = p + 1;
    return true;
}
