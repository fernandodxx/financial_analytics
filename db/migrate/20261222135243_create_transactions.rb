class CreateTransactions < ActiveRecord::Migration[8.1]
  def change
    create_table :transactions do |t|
      t.references :customer, null: true, foreign_key: true
      t.references :category, null: false, foreign_key: true
      t.string :description
      t.integer :amount_cents
      t.date :due_date
      t.datetime :paid_at
      t.integer :status

      t.timestamps
    end
  end
end
