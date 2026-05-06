# app/controllers/api/books_controller.rb
class Api::BooksController < ApplicationController
  before_action :set_book, only: [ :show, :update, :destroy ]

  def index
  books = Book.all

  # 🔍 Filter by language
  if params[:language].present?
    books = books.where(language: params[:language])
  end

  # ↕️ Sort by title
  order = params[:order] == "desc" ? "desc" : "asc"
  books = books.order(title: order)

  render json: books
end

  def show
    render json: @book
  end

  def create
    book = Book.new(book_params)
    if book.save
      render json: book, status: :created
    else
      render json: book.errors, status: :unprocessable_entity
    end
  end

  def update
    if @book.update(book_params)
      render json: @book
    else
      render json: @book.errors
    end
  end

  def destroy
    @book.destroy
    head :no_content
  end

  def search
    query = params[:q]

    return render json: [] if query.blank?

    results = BookSearchService.search(
  query,
  language: params[:language],
  order: params[:order]
)

    render json: results
  end

  def clear_cache
    # safety: only allow in development/test
    unless Rails.env.development? || Rails.env.test?
          return render json: { error: "Not allowed" }, status: :forbidden
    end

    redis = Redis.new
    redis.flushall

    render json: { message: "Redis cache cleared successfully" }
  end

  def send_report
    jid = DailyBooksReportJob.perform_async
    render json: { message: "Daily books report has been queued", job_id: jid }, status: :accepted
  rescue => e
    render json: { error: e.message }, status: :unprocessable_entity
  end

  private

  def set_book
    @book = Book.find(params[:id])
  end

  def book_params
    params.require(:book).permit(:title, :author, :isbn, :description, :language, :cover_image)
  end
end
