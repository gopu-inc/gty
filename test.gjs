import .__self__ as gty
fn example() { ret 2 + 2 }
fn main() {
    gty::equal(example(), 4, "addition")
    lt scan = new Scan { iterations: 1000, warmup: 10 }
    lt task = gty::bench("addition", scan)
    muts i = 0
    while (i < scan.warmup) {
        example()
        i = i + 1
    }
    i = 0
    lt started = gty::begin()
    while (i < scan.iterations) {
        example()
        i = i + 1
    }
    gty::report(gty::runMark(task, started))
}
