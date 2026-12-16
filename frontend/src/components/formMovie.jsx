import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { z } from "zod";
import { useState, useEffect } from "react";

const schema = z.object({
  title: z.string().min(1),
  genre_id: z.coerce.number().int(),
  runtime: z.coerce.number().int().positive(),
  release_date: z.iso.date(),
  description: z.string().nullish(),
  image: z.string().nullish(),
  // tilføjet description og image, så vi kan redigere dem i vores editor vindue. OBS: image er kun en URL, ikke et upload af fil.
});

//OBS. TILFØJET .NULLISH PÅ description OG image.
// .nullish() betyder "feltet må godt mangle". Mere præcist accepterer det to slags "ingenting":
//  null, altså "der er bevidst ingen værdi", fx en film uden billede
//  undefined, altså "feltet er slet ikke sendt med"
//Hvis vi brugte optional, ville det kun acceptere undefined, og så ville vi få fejl, hvis vi sendte null. Derfor bruger vi nullish.

//Et tomt inputfelt giver aldrig null. derfor laver vi en funktion, der konverterer tomme strenge til null, så vi kan sende det til backend.
function emptyStringToNull(value) {
  if (value === "") {
    return null;
  } else {
    return value;
  }
}

export default function formMovie({ movie, onSaved }) {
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
          // TILFØJET: description og image, så felterne allerede er udfyldt med filmens data, når man åbner editor vinduet
          description: movie.description ?? "",
          image: movie.image ?? "",
        }
      : { title: "", genre_id: "", runtime: "", release_date: "", description: "", image: "" }, // TILFØJET: description og image er tomme, når vi adder en ny film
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
      if (!response.ok) {
        throw new Error(`${newMovie.message}`);
      }
      onSaved(newMovie);
    } catch (error) {
      setError("root", { message: `${error.message}` });
    }
  };

  return (
    <form onSubmit={handleSubmit(onSubmit)} className="flex flex-col gap-6">
      {movie && (
        <h4 className="font-mono text-xs uppercase tracking-wide">
          {movie ? "Edit movie" : ""}
        </h4>
      )}
      <div className="grid sm:grid-cols-2 gap-6">
        <label className="flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
          Movie title
          <input
            {...register("title")}
            type="text"
            placeholder="Title"
            className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink"
          />
          {errors.title && (
            <p className="normal-case text-red-600">{errors.title.message}</p>
          )}
        </label>
        <label className="flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
          Genre
          <select
            {...register("genre_id")}
            className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink"
          >
            <option value="">Select a genre</option>
            {genres.map((genre) => (
              <option key={genre.id} value={genre.id}>
                {genre.name}
              </option>
            ))}
          </select>
          {errors.genre_id && (
            <p className="normal-case text-red-600">
              {errors.genre_id.message}
            </p>
          )}
        </label>
        <label className="flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
          Runtime (min)
          <input
            {...register("runtime")}
            type="text"
            placeholder="Runtime"
            className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink"
          />
          {errors.runtime && (
            <p className="normal-case text-red-600">{errors.runtime.message}</p>
          )}
        </label>
        <label className="flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
          Release date
          <input
            {...register("release_date")}
            type="text"
            placeholder="Release Date"
            className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink"
          />
          {errors.release_date && (
            <p className="normal-case text-red-600">
              {errors.release_date.message}
            </p>
          )}
        </label>
        {/* Nyt felt til description. textarea og fuld bredde (sm:col-span-2), fordi beskrivelser er lange */}
        <label className="sm:col-span-2 flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
          Description
          <textarea
            {...register("description", { setValueAs: emptyStringToNull })}
            rows={4}
            placeholder="Description"
            className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink resize-y"
          />
          {errors.description && (
            <p className="normal-case text-red-600">{errors.description.message}</p>
          )}
        </label>
        {/* Nyt felt til image URL både gældende for add movie og edit movie */}
        <label className="flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
          Image URL
          <input
            {...register("image", { setValueAs: emptyStringToNull })}
            type="text"
            placeholder="Image URL"
            className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink"
          />
          {errors.image && (
            <p className="normal-case text-red-600">{errors.image.message}</p>
          )}
        </label>
      </div>
      <button
        type="submit"
        disabled={isSubmitting}
        className="self-end font-mono text-xs uppercase tracking-wide border border-ink px-4 py-2 hover:bg-ink hover:text-white disabled:opacity-30"
      >
        {isSubmitting ? "Submitting..." : "Submit"}
      </button>
      {errors.root && (
        <p className="font-mono text-xs text-red-600">{errors.root.message}</p>
      )}
    </form>
  );
}
