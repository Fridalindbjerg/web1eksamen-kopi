import React from "react";

export default function addPerson() {
  return (
    <div className="fixed inset-0 z-50 bg-ink/60 flex items-center justify-center p-4 md:p-8">
      <div className="bg-white w-full max-w-2xl max-h-full overflow-y-auto border border-ink">
        {/* Top: titel og luk */}
        <div className="sticky top-0 bg-white flex items-baseline justify-between gap-6 border-b border-ink px-6 py-4 font-mono text-xs uppercase tracking-wide">
          <p>Add a movie</p>
          <button
            onClick={() => setIsEditing(false)}
            className="uppercase hover:underline"
          >
            Close ×
          </button>
        </div>

        {/* 01 Details / formMovie */}
        <section className="px-6 py-8 border-b border-ink/30">
          <h2 className="font-mono text-xs uppercase tracking-wide mb-6">
            01 / Details
          </h2>
          <FormMovie onSaved={handleMovieAdded} />
        </section>
      </div>
    </div>
  );
}
