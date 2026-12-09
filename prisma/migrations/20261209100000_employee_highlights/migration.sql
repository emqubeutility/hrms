-- My profile sections: career journey, awards, kudos, goals, training and assets.
CREATE TABLE "employee_highlights" (
    "id" SERIAL NOT NULL,
    "employeeId" INTEGER NOT NULL,
    "kind" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "detail" TEXT,
    "tag" TEXT,
    "eventDate" DATE,
    "current" INTEGER,
    "target" INTEGER,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "employee_highlights_pkey" PRIMARY KEY ("id")
);
CREATE INDEX "employee_highlights_employeeId_kind_idx" ON "employee_highlights"("employeeId", "kind");
ALTER TABLE "employee_highlights" ADD CONSTRAINT "employee_highlights_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES "employees"("id") ON DELETE CASCADE ON UPDATE CASCADE;
