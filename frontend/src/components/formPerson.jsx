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
  image: z.string().nullish(),
  // tilføjet image, så vi kan tilføje et billede til personen i vores editor vindue. OBS: det er kun en URL, ikke et upload af fil.
});

//OBS. TILFØJET .NULLISH PÅ ALLE FELTER.
// .nullish() betyder "feltet må godt mangle". Mere præcist accepterer det to slags "ingenting":
//  null, altså "der er bevidst ingen værdi", fx ingen dødsdato
//  undefined, altså "feltet er slet ikke sendt med"
//Hvis vi brugte optional, ville det kun acceptere undefined, og så ville vi få fejl, hvis vi sendte null (fx ingen dødsdato). Derfor bruger vi nullish.

//Et tomt inputfelt giver aldrig null. derfor laver vi en funktion, der konverterer tomme strenge til null, så vi kan sende det til backend.
function emptyStringToNull(value) {
  if (value === "") {
    return null;
  } else {
    return value;
  }
}

export default function FormPerson({ person, onSaved }) {
  // samme som formMovie. Med person id = bruger vi PUT (rediger), uden id (når vi skal adde en person) = POST (opret)
  //ternary operatoren viser det egentlig meget fint og læsbart: hvis person findes, så er url = http://localhost:3000/persons/${person.id} og method = PUT, ellers er url = http://localhost:3000/persons og method = POST
  const url = person ? `http://localhost:3000/persons/${person.id}` : "http://localhost:3000/persons";
  const method = person ? "PUT" : "POST";
  const {
    register,
    handleSubmit,
    setError,
    formState: { errors, isSubmitting },
  } = useForm({
    // TILFØJET: udfyld felterne med personens eksisterende data. så når man åbner editor vinduet, er felterne allerede udfyldt med personens data (KUN når vi bruger const person).
    defaultValues: person
      ? {
          name: person.name,
          birth_date: person.birth_date ?? "",
          death_date: person.death_date ?? "",
          description: person.description ?? "",
          gender: person.gender ?? "",
          nationality: person.nationality ?? "",
          image: person.image ?? "",
        }
      : undefined,
    resolver: zodResolver(schema),
  });
  const onSubmit = async (data) => {
    try {
      // ÆNDRING: url og method bruges i stedet for fast POST. da vi jo skal bruge PUT til /persons
      const response = await fetch(url, {
        method: method,
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(data),
      });
      const newPerson = await response.json();
      console.log(newPerson, "newPerson works");
      if (!response.ok) {
        throw new Error(`${newPerson.message}`);
      }
      onSaved(newPerson);
    } catch (error) {
      setError("root", { message: `${error.message}` });
    }
  };

  return (
    <form className="flex flex-col gap-6" onSubmit={handleSubmit(onSubmit)}>
      <h4 className="font-mono text-xs uppercase tracking-wide">
        {/* ÆNDRING: overskrift afhænger af om vi vil add'e eller edit'e */}
        {person ? "Edit person" : "Add a person"}
      </h4>
      <div className="grid sm:grid-cols-2 gap-6">
        <label className="flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
          Name
          <input {...register("name")} type="text" placeholder="Name" className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink" />
          {errors.name && <p className="normal-case text-red-600">{errors.name.message}</p>}
        </label>
        <label className="flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
          Birth date
          <input
            {...register("birth_date", { setValueAs: emptyStringToNull })}
            type="text"
            placeholder="Birth date"
            className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink"
          />
          {errors.birth_date && <p className="normal-case text-red-600">{errors.birth_date.message}</p>}
        </label>
        <label className="flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
          Death date
          <input
            {...register("death_date", { setValueAs: emptyStringToNull })} //indsat vores emptyStringToNull funktion, så vi kan sende null til backend, hvis feltet er tomt. ellers får vi fejl, fordi backend ikke accepterer tomme strenge.
            type="text"
            placeholder="death date"
            className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink"
          />
          {errors.death_date && <p className="normal-case text-red-600">{errors.death_date.message}</p>}
        </label>
        <label className="flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
          Description
          <input {...register("description", { setValueAs: emptyStringToNull })} type="text" placeholder="Description" className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink" />
          {errors.description && <p className="normal-case text-red-600">{errors.description.message}</p>}
        </label>
        <label className="flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
          Gender
          <input {...register("gender", { setValueAs: emptyStringToNull })} type="text" placeholder="Gender" className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink" />
          {errors.gender && <p className="normal-case text-red-600">{errors.gender.message}</p>}
        </label>
        <label className="flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
          Nationality
          <input {...register("nationality", { setValueAs: emptyStringToNull })} type="text" placeholder="Nationality" className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink" />
          {errors.nationality && <p className="normal-case text-red-600">{errors.nationality.message}</p>}
        </label>
        {/* Nyt felt til image URL både gældende for add person og edit person */}
        <label className="flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
          Image URL
          <input {...register("image", { setValueAs: emptyStringToNull })} type="text" placeholder="Image URL" className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink" />
          {errors.image && <p className="normal-case text-red-600">{errors.image.message}</p>}
        </label>
      </div>
      <button type="submit" disabled={isSubmitting} className="self-end font-mono text-xs uppercase tracking-wide border border-ink px-4 py-2 hover:bg-ink hover:text-white disabled:opacity-30">
        {isSubmitting ? "Submitting..." : "Submit"}
      </button>
      {errors.root && <p className="font-mono text-xs text-red-600">{errors.root.message}</p>}
    </form>
  );
}
