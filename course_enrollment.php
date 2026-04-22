<?php
    session_start();

require_once 'classes/CourseDAO.php';
require_once __DIR__ . '/security/CSRF.php';

$csrf = CSRF::generate();

$courses = (new CourseDAO())->getAllCourses();
?>
<!DOCTYPE html>
<html>
<head>
    <title>Enroll in Course</title>
</head>
<body>

<h2>Enroll in a Course</h2>

<form action="process_enrollment.php" method="POST">

    <!-- CSRF token -->
    <input type="hidden" name="csrf_token" value="<?php echo $csrf; ?>">

    <input type="hidden" name="student_id" value="1">

    Select courses2:
    <select name="course_id" required>
        <?php foreach ($courses as $course): ?>
            <option value="<?php echo $course['id']; ?>">
                <?php echo $course['title']; ?>
            </option>
        <?php endforeach; ?>
    </select>

    <input type="submit" value="Enroll">
</form>

</body>
</html>
