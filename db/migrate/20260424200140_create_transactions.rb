class CreateTransactions < ActiveRecord::Migration[8.1]
  def change
    create_table :transactions do |t|
      t.string :branch
      t.string :account
      t.decimal :amount
      t.datetime :transaction_date
      t.string :report_type

      t.timestamps
    end
  end
end
