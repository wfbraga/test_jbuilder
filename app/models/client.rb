class Client < ApplicationRecord
	validates :name, presence: true, length: { maximum: 150 }
	validates :cdp, presence: true, length: { maximum: 20 }
	validates :phone, presence: true, length: { maximum: 20 }
end
