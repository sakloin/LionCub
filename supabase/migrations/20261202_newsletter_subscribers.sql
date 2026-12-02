-- Tabla de suscriptores al newsletter
CREATE TABLE IF NOT EXISTS newsletter_subscribers (
  id         uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  email      text NOT NULL UNIQUE,
  created_at timestamptz NOT NULL DEFAULT now()
);

-- RLS: anon puede insertar; solo admin puede leer (mismo patrón que orders/purchases)
ALTER TABLE newsletter_subscribers ENABLE ROW LEVEL SECURITY;

CREATE POLICY "anon puede suscribirse"
  ON newsletter_subscribers
  FOR INSERT
  TO anon
  WITH CHECK (true);

CREATE POLICY "solo admin puede leer suscriptores"
  ON newsletter_subscribers
  FOR SELECT
  TO authenticated
  USING (public.is_admin());
