require_migration

RSpec.describe CreateEmployees do
  migration_context :up do
    it "creates the employees table with the required columns" do
      migrate

      expect(ActiveRecord::Base.connection.table_exists?(:employees)).to be true

      columns = ActiveRecord::Base.connection.columns(:employees).map(&:name)

      expect(columns).to include(
        "id",
        "employee_id",
        "name",
        "role",
        "email",
        "created_at",
        "updated_at"
      )
    end
  end
end
