import { useEffect, useState } from "react";
import { NavLink } from "react-router";

export default function PersonsList() {
  const [persons, setPersons] = useState([]);
  const [error, setError] = useState("");

  useEffect(() => {
    async function fetchPersons() {
      try {
        const response = await fetch("http://localhost:3000/persons");
        if (!response.ok) {
          const errorData = await response.json();
          throw new Error(errorData.message);
        }
        const data = await response.json();
        setPersons(data);
      } catch (error) {
        setError("Could not fetch persons.");
        console.error("Error occurred while fetching persons:", error.message);
      }
    }

    fetchPersons();
  }, []);

  if (error) return <p>{error}</p>;

  return (
    <main>
      <h1 className="text-3xl font-bold mb-6">All cast & crew</h1>

      <ul>
        {persons.map((person) => (
          <li key={person.id}>
            <div />
            <div>
              <NavLink className="hover:underline font-bold" to={`/persons/${person.id}`}>
                <img src={person.image} alt={person.name} width="150" />
                <p>{person.name}</p>
              </NavLink>
              <p>
                {person.birth_date} · {person.nationality} · {person.gender}
              </p>
              <p>{person.description}</p>
            </div>
          </li>
        ))}
      </ul>
    </main>
  );
}
