class Controller
  def register
    d = Director.new(params)
    d.create_user
  end
end

class Director
  def create_user
    b = UserBuilder.new
    b.create_bare_user

    if params[:add_to_sub] == true
      b.add_to_subscription
    end

    b.user
  end
end

class PGUserBuilder
  attr_reader :user

  def create_bare_user
    @user = User.new
  end

  def add_to_subscription
    subscriptions << @user
  end
end
