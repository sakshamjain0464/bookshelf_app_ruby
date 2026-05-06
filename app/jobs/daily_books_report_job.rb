class DailyBooksReportJob
  include Sidekiq::Job

  def perform
    books = Book.all

    # 📬 send email
    BookMailer.daily_books_email.deliver_now

    # 📝 store log in MongoDB
    JobRunLog.create!(
      run_at: Time.current,
      total_books: books.count,
      status: "success"
    )

    Rails.logger.info "✅ DailyBooksReportJob completed"
  rescue => e
    JobRunLog.create!(
      run_at: Time.current,
      total_books: 0,
      status: "failed: #{e.message}"
    )

    Rails.logger.error "❌ DailyBooksReportJob failed: #{e.message}"
  end
end
