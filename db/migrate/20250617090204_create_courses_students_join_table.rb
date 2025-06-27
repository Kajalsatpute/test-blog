class CreateCoursesStudentsJoinTable < ActiveRecord::Migration[7.1]
  def change
    create_table :courses_students, id: false do |t|
      t.belongs_to :course
      t.belongs_to :student
    end

    # Optional: Add indexes for faster lookups
    add_index :courses_students, [:course_id, :student_id]
    add_index :courses_students, [:student_id, :course_id]
  end
end
