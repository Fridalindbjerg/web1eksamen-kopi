// import { useEffect, useState } from "react";
// import { NavLink } from "react-router";

// export default function MoviesList() {
//   const [movies, setMovies] = useState([]);
//   const [error, setError] = useState("");

//   useEffect(() => {
//     async function fetchMovies() {
//       try {
//         const response = await fetch("http://localhost:3000/movies");
//         if (!response.ok) {
//           const errorData = await response.json();
//           throw new Error(errorData.message);
//         }
//         const data = await response.json();
//         setMovies(data);
//       } catch (error) {
//         setError("Could not fetch movies.");
//         console.error("Error occurred while fetching movies:", error.message);
//       }
//     }

//     fetchMovies();
//   }, []);

//   if (error) return <p>{error}</p>;

//   return (
//     <>
//       <h1 className="text-3xl font-bold mb-4">All movies</h1>
//       <ul>
//         {movies.map((movie) => (
//           <li key={movie.id}>
//             <NavLink to={`/movies/${movie.id}`}>
//               <img src={movie.image || "/default-movie.jpg"} alt={movie.title} width="150" />
//               <p>{movie.title}</p>
//             </NavLink>
//           </li>
//         ))}
//       </ul>
//     </>
//   );
// }

import { useEffect, useState } from "react";
import ListCard from "../../components/listCard.jsx";

export default function MoviesList() {
  const [movies, setMovies] = useState([]);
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
        console.error("Error occurred while fetching movies:", error.message);
      }
    }

    fetchMovies();
  }, []);

  if (error) return <p>{error}</p>;

  return (
    <>
      <h1>All movies</h1>
      <div className="flex flex-col">
        {movies.map((movie) => (
          <ListCard
            key={movie.id}
            to={`/movies/${movie.id}`}
            image={movie.image}
            fallback="/default-movie.jpg"
            title={movie.title}
            details={[movie.release_year, movie.director, movie.genre]}
            description={movie.description}
          />
        ))}
      </div>
    </>
  );
}

