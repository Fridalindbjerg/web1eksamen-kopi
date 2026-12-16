import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { z } from "zod";
import { useState, useEffect } from "react";

const schema = z.object({
  name: z.string().min(1).max(100),
  birth_date: z.iso.date().nullish(),
  death_date: z.iso.date().nullish(),
  description: z.string().nullish(),
  gender: z.string().nullish(),
  nationality: z.string().nullish(),
  image: z.url().default(DEFAULT_PERSON_IMAGE),
});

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

export default async function formPerson() {
  const {
    register,
    handleSubmit,
    setError,
    formState: { errors, isSubmitting },
  } = useForm({
    resolver: zodResolver(schema),
  });
  const onSubmit = async (data) => {
    try {
      const response = await fetch("http://localhost:3000/persons", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(data),
      });
      const newPerson = await response.json();
      console.log(newPerson, "newPerson works");
      if (!response.ok) {
        throw new Error(`${newMovie.message}`);
      }
    } catch (error) {
      setError("root", { message: `${error.message}` });
    }
    return (
      <form onSubmit={handleSubmit(onSubmit)}>
        <h4 className="font-mono text-xs uppercase tracking-wide">
          Add a person
        </h4>
        <div className="grid sm:grid-cols-2 gap-6">
          <label className="flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
            Name
            <input
              {...register("name")}
              type="text"
              placeholder="Name"
              className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink"
            />
            {errors.name && (
              <p className="normal-case text-red-600">{errors.name.message}</p>
            )}
          </label>
          <label className="flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
            Birth date
            <input
              {...register("birth_date")}
              type="text"
              placeholder="Birth date"
              className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink"
            />
            {errors.birth_date && (
              <p className="normal-case text-red-600">
                {errors.birth_date.message}
              </p>
            )}
          </label>
          <label className="flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
            Death date
            <input
              {...register("death_date")}
              type="text"
              placeholder="death date"
              className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink"
            />
            {errors.death_date && (
              <p className="normal-case text-red-600">
                {errors.death_date.message}
              </p>
            )}
          </label>
          <label className="flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
            Description
            <input
              {...register("description")}
              type="text"
              placeholder="Description"
              className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink"
            />
            {errors.description && (
              <p className="normal-case text-red-600">
                {errors.description.message}
              </p>
            )}
          </label>
          <label className="flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
            Nationality
            <input
              {...register("nationality")}
              type="text"
              placeholder="Nationality"
              className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink"
            />
            {errors.nationality && (
              <p className="normal-case text-red-600">
                {errors.nationality.message}
              </p>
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
          <p className="font-mono text-xs text-red-600">
            {errors.root.message}
          </p>
        )}
      </form>
    );
  };
}
