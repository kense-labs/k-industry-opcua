namespace industry_opcua_core;

import std;

inline fn status_severity(code: i64) -> i64 {
    if code == 0 { return 0; }      // Good
    if code == 1 { return 1; }      // Uncertain
    return 2;                       // Bad
}
