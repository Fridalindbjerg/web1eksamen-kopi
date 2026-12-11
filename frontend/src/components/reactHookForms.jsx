import React from "react";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { z } from "zod";

const schema = z.object({
  name: z.string().min(1, { message: "Name is required" }),
  birthday: z.string().min(1, { message: "Birthday is required" }),
});

export default function ReactHookForms() {
  const {
    register,
    handleSubmit,
    setError,
    formState: { errors, isSubmitting },
  } = useForm({
    defaultValues: {
      name: "",
      birthday: "",
    },
    resolver: zodResolver(schema),
  });

  const onSubmit = async (data) => {
    try {
      await new Promise((resolve) => setTimeout(resolve, 2000));
      console.log(data);
      throw new Error("Simulated error");
    } catch (error) {
      setError("root", { message: "An error occurred" });
    }
  };
  return (
    <form onSubmit={handleSubmit(onSubmit)}>
      <input {...register("name")} type="text" />
      {errors.name && <p>{errors.name.message}</p>}
      <input {...register("birthday")} type="text" />
      {errors.birthday && <p>{errors.birthday.message}</p>}
      <button type="submit" disabled={isSubmitting}>
        {isSubmitting ? "Submitting..." : "Submit"}
      </button>
    </form>
  );
}
