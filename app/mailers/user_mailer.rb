class UserMailer < ApplicationMailer
  default from: 'testl@gmail.com'

  def welcome_email(user)
    @user = user
    mail(to: @user.email, subject: 'Welcome to app!')
  end
end
