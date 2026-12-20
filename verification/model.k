import std;
import datafile_turtle from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let docs: const u8[:][16] = [
        "<a> <p> <b> .",
        "<a> <p> <b> . <c> <q> <d> .",
        " <x> <y> <z> . ",
        "<a> <p> <b> . <c> <q> <d> . <e> <r> <f> .",
        "<a> <p> <b>",
        "<a> <p> .",
        "<> <p> <b> .",
        "<a> <p> <b .",
        "",
        "   ",
        "<a> <p> <b> ;",
        "<a> <p> <b> . <x>",
        "<s1> <p1> <o1> .",
        "<s1> <p1> <o1> . <s2> <p2> <o2> .",
        "<a> <p> <b>..",
        "<a> <p> <b> . ",
    ];
    let exps: const bool[16] = [
        true, true, true, true,
        false, false, false, false, false, false, false, false,
        true, true, false, true,
    ];
    for i in 0..16 {
        let r = datafile_turtle::parse_triples(docs[i]);
        let post = if exps[i] { r.rc == 0 && r.triple_count >= 1 } else { r.rc > 0 };
        law(i, exps[i], r.ok, post);
    }
}
