import { useEffect, useState } from "react";
import { useParams, NavLink, useNavigate } from "react-router";
import FormPerson from "../../components/formPerson";
import RemoveMovie from "../../components/removeMovie";
import DeleteButton from "../../components/deleteButton";

export default function PersonDetail() {
  const { id } = useParams();
  const navigate = useNavigate(); // <- navigerer tilbage efter sletning
  const [person, setPerson] = useState(null);
  const [error, setError] = useState(""); // fejl ved hentning: hele siden kan ikke vises
  const [isEditing, setIsEditing] = useState(false);

  // Henter personen igen (som i MovieDetail), fordi age og movies regnes ud i backend. hvis man har ændret fødselsdato, død eller tilføjet/slettet film, skal vi hente personen igen for at få de nye værdier.

  function handleSaved() {
    fetchPerson();
    setIsEditing(false);
  }

  // Ligger uden for useEffect, så useEffect, RemoveMovie og handleSaved alle kan bruge den (ligesom fetchMovie i MovieDetail).
  async function fetchPerson() {
    try {
      const response = await fetch(`http://localhost:3000/persons/${id}`);
      if (!response.ok) {
        const errorData = await response.json();
        throw new Error(errorData.message);
      }
      const data = await response.json();
      setPerson(data);
    } catch (error) {
      setError("Could not fetch person.");
      console.error("Error occurred while fetching person:", error.message);
    }
  }

  useEffect(() => {
    fetchPerson();
  }, [id]);

  if (error) return <p>{error}</p>;
  if (!person) return <p>Loading...</p>;

  // OBS ÆNDR DETTE TIL KOMPONENT
  const editButton = "shrink-0 font-mono text-xs uppercase tracking-wide border border-ink px-4 py-2 hover:bg-ink hover:text-white";
  const editLink = "shrink-0 font-mono text-xs uppercase tracking-wide hover:underline";

  //funktion til at formatere datoer fra YYYY-MM-DD til DD-MM-YYYY, så de er lettere at læse for os danskere;)
function formatDate(date) {
  // Nogle personer har ingen dato. Så vis ingenting i stedet for at crashe.
  if (!date) return "";
  const [year, month, day] = date.split("-");
  return `${day}-${month}-${year}`;
}

  return (
    <>
      {/* ------------EDIT PERSON WINDOW ------------------ */}
      {isEditing && (
        <div className="fixed inset-0 z-50 bg-ink/60 flex items-center justify-center p-4 md:p-8">
          <div className="bg-white w-full max-w-2xl max-h-full overflow-y-auto border border-ink">
            {/* Top: navn og luk (navigationslinje-ish) */}
            <div className="sticky top-0 bg-white flex items-baseline justify-between gap-6 border-b border-ink px-6 py-4 font-mono text-xs uppercase tracking-wide">
              <p>Edit: {person.name}</p>
              <button onClick={() => setIsEditing(false)} className="uppercase hover:underline">
                Close ×
              </button>
            </div>

            {/* 01 Details / henter komponenten formPerson, hvor vi kan redigere i person data */}
            <section className="px-6 py-8 border-b border-ink/30">
              <h2 className="font-mono text-xs uppercase tracking-wide mb-6">01 / Details</h2>
              <FormPerson person={person} onSaved={handleSaved} />
            </section>

            {/* 02 Remove: vælg film i dropdown og tryk Remove - hvis vi nu vil fjerne en film fra personen (hvis vekommende ikke er medvirkende alligevel) / henter komponenten removeMovie.jsx (OBS ER IKKE SIKKER PÅ OM DENNE FUNKTION ER OVERFLØDIG? i så fald kan vi bare slette det) */}
            <section className="px-6 py-8">
              <h2 className="font-mono text-xs uppercase tracking-wide mb-6">02 / Remove movie</h2>
              <RemoveMovie person={person} onRemoved={fetchPerson} />
            </section>
          </div>
        </div>
      )}
      {/* ------------EDIT PERSON WINDOW SLUT ------------------ */}

      <main>
        {/* helt samme opbygning som movieDetail. person info til venstre (fylder 2/3), film til højre (fylder 1/3) */}
        <div className="grid grid-cols-1 lg:grid-cols-3 gap-x-12 gap-y-16">
          {/* Person: billede og info */}
          <section className="lg:col-span-2 flex flex-col sm:flex-row gap-8">
            <div className="w-40 md:w-64 shrink-0 self-start aspect-2/3 bg-mist overflow-hidden">
              <img src={person.image || "/default-person.jpg"} alt={person.name} className="w-full h-full object-cover" />
            </div>

            <div className="flex-1 min-w-0 flex flex-col gap-6">
              <div className="flex items-start justify-between gap-6">
                <h1 className="mb-0">{person.name}</h1>
                <div className="shrink-0 flex flex-col gap-2">
                  <button onClick={() => setIsEditing(true)} className={editButton}>
                    Edit
                  </button>
                  <DeleteButton url={`http://localhost:3000/persons/${person.id}`} name={person.name} onDeleted={() => navigate("/persons")} />
                </div>
              </div>

              {/* <p className="font-mono text-xs uppercase tracking-wide">
                {person.death_date ? `Died at ${person.age}` : `Age ${person.age}`} · {person.nationality} · {person.gender}
              </p> */}
     <p className="font-mono text-xs uppercase tracking-wide">
  {formatDate(person.birth_date)}
  {person.death_date && ` – ${formatDate(person.death_date)}`}
  {" · "}
  {person.death_date ? `Died at ${person.age}` : `Age ${person.age}`}
  {" · "}
  {person.nationality} · {person.gender}
</p>

              <p className="text-base leading-relaxed max-w-prose">{person.description}</p>
            </div>
          </section>

          {/* Film personen har medvirket i */}
          <section className="flex flex-col gap-6">
            <div className="flex items-baseline justify-between gap-6 border-b border-ink pb-4">
              <h2 className="text-3xl mb-0">Movies</h2>

              {/* knap til editor vindue */}
              <button onClick={() => setIsEditing(true)} className={editLink}>
                Edit
              </button>
            </div>
            <ul className="flex flex-col gap-2">
              {/* mapper alle de film person er medvirkende i og skriver hvilken rolle de har haft. */}
              {person.movies.map((movie) => (
                <li key={`${movie.movie_id}-${movie.role_id}`}>
                  <span className="text-xs uppercase text-ink/60">{movie.role}:</span>{" "}
                  <NavLink className="hover:underline" to={`/movies/${movie.movie_id}`}>
                    {movie.title}
                  </NavLink>
                </li>
              ))}
            </ul>
          </section>
        </div>
      </main>
    </>
  );
}
