import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { z } from "zod";
import { useState, useEffect } from "react";

const schema = z.object({
  title: z.string().min(1),
  genre_id: z.coerce.number().int(),
  runtime: z.coerce.number().int().positive(),
  release_date: z.iso.date(),
});

export default function ReactHookForms({ movie, onSaved }) {
  const [genres, setGenres] = useState([]);
  const url = movie
    ? `http://localhost:3000/movies/${movie.id}`
    : "http://localhost:3000/movies";
  const method = movie ? "PUT" : "POST";
  const {
    register,
    handleSubmit,
    setError,
    formState: { errors, isSubmitting },
  } = useForm({
    defaultValues: movie
      ? {
          title: movie.title,
          genre_id: movie.genre_id,
          runtime: movie.runtime,
          release_date: movie.release_date,
        }
      : { title: "", genre_id: "", runtime: "", release_date: "" },
    resolver: zodResolver(schema),
  });

  useEffect(() => {
    async function fetchGenres() {
      try {
        const response = await fetch("http://localhost:3000/genres");
        if (!response.ok) {
          const errorData = await response.json();

          throw new Error(`${errorData.message}`);
        }
        const data = await response.json();
        setGenres(data);
      } catch (error) {
        setError("root", { message: "Could not fetch genres." });
        console.error("Error occurred while fetching genres:", error.message);
      }
    }

    fetchGenres();
  }, []);

  const onSubmit = async (data) => {
    try {
      const response = await fetch(url, {
        method: method,
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(data),
      });
      const newMovie = await response.json();
      console.log("VIRKER", newMovie);
      onSaved(newMovie);
      if (!response.ok) {
        throw new Error(`${newMovie.message}`);
      }
    } catch (error) {
      setError("root", { message: `${error.message}` });
    }
  };

  return (
    <form onSubmit={handleSubmit(onSubmit)}>
      <h4>{movie ? "Edit movie" : "Add a movie"}</h4>{" "}
      <input {...register("title")} type="text" placeholder="Title" />
      {errors.title && <p>{errors.title.message}</p>}
      <select {...register("genre_id")}>
        <option value="">Select a genre</option>
        {genres.map((genre) => (
          <option key={genre.id} value={genre.id}>
            {genre.name}
          </option>
        ))}
      </select>
      {errors.genre_id && <p>{errors.genre_id.message}</p>}
      <input {...register("runtime")} type="text" placeholder="Runtime" />
      {errors.runtime && <p>{errors.runtime.message}</p>}
      <input
        {...register("release_date")}
        type="text"
        placeholder="Release Date"
      />
      {errors.release_date && <p>{errors.release_date.message}</p>}
      <button type="submit" disabled={isSubmitting}>
        {isSubmitting ? "Submitting..." : "Submit"}
      </button>
      {errors.root && <p>{errors.root.message}</p>}
    </form>
  );
}
