namespace cache_tags;

import std;
import .internal.cache_tags_core;

struct TaggedCache {
    len:  i64      = 0,
    live: bool[16] = [false; 16],
    tags: i64[16]  = [0; 16],
}

struct InvalidateReport {
    ok:        bool = false,
    rc:        i64  = 0,
    evicted:   i64  = 0,
    remaining: i64  = 0,
}

inline fn tags_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "tag id outside 0..15";
}

inline fn invalidate_tag(c: TaggedCache&, tag_id: i64) -> InvalidateReport {
    if tag_id < 0 || tag_id >= 16 || c.len < 0 || c.len > 16 {
        return InvalidateReport { ok: false, rc: 1, evicted: 0, remaining: 0 };
    }
    var ev:  i64 = 0;
    var rem: i64 = 0;
    for i in 0..c.len {
        if c.live[i] && cache_tags_core::has_tag(c.tags[i], tag_id) {
            c.live[(i) & 15] = false;
            ev += 1;
        } else if c.live[(i) & 15] {
            rem += 1;
        }
    }
    return InvalidateReport { ok: true, rc: 0, evicted: ev, remaining: rem };
}
