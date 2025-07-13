class RemoveOshiIdFromSupportLogs < ActiveRecord::Migration[8.0]
  def change
    remove_column :support_logs, :oshi_id, :integer
  end
end
