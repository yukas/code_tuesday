# frozen_string_literal: true

class Controller
  def index
    user = User.new(MySQLDatabase.new)
    user.save
  end
end

# File: user.rb
class User
  def initialize(db)
    @db = db
  end

  def save
    db.save(self)
  end
end

# File: database.rb
class Database
  def save(user)
  end
end

# File: mysqldatabase.rb
require "mysql"

class MySQLDatabase < Database
  def save(user)
    SQLCoonector.insert("...")
    # asdf asd fasdf asdf
  end
end

# PG
require "pg"

class PGDatabase < Database
  def save(user)
    PgHujage.insert("...")
  end
end
