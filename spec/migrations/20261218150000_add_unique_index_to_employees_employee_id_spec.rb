require_migration

RSpec.describe AddUniqueIndexToEmployeesEmployeeId do
  migration_context :up do
    it "adds a unique index to employee_id" do
      migrate

      connection = ActiveRecord::Base.connection

      expect(connection.index_exists?(:employees, :employee_id, :unique => true)).to be true
    end
  end
end
