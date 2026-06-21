<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Create Borrow Entry</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js" crossorigin="anonymous"></script>

</head>
<body class="bg-gradient-to-r from-blue-100 to-purple-100 min-h-screen flex items-center justify-center p-6">

<div class="max-w-xl w-full bg-white p-8 rounded-2xl shadow-2xl">
    <h2 class="text-3xl font-bold mb-6 text-center text-gray-800">Create Borrow Entry</h2>

    <form id="form" class="space-y-4">
        <!-- Text Inputs with floating labels -->
        <div class="relative">
            <label class="block text-gray-500 text-sm mb-1">Student Name</label>
            <input id="studentName" type="text" placeholder=" " class="peer w-full p-3 border rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-400 transition" />

        </div>

        <div class="relative">
            <label class="block text-gray-500 text-sm mb-1">Item Name</label>
            <input id="itemName" type="text" placeholder=" " class="peer w-full p-3 border rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-400 transition" />

        </div>

        <!-- Static labels for date inputs -->
        <div class="relative">
            <label for="borrowDate" class="block text-gray-500 text-sm mb-1">Borrow Date</label>
            <input id="borrowDate" type="date" class="w-full p-3 border rounded-xl focus:outline-none focus:ring-2 focus:ring-green-400 transition" />
        </div>

        <div class="relative">
            <label for="returnDate" class="block text-gray-500 text-sm mb-1">Expected Return Date (optional)</label>
            <input id="returnDate" type="date" class="w-full p-3 border rounded-xl focus:outline-none focus:ring-2 focus:ring-green-400 transition" />
        </div>

        <!-- Buttons -->
        <div class="flex gap-4 justify-center">
            <button type="button" onclick="createRecord()" class="flex items-center gap-2 bg-blue-600 text-white px-6 py-3 rounded-xl shadow hover:bg-blue-700 transition">
                Save
            </button>
            <a href="index.jsp" class="flex items-center gap-2 justify-center px-6 py-3 border rounded-xl shadow hover:bg-gray-100 transition">
                Cancel
            </a>
        </div>

        <p id="msg" class="text-sm text-red-600 text-center mt-2"></p>
    </form>
</div>

<script src="js/borrow.js"></script>
</body>
</html>
