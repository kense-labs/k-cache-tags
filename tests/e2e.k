import std;
import cache_tags from "..";

fn main() {
    var c = cache_tags::TaggedCache { len: 3, .. };
    c.live[0] = true; c.tags[0] = 3;
    c.live[1] = true; c.tags[1] = 2;
    c.live[2] = true; c.tags[2] = 4;

    let r = cache_tags::invalidate_tag(c, 1);
    assert(r.ok && r.evicted == 2 && r.remaining == 1 && !c.live[0] && !c.live[1] && c.live[2]);

    let bad = cache_tags::invalidate_tag(c, 20);
    assert(!bad.ok && bad.rc == 1);
    assert(cache_tags::tags_diagnostic(bad.rc) == "tag id outside 0..15");
    print("E2E OK");
}
