const users = [
  { id: 1, name: "Alice", active: true },
  { id: 2, name: "Bob", active: false },
  { id: 3, name: "Charlie", active: true },
  { id: 4, name: "David", active: true }
];

// Requirements
// 1. Display a text input for searching users by name.
// 2. Initially display all active users.
// 3. When the user types, filter users by their names.
// 4. Search must be case-insensitive.
// 5. Never display inactive users.
// 6. If no users match, display "No users found".

import { useState } from "react";

function UserSearch({ users }) {
    const [search, setSearch] = useState("");

    const filteredUsers = users.filter(
        user =>
            user.active &&
            user.name.toLowerCase().includes(search.toLowerCase())
    );

    return (
        <>
            <input
                type="text"
                value={search}
                onChange={(e) => setSearch(e.target.value)}
            />

            {filteredUsers.length === 0 ? (
                <p>No users found</p>
            ) : (
                filteredUsers.map(user => (
                    <p key={user.id}>{user.name}</p>
                ))
            )}
        </>
    );
}