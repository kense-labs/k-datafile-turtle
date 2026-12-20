import std;
import datafile_turtle from "..";

fn main() {
    let ttl = "<http://a> <http://p> <http://b> . <http://b> <http://q> <http://c> .";
    let r = datafile_turtle::parse_triples(ttl);
    assert(r.ok && r.triple_count == 2 && r.last_good_offset == ttl.len);

    let trunc = "<a> <p> <b> . <c> <p> <d>";
    let rt = datafile_turtle::parse_triples(trunc);
    assert(!rt.ok && rt.rc == 3 && rt.triple_count == 1 && rt.last_good_offset == 13);
    assert(datafile_turtle::turtle_diagnostic(rt.rc) == "missing_triple_terminating_dot");

    let b1 = datafile_turtle::parse_triples("   ");
    assert(!b1.ok && b1.rc == 1);
    let b2 = datafile_turtle::parse_triples("<a> <p> bad .");
    assert(!b2.ok && b2.rc == 2);
    assert(datafile_turtle::turtle_diagnostic(0) == "ok");
    assert(datafile_turtle::turtle_diagnostic(1) == "empty_turtle_document");
    assert(datafile_turtle::turtle_diagnostic(2) == "malformed_or_truncated_iri_term");
    print("E2E OK");
}
