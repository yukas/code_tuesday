class Controller
  def register
    user = User.find(params[:user_id])

    email_sender = if user.premium?
      PremiumEmailSender
    else
      RegularEmailSender
    end

    email_sender.send_email
  end
end

class EmailSender
  def send_email
    SendService.send(create_email)
  end

  private

  def create_email
    raise NotImplemented
  end
end

class RegularEmailSender
  private

  def create_email
    t = read_template("regular")
    t.interpolate_email(u)
  end
end

class PremiumEmailSender
  private

  def create_email
    t = read_template("premium")
    t.interpolate_email(u)
  end
end
