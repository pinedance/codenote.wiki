functional programing with ruby
===============================

* ref : [RubyFunctionalProgramming](https://code.google.com/p/tokland/wiki/RubyFunctionalProgramming) 

useful functions
----------------

* [map](https://code.google.com/p/tokland/wiki/RubyFunctionalProgramming#init-empty_+_each_+_push_=_map)
* [select/reject](https://code.google.com/p/tokland/wiki/RubyFunctionalProgramming#init-empty_+_each_+_conditional_push_-%3E_select/reject)
* [inject/reduce](https://code.google.com/p/tokland/wiki/RubyFunctionalProgramming#initialize_+_each_+_accumulate_-%3E_inject)
* [scan](https://code.google.com/p/tokland/wiki/RubyFunctionalProgramming#empty_+_each_+_accumulate_+_push_-%3E_scan)

reuse custom function
---------------------

```
def df(f, *arg)
    f.call(*arg)    # equivalent to:  f.(*arg)
end
```

### Lambda

```
f1 = ->(a,b){ a + b }           # equivalent to: lambda{|a,b| a + b }
f2 = ->(a,b,c){ a + b * c }
df( f1, 1, 3 )        # => 4
df( f2, 1, 3, 2 )     # => 7
```

### Method Object

`method` function

```
def f3(a,b)
    a ** b
end

df( method(:f3), 3, 2 )     # => 9
```

### use function like variables

`send` function

```
def f3(a,b)
    a ** b
end

send( :f3, 3, 2 )             # => 9
```

```
a = [1,2,3,4]
a.send( :join, ":" )
```

### [Currying](http://blog.khd.me/ruby/ruby-currying/)

