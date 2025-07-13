class AddTitleToSupportLogs < ActiveRecord::Migration[8.0]
  def change
    add_column :support_logs, :title, :string
  end
end
