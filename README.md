# Landing pages de *Aventuras en el tablero*

Landing pages del libro *Aventuras en el tablero: la historia de un peón* (Enriqueta Muñiz, prólogo del GM Oscar Panno, ilustraciones de Mariano Prato), una por idioma. Cada landing es un **sitio independiente**: HTML y CSS, sin JavaScript ni dependencias, pensado para publicarse con **GitHub Pages**.

## Las tres landings

| Idioma | Carpeta | Libro | Dirección | Estado |
|---|---|---|---|---|
| Español | `ES/` | *Aventuras en el tablero: la historia de un peón* | https://carlos-cattaneo.github.io/Teachess-Books-Landing/ | Publicada |
| Inglés | `EN/` | *The Amazing Adventures of a Chess Pawn* | A definir | Próximamente |
| Portugués | `PT/` | *Aventuras no tabuleiro: a história de um peão* | A definir | Próximamente |

Cuando estén publicadas las tres, cada una enlaza a las otras dos (`hreflang` y pie de página) con su URL completa, porque son sitios distintos. En `ES/index.html` esos enlaces están preparados y marcados con «ACTIVAR».

## Estructura del repositorio

| Ruta | Contenido |
|---|---|
| `ES/`, `EN/`, `PT/` | Una landing por idioma (estructura de cada una, abajo) |
| `Informes/_fuente/` | HTML fuente de los informes de marketing y SEO/GEO. Los PDF se generan fuera del repositorio, en `C:\Proyectos\Teachess` |
| `Herramientas/configurar-dominio.ps1` | Cambia el dominio en todas las URLs absolutas de una landing |
| `Plan.html` | Plan y estado del proyecto |

Cada carpeta de landing tiene la misma estructura:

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

- **Enlaces internos e imágenes: todos relativos** (`img/…`, `#seccion`). Cada landing funciona igual en un dominio propio, en `usuario.github.io/repositorio/` o abierta desde la carpeta.
- **URLs absolutas solo donde son obligatorias** (canonical, hreflang, Open Graph, JSON-LD, sitemap, robots y llms.txt). En ES usan **https://carlos-cattaneo.github.io/Teachess-Books-Landing**. Para cambiar el dominio de una landing, ejecutar desde la raíz del repositorio:

```powershell
.\Herramientas\configurar-dominio.ps1 -Idioma ES -Nuevo "https://libro.ajedrezconpanno.com"
```

## Publicar

Un repositorio publica **un solo sitio** en GitHub Pages, y *Deploy from a branch* solo publica desde la raíz o desde `/docs`.

- **ES:** un flujo de **GitHub Actions** publica solo `ES/` como raíz del sitio.
  1. El flujo ya está en `.github/workflows/pages-es.yml`: publica `ES/` en cada push a `main` que la modifique, o a mano desde la pestaña *Actions*.
  2. En el repositorio: **Settings → Pages → Build and deployment → Source: GitHub Actions**. En el plan gratuito, Pages requiere que el repositorio sea **público** (ya lo es; Pages está activo).
  3. Opcional, más adelante: para usar un dominio propio (por ejemplo `libro.ajedrezconpanno.com`), ponerlo en **Custom domain**, crear en el DNS un registro `CNAME libro → carlos-cattaneo.github.io`, activar **Enforce HTTPS** y correr `configurar-dominio.ps1` con el dominio nuevo. Con dominio propio, `robots.txt` y `llms.txt` quedan en la raíz del dominio, donde los buscan los robots (en `github.io/Teachess-Books-Landing/` no se leen; el sitemap se envía a mano en Search Console).
- **EN y PT:** necesitan su propio sitio: un repositorio aparte por landing, o un servicio que permita varios sitios desde un repositorio (por ejemplo, Cloudflare Pages o Netlify).

La guía completa está en el informe SEO/GEO (fuente: `Informes/_fuente/informe-SEO-GEO-ES.html`; PDF: `C:\Proyectos\Teachess\informe-SEO-GEO-ES.pdf`), sección «Publicar con GitHub».
