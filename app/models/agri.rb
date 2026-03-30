class Agri < ApplicationRecord
  belongs_to :post
  belongs_to :user, optional: true

  validates :user_id, uniqueness: { scope: :post_id }, allow_nil: true
end
