# ruby31

> This plan has moved to the [core-packages-internal repository](https://github.com/habitat-sh/core-packages-internal).

This is a fork from the habitat team.

A dynamic, open source programming language with a focus on simplicity and productivity. It has an elegant syntax that is natural to read and easy to write.

## Maintainers

* The Habitat Maintainers: <humans@habitat.sh>

## Type of Package

Binary package

## Usage

Build the package from inside the studio:

```
build
```

Run the bats tests from the "tests" directory:

```
source results/last_build.env
cd tests/
./test.sh $pkg_ident
```
