import std;
import cache_tags from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for tag in -1..3 {
        for m0 in 0..4 {
            for m1 in 0..4 {
                if tag == -1 && (m0 > 1 || m1 > 1) { continue; }
                var c = cache_tags::TaggedCache { len: 2, .. };
                c.live[0] = true; c.tags[0] = m0;
                c.live[1] = true; c.tags[1] = m1;
                let exp = tag >= 0;
                var wev: i64 = 0;
                if exp {
                    if (m0 & (1 << tag)) != 0 { wev += 1; }
                    if (m1 & (1 << tag)) != 0 { wev += 1; }
                }
                let r = cache_tags::invalidate_tag(c, tag);
                let post = if exp { r.rc == 0 && r.evicted == wev && r.remaining == (2 - wev) } else { r.rc > 0 && c.live[0] && c.live[1] };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
