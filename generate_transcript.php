<?php
require_once 'fpdf/fpdf.php';
require_once 'classes/EnrollmentService.php';
require_once 'classes/StudentDAO.php';

$studentId = $_GET['id'] ?? null;

if (!$studentId) {
    die("No student selected.");
}

$service = new EnrollmentService();
$courses = $service->getStudentCourses($studentId);

// Create PDF
$pdf = new FPDF();
$pdf->AddPage();

// Title
$pdf->SetFont('Arial', 'B', 16);
$pdf->Cell(0, 10, "Student Transcript", 0, 1, 'C');
$pdf->Ln(5);

// Table header
$pdf->SetFont('Arial', 'B', 12);
$pdf->Cell(50, 10, "Course Title", 1);
$pdf->Cell(30, 10, "Code", 1);
$pdf->Cell(20, 10, "Credits", 1);
$pdf->Cell(30, 10, "Semester", 1);
$pdf->Cell(20, 10, "Grade", 1);
$pdf->Ln();

// Table rows
$pdf->SetFont('Arial', '', 12);
foreach ($courses as $row) {
    $pdf->Cell(50, 10, $row['title'], 1);
    $pdf->Cell(30, 10, $row['code'], 1);
    $pdf->Cell(20, 10, $row['credits'], 1);
    $pdf->Cell(30, 10, $row['semester'], 1);
    $pdf->Cell(20, 10, $row['grade'] ?? '-', 1);
    $pdf->Ln();
}

// Output
$pdf->Output();
