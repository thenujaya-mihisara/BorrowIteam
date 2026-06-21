<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Record</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js" crossorigin="anonymous"></script>

</head>
<body class="bg-gradient-to-r from-blue-100 to-purple-100 min-h-screen flex items-center justify-center p-6">

<div class="max-w-xl w-full bg-white p-8 rounded-2xl shadow-2xl">
    <h2 class="text-3xl font-bold mb-6 text-center text-gray-800">Edit Record</h2>

    <form id="editForm" class="space-y-4">
        <input id="id" type="hidden" />

        <div class="relative">
            <input id="studentName" placeholder=" " class="peer w-full p-3 border rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-400 transition" />
            <label class="absolute left-3 -top-2 text-gray-500 text-sm bg-white px-1">Student Name</label>
        </div>

        <div class="relative">
            <input id="itemName" placeholder=" " class="peer w-full p-3 border rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-400 transition" />
            <label class="absolute left-3 -top-2 text-gray-500 text-sm bg-white px-1">Item Name</label>
        </div>

        <div class="relative">
            <input id="borrowDate" type="date" class="peer w-full p-3 border rounded-xl focus:outline-none focus:ring-2 focus:ring-green-400 transition" />
            <label for="borrowDate" class="absolute left-3 -top-2 text-gray-500 text-sm bg-white px-1">Borrow Date</label>
        </div>

        <div class="relative">
            <input id="returnDate" type="date"  class="peer w-full p-3 border rounded-xl focus:outline-none focus:ring-2 focus:ring-green-400 transition" />
            <label for="returnDate" class="absolute left-3 -top-2 text-gray-500 text-sm bg-white px-1">Return Date</label>
        </div>

        <div class="flex gap-4 justify-center">
            <button type="button" onclick="updateRecord()" class="flex items-center gap-2 bg-green-600 text-white px-6 py-3 rounded-xl shadow hover:bg-green-700 transition">
                Update
            </button>
            <a href="list.jsp" class="flex items-center gap-2 justify-center px-6 py-3 border rounded-xl shadow hover:bg-gray-100 transition">
                Back
            </a>
        </div>

        <p id="msg" class="text-sm text-red-600 text-center mt-2"></p>
    </form>
</div>

<script src="js/borrow.js"></script>
<script>
    (function(){
        const params = new URLSearchParams(location.search);
        const id = params.get('id');
        if (id) loadOne(id);
    })();
</script>
</body>
</html>
