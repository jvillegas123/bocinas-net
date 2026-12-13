# Bocinas.net

Sitio estático en español de México con guías, comparativas y reseñas orientativas de bocinas, pensado para monetizar con Google AdSense y Amazon Afiliados. Jesus sí tiene cuenta de Amazon Afiliados, con ID de seguimiento `bocinasnet0a-20` y sitio registrado `https://bocinas.net`.

**Recomendación principal:** contenedor Docker con nginx en Coolify, en el VPS `srv1.randomweb.cloud`. No usar hosting compartido de Hostinger ni instalación manual fuera de Docker. El sitio estático es más rápido, seguro y simple para AdSense que WordPress: no hay base de datos, plugins ni panel que actualizar.

- Dominio: `bocinas.net` y `www.bocinas.net` (DNS ya apunta al VPS, según Jesus)
- AdSense: cuenta creada, ID de editor `pub-6857941684226557`
- Amazon Afiliados: cuenta activa, tag `bocinasnet0a-20`, sitio registrado `https://bocinas.net`
- `ads.txt` ya incluido con esa línea de editor
- Sin precios vigentes inventados: las guías llevan botones "Ver en Amazon" con enlaces de búsqueda de Amazon México y tag `bocinasnet0a-20`, y piden verificar precio y disponibilidad en Amazon antes de comprar

## Estructura

```text
bocinas-net/
├── index.html                         Inicio
├── assets/style.css                   CSS compartido, responsive, tema oscuro audio
├── mejores-bocinas-bluetooth-baratas/index.html
├── bocinas-para-fiesta-con-buen-bajo/index.html
├── bocinas-portatiles-contra-agua/index.html
├── bocinas-para-tv-barras-de-sonido/index.html
├── como-elegir-una-bocina/index.html
├── bocinas-jbl-vs-bose-vs-sony/index.html
├── bocinas-pequenas-para-cuarto/index.html
├── bocinas-para-exteriores-y-alberca/index.html
├── bocinas-con-microfono-para-karaoke/index.html
├── bocinas-recargables-larga-duracion/index.html
├── acerca-de.html
├── contacto.html                      Formulario visual sin backend
├── politica-de-privacidad.html        Incluye cookies de AdSense, analítica y enlaces de afiliado de Amazon
├── aviso-de-afiliados.html            Aviso del Programa de Afiliados de Amazon
├── ads.txt
├── robots.txt
├── sitemap.xml
├── Dockerfile                         nginx:1.27-alpine
├── docker-compose.yml                 Compatible con Coolify
├── nginx.conf                         URLs limpias, cache, headers de seguridad
└── .dockerignore
```

Cada artículo incluye: introducción, tabla comparativa por tipo/línea conocida sin precios inventados, pros y contras, para quién conviene, guía de compra, checklist antes de pagar y preguntas frecuentes con datos estructurados FAQ. El texto está escrito como guía de compra basada en características; **no afirma pruebas físicas** de productos.

## Monetización

Monetización: **Google AdSense + Amazon Afiliados**.

- AdSense: ID de editor `pub-6857941684226557`, `ads.txt` incluido. Falta conectar el sitio y pedir revisión cuando esté desplegado con SSL.
- Amazon Afiliados: botones "Ver en Amazon" en los 10 artículos, con enlaces de búsqueda específicos de Amazon México en formato `https://www.amazon.com.mx/s?k=<búsqueda>&tag=bocinasnet0a-20`, `rel="nofollow sponsored noopener"` y `target="_blank"`.
- Cada artículo lleva aviso visible de afiliados cerca del inicio y antes de los botones, y existe `aviso-de-afiliados.html` enlazada en navegación y footer, con la leyenda "Como Afiliado de Amazon, gano con las compras que califican".
- **Pendiente de Jesus:** completar la información fiscal en Amazon Afiliados; Amazon advierte que hasta hacerlo no podrá pagar las comisiones.
- Mercado Libre: no por ahora. No hay botones ni enlaces de Mercado Libre en el sitio.

## Despliegue en Coolify con Docker

### Opción A: Docker Compose en Coolify (recomendada)

1. Sube esta carpeta a un repositorio Git (GitHub/GitLab) que Coolify pueda leer, o usa el método de repositorio que ya uses en tu Coolify.
2. En Coolify, entra a tu proyecto y crea un recurso nuevo: **+ New Resource → Docker Compose**.
3. Conecta el repositorio y la rama donde está `bocinas-net`.
4. Indica la ruta del compose: `docker-compose.yml` (si el repo es solo este sitio, va en la raíz; si es subcarpeta, usa `bocinas-net/docker-compose.yml` y contexto `bocinas-net`).
5. En el servicio `web`, configura los dominios:
   - `https://bocinas.net`
   - `https://www.bocinas.net`
6. Puerto expuesto del contenedor: **80**. No publiques un puerto fijo del host; Coolify/Traefik enruta el dominio al puerto 80 interno.
7. Guarda y pulsa **Deploy**.
8. Coolify genera el certificado SSL con **Let's Encrypt** automáticamente para ambos dominios, siempre que el DNS de `bocinas.net` y `www.bocinas.net` apunte al VPS `srv1.randomweb.cloud` y los puertos 80/443 del VPS estén abiertos.
9. Verifica en el navegador:
   - `https://bocinas.net/`
   - `https://www.bocinas.net/`
   - `https://bocinas.net/ads.txt` debe mostrar: `google.com, pub-6857941684226557, DIRECT, f08c47fec0942fa0`
   - `https://bocinas.net/robots.txt`
   - `https://bocinas.net/sitemap.xml`
   - Una guía, por ejemplo `https://bocinas.net/como-elegir-una-bocina/`

### Opción B: Dockerfile en Coolify

1. **+ New Resource → Dockerfile** (o aplicación desde repositorio con build pack Dockerfile).
2. Repositorio y rama con esta carpeta; Dockerfile en la raíz del contexto.
3. Dominios: `https://bocinas.net` y `https://www.bocinas.net`.
4. Puerto: **80**.
5. Deploy. Coolify/Traefik emite el SSL de Let's Encrypt.

### Probar local con Docker (opcional)

```bash
cd bocinas-net
docker compose up --build
# abre http://localhost:8080 solo si agregas temporalmente ports: ["8080:80"]
```

El `docker-compose.yml` entregado usa `expose: 80` pensado para Coolify/Traefik, sin puerto fijo del host.

## Siguientes pasos para AdSense

La cuenta de AdSense ya está creada (`pub-6857941684226557`) y el perfil de pagos persona física confirmado. Falta conectar el sitio:

1. Despliega el sitio en Coolify y confirma que `https://bocinas.net` carga con SSL válido.
2. Confirma que `https://bocinas.net/ads.txt` responde con la línea de editor.
3. En AdSense: **Sitios → Agregar sitio → `bocinas.net`**.
4. Google te dará un método de verificación/código de anuncios. Pega el código que te entregue en el `<head>` de las páginas; en los HTML quedó un comentario marcador:
   `<!-- AdSense: pega aqui el codigo de verificacion/anuncios cuando Google lo entregue. Editor: pub-6857941684226557 -->`
5. Solicita la revisión del sitio y espera la respuesta de Google. No hagas clic en tus propios anuncios ni pidas clics.
6. Cuando apruebe, activa anuncios automáticos o bloques manuales y revisa que no tapen botones ni texto en móvil.
7. Da de alta el sitio en Google Search Console y envía `https://bocinas.net/sitemap.xml`.

Antes de pedir revisión conviene: decidir correo público de contacto y conectar el formulario, y agregar fotos propias o imágenes con licencia si se quieren ilustrar productos. No usar fotos de tiendas o marcas sin permiso.

## Alternativa WordPress en Coolify (solo si fuera necesario)

No se recomienda para esta primera versión: WordPress suma base de datos, plugins, actualizaciones y superficie de ataque. Si Jesus lo pidiera después, en Coolify se desplegaría también con Docker Compose, por ejemplo WordPress + MariaDB con volúmenes persistentes:

```yaml
services:
  wordpress:
    image: wordpress:latest
    restart: unless-stopped
    environment:
      WORDPRESS_DB_HOST: db
      WORDPRESS_DB_NAME: wordpress
      WORDPRESS_DB_USER: wordpress
      WORDPRESS_DB_PASSWORD: ${WORDPRESS_DB_PASSWORD}
    volumes:
      - wordpress_data:/var/www/html
    expose:
      - "80"
    depends_on:
      - db
  db:
    image: mariadb:11
    restart: unless-stopped
    environment:
      MARIADB_DATABASE: wordpress
      MARIADB_USER: wordpress
      MARIADB_PASSWORD: ${WORDPRESS_DB_PASSWORD}
      MARIADB_ROOT_PASSWORD: ${MARIADB_ROOT_PASSWORD}
    volumes:
      - db_data:/var/lib/mysql
volumes:
  wordpress_data:
  db_data:
```

En Coolify se asignarían los mismos dominios `bocinas.net` / `www.bocinas.net` al servicio `wordpress`, puerto 80, SSL Let's Encrypt automático y secretos en variables de entorno de Coolify, nunca en el repositorio.

## Qué falta decidir

- Completar la información fiscal en Amazon Afiliados para poder cobrar comisiones. Mercado Libre queda fuera por ahora.
- Correo público de contacto y backend del formulario (hoy es visual, sin backend, y no publica `jesvillag@gmail.com`).
- Si se agregan imágenes propias/con licencia por artículo.
- Repositorio Git desde el que Coolify desplegará, o si se sube la carpeta por otro método que ya use Jesus.
- Confirmar en Hostinger/DNS que `bocinas.net` y `www` apuntan al VPS y si se activa renovación automática del dominio (vence 2027-06-16, renovación desactivada según revisión previa).

## Rediseño visual (2026-12-13)
- Inicio completo con hero fotográfico, chips por uso, categorías con foto, guías destacadas con imagen, sección por uso, comparativa/CTA a Amazon, FAQ y datos estructurados WebSite/ItemList.
- 4 imágenes WebP sin marcas en `assets/img/`: hero-bocinas.webp (83 KB), bocina-fiesta.webp (93 KB), bocina-alberca.webp (116 KB), barra-sonido-tv.webp (65 KB), 1400×933, reutilizadas con recortes CSS en las 10 guías como imagen principal.
- Cada guía tiene imagen principal con alt SEO, Open Graph/Twitter image y guías relacionadas al final.

## Expansion nocturna 2026-12-13
- 30 paginas HTML totales: 10 guias originales, 15 paginas nuevas (marcas, JBL, Bose, Sony, Soundcore, Steren/Kaiser/Fussion/Xiaomi/Tronsmart, presupuesto, grandes para fiesta, inteligentes Alexa/Google, negocio, 3 comparativas modelo vs modelo, glosario y catalogo buscable) y 5 paginas base.
- Catalogo con 54 modelos/lineas, buscador JS y filtros por marca y uso.
- 8 fotos WebP propias sin marcas en assets/img (4 previas + karaoke, inteligente, escritorio, negocio).
- 177 enlaces Amazon con tag=bocinasnet0a-20, aviso de afiliados visible, sin precios inventados.
- Marcador AdSense pub-6857941684226557 en el head de las 30 paginas; pegar codigo de Google y pedir revision tras desplegar con SSL.
- Validado: sin enlaces internos faltantes, sitemap XML con 30 URLs, servidor local 200 en inicio/catalogo/marcas/ads.txt/sitemap/imagenes.
