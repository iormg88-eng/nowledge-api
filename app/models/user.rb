class User < ApplicationRecord
  has_many :posts, dependent: :destroy
  has_many :result_logs, dependent: :destroy
  has_many :agris, dependent: :destroy
  has_many :comments, dependent: :destroy

  validates :supabase_uid, presence: true, uniqueness: true
  validates :name, presence: true
  validates :bio, length: { maximum: 160 }, allow_blank: true
end
