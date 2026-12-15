# Landing en español: *Aventuras en el tablero*

Landing page del libro *Aventuras en el tablero: la historia de un peón* (Enriqueta Muñiz, prólogo del GM Oscar Panno). Es un **sitio independiente**: HTML y CSS, sin JavaScript ni dependencias, pensado para publicarse con **GitHub Pages**. Las versiones en inglés y en portugués son otras landings independientes (`Sitio-Web/EN`, `Sitio-Web/PT`).

## Estructura

| Archivo | Contenido |
|---|---|
| `index.html` | La landing |
| `img/` | Portada, ilustraciones e imagen para redes (1200×630) |
| `llms.txt` | Resumen en texto plano para agentes de IA |
| `robots.txt` | Permisos para buscadores y rastreadores de IA |
| `sitemap.xml` | Mapa del sitio |
| `404.html` | Página de error |
| `.nojekyll` | Le indica a GitHub Pages que publique los archivos tal cual, sin procesarlos con Jekyll |
| `.gitignore` | Excluye archivos de sistema (desktop.ini, Thumbs.db) |

## Enlaces y dominio

- **Enlaces internos e imágenes: todos relativos** (`img/…`, `#seccion`). El sitio funciona igual en un dominio propio, en `usuario.github.io/repositorio/` o abierto desde la carpeta.
- **URLs absolutas solo donde son obligatorias** (canonical, hreflang, Open Graph, JSON-LD, sitemap, robots y llms.txt). Todas usan **https://libro.ajedrezconpanno.com**. Para cambiar el dominio, ejecutar desde la carpeta `OUTPUT`:

```powershell
.\Herramientas\configurar-dominio.ps1 -Idioma ES -Nuevo "https://usuario.github.io/aventuras-en-el-tablero"
```

## Publicar

1. Subir el contenido de esta carpeta (no la carpeta en sí) a la raíz de un repositorio de GitHub.
2. En el repositorio, ir a **Settings → Pages → Build and deployment → Deploy from a branch** y elegir `main` / `(root)`.
3. Opcional: en **Custom domain**, poner `libro.ajedrezconpanno.com`, crear en el DNS un registro `CNAME libro → usuario.github.io` y activar **Enforce HTTPS**.

La guía completa está en `OUTPUT/Informes/informe-SEO-GEO-ES.pdf`, sección «Publicar con GitHub».
