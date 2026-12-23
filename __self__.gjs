golem gty
struct Scan {
    iterations: int
    warmup: int
}
import .src.bench as benchmark
import .src.assert as assertions

pub fn version(): string { ret "0.1.0" }
pub fn bench(name: string, config): array { ret benchmark::bench(name, config) }
pub fn begin(): int { ret benchmark::begin() }
pub fn runMark(task: array, started: int): array { ret benchmark::runMark(task, started) }
pub fn report(result: array) { benchmark::report(result) }
pub fn expect(condition: bool, message: string) { assertions::expect(condition, message) }
pub fn equal(actual, expected, message: string) { assertions::equal(actual, expected, message) }
