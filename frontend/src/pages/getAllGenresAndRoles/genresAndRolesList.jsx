import FormHome from "../../components/formHome";
import { useState, useEffect } from "react";

export default function GetAllGenresAndRoles() {
  const [error, setError] = useState("");
  const [roles, setRoles] = useState([]);
  const [genres, setGenres] = useState([]);

  async function fetchGenresAndRoles() {
    try {
      const [genresResponse, rolesResponse] = await Promise.all([
        fetch("http://localhost:3000/genres"),
        fetch("http://localhost:3000/roles"),
      ]);
      if (!genresResponse.ok || !rolesResponse.ok) {
        throw new Error("Could not fetch genres or roles.");
      }
      const [genresData, rolesData] = await Promise.all([
        genresResponse.json(),
        rolesResponse.json(),
      ]);
      setRoles(rolesData);
      setGenres(genresData);
    } catch (error) {
      setError("Could not fetch genres and roles.");
      console.error(
        "Error occurred while fetching perons and roles:",
        error.message,
      );
    }
  }

  useEffect(() => {
    fetchGenresAndRoles();
  }, []);

  async function handleRemove(type, id, name) {
    if (!confirm(`Are you sure you want to remove ${name} from ${type}?`))
      return;
    try {
      const response = await fetch(`http://localhost:3000/${type}/${id}`, {
        method: "DELETE",
      });
      if (!response.ok) {
        const errorData = await response.json();
        throw new Error(errorData.message);
      }
      fetchGenresAndRoles();
    } catch (error) {
      setError(error.message);
      console.error("Error occurred while deleting:", error.message);
    }
  }

  return (
    <>
      {error && (
        <div className="fixed inset-0 z-50 bg-ink/60 flex items-center justify-center p-4 md:p-8">
          <div className="bg-white w-full max-w-md border border-ink">
            <div className="flex items-baseline justify-between gap-6 border-b border-ink px-6 py-4 font-mono text-xs uppercase tracking-wide">
              <p>Could not delete</p>
              <button
                type="button"
                onClick={() => setError("")}
                className="uppercase hover:underline"
              >
                Close ×
              </button>
            </div>
            <p className="p-6 text-sm">{error}</p>
          </div>
        </div>
      )}
      <FormHome />
      <div className="grid grid-cols-1 sm:grid-cols-2 gap-x-8 gap-y-16">
        <section className="flex flex-col gap-6">
          <div className="flex items-end justify-between border-b border-ink pb-2">
            <h2 className="mb-0">Roles</h2>
            <span className="font-mono text-sm uppercase">
              ({roles.length})
            </span>
          </div>
          <ul className="flex flex-col">
            {roles.map((role) => (
              <li
                key={role.id}
                className="border-b border-ink/20 py-2 text-sm flex justify-between"
              >
                {role.name}
                <button
                  type="button"
                  onClick={() => handleRemove("roles", role.id, role.name)}
                  className="font-mono text-xs uppercase hover:underline "
                >
                  Delete ×
                </button>
              </li>
            ))}
          </ul>
        </section>
        <section className="flex flex-col gap-6">
          <div className="flex items-end justify-between border-b border-ink pb-2">
            <h2 className="mb-0">Genres</h2>
            <span className="font-mono text-sm uppercase">
              ({genres.length})
            </span>
          </div>
          <ul className="flex flex-col">
            {genres.map((genre) => (
              <li
                key={genre.id}
                className="border-b border-ink/20 py-2 text-sm flex justify-between"
              >
                {genre.name}
                <button
                  type="button"
                  onClick={() => handleRemove("genres", genre.id, genre.name)}
                  className="font-mono text-xs uppercase hover:underline"
                >
                  Delete ×
                </button>
              </li>
            ))}
          </ul>
        </section>
      </div>
    </>
  );
}
