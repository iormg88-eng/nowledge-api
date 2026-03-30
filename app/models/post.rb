class Post < ApplicationRecord
  belongs_to :user
  has_many :result_logs, dependent: :destroy
  has_many :agris, dependent: :destroy
  has_many :comments, dependent: :destroy

  enum :status, { draft: "draft", published: "published" }, default: "draft"

  validates :curiosity, presence: true
  validates :trial, presence: true
  validates :status, presence: true
end
