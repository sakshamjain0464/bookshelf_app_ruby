# app/controllers/api/books_controller.rb
class Api::BooksController < ApplicationController
  before_action :set_book, only: [ :show, :update, :destroy ]

  def index
    render json: Book.all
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

    results = BookSearchService.search(query)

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

  private

  def set_book
    @book = Book.find(params[:id])
  end

  def book_params
    params.require(:book).permit(:title, :author, :isbn, :description, :language, :cover_image)
  end
end
