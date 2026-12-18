import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { z } from "zod";
import { useState, useEffect } from "react";

const schema = z.object({
  type: z.enum(["roles", "genres"]),

  name: z.string().trim().min(1).max(100),
});

//Et tomt inputfelt giver aldrig null. derfor laver vi en funktion, der konverterer tomme strenge til null, så vi kan sende det til backend.
function emptyStringToNull(value) {
  if (value === "") {
    return null;
  } else {
    return value;
  }
}

export default function FormHome({ onSaved }) {
  const [form, setForm] = useState(false);

  const {
    register,
    handleSubmit,
    setError,
    formState: { errors, isSubmitting },
  } = useForm({
    resolver: zodResolver(schema),
  });
  const onSubmit = async (data) => {
    const url = `http://localhost:3000/${data.type}`;

    const method = "POST";
    try {
      const response = await fetch(url, {
        method: method,
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ name: data.name }),
      });
      const post = await response.json();
      console.log(post, "post works");
      if (!response.ok) {
        throw new Error(`${post.message}`);
      }
    } catch (error) {
      setError("root", { message: `${error.message}` });
    }
  };

  return (
    <>
      <button
        type="text"
        onClick={() => setForm(true)}
        className="self-end font-mono text-xs uppercase tracking-wide border border-ink px-4 py-2 hover:bg-ink hover:text-white disabled:opacity-30"
      >
        Add +
      </button>
      {form && (
        <div className="fixed inset-0 z-50 bg-ink/60 flex items-center justify-center p-4 md:p-8">
          <div className="bg-white w-full max-w-2xl max-h-full overflow-y-auto border border-ink">
            {/* Top: navn og luk (navigationslinje-ish) */}
            <div className="sticky top-0 bg-white flex items-baseline justify-between gap-6 border-b border-ink px-6 py-4 font-mono text-xs uppercase tracking-wide">
              <p>Add a role or a genre</p>
              <button
                onClick={() => setForm(false)}
                className="uppercase hover:underline"
              >
                Close ×
              </button>
            </div>
            <form
              className="flex flex-col gap-6 p-6"
              onSubmit={handleSubmit(onSubmit)}
            >
              <div className="flex flex-col sm:flex-row sm:items-end gap-4">
                <label className="flex-1 min-w-0 flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
                  Name
                  <input
                    {...register("name")}
                    type="text"
                    placeholder="Name"
                    className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink"
                  />
                </label>
                <label className="flex-1 min-w-0 flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
                  Type
                  <select
                    {...register("type")}
                    className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink"
                  >
                    <option value="genres">Genre</option>
                    <option value="roles">Role</option>
                  </select>
                </label>
                <button
                  type="submit"
                  disabled={isSubmitting}
                  onClick={() => setForm(false)}
                  className="font-mono text-xs uppercase tracking-wide border border-ink px-4 py-2 hover:bg-ink hover:text-white disabled:opacity-30"
                >
                  {isSubmitting ? "Submitting..." : "Submit"}
                </button>
              </div>
              {errors.name && (
                <p className="font-mono text-xs normal-case text-red-600">
                  {errors.name.message}
                </p>
              )}
              {errors.root && (
                <p className="font-mono text-xs text-red-600">
                  {errors.root.message}
                </p>
              )}
            </form>
          </div>
        </div>
      )}
    </>
  );
}
