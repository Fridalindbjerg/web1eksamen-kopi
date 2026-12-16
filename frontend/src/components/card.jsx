// import { Link } from "react-router";

// export default function Card({ to, image, fallback, title, subtitle, tag }) {
//   return (
//     <Link to={to} className="group flex flex-col gap-2">
//       <div className="aspect-2/3 bg-mist overflow-hidden">
//         <img
//           src={image || fallback}
//           alt={title}
//           className="w-full h-full object-cover grayscale group-hover:grayscale-0 transition duration-400"
//         />
//       </div>

   

//       <div className="flex flex-col gap-1">
//   <div className="flex items-start justify-between gap-2">
//       {/* conditional rendering of subtitle og tag. dvs at de kun vises hvis de findes */}
//     {/* <p className="text-sm font-medium leading-tight">{title}</p> */}
//     <p className="text-sm font-medium leading-tight tracking-normal group-hover:tracking-wide transition-all duration-200">{title}</p>
//     {tag && (
//       <span className="shrink-0 border border-ink px-2 py-0.5 font-mono text-2xs uppercase">
//         {tag}
//       </span>
//     )}
//   </div>
//   {subtitle && (
//     <p className="font-mono text-xs uppercase text-ink/60">{subtitle}</p>
//   )}
// </div>
//     </Link>
//   );
// }


import { Link } from "react-router";

export default function Card({ to, image, fallback, title, subtitle, tag, aspect = "aspect-2/3" }) {
  return (
    <Link to={to} className="group flex flex-col gap-2">
      <div className={`${aspect} bg-mist overflow-hidden`}>
        <img
          src={image || fallback}
          alt={title}
          className="w-full h-full object-cover grayscale group-hover:grayscale-0 transition duration-400"
        />
      </div>

   

      <div className="flex flex-col gap-1">
  <div className="flex items-start justify-between gap-2">
      {/* conditional rendering of subtitle og tag. dvs at de kun vises hvis de findes */}
    {/* <p className="text-sm font-medium leading-tight">{title}</p> */}
    <p className="text-sm font-medium leading-tight tracking-normal group-hover:tracking-wide transition-all duration-200">{title}</p>
    {tag && (
      <span className="shrink-0 border border-ink px-2 py-0.5 font-mono text-2xs uppercase">
        {tag}
      </span>
    )}
  </div>
  {subtitle && (
    <p className="font-mono text-xs uppercase text-ink/60">{subtitle}</p>
  )}
</div>
    </Link>
  );
}

