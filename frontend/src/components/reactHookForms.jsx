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

export default function ReactHookForms() {
  const [genres, setGenres] = useState([]);
  const {
    register,
    handleSubmit,
    setError,
    formState: { errors, isSubmitting },
  } = useForm({
    defaultValues: {
      title: "",
      runtime: "",
    },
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
    console.log(data);
    try {
      const response = await fetch("http://localhost:3000/movies", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(data),
      });
      if (!response.ok) {
        const data = await response.json();

        throw new Error(`${data.message}`);
      }
    } catch (error) {
      setError("root", { message: `${error.message}` });
    }
  };

  return (
    <form onSubmit={handleSubmit(onSubmit)}>
      <h1>Add a Movie</h1>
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
