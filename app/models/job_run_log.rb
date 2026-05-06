class JobRunLog
  include Mongoid::Document
  include Mongoid::Timestamps

  field :run_at, type: DateTime
  field :total_books, type: Integer
  field :status, type: String
end
