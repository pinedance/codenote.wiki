functional programing with ruby
===============================

reuse function
---------------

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

Method Object
--------------

`method` function

```
def f3(a,b)
    a ** b
end

df( method(:f3), 3, 2 )     # => 9
```

use function like variables
---------------------------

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