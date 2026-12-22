import { useEffect, useState } from "react";
import { Link, useSearchParams } from "react-router";
import CardSection from "../../components/cardSection.jsx";
import Card from "../../components/card.jsx";

export default function Home() {
  const [movies, setMovies] = useState([]);
  const [actors, setActors] = useState([]);
  const [directors, setDirectors] = useState([]);
  const [crew, setCrew] = useState([]);
  const [error, setError] = useState("");

  // læser ?search= fra URL'en, som headeren skriver ind
  const [searchParams] = useSearchParams();
  const search = searchParams.get("search") ?? "";

  useEffect(() => {
    async function fetchMovies() {
      try {
        // ingen søgning: hent 6 film
        // hvis søgning: spørg backend efter film der matcher
        const response = await fetch(search.trim() === "" ? "http://localhost:3000/movies?limit=6" : `http://localhost:3000/movies?search=${search}`);

        if (!response.ok) {
          const errorData = await response.json();
          throw new Error(errorData.message);
        }
        const data = await response.json();
        setMovies(data);
      } catch (error) {
        setError("Could not fetch movies.");
        console.error("An error occurred while fetching movies:", error.message);
      }
    }

    // Henter personer med en bestemt rolle ("actor", "director" eller "crew")
    // limit bestemmer hvor mange backend skal sende, og setPersons er den set-funktion, vi gemmer dem med
    async function fetchPersonsByRole(role, limit, setPersons) {
      try {
        // ingen søgning: hent 6 personer
        // hvis søgning: spørg backend efter personer der matcher
        const response = await fetch(search.trim() === "" ? `http://localhost:3000/persons?role=${role}&limit=${limit}` : `http://localhost:3000/persons?role=${role}&search=${search}`);

        if (!response.ok) {
          const errorData = await response.json();
          throw new Error(errorData.message);
        }
        const data = await response.json();
        setPersons(data);
      } catch (error) {
        setError(`Could not fetch ${role}.`);
        console.error(`An error occurred while fetching ${role}:`, error.message);
      }
    }

    fetchMovies();
    fetchPersonsByRole("actor", 8, setActors);
    fetchPersonsByRole("director", 6, setDirectors);
    fetchPersonsByRole("crew", 20, setCrew);
  }, [search]);

  if (error) return <p>{error}</p>;

  return (
    <>
      <CardSection title="All movies" totalItems={movies.length} seeAll="/movies">
        {movies.map((movie) => (
          <Card key={movie.id} to={`/movies/${movie.id}`} image={movie.image} fallback="/default-movie.jpg" title={movie.title} subtitle={movie.release_date?.slice(0, 4)} tag={movie.genre} />
        ))}
      </CardSection>

      {/* Actors*/}
      <CardSection title="All actors" totalItems={actors.length} seeAll="/persons?role=actor" grid="grid grid-cols-3 sm:grid-cols-4 lg:grid-cols-8 gap-x-4 gap-y-8">
        {actors.map((person) => (
          <Card key={person.id} to={`/persons/${person.id}`} image={person.image} fallback="/default-person.jpg" title={person.name} subtitle={`${person.nationality}`} aspect="aspect-square rounded-full mb-2" />
        ))}
      </CardSection>

      {/* Directors */}
      <CardSection title="All directors" totalItems={directors.length} seeAll="/persons?role=director" grid="flex flex-col">
        {directors.map((person, index) => (
          <Link key={person.id} to={`/persons/${person.id}`} className="group flex items-baseline gap-6 border-b border-ink/20 py-4">
            <span className="font-mono text-xs text-ink/60">{String(index + 1).padStart(2, "0")}</span>
            <span className="text-3xl uppercase tracking-normal group-hover:tracking-wide transition-all duration-200">{person.name}</span>
            <span className="ml-auto font-mono text-xs uppercase text-ink/60">{person.nationality}</span>
          </Link>
        ))}
      </CardSection>

      {/* Crew: (alle andre roller osv)*/}
      <CardSection title="All crew" totalItems={crew.length} seeAll="/persons?role=crew" grid="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-x-4">
        {crew.map((person) => (
          <Link key={person.id} to={`/persons/${person.id}`} className="flex justify-between border-b border-ink/20 py-2 text-sm hover:underline">
            <span>{person.name}</span>
            <span className="font-mono text-xs uppercase text-ink/60">{person.nationality}</span>
          </Link>
        ))}
      </CardSection>
    </>
  );
}
