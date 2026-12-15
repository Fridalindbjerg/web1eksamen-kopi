import { useEffect, useState } from "react";
import CardSection from "../../components/cardSection.jsx";
import Card from "../../components/card.jsx";
import ReactHookForm from "../../components/reactHookForms.jsx";

export default function Home() {
  const [movies, setMovies] = useState([]);
  const [persons, setPersons] = useState([]);
  const [error, setError] = useState("");

  useEffect(() => {
    async function fetchMovies() {
      try {
        const response = await fetch("http://localhost:3000/movies");
        if (!response.ok) {
          const errorData = await response.json();
          throw new Error(errorData.message);
        }
        const data = await response.json();
        setMovies(data);
      } catch (error) {
        setError("Could not fetch movies.");
        console.error(
          "An error occurred while fetching movies:",
          error.message,
        );
      }
    }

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
        setError("Could not fetch cast & crew.");
        console.error(
          "An error occurred while fetching persons:",
          error.message,
        );
      }
    }

    fetchMovies();
    fetchPersons();
  }, []);

  if (error) return <p>{error}</p>;

  return (
    <>
      <CardSection
        title="All movies"
        totalItems={movies.length}
        seeAll="/movies"
      >
        {movies.slice(0, 6).map((movie) => (
          <Card
            key={movie.id}
            to={`/movies/${movie.id}`}
            image={movie.image}
            fallback="/default-movie.jpg"
            title={movie.title}
            subtitle={movie.release_date?.slice(0, 4)}
            tag={movie.genre}
          />
        ))}
      </CardSection>

      <CardSection
        title="All cast & crew"
        totalItems={persons.length}
        seeAll="/persons"
      >
        {persons.slice(0, 6).map((person) => (
          <Card
            key={person.id}
            to={`/persons/${person.id}`}
            image={person.image}
            fallback="/default-person.jpg"
            title={person.name}
            subtitle={person.nationality}
          />
        ))}
      </CardSection>
    </>
  );
}
