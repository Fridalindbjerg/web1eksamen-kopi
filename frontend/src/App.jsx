import { Outlet } from "react-router";
import Header from "./components/header.jsx";

export default function App() {
  return (
    <div className="page-grid min-h-screen grid-rows-[auto_1fr_auto] bg-paper text-ink">
      <Header />

      <main className="content flex flex-col gap-24 py-16">
        {" "}
        <Outlet />
      </main>
      <footer className="content py-6 flex justify-between font-mono text-xs uppercase">
        <span>Nordic Film ®</span>
        <span>© 2026</span>
      </footer>
    </div>
  );
}
