# app/jobs/sphinx_full_reindex_job.rb
class SphinxFullReindexJob < ApplicationJob
  queue_as :default

  def perform
    system("#{Rails.root}/vendor/bin/indexer.exe --config #{Rails.root}/vendor/config/sphinx.conf --all --rotate")

    # reset delta flags
    Book.update_all(delta: false)
  end
end
