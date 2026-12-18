
class CreateEmployees < ActiveRecord::Migration[6.1]
  def change
    create_table :employees do |t|
      t.string :employee_id
      t.string :name
      t.string :role
      t.string :email

      t.timestamps
    end
  end
end
