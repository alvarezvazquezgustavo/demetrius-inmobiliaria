// =========================================================
//  Demetrius Grupo Inmobiliario — programa de Cloudflare (Workers)
//  Lo publica Cloudflare junto con el sitio (wrangler.jsonc). No se sirve como archivo.
//  Solo corre en dos casos; todo lo demás lo entrega Cloudflare directo, sin pasar por aquí:
//   1) Videos (.MP4): Cloudflare entrega el archivo completo aunque el navegador pida un
//      pedazo, y Safari (iPhone, iPad y Mac) no reproduce un video si no se lo dan por
//      partes (respuesta 206). Aquí se corta el pedazo que pide.
//   2) Direcciones que no son un archivo: con "html_handling": "none" Cloudflare no busca
//      el index.html de una carpeta ("/" y "/panel/"). Aquí se busca; si tampoco existe,
//      Cloudflare responde con 404.html y estado 404.
//  No usa datos personales, llaves ni servicios externos.
// =========================================================

const CACHE_VIDEO = 'public, max-age=604800, stale-while-revalidate=86400';

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (/\.mp4$/i.test(url.pathname)) return entregarVideo(request, env);

    if (url.pathname.endsWith('/')) {
      const indice = new URL(url.pathname + 'index.html' + url.search, url);
      const pagina = await env.ASSETS.fetch(new Request(indice, request));
      if (pagina.status !== 404) return pagina;
    }
    // Archivo inexistente: Cloudflare responde con 404.html (not_found_handling).
    return env.ASSETS.fetch(request);
  },
};

async function entregarVideo(request, env) {
  const archivo = await env.ASSETS.fetch(request);
  const rango = request.headers.get('Range');

  // Solo se recorta una respuesta completa (200) a un GET que pide un pedazo del mismo
  // archivo. Lo demás (304, 404, HEAD, un 206 si algún día Cloudflare ya lo hace solo)
  // pasa igual, avisando que se aceptan pedazos.
  if (archivo.status !== 200 || request.method !== 'GET' || !rango || !mismoArchivo(request, archivo)) {
    return responder(archivo, archivo.body, archivo.status);
  }

  const datos = await archivo.arrayBuffer();
  const total = datos.byteLength;
  const pedazo = leerRango(rango, total);

  // Un rango que no se entiende (o varios a la vez) se ignora: va el video completo.
  if (pedazo === null) return responder(archivo, datos, 200);

  if (pedazo === false) {
    return new Response(null, {
      status: 416,
      headers: { 'Content-Range': `bytes */${total}`, 'Accept-Ranges': 'bytes' },
    });
  }

  const [inicio, fin] = pedazo;
  const respuesta = responder(archivo, datos.slice(inicio, fin + 1), 206);
  respuesta.headers.set('Content-Range', `bytes ${inicio}-${fin}/${total}`);
  return respuesta;
}

// Si el navegador manda If-Range y el archivo cambió, se entrega completo.
function mismoArchivo(request, archivo) {
  const siRango = request.headers.get('If-Range');
  if (!siRango) return true;
  const etag = archivo.headers.get('ETag');
  return Boolean(etag) && !etag.startsWith('W/') && siRango === etag;
}

// "bytes=inicio-fin", "bytes=inicio-" o "bytes=-últimos".
// Devuelve [inicio, fin], null (se ignora el rango) o false (fuera del archivo: 416).
function leerRango(rango, total) {
  const partes = /^bytes=(\d*)-(\d*)$/.exec(rango.trim());
  if (!partes || (partes[1] === '' && partes[2] === '')) return null;

  let inicio;
  let fin;
  if (partes[1] === '') {
    const ultimos = Number(partes[2]);
    if (ultimos === 0) return false;
    inicio = Math.max(total - ultimos, 0);
    fin = total - 1;
  } else {
    inicio = Number(partes[1]);
    if (partes[2] !== '' && Number(partes[2]) < inicio) return null;
    fin = partes[2] === '' ? total - 1 : Math.min(Number(partes[2]), total - 1);
  }
  if (total === 0 || inicio >= total) return false;
  return [inicio, fin];
}

// Copia las cabeceras que puso Cloudflare (incluidas las de _headers) y agrega las del video.
function responder(archivo, cuerpo, estado) {
  const cabeceras = new Headers(archivo.headers);
  cabeceras.set('Accept-Ranges', 'bytes');
  if (estado === 200 || estado === 206) {
    cabeceras.set('Content-Type', 'video/mp4');
    cabeceras.set('Cache-Control', CACHE_VIDEO);
  }
  if (cuerpo instanceof ArrayBuffer) {
    cabeceras.delete('Content-Encoding');
    cabeceras.set('Content-Length', String(cuerpo.byteLength));
  }
  return new Response(cuerpo, { status: estado, headers: cabeceras });
}
