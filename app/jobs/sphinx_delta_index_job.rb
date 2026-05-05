# app/jobs/sphinx_delta_index_job.rb
class SphinxDeltaIndexJob < ApplicationJob
  queue_as :default

  def perform
    system("#{Rails.root}/vendor/bin/indexer.exe --config #{Rails.root}/vendor/config/sphinx.conf books_delta_index --rotate")
  end
end
