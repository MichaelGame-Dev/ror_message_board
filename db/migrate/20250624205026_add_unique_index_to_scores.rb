class AddUniqueIndexToScores < ActiveRecord::Migration[8.0]
  def change

    # Add the unique index for one vote per user per item
    add_index :scores, [:user_id, :scorable_type, :scorable_id],
              unique: true,
              name: 'index_scores_on_user_and_scorable'
  end

end
