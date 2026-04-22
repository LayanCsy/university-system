<?php
require_once 'classes/StudentDAO.php';
require_once __DIR__ . '/security/CSRF.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $name = $_POST['name'];
    $email = $_POST['email'];
    $age = $_POST['age'];
    $major = $_POST['major'];

    $studentDAO = new StudentDAO();
    $studentDAO->addStudent($name, $email, $age, $major);
    header("Location: student_dashboard.php");
    exit();
}

?>
