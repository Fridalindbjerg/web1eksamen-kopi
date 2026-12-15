import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { z } from "zod";
import { useState, useEffect } from "react";

const schema = z.object({
  person_id: z.coerce.number().int().positive(),
  role_id: z.coerce.number().int().positive(),
});

export default function AddCast({ movieId, onAdded }) {
  const [roles, setRoles] = useState([]);
  const [persons, setPersons] = useState([]);
  const {
    register,
    handleSubmit,
    setError,
    formState: { errors, isSubmitting },
  } = useForm({ resolver: zodResolver(schema) });

  useEffect(() => {
    async function fetchPersonsAndRoles() {
      try {
        const [personsResponse, rolesResponse] = await Promise.all([
          fetch("http://localhost:3000/persons"),
          fetch("http://localhost:3000/roles"),
        ]);
        if (!personsResponse.ok || !rolesResponse.ok) {
          throw new Error("Could not fetch persons or roles.");
        }
        const [personsData, rolesData] = await Promise.all([
          personsResponse.json(),
          rolesResponse.json(),
        ]);
        setRoles(rolesData);
        setPersons(personsData);
      } catch (error) {
        setError("root", { message: "Could not fetch persons and roles." });
        console.error(
          "Error occurred while fetching perons and roles:",
          error.message,
        );
      }
    }

    fetchPersonsAndRoles();
  }, []);
  const onSubmit = async (data) => {
    try {
      const response = await fetch(
        // RETTET: persons.person_id → data.person_id og persons.role_id → data.role_id
        // persons er hele listen til dropdown'en. Det brugeren har valgt, ligger i data.
        `http://localhost:3000/movies/${movieId}/persons/${data.person_id}/roles/${data.role_id}`,
        {
          method: "PUT",
        },
      );

      // RETTET: tjek response.ok FØR body læses (samme mønster som resten af projektet)
      if (!response.ok) {
        // body læses kun ved fejl, fordi det er dér, fejlbeskeden ligger
        const errorData = await response.json();
        throw new Error(errorData.message);
      }

      // RETTET: ingen newMovie og intet argument.
      // onAdded er fetchMovie fra MovieDetail, og den henter selv filmen igen (løsning A)
      onAdded();
    } catch (error) {
      setError("root", { message: error.message });
    }
  };
  return (
    <form onSubmit={handleSubmit(onSubmit)}>
      <select {...register("role_id")}>
        <option value="">Select a role</option>
        {roles.map((role) => (
          <option key={role.id} value={role.id}>
            {role.name}
          </option>
        ))}
      </select>
      <select {...register("person_id")}>
        <option value="">Select a person</option>
        {persons.map((person) => (
          <option key={person.id} value={person.id}>
            {person.name}
          </option>
        ))}
      </select>

      <button type="submit" disabled={isSubmitting}>
        {isSubmitting ? "Submitting..." : "Submit"}
      </button>
      {errors.root && <p>{errors.root.message}</p>}
    </form>
  );
}
