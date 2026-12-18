import { useState } from "react";

// Genanvendelig delete: bruges til både movies og persons
// url: hvilket endpoint der skal slettes,
// name: vises i confirm og fejl,
// onDeleted: hvad der sker efter
export default function DeleteButton({ url, name, onDeleted }) {
  const [deleteError, setDeleteError] = useState(""); // Fejl ved sletning

  async function handleDelete() {
    // warning ved delete, så man ikke sletter ved et uheld
    if (!confirm(`Are you sure you want to delete ${name}?`)) return;

    // nulstil fejlbesked, så den ikke hænger ved, hvis man prøver igen
    setDeleteError("");

    try {
      const response = await fetch(url, { method: "DELETE" });
      if (!response.ok) {
        const errorData = await response.json();
        throw new Error(errorData.message);
      }
      onDeleted(); // navigate fra forælderen
    } catch (error) {
      setDeleteError(`Could not delete ${name}.`);
      console.error("Error occurred while deleting:", error.message);
    }
  }

  return (
    <div className="flex flex-col gap-4">
      {deleteError && <p className="font-mono text-xs text-red-600">{deleteError}</p>}
      <button onClick={handleDelete} className="self-start font-mono text-xs uppercase tracking-wide border border-ink px-4 py-2 hover:bg-red-600 hover:text-white">
        Delete x
      </button>
    </div>
  );
}
