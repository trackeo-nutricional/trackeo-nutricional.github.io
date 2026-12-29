# Trackeo nutricional

App web de nutrición deportiva: macros, fotos de comidas con IA, base de alimentos con recetas y productos chilenos, informes (pliegues, bioimpedancia), guía personalizada, proyección de peso y % de grasa.

- **Hosting:** GitHub Pages (gratis)
- **Usuarios y datos:** Supabase (plan gratuito), cada usuario ve solo sus datos
- **IA:** Gemini de Google con la clave gratuita de cada usuario (se guarda solo en su dispositivo)

## Puesta en marcha

1. **Supabase**
   - Crea un proyecto y abre **SQL Editor → New query**. Pega el contenido de `supabase.sql` y toca **Run**.
   - En **Authentication → Sign In / Providers → Email**, desactiva **Confirm email**.
   - En **Project Settings → API**, copia la *Project URL* y la clave *anon/publishable*.
2. **Configura la app:** `index.html` ya trae la URL y la clave publishable del proyecto en `window.TRACKEO_CONFIG`. Si cambias de proyecto, reemplázalas ahí.
3. **GitHub Pages:** en el repositorio, **Settings → Pages → Build and deployment → Deploy from a branch**, elige `main` y la carpeta `/ (root)`. En un par de minutos queda en `https://<usuario>.github.io/<repo>/`.
4. **Cada usuario:** crea su cuenta en la app y pega su clave gratis de Gemini (https://aistudio.google.com/apikey) cuando la app la pida. Se puede cambiar en **Ajustes**.

## Notas

- La clave *anon* de Supabase es pública por diseño; la seguridad la dan las políticas RLS de `supabase.sql`. Nunca pongas la clave *service_role* en la app.
- Con el plan gratuito de Gemini, Google puede usar el contenido enviado para mejorar sus productos. La app lo avisa al pedir la clave.
- Los proyectos gratuitos de Supabase se pausan tras una semana sin uso; se reactivan desde el panel.
