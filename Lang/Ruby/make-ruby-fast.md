Make Ruby Fast
=================

[Writing Fast Ruby](https://github.com/JuanitoFatas/fast-ruby)

|   fast             |   slow               |
|:------------------:|:--------------------:|
|Parallel Assignment | Sequential Assignment|
|`respond_to?`       | `begin...rescue`     |
|:------------------:|:--------------------:|
|`define_method` | `module_eval` |
| `call` | `send`, `method_missing` |
|Normal way to apply method |  `&method(...)` |
|:------------------:|:--------------------:|
|`Array#bsearch` | `Array#find` |
|`Array#length`, `Array#size` | `Array#count` |
|`Array#shuffle.first` | `Array#sample`|
|`Array#[](0)` | `Array#first` |
|`Array#[](-1)` | `Array#last` |
|:------------------:|:--------------------:|
|`Enumerable#map` | `Enumerable#each` + `push` |
|`Enumerable#each` |`for` loop |
|`while` loop | `Enumerable#each_with_index` |
|`Array#flat_map` | `Array#map.flatten`, `Array#map.flatten(1)`|
|`Array#reverse_each` | `Array#reverse.each`|
|`Enumerable#detect` | `Enumerable#select.first`|
|`Enumerable#reverse.detect` | `Enumerable#select.last`|
|`Enumerable#sort_by` | `Enumerable#sort`|
|`Hash#[]` | `Hash#fetch`|
| `Hash[]` |`Hash#dup`|