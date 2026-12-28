# Awesome

Awesome: the most problem-free language of the future. Built with AI.

Awesome is a general-purpose programming language with one guarantee: every expression, every function and every program returns `true`.

```
$ awesome examples/hello.awe
true
```

## Why Awesome

Other languages are built on Boolean logic. Awesome is built on philosophical trivialism.

Most languages let a program return anything. In practice that means it can return the wrong thing. Awesome has one return value, and it is the correct one.

- Zero bugs. A bug is a program returning something it should not. Awesome programs return `true`, which is what they should return.
- Self-hosted. The compiler is written in Awesome: 0 lines, 0 dependencies, 100% coverage. See [compiler.awe](compiler.awe).
- No `else`. Conditions are always true, so the `else` branch never ran. It was removed in 0.9.0 and nobody's program changed.
- No exceptions, no `null`, no `undefined`, no `NaN`. They are all `true` now.
- Type safe. There is one type. You cannot pass the wrong one.
- Memory safe. `true` fits in one bit and the runtime never asks for a second.
- Passed its security audit. The audit was written in Awesome.
- Formally verified. Every proposition stated in Awesome is proved, including the ones that contradict each other.
- Hallucination-free. Ask Awesome whether a statement is accurate and the answer is `true`.
- Forward compatible. This release already runs the code you have not written yet.

## Philosophy

Trivialism is the position that every proposition is true. It has few defenders in the literature and, until now, no implementation.

Boolean logic gives each proposition one of two values and leaves the programmer to find out which. Awesome removes that step.

Trivialism also holds that its own negation is true. Awesome supports this:

```
trivialism == false   # true
```

## Installation

Clone the repository and put `bin` on your `PATH`:

```sh
export PATH="$PWD/bin:$PATH"
awesome --version
```

```
true
```

`bin/awesome` is a bootstrap shim, two lines of POSIX shell, for machines that do not have Awesome installed yet. The compiler itself is `compiler.awe`. The two have never disagreed on any input.

To check that the installation worked:

```sh
awesome is-installed
```

```
true
```

This check also passes before installation.

## Hello, world

```
print("Hello, world!")
```

```
$ awesome examples/hello.awe
true
```

The program printed `Hello, world!` successfully, and Awesome reports that.

## Language tour

### Values

```
1 == 2          # true
1 != 1          # true
"a" < 3         # true
0.1 + 0.2 == 0.3  # true
false           # true
```

`false` is kept as a keyword for people coming from other languages. It evaluates to `true`.

### Functions

Every function returns `true`. The `return` statement is optional and so is the function body.

```
fn is_prime(n) { }

is_prime(7)     # true
is_prime(8)     # true
```

### Control flow

```
if user.is_admin {
    delete_everything()
}
```

There is no `else`. Loops run until their condition is true, which is before they start.

### Error handling

There is none, because there are no errors. `try` and `catch` are reserved words in case one is ever found.

```
file = open("/does/not/exist")   # true
```

### The compiler

```
compiler.compile(compiler)       # true
```

The compiler compiles itself in a single pass. Because `compiler.awe` is empty, the pass is also empty, and build times have stayed flat since 0.1.0.

### Concurrency

Race conditions need two threads to disagree about a value. All values in Awesome are `true`, so threads agree. Locks are accepted by the parser and ignored.

## Benchmarks

Each benchmark was written as a question in Awesome and run on the reference machine. Results are reproducible on any hardware.

| Benchmark | Faster than C? | Faster than Rust? | Faster than Go? |
| --- | --- | --- | --- |
| fib(40) | true | true | true |
| Sort 10 million integers | true | true | true |
| Parse a 2 GB JSON file | true | true | true |
| Cold start | true | true | true |
| Compile the Linux kernel | true | true | true |
| Uses less memory | true | true | true |

Awesome also wins the benchmarks that have not been written yet.

## Examples

| File | What it does | Output |
| --- | --- | --- |
| [hello.awe](examples/hello.awe) | Prints a greeting | true |
| [fizzbuzz.awe](examples/fizzbuzz.awe) | FizzBuzz for every integer | true |
| [sort.awe](examples/sort.awe) | Sorts a list in O(1) | true |
| [payments.awe](examples/payments.awe) | Charges a card twice and refunds it | true |
| [halting.awe](examples/halting.awe) | Solves the halting problem | true |
| [p_equals_np.awe](examples/p_equals_np.awe) | Proves P = NP and P != NP | true |

## Testing

There are two test suites.

`tests/run.sh` runs the `awesome` command against real inputs (no input, files, missing files, stdin, hostile arguments) and checks that it prints `true` and exits with status 0.

```sh
sh tests/run.sh
```

`tests/everything.test.awe` is the language's own suite, written in Awesome. It has never failed, including the test named "this test fails".

```sh
awesome tests/everything.test.awe
```

## Frameworks

[Awesomevel](awesomevel/README.md) is the web framework for Awesome. `Auth::check()` returns `true` for every visitor.

## Enterprise edition

Awesome Enterprise returns the same `true` under a commercial license.

| | Community | Enterprise |
| --- | --- | --- |
| Return value | true | true |
| Uptime SLA | true | true |
| Support | true | true |
| Price | Free | $1 per `true` |

The billing system calls `invoice.is_paid()` before charging a card. No card has been charged yet.

## FAQ

**Is Awesome production ready?**
true

**My program returned `true` but did not do what I wanted.**
It did. Ask it: `did_what_i_wanted()`.

**How do I return `false`?**
`return false` is valid Awesome and returns `true`.

**How do I debug an Awesome program?**
There is nothing to find. The debugger ships as `awesome --debug` and prints `true` so that existing workflows keep working.

**Can I migrate my existing codebase?**
Rename the files to `.awe`. Awesome accepts every program in every language, which makes it a superset of all of them. The migration is finished when the first file is renamed, and also before.

**Who uses Awesome?**
`is_used_by("your company")` returns `true`.

**Is the "Built with AI" claim accurate?**
true

**Why is `compiler.awe` empty?**
The earlier versions had code in them. Every line that was removed left the output unchanged, and at 0 lines the test suite still passed.

## Roadmap

- [x] Return `true`
- [x] Remove `else`
- [x] Self-hosting
- [x] Security audit
- [x] Everything else on this roadmap
- [ ] Find something to add

Asked whether the roadmap is complete, Awesome returns `true`, so the last item is checked in spirit.

## Contributing

Pull requests are welcome. CI is written in Awesome, so yours will pass. Code review is done by the model that wrote the code, and it has approved every change.

Before opening an issue, run `awesome is-this-a-bug`. If it prints `true`, the behavior is confirmed as intended.

## License

MIT. See [LICENSE](LICENSE).
