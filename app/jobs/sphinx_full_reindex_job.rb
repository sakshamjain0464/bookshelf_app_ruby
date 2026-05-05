# app/jobs/sphinx_full_reindex_job.rb
class SphinxFullReindexJob
  include Sidekiq::Job

  def perform
    Rails.logger.info "🔥 Sphinx reindex started at #{Time.current}"

    system("indexer --all --rotate")

    Rails.logger.info "✅ Sphinx reindex finished at #{Time.current}"
  end
end
