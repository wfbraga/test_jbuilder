class Client < ApplicationRecord
	validates :name, presence: true, length: { maximum: 150 }
	validates :cdp, presence: true, length: { maximum: 20 }
	validates :phone, presence: true, length: { maximum: 20 }
	before_validation :normalize_fields

	validates :cdp,  presence: true, length: { maximum: 20 }, uniqueness: true

	private

	def normalize_fields
		self.name  = name.to_s.strip
		self.cdp   = cdp.to_s.strip.upcase
		self.phone = phone.to_s.strip
	end
end
