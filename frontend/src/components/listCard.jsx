import { Link } from "react-router";

// Vandret kort til listesider: billede til venstre, tekst til højre.
// details er et array af små info-tekster, fx [year, director, genre].
export default function ListCard({ to, image, fallback, title, details, description }) {
  return (
    <Link to={to} className="group flex gap-6 border-b border-ink py-6">
      <div className="w-28 md:w-36 shrink-0 aspect-2/3 bg-mist overflow-hidden">
        <img
          src={image || fallback}
          alt={title}
          className="w-full h-full object-cover grayscale group-hover:grayscale-0 transition duration-400"
        />
      </div>

      <div className="flex flex-col gap-3">
        {/* <h2 className="text-xl mb-0">{title}</h2> */}
        <h2 className="text-xl mb-0 tracking-normal group-hover:tracking-wide transition-all duration-200">{title}</h2>

        <ul className="flex flex-wrap gap-x-6 gap-y-1 font-mono text-xs uppercase text-ink/60">
          {details.map((detail) => (
            <li key={detail}>{detail}</li>
          ))}
        </ul>

        <p className="text-sm line-clamp-3 max-w-prose">{description}</p>
      </div>
    </Link>
  );
}
