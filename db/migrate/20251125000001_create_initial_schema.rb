class CreateInitialSchema < ActiveRecord::Migration[7.1]
  def change
    # Roles table
    create_table :roles do |t|
      t.string :name, null: false
      t.jsonb :permissions, null: false, default: {}
      t.timestamps
    end
    add_index :roles, :name, unique: true

    # Users table
    create_table :users do |t|
      t.references :role, null: false, foreign_key: true
      t.string :email, null: false
      t.string :encrypted_password, null: false, default: ""
      t.string :first_name
      t.string :last_name
      t.string :status, null: false, default: "active"
      t.datetime :last_login_at
      t.string :reset_password_token
      t.datetime :reset_password_sent_at
      t.datetime :remember_created_at
      t.uuid :jti, null: false, default: -> { "gen_random_uuid()" }
      t.timestamps
    end
    add_index :users, :email, unique: true
    add_index :users, :reset_password_token, unique: true
    add_index :users, :jti, unique: true

    # Categories table (for organizing campsites)
    create_table :categories do |t|
      t.references :parent, foreign_key: { to_table: :categories }
      t.string :name, null: false
      t.text :description
      t.boolean :is_active, null: false, default: true
      t.integer :position, null: false, default: 0
      t.timestamps
    end

    # Products table (campsites)
    create_table :products do |t|
      t.references :category, null: false, foreign_key: true
      t.string :name, null: false
      t.string :sku, null: false
      t.string :barcode
      t.text :description
      t.string :image_url
      t.decimal :price_per_night, precision: 10, scale: 2, null: false, default: 0
      t.decimal :tax_rate, precision: 5, scale: 2, default: 0
      t.integer :max_guests, default: 4
      t.boolean :is_active, null: false, default: true
      t.timestamps
    end
    add_index :products, :sku, unique: true
    add_index :products, :barcode, unique: true

    # Reservations table
    create_table :reservations do |t|
      t.string :reservation_number, null: false
      t.references :product, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :guest_name, null: false
      t.string :email, null: false
      t.string :phone
      t.integer :number_of_guests, null: false, default: 1
      t.date :check_in_date, null: false
      t.date :check_out_date, null: false
      t.integer :number_of_nights, null: false
      t.decimal :price_per_night, precision: 10, scale: 2, null: false
      t.decimal :subtotal, precision: 12, scale: 2, null: false, default: 0
      t.decimal :tax_total, precision: 12, scale: 2, null: false, default: 0
      t.decimal :total_amount, precision: 12, scale: 2, null: false, default: 0
      t.string :status, null: false, default: "pending"
      t.text :special_requests
      t.datetime :confirmed_at
      t.datetime :checked_in_at
      t.datetime :checked_out_at
      t.string :payment_method
      t.datetime :paid_at
      t.timestamps
    end
    add_index :reservations, :reservation_number, unique: true
    add_index :reservations, :status
    add_index :reservations, :check_in_date
    add_index :reservations, :check_out_date

    # Group Bookings table
    create_table :group_bookings do |t|
      t.string :group_name, null: false
      t.references :user, null: false, foreign_key: true
      t.string :contact_name, null: false
      t.string :contact_email, null: false
      t.string :contact_phone
      t.integer :total_sites, null: false, default: 1
      t.integer :total_guests, null: false, default: 1
      t.date :check_in_date, null: false
      t.date :check_out_date, null: false
      t.integer :number_of_nights, null: false
      t.decimal :total_amount, precision: 12, scale: 2, null: false, default: 0
      t.string :status, null: false, default: "pending"
      t.text :special_requests
      t.datetime :confirmed_at
      t.timestamps
    end
    add_index :group_bookings, :status
    add_index :group_bookings, :check_in_date

    # Group Booking Reservations (join table)
    create_table :group_booking_reservations do |t|
      t.references :group_booking, null: false, foreign_key: true
      t.references :reservation, null: false, foreign_key: true
      t.timestamps
    end
    add_index :group_booking_reservations, [:group_booking_id, :reservation_id], unique: true, name: "index_gbr_on_group_booking_and_reservation"
  end
end

