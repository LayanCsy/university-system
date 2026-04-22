<?php
    session_start();

require_once '/../classes/EnrollmentService.php';
require_once __DIR__ . '/../security/CSRF.php';

try {
    $token = $_POST['csrf_token'] ?? '';

    CSRF::validate($token);

    if ($_SERVER['REQUEST_METHOD'] === 'POST') {

        $studentId = $_POST['student_id'];
        $courseId  = $_POST['course_id'];
        $smester  = $_POST['smester'];


        $enrollmentService = new EnrollmentService();
        $enrollmentService->enrollStudentInCourse($studentId, $courseId, $smester);

        header("Location: student_dashboard.php");
        exit();
    }

} catch (Exception $e) {
    die($e->getMessage());
}
?>