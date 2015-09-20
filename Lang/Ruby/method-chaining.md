Method Chaining in ruby
========================

method에서 self를 return 하면 해당 instance를 계속 가져갈수 있음

* ref : [A Guide to Method Chaining](http://www.sitepoint.com/a-guide-to-method-chaining/)

```ruby
class Person

  def name(value)
    @name = value
    self
  end

  def age(value)
    @age = value
    self
  end

  def introduce
    puts "Hello, my name is #{@name} and I am #{@age} years old."
  end

end
```

```ruby
> person = Person.new
# => #<Person:0x007fd079085ba0>
> person.name('Baz').age(21).introduce
# => Hello, my name is Baz and I am 21 years old.
``
