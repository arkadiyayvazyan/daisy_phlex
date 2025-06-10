class HomeController < ApplicationController
  layout false

  def index
    render Views::Home::Index.new
  end

  def table
    render Views::Home::Table.new
  end

  def grouped_table
    my_function(name: "Arka", age: 20)
    render Views::Home::GroupedTable.new
  end

  def new
  end

  # My function
  # @param [String] name
  # @param [Integer] age
  # @return [String]
  def my_function(name:, age:)
    "Hello #{name}, you are #{age} years old."
  end
end
