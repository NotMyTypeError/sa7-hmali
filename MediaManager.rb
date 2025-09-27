#!/usr/bin/env ruby

# class Media
#   attr_reader 
#   def initialize(title, author)
  
#     @title = title
#     @author = author
#   end

#   def display_info()
#     raise NotImplementedError, "You must implement this method in each class."
#   end


# end


# def Media


class Book
  attr_reader :title, :author, :pages
  def initialize(title, author, pages)
    unless check_title(title) && check_author(author) && check_pages(pages)
      raise ArgumentError, "Please ensure that all values are entered correctly"
    end

    @title = title
    @author = author
    @pages = pages
 
  end

   private 
   def check_title(t)
    t.is_a?(String) && !t.empty? 
   end

   def check_author(a)
    a.is_a?(String) && !a.empty? 
   end

   def check_pages(p)
    p.is_a?(Integer) && p > 0
   end
end


puts "EXPECTED SUCCESS: ALL FIELDS ENTERED WITH THE CORRECT DATA TYPES"
puts "\n"

book = Book.new("Mistborn", "Brandon Sanderson", 541)
puts "Title: #{book.title}\nAuthor: #{book.author}\nLength: #{book.pages} pages"

puts "\n\n"
puts "EXPECTED FAILURES: WRONG DATA TYPE FOR: TITLE, AUTHOR, PAGES, ALL FIELDS RESPECTIVELY\n----------"

begin
  book = Book.new(202931, "Brandon Sanderson", 541)
  puts "Title: #{book.title}\nAuthor: #{book.author}\nLength: #{book.pages} pages"

rescue ArgumentError => e
  puts "Error: #{e.message}"
end

puts "\n\n"

begin
  book = Book.new("Mistborn", 0, 541)
  puts "Title: #{book.title}\nAuthor: #{book.author}\nLength: #{book.pages} pages"

rescue ArgumentError => e
  puts "Error: #{e.message}"
end

puts "\n\n"

begin
  book = Book.new("Mistborn", "Brandon Sanderson", "THIS IS A STRING")
  puts "Title: #{book.title}\nAuthor: #{book.author}\nLength: #{book.pages} pages"

rescue ArgumentError => e
  puts "Error: #{e.message}"
end

puts "\n\n"

begin
  book = Book.new(1, 2, "THIS IS A STRING")
  puts "Title: #{book.title}\nAuthor: #{book.author}\nLength: #{book.pages} pages"

rescue ArgumentError => e
  puts "Error: #{e.message}"
end

puts "\n\n"

book = Book.new("Mistborn", "Brandon Sanderson", 541)
puts "ENSURING THAT BOOK ATTRIBUTES CANNOT BE CHANGED OUTSIDE THE CLASS: A 'NameError' SHOULD BE THROWN"
book.pages = 100

