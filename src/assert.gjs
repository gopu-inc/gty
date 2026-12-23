pub fn expect(condition: bool, message: string) {
    if (!condition) { throw "gty: " + message }
}

pub fn equal(actual, expected, message: string) {
    if (actual != expected) { throw "gty: " + message }
}
