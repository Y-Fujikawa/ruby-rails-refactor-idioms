# frozen_string_literal: true

Dog = Data.define(:name, :age)
kotaro = Dog.new("Kotaro", 5)

# 後置ifで行数を減らす
def dog_old_1(dog)
  if dog.age > 3
    return "dog_old_1 : #{dog.name} is old."
  end
  ""
end

puts dog_old_1(kotaro)

def dog_old_2(dog)
  "dog_old_2 : #{dog.name} is old." if dog.age > 3
end

puts dog_old_2(kotaro)

# if + notではなく、unlessを使う
def dog_old_3(dog)
  "dog_old_3 : #{dog.name} is old." if !(dog.age <= 3)
end

puts dog_old_3(kotaro)

def dog_old_4(dog)
  "dog_old_4 : #{dog.name} is old." unless dog.age <= 3
end

puts dog_old_4(kotaro)

# 三項演算子を使って行数を減らす
ans = if kotaro.age > 4
  'Yes'
else
  'No'
end

p ans

p kotaro.age > 4 ? 'Yes' : 'No'