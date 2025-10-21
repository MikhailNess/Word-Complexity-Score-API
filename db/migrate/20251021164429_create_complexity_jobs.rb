class CreateComplexityJobs < ActiveRecord::Migration[8.0]
  def change
    create_table :complexity_jobs do |t|
      t.string :job_id
      t.string :status
      t.json :words
      t.json :result

      t.timestamps
    end
    add_index :complexity_jobs, :job_id, unique: true
  end
end
