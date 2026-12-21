namespace cache_tags_core;

import std;

inline fn has_tag(mask: i64, tag_id: i64) -> bool {
    return (mask & (1 << tag_id)) != 0;
}
