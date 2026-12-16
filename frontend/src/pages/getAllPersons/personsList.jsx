// import { useEffect, useState } from "react";
// import { NavLink } from "react-router";

// export default function PersonsList() {
//   const [persons, setPersons] = useState([]);
//   const [error, setError] = useState("");

//   useEffect(() => {
//     async function fetchPersons() {
//       try {
//         const response = await fetch("http://localhost:3000/persons");
//         if (!response.ok) {
//           const errorData = await response.json();
//           throw new Error(errorData.message);
//         }
//         const data = await response.json();
//         setPersons(data);
//       } catch (error) {
//         setError("Could not fetch persons.");
//         console.error("Error occurred while fetching persons:", error.message);
//       }
//     }

//     fetchPersons();
//   }, []);

//   if (error) return <p>{error}</p>;

//   return (
//     <main>
//       <h1 className="text-3xl font-bold mb-6">All cast & crew</h1>

//       <ul>
//         {persons.map((person) => (
//           <li key={person.id}>
//             <div />
//             <div>
//               <NavLink className="hover:underline font-bold" to={`/persons/${person.id}`}>
//                 <img src={person.image} alt={person.name} width="150" />
//                 <p>{person.name}</p>
//               </NavLink>
//               <p>
//                 {person.birth_date} · {person.nationality} · {person.gender}
//               </p>
//               <p>{person.description}</p>
//             </div>
//           </li>
//         ))}
//       </ul>
//     </main>
//   );
// }

import { useEffect, useState } from "react";
import ListCard from "../../components/listCard.jsx";
import Card from "../../components/card.jsx";
import FormPerson from "../../components/formPerson.jsx";
import { useNavigate } from "react-router";

export default function PersonsList() {
  const navigate = useNavigate();

  const [persons, setPersons] = useState([]);
  const [error, setError] = useState("");
  const [view, setView] = useState("list"); // "list" eller "grid"
  const [search, setSearch] = useState("");
  const [form, setForm] = useState(false);

  function handlePersonAdded(newPerson) {
    navigate(`/persons/${newPerson.id}`);
  }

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

  // Filtrerer listen ud fra søgefeltet. Søger i titlen, uanset store/små bogstaver
  const filteredPersons = persons.filter((person) =>
    person.name.toLowerCase().includes(search.toLowerCase()),
  );

  return (
    // Overskrift, værktøjer og liste samlet i en div, så de hænger sammen
    <div className="flex flex-col gap-16">
      {/* Overskrift + værktøjslinje i 2 kolonner */}
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-x-12 gap-y-6 items-end">
        <h1 className="mb-0">All cast &amp; crew</h1>

        <div className="flex flex-wrap items-baseline justify-between gap-6 font-mono text-xs uppercase">
          <div className="flex w-full sm:w-auto items-baseline gap-8">
            <input
              type="search"
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              placeholder="Search cast &amp; crew"
              className="flex-1 sm:flex-none sm:w-48 min-w-0 border-b border-ink/30 bg-transparent pb-1 uppercase placeholder:text-ink/40 focus:border-ink focus:outline-none"
            />
            <button className="uppercase hover:underline underline-offset-4">
              Filter +
            </button>
          </div>

          <div className="flex gap-2">
            <span className="text-ink/40">View:</span>
            <button
              onClick={() => setView("list")}
              className={
                view === "list"
                  ? "uppercase underline underline-offset-4"
                  : "uppercase text-ink/40 hover:text-ink"
              }
            >
              List
            </button>
            <span className="text-ink/40">/</span>
            <button
              onClick={() => setView("grid")}
              className={
                view === "grid"
                  ? "uppercase underline underline-offset-4"
                  : "uppercase text-ink/40 hover:text-ink"
              }
            >
              Grid
            </button>
          </div>

          <button
            onClick={() => setForm(true)}
            className="uppercase hover:underline underline-offset-4"
          >
            + Add person
          </button>
        </div>
      </div>
      {form && (
        <div className="fixed inset-0 z-50 bg-ink/60 flex items-center justify-center p-4 md:p-8">
          <div className="bg-white w-full max-w-2xl max-h-full overflow-y-auto border border-ink">
            {/* Top: titel og luk */}
            <div className="sticky top-0 bg-white flex items-baseline justify-end gap-6 border-b border-ink px-6 py-4 font-mono text-xs uppercase tracking-wide">
              <button
                onClick={() => setForm(false)}
                className="uppercase hover:underline"
              >
                Close ×
              </button>
            </div>
            <section className="px-6 py-8 border-b border-ink/30">
              <h2 className="font-mono text-xs uppercase tracking-wide mb-6">
                01 / Details
              </h2>
              <FormPerson onSaved={handlePersonAdded} />
            </section>
          </div>
        </div>
      )}
      {/* her bruger vi conditonal rendering med komponenterne Card og ListCard, så brugeren selv kan vælge visning. Afhængigt af hvad der er kilkket i "view" i værktøjslisten */}{" "}
      {view === "list" ? (
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-x-12">
          {filteredPersons.map((person) => (
            <ListCard
              key={person.id}
              to={`/persons/${person.id}`}
              image={person.image}
              fallback="/default-person.jpg"
              title={person.name}
              details={[
                person.death_date
                  ? `Died at ${person.age}`
                  : `Age ${person.age}`,
                person.nationality,
                person.gender,
              ]}
              description={person.description}
            />
          ))}
        </div>
      ) : (
        <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-5 gap-x-6 gap-y-10">
          {filteredPersons.map((person) => (
            <Card
              key={person.id}
              to={`/persons/${person.id}`}
              image={person.image}
              fallback="/default-person.jpg"
              title={person.name}
              subtitle={person.nationality}
            />
          ))}
        </div>
      )}
    </div>
  );
}
