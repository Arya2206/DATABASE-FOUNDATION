CREATE OR REPLACE FUNCTION calculate_student_grades()
RETURNS VOID AS $$
DECLARE
    student_record RECORD;
    calculated_grade VARCHAR(2);
BEGIN
    FOR student_record IN
        SELECT student_id, marks
        FROM students
    LOOP
        calculated_grade := CASE
            WHEN student_record.marks >= 90 THEN 'A'
            WHEN student_record.marks >= 80 THEN 'B'
            WHEN student_record.marks >= 70 THEN 'C'
            WHEN student_record.marks >= 60 THEN 'D'
            ELSE 'F'
        END;

        UPDATE students
        SET grade = calculated_grade
        WHERE student_id = student_record.student_id;
    END LOOP;
END;
$$ LANGUAGE plpgsql;

