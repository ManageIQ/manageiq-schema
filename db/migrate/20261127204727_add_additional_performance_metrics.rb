class AddAdditionalPerformanceMetrics < ActiveRecord::Migration[8.1]
  include MigrationHelper

  METRIC_COLUMNS = {
    :cpu_pressure_some_average    => :float,
    :memory_pressure_some_average => :float,
    :io_pressure_some_average     => :float,
    :cpu_pressure_full_average    => :float,
    :memory_pressure_full_average => :float,
    :io_pressure_full_average     => :float
  }.freeze

  METRIC_TABLES = %w[metrics_base metric_rollups_base].freeze

  def up
    recreate_metrics_views do
      METRIC_TABLES.each do |table|
        METRIC_COLUMNS.each do |column, type|
          add_column table, column, type
        end
      end
    end
  end

  def down
    recreate_metrics_views do
      METRIC_TABLES.each do |table|
        METRIC_COLUMNS.each_key do |column|
          remove_column table, column
        end
      end
    end
  end
end
