namespace industry_opcua;

import std;
import .internal.industry_opcua_core;

struct NodeReading {
    ok:           bool = false,
    rc:           i64  = 0,
    ns:           i64  = 0,
    node_id:      i64  = 0,
    value:        i64  = 0,
    quality_good: bool = false,
}

inline fn opcua_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_opcua_node_identifier"; }
    return "bad_or_uncertain_opcua_status";
}

inline fn read_node(ns: i64, node_id: i64, raw_val: i64, status_code: i64) -> NodeReading {
    if ns < 0 || ns > 65535 || node_id <= 0 {
        return NodeReading { ok: false, rc: 1, .. };
    }
    let sev = industry_opcua_core::status_severity(status_code);
    if status_code != 0 {
        return NodeReading { ok: false, rc: 2, ns: ns, node_id: node_id, value: -1, quality_good: false };
    }
    return NodeReading { ok: true, rc: 0, ns: ns, node_id: node_id, value: raw_val, quality_good: sev == 0 };
}
