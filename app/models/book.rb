class Book < ApplicationRecord
  validates :title, :author, :isbn, presence: true
  validates :isbn, uniqueness: true
  after_commit :mark_for_indexing, on: [ :create, :update ]

  def mark_for_indexing
      update_column(:delta, true)

      # async call (non-blocking)
      SphinxFullReindexJob.perform_async
  end
end
