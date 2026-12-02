-- Document types can be unique per employee (allowMultiple = false) or allow several documents (default, true).
ALTER TABLE "document_types" ADD COLUMN "allowMultiple" BOOLEAN NOT NULL DEFAULT true;
