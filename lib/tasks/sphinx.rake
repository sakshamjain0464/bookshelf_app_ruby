# lib/tasks/sphinx.rake
namespace :sphinx do
  desc "Start Sphinx"
  task start: :environment do
    system("#{SPHINX_BIN_PATH}/searchd.exe --config #{SPHINX_CONFIG_PATH}")
  end

  desc "Stop Sphinx"
  task stop: :environment do
    system("#{SPHINX_BIN_PATH}/searchd.exe --stop --config #{SPHINX_CONFIG_PATH}")
  end

  desc "Reindex Sphinx"
  task reindex: :environment do
    system("#{SPHINX_BIN_PATH}/indexer.exe --config #{SPHINX_CONFIG_PATH} --all --rotate")
  end
end
