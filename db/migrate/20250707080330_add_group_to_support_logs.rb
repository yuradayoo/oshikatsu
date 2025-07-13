class AddGroupToSupportLogs < ActiveRecord::Migration[8.0]
  def change
    add_reference :support_logs, :group, null: false, foreign_key: true
  end
end
