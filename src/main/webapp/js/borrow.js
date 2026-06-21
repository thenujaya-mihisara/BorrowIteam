const API = 'BorrowServlet';

function createRecord() {
    const studentName = document.getElementById('studentName').value.trim();
    const itemName = document.getElementById('itemName').value.trim();
    const borrowDate = document.getElementById('borrowDate').value;
    const returnDate = document.getElementById('returnDate').value;

    const msg = document.getElementById('msg');
    msg.innerText = '';

    if (!studentName || !itemName) {
        msg.innerText = 'Student and Item required.';
        return;
    }

    const payload = {
        studentName, itemName,
        borrowDate: borrowDate || new Date().toISOString().slice(0, 10),
        returnDate: returnDate || null,
        status: 'Borrowed'
    };

    fetch(API + '?action=add', {
        method: 'POST',
        headers: {'Content-Type': 'application/json'},
        body: JSON.stringify(payload)
    }).then(r => {
        if (!r.ok) return r.json().then(j => {
            throw new Error(j.error || 'error');
        });
        location.href = 'list.jsp';
    }).catch(e => msg.innerText = e.message);
}

function loadList() {
    fetch(API + '?action=list')
        .then(r => r.json())
        .then(data => {
            const q = document.getElementById('search') ? document.getElementById('search').value.toLowerCase() : '';
            const filtered = data.filter(x => {
                return !q || x.studentName.toLowerCase().includes(q) || x.itemName.toLowerCase().includes(q);
            });
            let html = '';
            filtered.forEach(r => {
                html += `<tr class="border-b">
          <td class="p-2">${escapeHtml(r.studentName)}</td>
          <td class="p-2">${escapeHtml(r.itemName)}</td>
          <td class="p-2">${r.borrowDate || ''}</td>
          <td class="p-2">${r.returnDate || ''}</td>
          <td class="p-2">${r.status}</td>
          <td class="p-2">
            <a class="text-blue-600 mr-2" href="edit.jsp?id=${r.id}">Edit</a>
            <a href="#" onclick="toggleReturn(${r.id})" class="text-green-600 mr-2">${r.status === 'Borrowed' ? 'Mark Returned' : 'Mark Borrowed'}</a>
            <a href="#" onclick="del(${r.id})" class="text-red-600">Delete</a>
          </td>
        </tr>`;
            });
            document.getElementById('tbody').innerHTML = html;
        });
}

function loadOne(id) {
    fetch(API + '?action=get&id=' + id)
        .then(r => r.json())
        .then(r => {
            document.getElementById('id').value = r.id;
            document.getElementById('studentName').value = r.studentName || '';
            document.getElementById('itemName').value = r.itemName || '';
            document.getElementById('borrowDate').value = r.borrowDate || '';
            document.getElementById('returnDate').value = r.returnDate || '';
        });
}

function updateRecord() {
    const id = document.getElementById('id').value;
    const payload = {
        id: Number(id),
        studentName: document.getElementById('studentName').value.trim(),
        itemName: document.getElementById('itemName').value.trim(),
        borrowDate: document.getElementById('borrowDate').value,
        returnDate: document.getElementById('returnDate').value,
        status: document.getElementById('returnDate').value ? 'Returned' : 'Borrowed'
    };
    const msg = document.getElementById('msg');
    msg.innerText = '';
    fetch(API + '?action=update', {
        method: 'POST',
        headers: {'Content-Type': 'application/json'},
        body: JSON.stringify(payload)
    }).then(r => {
        if (!r.ok) return r.json().then(j => {
            throw new Error(j.error || 'error');
        });
        location.href = 'list.jsp';
    }).catch(e => msg.innerText = e.message);
}

function del(id) {
    if (!confirm('Delete this record?')) return;
    fetch(API + '?action=delete&id=' + id).then(() => loadList());
}

async function toggleReturn(id) {
    try {
        const res = await fetch("BorrowServlet?action=toggleReturn", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({ id: id }) // <-- send correct id
        });

        if (!res.ok) throw new Error("Server error: " + res.status);

        const data = await res.json();
        console.log(data);
        loadList(); // refresh table
    } catch (e) {
        console.error("toggleReturn error", e);
    }
}



function escapeHtml(s) {
    if (!s) return '';
    return s.replace(/[&<>"']/g, c => ({'&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;'}[c]));
}
