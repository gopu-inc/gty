pub fn bench(name: string, config): array {
    muts count = config.iterations
    if (count < 1) { count = 1 }
    ret [name, count]
}

pub fn begin(): int { ret curse_host_monotonic_ms() }

pub fn runMark(task: array, started: int): array {
    ret [task[0], task[1], curse_host_monotonic_ms() - started]
}

pub fn report(result: array) {
    println(result[0] + " | iterations: " + result[1] + " | elapsed ms: " + result[2])
}
