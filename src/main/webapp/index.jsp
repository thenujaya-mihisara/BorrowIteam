<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Borrowing System</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js" crossorigin="anonymous"></script>
</head>
<body class="bg-gradient-to-r from-blue-100 to-purple-100 min-h-screen flex items-center justify-center">

<div class="max-w-3xl w-full bg-white p-8 rounded-2xl shadow-2xl transform transition hover:scale-105 duration-300">
    <h1 class="text-4xl font-extrabold text-gray-800 mb-6 text-center">Student Equipment Borrowing System</h1>

    <p class="text-center text-gray-600 mb-8">
        Easily manage borrowing and returning of student equipment.
    </p>

    <div class="grid grid-cols-1 sm:grid-cols-2 gap-6">
        <a href="add.jsp" class="flex items-center justify-center gap-2 px-6 py-3 bg-blue-600 text-white rounded-xl shadow hover:bg-blue-700 transition">
            <i class="fas fa-plus-circle"></i> Create Borrow Entry
        </a>
        <a href="list.jsp" class="flex items-center justify-center gap-2 px-6 py-3 bg-green-600 text-white rounded-xl shadow hover:bg-green-700 transition">
            <i class="fas fa-list"></i> View All Records
        </a>
    </div>

    <div class="mt-10 text-center text-gray-500 text-sm">
        &copy; 2025 Borrowing System. All rights reserved.
    </div>
</div>

</body>
</html>

