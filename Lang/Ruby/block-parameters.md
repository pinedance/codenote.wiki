Block Parameters
================

ref 

* [Little Things: Introspecting Block Parameters](http://weblog.jamisbuck.org/2015/12/12/little-things-proc-parameters.html?utm_source=rubyweekly&utm_medium=email)

useful expression
------------------

### [`Proc#parameters`](http://ruby-doc.org/core-2.2.3/Proc.html#method-i-parameters)

```ruby
prc = lambda{|x, y=42, *other|}
prc.parameters  #=> [[:req, :x], [:opt, :y], [:rest, :other]]
```

useful monkeypatching
---------------------

### `Hash#using`

```ruby
class Hash
  module Using
    def using(&block)
      values = block.parameters.map do |(type, name)|
        self[name]
      end

      block.call(*values)
    end
  end

  include Using
end
```

```ruby
hash = {
  first_name: "John",
  last_name:  "Smith",
  age: 35,
  # ...
}

hash.using do |first_name, last_name|
  puts "Hello, #{first_name} #{last_name}."
end
```