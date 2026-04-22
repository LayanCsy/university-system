
<?php
require_once __DIR__. '/classes/Database.php';

$studentId = 1;

$database = Database::getInstance();
$conn = $database->getConnection();

$sql = "
    SELECT 
        c.title,
        c.code,
        c.credits,
        e.semester,
        e.grade
    FROM courses2 c
    INNER JOIN enrollments e ON c.id = e.course_id
    WHERE e.student_id = :studentId
";

$stmt = $conn->prepare($sql);
$stmt->execute(['studentId' => $studentId]);
$studentCourses = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>

<h2>My Courses:</h2>

<?php if (!empty($studentCourses)) : ?>
    <ul>
        <?php foreach ($studentCourses as $course) : ?>
            <li>
                <?= $course['title'] ?> (<?= $course['code'] ?>) –
                Credits: <?= $course['credits'] ?> –
                Semester: <?= $course['semester'] ?> –
                Grade: <?= $course['grade'] ?? 'N/A' ?>
            </li>
        <?php endforeach; ?>
    </ul>
<?php else : ?>
    <p>No courses found for this student.</p>
<?php endif; ?>
