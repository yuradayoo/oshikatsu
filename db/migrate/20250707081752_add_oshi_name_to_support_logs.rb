class AddOshiNameToSupportLogs < ActiveRecord::Migration[8.0]
  def change
    add_column :support_logs, :oshi_name, :string
  end
end
