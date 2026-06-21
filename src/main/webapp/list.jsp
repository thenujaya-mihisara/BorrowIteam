<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Records</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js" crossorigin="anonymous"></script>
</head>
<body class="bg-gradient-to-r from-blue-100 to-purple-100 min-h-screen p-6 flex flex-col items-center">

<div class="max-w-5xl w-full bg-white p-8 rounded-2xl shadow-2xl">
    <h2 class="text-3xl font-bold mb-6 text-center text-gray-800">All Borrow Records</h2>

    <div class="mb-6">
        <input id="search" oninput="loadList()" placeholder="Search by student or item"
               class="p-3 w-full rounded-xl border border-gray-300 focus:outline-none focus:ring-2 focus:ring-blue-400 transition" />
    </div>

    <div class="overflow-x-auto">
        <table class="w-full table-auto border-collapse text-gray-700">
            <thead>
            <tr class="bg-gray-200 uppercase text-gray-600 text-sm">
                <th class="p-3 text-left">Student</th>
                <th class="p-3 text-left">Item</th>
                <th class="p-3">Borrow Date</th>
                <th class="p-3">Return Date</th>
                <th class="p-3">Status</th>
                <th class="p-3">Actions</th>
            </tr>
            </thead>
            <tbody id="tbody">
            <!-- Dynamic rows inserted here -->
            </tbody>
        </table>
    </div>

    <div class="mt-6 text-center">
        <a href="add.jsp"
           class="inline-flex items-center gap-2 px-6 py-3 bg-blue-600 text-white rounded-xl shadow hover:bg-blue-700 transition">
            <i class="fas fa-plus-circle"></i> New Entry
        </a>
    </div>
</div>

<script src="js/borrow.js"></script>
<script>
    loadList();

    // Example: dynamically adding a row with a status badge
    function createRow(student, item, borrowDate, returnDate, status) {
        const tbody = document.getElementById('tbody');
        const tr = document.createElement('tr');
        tr.className = 'border-b hover:bg-gray-50 transition';
        tr.innerHTML = `
                <td class="p-3">${student}</td>
                <td class="p-3">${item}</td>
                <td class="p-3 text-center">${borrowDate}</td>
                <td class="p-3 text-center">${returnDate}</td>
                <td class="p-3 text-center">
                    <span class="px-3 py-1 rounded-full text-white text-sm ${
                        status == 'Returned' ? 'bg-green-500' : 'bg-yellow-500'
                    }">${status}</span>
                </td>
                <td class="p-3 text-center">
                    <a href="#" class="text-blue-600 hover:underline"><i class="fas fa-edit"></i></a>
                    <a href="#" class="text-red-600 hover:underline ml-2"><i class="fas fa-trash-alt"></i></a>
                </td>
            `;
        tbody.appendChild(tr);
    }
</script>

</body>
</html>
