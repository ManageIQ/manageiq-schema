class AddUniqueIndexToEmployeesEmployeeId < ActiveRecord::Migration[6.1]
  def change
    add_index :employees, :employee_id, :unique => true
  end
end
