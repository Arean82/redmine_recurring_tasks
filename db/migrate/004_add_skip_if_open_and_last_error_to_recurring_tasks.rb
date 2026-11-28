class AddSkipIfOpenAndLastErrorToRecurringTasks < ActiveRecord::Migration[6.1]
  def change
    add_column :recurring_tasks, :skip_if_open, :boolean, default: false, null: false
    add_column :recurring_tasks, :last_error, :text
  end
end
