namespace datafile_turtle_core;

import std;

fn skip_ws(s: const u8[:], pos: i64&) {
    while pos < s.len && (s[pos] == 32 || s[pos] == 9 || s[pos] == 10 || s[pos] == 13) {
        pos += 1;
    }
}

fn read_iri(s: const u8[:], pos: i64&) -> bool {
    skip_ws(s, pos);
    if pos >= s.len || s[pos] != 60 { return false; } // '<'
    pos += 1;
    let start = pos;
    while pos < s.len && s[pos] != 62 { pos += 1; } // '>'
    if pos >= s.len || pos == start { return false; }
    pos += 1;
    return true;
}
