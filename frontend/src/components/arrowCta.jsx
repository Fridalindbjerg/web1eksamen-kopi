import { Link } from "react-router";

//cta btn med lille tekst og pil
export default function ArrowCta({ to, children, className = "" }) {
  return (
    <Link
      to={to}
      className={`group inline-flex items-center gap-2 font-mono text-[11px] uppercase hover:underline underline-offset-4 ${className}`}
    >
      {children}
      <span className="transition-transform group-hover:translate-x-1">→</span>
    </Link>
  );
}
