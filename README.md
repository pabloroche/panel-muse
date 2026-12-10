# Panel Muse

Un panel bonito para la tablet (o el navegador) con tu uso de Muse de un vistazo: % semanal usado, tokens, cuenta atrás hasta el reseteo semanal, pendientes por aceptar y tus proyectos de GitHub.

Elaborado por Pablo Roche. Open source (MIT).

## Qué hace

- **Uso semanal en grande**: anillo de progreso, tokens usados / límite, tokens extra y cuenta atrás viva hasta el reseteo.
- **Tus datos**: formulario para poner tu plan, % semanal, tokens, límite y fecha de reseteo. Todo se actualiza al instante.
- **Pegar JSON**: pega tus datos de una vez. Formato (todos los campos opcionales):
  ```json
  {
    "plan": "Gratuito",
    "weeklyUsedPct": 23,
    "usedTokens": 1200000,
    "weeklyLimitTokens": 5000000,
    "extraTokens": 0,
    "resetAt": "2026-12-31T23:59"
  }
  ```
- **Por aceptar**: bandeja de cosas que esperan tu permiso (aprobar / denegar / reabrir).
- **Proyectos**: pega el enlace o `usuario/repo` de GitHub y, si el repo es público, el panel trae solo el nombre, la descripción y el último commit (API pública de GitHub, sin claves). Los repos privados se añaden a mano como tarjeta con estado y próxima acción.
- **Sin claves, sin cuentas, sin servidor**: un solo archivo `index.html`. Tus datos se guardan solo en tu navegador (localStorage) y nunca salen de él. No hay nada de nadie dentro del código: cada persona usa sus propios datos.

## Cómo poner tus datos

Muse no ofrece una API pública para consultar el uso en directo desde una web estática, así que los datos los pones tú (o los pegas en JSON) cuando quieras actualizarlos. Es un panel de control manual, no una conexión en vivo a tu cuenta de Muse.

## Desplegar en EasyPanel

1. En EasyPanel, crea un servicio desde este repo (o sube los archivos).
2. El `Dockerfile` usa nginx y sirve el panel en el puerto **80**. No hay variables de entorno.
3. Despliega y abre la URL del servicio en tu iPad / navegador. Listo.

También vale cualquier hosting estático: basta con servir `index.html`.

## Desarrollo local

```bash
docker compose up --build
# abre http://localhost:8080
```

## Licencia

MIT.
