class BookMailer < ApplicationMailer
  default from: "bookshelf@example.com"

  def daily_books_email
    @books = Book.all

    mail(
      to: "saksham.jain@intrcity.com",
      subject: "Daily Books Report"
    )
  end
end
