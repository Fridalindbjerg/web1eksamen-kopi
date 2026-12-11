import React from "react";
import { useForm } from "react-hook-form";

export default function reactHookForms() {
  const form = useForm();
  return (
    <form>
      <input type="text" />
      <input type="text" />
      <button type="submit"> submit</button>
    </form>
  );
}
