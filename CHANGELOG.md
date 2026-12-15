# Registro de cambios

> El más nuevo arriba. Formato en [`CLAUDE.md`](CLAUDE.md).

## 2026-12-15 · seguo970 (Claude) · Quitado el símbolo con estrella de las auras
**Qué:** ningún bicho lleva ya el círculo con estrella que giraba debajo, ni el que flotaba sobre la cabeza de los mejores.
**Dónde:** `ReplicatedStorage.CreatureAura` (quitada la capa `rune`).
**Probado:** creadas las auras de los 198: 0 con el símbolo, 0 errores. Visto en Play en la pasarela (puesto 157).
**Notas:** a seguo970 no le gustan los símbolos tipo ritual: no volver a ponerlos. La imagen `rune` sigue en `tools/efectos`, sin usar.
## 2026-12-15 · seguo970 (Claude) · Borde negro en todos los bichos
**Qué:** los 198 bichos llevan el mismo borde negro fino que antes solo tenían 35 (otros 4 lo tenían de color: ahora también negro).
**Dónde:** nuevo `StarterPlayerScripts.CreatureOutline` (pone un `Highlight` a los más cercanos: 120, o 20 con `PerfMode`). `DiamondServer.Looks.creatureLod` quita los `Highlight` que traían los modelos.
**Probado:** en Play con 84 bichos: 84 de 84 con borde. Gasto de los bordes en ese caso extremo: unos 3,5 ms por imagen y 1.600 dibujados más (una sola medida, Studio frenado). Sin probar en móvil.
**Notas:** Roblox enseña 255 `Highlight` a la vez como mucho. Si va justo, bajar `NORMAL`/`PERF`.

## 2026-12-15 · seguo970 (Claude) · Auras de menos a más y pasarela de bichos
**Qué:**
- Cada bicho tiene aura según lo que gana: el primero nada, y al subir se van sumando capas (motas, gas, cosas que caen, círculo en el suelo, halo, runas, cometas, rayos de luz, columna, relámpagos, galaxia…). El último las tiene todas.
- 14 estilos según el bicho (fuego, hielo, veneno, agua, rayo, vacío…); los reyes sueltan coronas.
- `/pasarela` lleva a una pasarela flotante con los 198 en orden, numerados.

**Dónde:** nuevos `ReplicatedStorage.CreatureAura`, `StarterPlayerScripts.CreatureAuras` y `DiamondServer.Pasarela`; comando en `DiamondServer.Main`; tope de partículas en `CreatureLOD`. Imágenes en `tools/efectos`.
**Probado:** en Play, mirados tramos del principio, del 40, 95, 140, 157 y del 181 al 198. Con 84 bichos de los más pesados: unas 640 partículas vivas, y las auras cuestan cerca de 1 ms de procesador y 0,4 ms de gráfica (una sola medida, Studio frenado). **No probado:** FPS reales, móvil, ni cada bicho uno a uno.
**Notas:**
- Son imágenes planas y pocas partículas grandes, no montones de partículas.
- Si hay muchos gigantes juntos, solo el mejor del grupo enseña el aura entera; si no, se veía todo blanco.
- La pasarela solo pone los bichos cercanos: con los 198 a la vez Roblox tarda minutos en dibujarlos.
## 2026-12-15 · seguo970 (Claude) · Los bichos no paran nunca de moverse
**Qué:** los bichos siguen animados a cualquier distancia mientras se vean en pantalla (antes se quedaban quietos a más de 120 studs).
**Dónde:** `StarterPlayerScripts.CreatureAnim` (quitado `MAX_DIST`; `HALF_DIST` = 120: de ahí en adelante, un frame de cada dos; `THIRD_DIST` = 300: uno de cada tres).
**Probado:** en Play con 84 bichos de los más pesados: se mueven todos los que están en pantalla, de cerca, a 120-300 studs y a 300-505 studs (84 de 84). Sin errores en consola. FPS reales sin medir.
**Notas:** los que quedan fuera de la pantalla esperan (no se ven). Las partículas y luces se siguen apagando a 90 studs (`CreatureLOD`). seguo970 quiere más adelante que los bichos desaparezcan si estás muy lejos.
## 2026-12-15 · seguo970 (Claude) · Los bichos ya no petan el juego
**Qué:**
- Los 198 bichos están «fundidos»: se ven igual y se mueven igual, pero cada uno son unas 30 piezas en vez de cientos (contando texturas, alguno pasaba de 3.000 objetos).
- Las palas de la tienda solo se animan cuando se ven (antes las 30 se animaban siempre, con la tienda cerrada).

**Dónde:** nuevo `ServerStorage.CreatureFuser` → `ServerStorage.Models.BichosFusion` (y `BichosLodFusion`). 49 `MaterialVariant` «Studs…» en `MaterialService` (la misma textura de studs). `DiamondServer.Looks` (`finalModel`, `applyStuds`, `creatureLod` pone ya el bicho completo fundido), `ReplicatedStorage.CreatureRigs` (brillo de las piezas fundidas, parpadeo), `StarterPlayerScripts.ShovelFx` (`live`). Los originales de `Models.Bichos` y `BichosLod` siguen intactos.
**Probado:** en Play con `/llenar 12` (84 bichos), antes → después:
- Instancias en el cliente: 274.847 → 119.100. Piezas con física: 51.931 → 16.312.
- Milisegundos por imagen: PrepareBound 12,7 → 6,7; Prepare 5 → 1,7; PreRender 7,6 → 5; `CreatureAnim` 4,1 → 1,35. (El «antes» es de una sola imagen y con otra cámara: sirve de orientación.)
- Huesos de animación comparados en los 198, original contra fundido: 0 diferencias y 0 errores. Fotos lado a lado de una decena, iguales.
- **No probado:** FPS reales con Studio en primer plano (desde las herramientas Studio va frenado), móvil y servidor publicado.

**Notas:**
- Si se edita un bicho en `Models.Bichos`, hay que **volver a fundirlo** o no se verá el cambio (ver `docs/ARQUITECTURA.md`).
- La primera vez que aparece un bicho tarda un poco en dibujarse (12 gigantes nuevos: unos 9 s con Studio frenado a ~15 FPS). Luego las copias salen al instante.
- Copia de los scripts de antes: `ServerStorage.CopiasSeguridad.AntesDeFundirBichos_2026-12-15`. Para volver atrás sin tocar código: renombrar `BichosFusion` y `BichosLodFusion`.
## 2026-12-02 · seguo970 (Claude) · Corona de la parcela 15 rehecha y sin rayos
**Qué:**
- La corona gigante del final de la parcela 15 ya no echa rayos de luz.
- Ahora tiene banda doble con **perlas** y **gemas engastadas**, 8 picos con punta de tres hojas y bola de gema, terciopelo dentro, dos arcos cruzados con orbe y joya arriba, y un fondo de oro con colgante.
- Está más baja (y ≈ 186) para que se vea de lado al llegar, no solo desde abajo.

**Dónde:** `ServerStorage.BiomaKit` (`G.crown` nuevo; la receta 15 lo mete en el modelo `Corona`). Se reconstruyó `Map.Lane.Plot15.Bioma` (unas 860 piezas).
**Probado:** con fotos en Edit desde la parcela 15.

## 2026-12-02 · seguo970 (Claude) · El Robux gigante ya no ilumina la duna de delante
**Qué:** el Robux dorado gigante brilla él solo (bordes de neón), pero ya no echa luz, así que la duna de oro que tiene delante ya no se ve iluminada entera.
**Dónde:** `ServerStorage.TesoroKit` (`T.vault`): sin `PointLight` en el Robux ni en su centro, y bordes `Bevel` en neón. Se reconstruyó `Map.GoldField.Tesoro`.
**Probado:** con una foto en Edit: la duna se ve normal.

## 2026-12-02 · seguo970 (Claude) · Terreno dorado: Robux gigante en vez de la puerta, sin rayos, entrada limpia
**Qué:**
- La puerta acorazada se cambia por un **Robux dorado gigante**, a la misma altura, sobre un disco morado con aro de luz.
- Detrás del Robux, la pared del fondo sube **en pico, como una montaña**, con bordes de oro y una gema en la cima.
- Se quitan los **rayos de luz** del terreno dorado.
- La parcela 15 ya no se mete en la entrada del terreno dorado: ni las rocas moradas a los lados, ni el cristal suelto de la izquierda.

**Dónde:**
- `ServerStorage.TesoroKit` (`T.vault` y `T.air`) y `Map.GoldField.Tesoro` reconstruido. El Robux es una copia escalada de `ReplicatedStorage.Assets.GoldRobux`.
- En `ServerStorage.BiomaKit`, las rocas ya no pasan del final de su parcela y se descartan los cristales gigantes que se salen. Se reconstruyó `Map.Lane.Plot15.Bioma`.

**Probado:** con fotos en Edit del fondo y de la entrada, y comprobado por código que nada de la 15 pasa de z −3036.
**Notas:** los rayos de luz de la corona de la parcela 15 siguen ahí, porque son de la 15.

## 2026-12-02 · seguo970 (Claude) · El terreno dorado, convertido en almacén de tesoros
**Qué:** el terreno dorado es ahora el bioma más espectacular, por encima de la parcela 15:
- **Paredes:** columnas de oro con estandartes rojos y morados y antorchas.
- **Encima de los muros:** cofres abiertos que brillan, lingotes, monedas, y montañas de oro por fuera.
- **Fondo:** una **puerta de cámara acorazada** gigante con corona.
- **Por arriba:** dos vigas con 6 lámparas de araña.
- **Aire:** polvo de oro cayendo y rayos de luz.

**Dónde:**
- Nuevo `ServerStorage.TesoroKit` (solo en Edit, `require(...).build()`), que construye `Map.GoldField.Tesoro` (unas 1.700 piezas).
- Nada toca el suelo que se cava: todo está anclado, sin colisión y con `CanQuery` = false.
- Copia de seguridad: `ServerStorage.CopiasSeguridad.TerrenoDorado_antes_0212`. Para volver atrás, basta con borrar `Tesoro`.

**Probado:** con fotos en Edit desde la entrada. La parte de abajo de la puerta queda detrás de las dunas de oro del terreno. No se ha probado en móvil.

## 2026-12-02 · seguo970 (Claude) · Fuera la grieta gigante del cielo (parcela 13)
**Qué:** se quita la grieta dimensional gigante del cielo de la Grieta Dimensional, con sus rocas flotantes y chispas. Se quedan los cristales del lado derecho.
**Dónde:** se borraron 48 piezas de `Map.Lane.Plot13.Bioma.Gigante`. En `ServerStorage.BiomaKit`, la receta de la 13 ya no llama a `G.rift`.
**Probado:** solo se ha comprobado por código lo que queda: los 9 cristales y su luz.

## 2026-12-02 · seguo970 (Claude) · Islas de la parcela 12 dentro de su parcela
**Qué:** las islas flotantes grandes de Islas del Cielo se metían en la parcela 11 (Templo Perdido) por los dos lados. Ahora se quedan dentro de la 12.
**Dónde:** en `ServerStorage.BiomaKit`, `G.islands` limita la posición en z de cada isla a su parcela. Se reconstruyó `Map.Lane.Plot12.Bioma`.
**Probado:** comprobado por código que todo el gigante de la 12 queda entre z −2376 y −2529 (la parcela va de −2368 a −2536).

## 2026-12-02 · seguo970 (Claude) · Fuera el bloque en diagonal de la pirámide (parcela 11)
**Qué:** se quita la «escalera» de la pirámide del Templo Perdido. Era un bloque enorme en diagonal que asomaba por encima de la pared izquierda y no se entendía.
**Dónde:** se borró `Map.Lane.Plot11.Bioma.Gigante.Escalera`. En `ServerStorage.BiomaKit`, `G.pyramid` ya no la construye.
**Probado:** con una foto en Edit: la pirámide se ve limpia por encima de la pared.

## 2026-12-02 · seguo970 (Claude) · Fuera el arco gigante de la parcela 4
**Qué:** se quita el arco de piedra gigante que cruzaba por encima de la parcela 4 (Cañón de Arena Roja). Se quedan las mesetas y las runas.
**Dónde:** se borró `Map.Lane.Plot04.Bioma.Gigante`. En `ServerStorage.BiomaKit`, la receta de la 4 ya no lo construye.
**Probado:** solo se ha comprobado que el modelo ya no existe.

## 2026-12-02 · seguo970 (Claude) · Fuera los portales de entrada de las parcelas
**Qué:** se quitan los portales (dos pilares y una viga) de la entrada de cada parcela, porque no gustaban.
**Dónde:** se borró `Map.Lane.PlotNN.Bioma.Portal` en las 13 parcelas que lo tenían, también la 7. En `ServerStorage.BiomaKit`, `K.gate` ya no hace nada, así que si se vuelve a construir no salen.
**Probado:** con fotos en Edit: el carril se ve limpio.

## 2026-12-02 · seguo970 (Claude) · Biomas detallados en todas las parcelas, de menos a más
**Qué:**
- Cada parcela tiene ahora rocas por fuera de las paredes, detalles en las paredes, luces encima, un portal de entrada y una **pieza gigante** que se ve de lejos.
- Va **de menos a más**: la 1 se queda sencilla, la 15 es la más cargada.
- Las piezas gigantes son:
  - 2: árbol muerto.
  - 3: ámbar con un bicho dentro.
  - 4: arco de piedra sobre el carril.
  - 5: árbol y cascada.
  - 6: colmillos de mamut.
  - 8: barco hundido en una duna.
  - 9: calavera con ojos verdes.
  - 10: cristales.
  - 11: pirámide.
  - 12: islas flotantes con cascadas.
  - 13: grieta dimensional en el cielo.
  - 14: cometa y lunas.
  - 15: corona gigante con rayos de luz.
- Desde la 6 hay partículas en el cielo.

**Dónde:**
- Nuevo `ServerStorage.BiomaKit`: el constructor, que solo se usa en Edit, con `require(...).build(n)`.
- Lo que construye va en `Map.Lane.PlotNN.Bioma`.
- La 7 sigue siendo la hecha a mano.
- Copia de seguridad: `ServerStorage.CopiasSeguridad.Biomas_antes_0212`. Tiene `Map.Lane` y `Map.Walls` de antes. Para volver atrás, basta con borrar los `Bioma`.

**Probado:** revisado con fotos en Edit. Se corrigieron piezas tapadas por las paredes (ámbar, barco, calavera), la grieta de la 13 y la corona de la 15. No se ha probado en móvil (de 110 a 750 piezas por parcela).

## 2026-12-02 · seguo970 (Claude) · Bioma de prueba más trabajado en la parcela 7 (Volcán Humeante)
**Qué:** prueba de biomas más detallados, como los avanzados de «Roba un huevo» pero con piezas nuestras.
- **Montañas de roca** por fuera de las paredes, con vetas de lava entre los bloques.
- **Grietas de lava** en zigzag que suben por las paredes.
- **Volcán gigante** al oeste (240 de alto), con ríos de lava, fuego, humo y chispas en el cráter.
- **Portal de obsidiana** a la entrada, con runas de lava, pinchos y braseros, y braseros encima de las paredes.

**Dónde:** nuevo modelo `Workspace.Map.Lane.Plot07.Bioma` (hijos `Rocas`, `GrietasPared`, `Volcan`, `Portal`, `Braseros`), hecho en Edit. Todo está anclado y sin colisión, y `CanQuery` = false, así que no molesta al cavar. Para quitarlo, basta con borrar `Bioma`.
**Probado:** en Play, con fotos desde dentro de la parcela: se ve bien con la niebla de la parcela. No se ha probado en móvil (son unas 450 piezas).
**Notas:** si gusta, se hace lo mismo en las otras parcelas, cada una con su pieza gigante.

## 2026-12-02 · seguo970 (Claude) · Más fósiles dorados y piezas más fáciles en el terreno dorado
**Qué:**
- Los fósiles dorados salen más a menudo: uno cada 90 s de cavar de media (antes cada 120 s).
- Las piezas salen bastante más. Juntar un ticket pasa de unas 57 h cavando a unas 11 h, y la Pala Robux de unas 76 h a unas 23 h.
- El Robux dorado sigue igual de difícil (1/140.000).

**Dónde:** `ReplicatedStorage.Config` → `GOLD.foundEvery` (120 → 90), `GOLD.parts.ticket.chance` (1/150 → 1/40) y `GOLD.parts.shovel.chance` (1/200 → 1/80). Solo se ha corregido un comentario en `GoldHunt`.
**Probado:** solo he comprobado que `GoldHunt` lee estos valores de Config. No se ha probado cavando.
**Notas:** las horas son una estimación: las 5 piezas salen al azar y se repiten, así que hacen falta unas 11 piezas para tenerlas todas.

## 2026-12-02 · seguo970 (Claude) · seguo970 (Seguo0) ya es admin
**Qué:** seguo970 tiene el panel de admin en el juego publicado. Antes estaba puesto el nombre «seguo970», que no existe en Roblox.
**Dónde:** `ReplicatedStorage.Config` → `ADMINS.ids = {4608267120, 4527199144}` y `names = {"Seguo0"}`.
**Probado:** comprobé que `Admin` lee esos ids. No se puede probar en Studio, donde todos son admin: se verá al publicar.

## 2026-12-02 · seguo970 (Claude) · Las decoraciones animadas de las cintas siguen a la cinta si se mueve
**Qué:** los bloques flotantes, aureolas, hologramas y círculos del suelo de las cintas siguen a su cinta aunque se mueva o se gire. Antes se quedaban donde se construyó. El jugador no ve ningún cambio; sirve para la pasarela de prueba con las cintas girando y para mover cintas en el futuro.
**Dónde:** `StarterPlayerScripts.TreadFx`. Guarda la posición de cada pieza respecto a la `Belt` de su modelo.
**Probado:** en Play, con una pasarela de prueba de las 11 cintas girando sobre plataformas. Se veían bien. La pasarela no se guarda.

## 2026-12-02 · seguo970 (Claude) · Arreglados los meteoritos de la cinta astral y el brillo de la angelical
**Qué:**
- **Cinta astral:** las estrellas fugaces ahora caen rectas sobre la cinta, con la cabeza por delante. Antes iban de lado y con la cola por delante. Salen algunas más.
- **Cinta angelical:** brilla bastante menos (círculo del suelo, columna de luz, destellos y luz) y la cinta ya se ve bien. Tampoco sale el cuadrado oscuro detrás de la columna de luz.

**Dónde:** `ServerScriptService.DiamondServer.TreadLook` (`EXTRA.astral`, `EXTRA.angelic`, `DECO.angelic`).
**Probado:** en Play, en la pasarela de prueba: los meteoritos caen bien y la angelical se ve.
**Notas:**
- Con `Orientation = VelocityParallel`, el lado derecho de la imagen apunta hacia donde se mueve la partícula: por eso el cometa va con `Rotation` 270.
- Los sprites con fondo negro necesitan `LightEmission = 1`; con menos se ve el cuadrado negro.

## 2026-12-02 · seguo970 (Claude) · Efectos grandes en las cintas demoníaca, angelical y astral
**Qué:** las 3 últimas cintas tienen efectos con imágenes nuevas, y cada una impresiona más que la anterior:
- **Demoníaca:** círculo de runas rojas que gira en el suelo, fuego morado nuevo en los lados y en las esquinas, calaveras fantasma que suben y rayos rojos sobre los cuernos.
- **Angelical:** círculo sagrado dorado que gira en el suelo, una columna de luz que baja sobre la cinta, plumas brillantes que caen y destellos dorados en las alas y la aureola.
- **Astral:** galaxia que gira en el suelo, otra galaxia gigante girando detrás de la consola, nubes de nebulosa, estrellas fugaces y destellos de luz en los planetas.

**Dónde:**
- `ServerScriptService.DiamondServer.TreadLook`: tabla `FX`, nueva función `glowDisc` y tabla `EXTRA` (se ejecuta después de `DECO`).
- `emitter` acepta las opciones nuevas `orient`, `locked`, `fixedRot` y `bright`.
- Imágenes de ChatGPT en `tools/iconos/cintas/modelo/efectos`. Los `*_transp` son las versiones con fondo transparente para los círculos.

**Probado:** en Play, en una pasarela de prueba con las 11 cintas (no se guarda). Se ven la demoníaca y la astral; en la angelical, la columna de luz.

**Notas:**
- Algunas imágenes recién subidas Roblox aún las estaba procesando, así que tardan un poco en verse.
- Los sprites con fondo negro tienen que llevar `LightEmission = 1`; si no, se ve el cuadrado negro.

## 2026-12-02 · seguo970 (Claude) · Cintas de correr nuevas, iguales que sus iconos
**Qué:** las 11 cintas tienen un modelo nuevo hecho para parecerse a su imagen de la tienda. Todas tienen laterales con tapas, postes gruesos, manillares, una pantalla con dibujo y una banda con textura propia que se mueve. Cada una lleva además su decoración:
- **Sci-Fi:** holograma flotante.
- **Fuego:** llamas y brasas.
- **Famoso:** cuerdas rojas con postes dorados, focos y estrellas.
- **Dorada:** joyas y corona.
- **Congelada:** cristales, carámbanos y nieve.
- **Suerte:** bloques «?» que flotan y giran.
- **Hacker:** pantallas de código flotando.
- **Demoníaca:** cuernos, pinchos, cadenas y fuego morado.
- **Angelical:** alas, aureola, nubes y plumas.
- **Astral:** planetas en órbita.

**Dónde:**
- `ServerScriptService.DiamondServer.TreadLook`: módulo nuevo; `Training.buildModel` ahora solo lo llama y se quitaron sus tablas viejas.
- `StarterPlayerScripts.TreadFx`: la banda avanza según el tamaño de su textura y se animan las piezas con la etiqueta `TreadAnim`.
- Copias de antes: `ServerStorage.CopiasSeguridad.Training_antesCintas_0212` y `TreadFx_antesCintas_0212`.
- Imágenes (ChatGPT): `tools/iconos/cintas/modelo` (ids en `IDS.txt`).

**Probado:**
- En Edit se construyeron las 11 cintas y se compararon con sus iconos.
- En Play, cinta astral: el personaje corre, la banda se mueve, los planetas giran y no tocan el cartel de mejora, y no hay errores.
- Las demás cintas no se probaron en Play, solo se miraron en Edit.

**Notas:** al principio algunas pantallas o bandas pueden salir negras: Roblox aún estaba procesando las imágenes recién subidas.

## 2026-12-02 · seguo970 (Claude) · Imágenes de las cintas en la tienda y el tutorial ya no tapa la ventana de probabilidades
**Qué:**
- La tarjeta «MEJORAR CINTA DE CORRER» de la tienda ahora enseña tu cinta ▶ la siguiente, cada una con su imagen. En la última cinta sale solo la tuya. Antes salía un icono genérico.
- La flecha entre las dos cintas ahora es «▶»: la «➜» no salía porque no existe en esa letra.
- El aviso del tutorial baja abajo también cuando abres la ventana de probabilidades (cartel «Fossil Info», botones de %), como ya hacía con la tienda. Antes tapaba el título.

**Dónde:**
- `DiamondClient.Menus`: `SHOP_IMG.tread` con 11 imágenes, `refreshShop` (caso de la última cinta), `shop.treadArrow`, y `Menus.isOpen()`, que ahora también cuenta la ventana `Odds`.
- Las 11 imágenes las ha hecho ChatGPT (2 hojas con fondo transparente). Están en `tools/iconos/cintas/`, con los ids en `IDS.txt`.

**Probado:** en Play, durante el tutorial: la ventana «Fossil Info · Parcela 1» se ve entera, con el aviso abajo. En la tienda, la cinta Básica ▶ la Sci-Fi se ven con sus imágenes y la flecha. Sin errores. No probado: las cintas 3-11 en la tienda (las imágenes están subidas y en la tabla).

## 2026-12-02 · seguo970 (Claude) · «FOSSIL INFO» solo por delante
**Qué:** las letras del cartel «FOSSIL INFO» ahora solo se ven por delante, por la cara que da a los jugadores que llegan. Por detrás la madera queda lisa.
**Dónde:** `ServerStorage.LaneKit.infoSign` (quitado el texto de la cara `Front`) y los 15 `Map.Lane.PlotNN.FossilInfo.Board` (borrado el `InfoTextBack`).
**Probado:** en Play, los 15 carteles tienen un único texto, en la cara de delante (`Back`), y no hay errores.

## 2026-12-02 · seguo970 (Claude) · Cartel «FOSSIL INFO» al otro lado del de la pala
**Qué:** el cartel «FOSSIL INFO» está ahora donde seguo970 dejó el personaje: enfrente del cartel de la pala, al otro lado de la entrada (x = 48,5), en las 15 parcelas.
**Dónde:** `ServerStorage.LaneKit.infoSign` (posición `x = 48.5`, `z = g.zs - 29.2`); se han rehecho los 15 `Map.Lane.PlotNN.FossilInfo`.
**Probado:** Play en Studio, en la parcela 2: el cartel está en su sitio y al pulsar E se abre «Fossil Info · Parcela 2». Sin errores.

## 2026-12-02 · seguo970 (Claude) · Cartel «FOSSIL INFO» con las probabilidades de cada parcela
**Qué:** a la derecha de la entrada de cada parcela hay un cartelito de madera clavado en el suelo que pone «🦴 FOSSIL INFO». Si te acercas y pulsas E («Ver probabilidades»), se abre la misma ventana de probabilidades que usa la tienda. Muestra el % de cada rareza de esa parcela y, debajo, el % de cada fósil (I, II y III).
**Dónde:**
- `Map.Lane.PlotNN.FossilInfo`, uno en cada una de las 15 parcelas (`Board` con el `FossilInfoPrompt`).
- `ServerStorage.LaneKit.infoSign`, que también se llama desde `K.arch`.
- `ReplicatedStorage.Config.plotFossilOdds(n)`: sigue la misma lógica que `Fossils.roll`.
- `DiamondClient.Menus.showPlotOdds` y `DiamondClient.Main` (PromptTriggered).

**Probado:** en Play en Studio, junto al cartel de la parcela 1: con E se abre la ventana con Común 75 %, Poco común 22 % y Raro 3 %, y sus fósiles. He comprobado en Edit que las probabilidades suman el 100 % en las parcelas 1 y 15. La consola no da errores.
**Notas:** el aviso del tutorial («Ve a la Parcela 1») tapa el título de la ventana, igual que pasa con otras ventanas.

## 2026-12-02 · seguo970 (Claude) · Quitado el cartel «Mejor fósil de la parcela»
**Qué:** seguo970 ha pedido quitar el cartel de la entrada que mostraba el mejor fósil de cada parcela (el de la entrada de abajo). Las parcelas vuelven a tener solo el cartel de la pala.
**Dónde:** se han borrado los 15 `Map.Lane.PlotNN.FossilSign`, su bloque en `DiamondServer.Lane.decorate` y su bloque en `ServerStorage.LaneKit`.
**Probado:** Play en Studio: no queda ningún `FossilSign`, siguen los 15 `ShovelSign` y la consola no da errores (solo los avisos normales del DataStore).

## 2026-12-02 · seguo970 (Claude) · Cartel «Mejor fósil de la parcela» en cada parcela
**Qué:** en la entrada de cada parcela hay un cartel nuevo a la derecha, simétrico al de la pala. Dice «🦴 MEJOR FÓSIL DE LA PARCELA», el nombre del fósil en el color de su rareza y el fósil en 3D debajo. El mejor es el de la rareza más valiosa que puede salir ahí (por el precio de la máquina, `DIRT.prices`), tipo III: P1 Cráneo de Zafiro, P2 Cráneo Épico, P3-5 Cappuccino Jurásico, P6-8 Núcleo Mecha, P9-10 Núcleo Eterno y P11-15 Corona del Primer Rey.
**Dónde:**
- `Workspace.Map.Lane.PlotNN.FossilSign` (15, copia de `ShovelSign` movida a x = +38): `Board.FossilText`, `FossilSpot`.
- `DiamondServer.Lane.decorate`: texto y `FossilModel` (de `Looks.fossil`, sin su etiqueta flotante).
- `ServerStorage.LaneKit`: crea también el `FossilSign` al rehacer una parcela.

**Probado:** Play en Studio: los 15 carteles tienen texto y fósil; capturas de la parcela 1 con los dos carteles. Sin errores. No probado en móvil.

## 2026-12-02 · bbogatell (Claude) · Cosmético 3D «Robux Dorado»

**Qué:** modelo 3D de un Robux Dorado épico para subir a Roblox: moneda hexagonal dorada con borde biselado, símbolo hexagonal + gema cuadrada en las dos caras, tachuelas, corona de 12 rayos, dos anillos orbitales con mini gemas y 8 destellos de 4 puntas. Una sola malla de 3356 triángulos (límite UGC 4000) con texturas PBR (color, metal, rugosidad, emisión). Además, paquete de partículas para usarlo dentro del juego (destellos, halo, chispas que suben, estrellas grandes, polvo de oro, luz dorada y script de giro/flotación).
**Dónde:** `tools/modelos/RobuxDorado/` (`build_robux.py` lo regenera con `blender --background --factory-startup --python build_robux.py`; salida `RobuxDorado.fbx`, `.glb`, `.blend`, `RobuxDorado_*.png`, `preview_*.png`). En Studio: `ServerStorage.RobuxDorado_Particulas` (no afecta al juego; tiene un `LEEME`).
**Probado:** renders de vista previa en Blender (frente, 3/4, lado). Las partículas se han creado en Studio (no se ha importado aún la malla).
**Notas:** los accesorios UGC del Marketplace no admiten ParticleEmitter: las partículas sólo valen para la versión dentro del juego. Copiar el logo oficial de Robux en un UGC puede ser rechazado por moderación; este diseño es estilizado.

## 2026-12-02 · seguo970 (Claude) · Ruleta Dorada: si sale la Estela y ya la tienes, giro gratis
**Qué:** si en la Ruleta Dorada te toca la Estela Exclusiva y ya la tenías, sale el cartel «🔄 ¡REPETIDA! GIRO GRATIS», te devuelve el ticket y la ruleta vuelve a girar sola. Si cierras la ventana antes, el ticket se queda para luego. En «Probabilidades» se explica.
**Dónde:**
- `DiamondServer.Main.SpinGoldWheel`: si el premio es la estela y `Config.ownsTrail(p.training, Config.ROBUX_TRAIL)`, devuelve el ticket al parar y responde `again = true`.
- `DiamondClient.Menus` (`buildGoldWheel`): `celebrate(idx, again)` y giro automático (`spin`) cuando la ruleta queda libre; texto de `showGoldWheelOdds`.

**Probado:** Play en Studio con la estela 21 puesta, 1 ticket y `goldWheelNext` 3: sale Estela, vuelve el ticket y gira sola (salió Mítico). Sin errores. No probado con 2 jugadores.

## 2026-12-02 · bbogatell (Claude) · Música de violín en el lobby y pájaros más fuertes
**Qué:**
- La música del lobby ahora es de violín: «Parasol» (APM, violín solo, tranquila, rbxassetid://9042436630). Antes era «Little Moment Of Calm».
- Los pájaros de las parcelas suenan un 40 % más fuerte: volumen 0,49 (antes 0,35).

**Dónde:** `DiamondClient.Main`: `MUSIC.lobby` y `BIRDS_VOL`.
**Probado:** Play en Studio: en el lobby suena la música nueva y en la parcela suenan los pájaros a 0,49. Sin errores.

## 2026-12-02 · bbogatell (Claude) · Fondo nuevo del banner del evento en la tienda
**Qué:** el banner «FÓSIL DE EVENTO» de la tienda tiene un fondo nuevo, hecho con ChatGPT tomando como referencia el de otro juego. Es morado y magenta, con rayos de luz, cristales azules, una corona dorada con gemas arriba y fósiles dorados en las esquinas. Encima siguen igual los bichos con sus probabilidades, el contador y los botones.
**Dónde:** `DiamondClient.Menus`, imagen `EventBg` (rbxassetid://114673208331038) dentro del banner. El archivo está en `tools/iconos/tienda/evento_fondo.png`.
**Probado:** Play en Studio, captura de la tienda: el fondo se ve bien y el contador pone 2d 23h. Sin errores.

## 2026-12-02 · bbogatell (Claude) · Música del lobby, pájaros en las parcelas, tienda reordenada, zapatillas en «x2 Velocidad» y evento sin fin
**Qué:**
- **Música tranquila en el lobby:** «Little Moment Of Calm» (APM, rbxassetid://1836754180) a volumen 0,22.
- **Pájaros en las parcelas del carril:** «Morning Birds 2» (Pro Sound Effects, rbxassetid://9112831327, en bucle) a volumen 0,35.
- **Cambio de zona:** la música y los pájaros entran y salen con un fundido de 1,5 s. En el terreno dorado no suena nada. Se callan en las cinemáticas y respetan los ajustes (música y efectos).
- **Tienda:**
  - Fuera las tarjetas de giros de ruleta; los giros se compran solo en la ruleta.
  - Las mejoras del terreno dorado (dinamita, barril, carga y taladro) van ahora abajo del todo, en «Objetos», con las trampas y el hielo.
- **Botón «x2 Velocidad» del HUD:** las zapatillas de la tienda en vez del ⚡.
- **Evento de la tienda:** el contador empieza otra vez (quedan 3 días) y desde ahora se reinicia solo cada 3 días, así que nunca pone «¡Terminado!».

**Dónde:**
- `DiamondClient.Main`: `MUSIC.lobby`, `BIRDS`, `zone()`, `fade()` y `updateMusic`.
- `DiamondClient.Menus`: secciones «objetos» y «dorados».
- `DiamondClient.HUD`: el botón Promo.
- `Config.SHOP.featured`: `anchor` (02/12 09:00 UTC) y `period` (3 días). `endsAt` se calcula con una metatabla; la usan el servidor (`BuyRobux`) y la tienda.

**Probado:** Play en Studio:
- en el lobby suena la música y no los pájaros;
- en la parcela (z −700) suenan los pájaros y no la música;
- la tienda ya no tiene giros y las mejoras salen debajo de «3 Trampas / 3 Hielos»;
- captura del botón con las zapatillas;
- sin errores.

## 2026-12-02 · bbogatell (Claude) · Campanita suave al salir una oferta
**Qué:** cuando baja una oferta desde arriba suena una campana de tienda muy suave, a volumen 0,22. Sustituye al «pop» de antes.
**Dónde:**
- `UIKit`: `UI.SOUNDS.offerBell` = rbxassetid://124315621187555 («EI_EVENT_shop_bell_ring_04», Creator Store, gratis).
- `DiamondClient.Offers`: `show`.

**Probado:** Play en Studio: `UI.sound("offerBell")` suena. Sin errores.

## 2026-12-01 · bbogatell (Claude) · Piezas en amarillo sobre gris con studs; el taladro ya no sube la probabilidad
**Qué:**
- **Ventana de Piezas:** las dos tarjetas (Pala Robux y Ticket dorado) son ahora amarillas. El fondo de la ventana es gris oscuro con studs, como el de la tienda; antes era blanco y azul claro.
- **Taladro dorado:** ya **no** sube la probabilidad de fósil dorado. Antes contaba el doble de tiempo de cavar. Sigue cavando el doble de rápido y con hoyos ×1,4, pero la probabilidad va por tiempo cavando, así que cavar más rápido no da más fósiles.
- **Taladro en la tienda:** ya no tiene botón % y sale de `RANDOM_PRODUCTS`, como los explosivos.

**Dónde:**
- `DiamondClient.Menus`: `buildParts` (colores y fondo con `studs`) y la tarjeta de la tienda (sin botón %).
- `Config.GOLD.boosts.drill`: fuera `search`.
- `Config.RANDOM_PRODUCTS`: fuera `GoldDrill`.
- `GoldHunt.dig`: sin multiplicador.

**Probado:** Play en Studio: captura de la ventana con las tarjetas amarillas y el fondo con studs. Sin errores.
**Notas:** la descripción del producto en Roblox ya no hablaba de probabilidad, así que no hay que cambiarla.

## 2026-12-01 · bbogatell (Claude) · Ventana de Piezas con el estilo de la tienda y el Diario
**Qué:** por petición del dueño se quita la ventana dorada «señorial» de esta mañana. La ventana de «Piezas» ahora se hace con lo mismo que la tienda y el Diario:
- **Ventana:** la misma (`UI.storeWindow`): título grande «Piezas», subtítulo «-Junta las 5 de cada una-», el ticket dorado de icono en la esquina y la X roja.
- **Dos tarjetas a rayas, como los días del Diario:** la de la Pala Robux en naranja/dorado y la del Ticket dorado en morado. Cada una lleva su título con «N/5» y su estado: «¡Ya tienes la pala!», «¡Completa!» o «Tickets: N».
- **Las 5 piezas:** en tarjetitas blancas, con el número en un círculo del color de la tarjeta y «xN» en verde. Las que faltan salen como una sombra gris.
- **Un poco más épico:** al abrirla, las piezas que tienes dan un saltito una detrás de otra, y salen destellos dorados por la ventana mientras está abierta.
- **Funciona como las demás ventanas:** se cierra con la X o tocando fuera, oscurece el fondo y cuenta como ventana abierta, así que no salen ofertas encima.

**Dónde:**
- `DiamondClient.Menus`: `buildParts`, `Menus.refreshParts` y la ventana `windows.Parts`.
- `DiamondClient.Main`: el botón `HUD.partsBtn` abre `Menus.open("Parts")`.
- `DiamondClient.HUD`: fuera la ventana dorada (`PartsWindow`).
- Las imágenes doradas de `tools/iconos/piezas/` ya no se usan.

**Probado:** Play en Studio con 4/5 piezas de cada: la ventana se ve entera, con las piezas dentro de sus tarjetas, y sin errores (captura).

## 2026-12-01 · bbogatell (Claude) · Ventana de Piezas dorada en el centro y ofertas solo para quien acabó el tutorial
**Qué:**
- **Ventana de «Piezas»:** el botón «🧩 Piezas» ya no abre un panelito al lado, sino una ventana **en el centro, como la tienda**, dorada y señorial, con el fondo oscurecido.
  - **Marco:** de oro con corona, gemas moradas y fondo de terciopelo morado con flores de lis.
  - **Título:** «PIEZAS DORADAS» sobre una placa de oro.
  - **Misma distribución que antes:** la Pala Robux arriba y el Ticket dorado abajo. A la izquierda, el nombre, una barra de progreso dorada con «4/5» y una línea de estado: «Junta las 5…», «¡Ya tienes la Pala Robux!» o «Tickets: N». A la derecha, las 5 piezas, cada una en una casilla de oro con su número en una gema y «xN» si la tienes. Las que faltan salen como una sombra oscura.
  - **Al abrir:** se abre con un rebote, un brillo de sonido y destellos dorados alrededor.
  - **Para cerrar:** se cierra con la gema roja (X) o tocando fuera.
- **Ofertas:** la de los 20 s solo sale a quien **ya había terminado el tutorial** al entrar. Mientras alguien hace el tutorial (el principal o el de la máquina), no sale ninguna oferta. Tampoco con la ventana de Piezas abierta.

**Dónde:**
- `DiamondClient.HUD`: la ventana, en el ScreenGui `PartsWindow` con DisplayOrder 7. `HUD.setPartsPanel` y `HUD.partsOpen` siguen existiendo.
- Imágenes hechas con ChatGPT: marco rbxassetid://87705578993626 (1024 × 536, la misma proporción que la ventana), casilla rbxassetid://136271451131185 y placa rbxassetid://134994928251700. Están en `tools/iconos/piezas/`.
- `DiamondClient.Offers`: `inTutorial()`.
- `UIKit`: `UI.text` acepta `StrokeColor`.

**Probado:** Play en Studio:
- con 4/5 piezas de cada, la ventana se ve entera y bien (captura) y se cierra con la X;
- con el tutorial a medias no sale ninguna oferta en 35 s;
- sin tutorial, la oferta sale en cuanto se cierra el Diario;
- sin errores.

## 2026-12-01 · bbogatell (Claude) · Ofertas que bajan desde arriba y clic en todos los botones
**Qué:**
- **Ofertas emergentes:** baja desde arriba una tarjeta naranja con «🔥 ¡OFERTA!», la imagen, el nombre, una línea que explica qué hace y el precio en Robux.
  - **Comprar:** tocando la tarjeta o el precio sale la compra real de Roblox. La X la cierra.
  - **Si no se toca:** se esconde sola a los 8 s. Una barra blanca enseña el tiempo que queda.
  - **Cuándo sale:** la primera, a los **20 s de entrar** al juego; después, una cada 3–4 minutos.
  - **Cuándo no sale:** con una ventana abierta, durante la intro, al abrir un fósil dorado o en la cinemática del ganador. Espera y lo intenta otra vez.
  - **Con el tutorial en pantalla:** se pone justo debajo de su tarjeta y la sigue si se mueve.
  - **Qué ofrece, según el jugador:**
    - la siguiente velocidad (x2, x4…), si no está al máximo; es la que sale primero;
    - un pack de velocidad;
    - el pack de monedas más barato que le llegue para la siguiente pala;
    - con la pala 30, el taladro dorado y las dinamitas;
    - un giro de ruleta.

    No repite la anterior. Donde Roblox no deja vender cosas al azar, no ofrece las que lo son. Enseña el precio real.
- **Clic en todos los botones de la interfaz,** también los que se creen más adelante. Si un botón ya tenía su clic, solo suena una vez. Un botón con el atributo `NoClickSound` no suena.

**Dónde:**
- Nuevo `DiamondClient.Offers`, en el ScreenGui `Offers` con DisplayOrder 6. Ajustes al principio del módulo: `FIRST` 20, `GAP_MIN`/`GAP_MAX` 180/240 y `SHOW` 8. Para probar: `Offers.debugShow()`.
- `DiamondClient.Main`: arranca las ofertas y engancha el clic a todos los `GuiButton` del PlayerGui.
- `UIKit`: `UI.sound("click")` ignora un segundo clic en menos de 0,08 s.

**Probado:** Play en Studio:
- la oferta «¡x2 VELOCIDAD! 3 R$» sale unos 20 s después de entrar, debajo de la tarjeta del tutorial y sin taparla;
- abrir y cerrar la tienda suena un clic cada vez, no dos;
- sin errores.

## 2026-12-01 · bbogatell (Claude) · Miniatura principal e icono: T-Rex morado y contorno negro
**Qué:** la miniatura principal («¡TÚ!» cavando, con el Robux Dorado) y el icono cuadrado cambian así:
- el T-Rex de detrás es más sencillo: sin armadura, rayos ni aura, para que haya menos ruido visual;
- el T-Rex es **morado**;
- **todos los elementos llevan contorno negro**.

Lo demás queda igual. Hechas con ChatGPT a partir de la versión anterior; las dos cuentas de antes ya no tenían imágenes y se hicieron con una tercera.

**Dónde:** Creator Dashboard:
- **Icono:** el nuevo.
- **Página del juego:** la nueva va primera, seguida de «FÓSIL DIVINO» y «¡TE LO ROBAN!». Se borra la versión del T-Rex dorado.
- **Página de inicio:** solo la nueva; se borra la anterior.

Los ficheros `tools/iconos/ficha/icono_512.png` y `miniatura1_dino.png` se sustituyen por los nuevos.
**Notas:** Roblox revisa cada imagen nueva antes de enseñarla.

## 2026-12-01 · seguo970 (Claude) · Tienda de estelas: el «VER» ahora es un escaparate (ya no se puede usar gratis)
**Qué:** el botón «👁 VER» ya no te pone la estela 10 s, porque se podía usar gratis. Ahora abre un **escaparate que solo ves tú**:
- en un escenario verde en el cielo, una copia de tu avatar corre de lado a lado con la estela puesta (cinta, partículas, rastros, alas, la moneda de la Robux Dorado, etc.);
- la cámara lo sigue de lado;
- abajo sale el nombre de la estela y una X que lo cierra y te devuelve a la tienda; abrir cualquier menú también lo cierra.

Tu personaje no lleva la estela y los demás no ven nada.
**Dónde:**
- Módulo nuevo `ReplicatedStorage.TrailLook`: la cinta, las partículas y la luz de una estela, sacadas de `Training`. Lo usan el servidor y el escaparate, así que se ve exactamente lo que se compra.
- `DiamondServer.Training`: `trailFx` usa `TrailLook`; se quitan `previewTrail` y la vista previa.
- `DiamondServer.Main`: se quita `handlers.PreviewTrail`.
- `DiamondClient.Menus`: `previewTrail` (escaparate), `closeShowcase`, y `Menus.open` lo cierra.
- `StarterPlayerScripts.TrailExtras`: también dibuja los modelos de `workspace.TrailShowcase`.

Copia de antes: `ServerStorage.CopiasSeguridad.AntesDeEscaparateEstelas_2026-12-01`. Guardado en la v941.
**Probado:** en Play, el escaparate con Huellas Brillantes, Fuego y Robux Dorado. La X cierra y devuelve la cámara. Tu estela comprada (Dragón) sigue funcionando con el módulo nuevo y no hay errores en la consola. No se ha probado en el móvil.

## 2026-12-01 · seguo970 (Claude) · Tienda de estelas: botón «👁 VER» para probar una estela antes de comprarla
**Qué:** cada carta de la tienda de estelas tiene un botón azul **«👁 VER»**. Al pulsarlo:
- se cierra la tienda;
- te pone esa estela **10 segundos**, aunque no la tengas; también funciona con la Robux Dorado y con las de Robux;
- sale un aviso «¡Corre para ver la estela!» y un letrero con el nombre y la cuenta atrás.

Al acabar vuelve tu estela. Las estelas son solo decorativas, así que no se regala nada. Pulsar «VER» en otra estela cambia a esa.
**Dónde:**
- `DiamondServer.Training` (`Training.previewTrail`, `preview`, `PREVIEW_SECS = 10`; `trailFx` usa la vista previa si hay una).
- `DiamondServer.Main` (`handlers.PreviewTrail`).
- `DiamondClient.Menus` (`previewTrail` y el botón `Preview` de cada carta).

Guardado en la v939.
**Probado:** en Play, pulsando el botón en Huellas Brillantes y en Polvo: se pone la estela, sale la cuenta atrás y a los 10 s se quita. No se ha probado en el móvil.

## 2026-12-01 · seguo970 (Claude) · Huellas Brillantes: dorada, como su icono
**Qué:** la estela «Huellas Brillantes» era azul y su icono de la tienda es dorado. Ahora la cinta, las huellas, los destellos y la luz son dorados.
**Dónde:** `ReplicatedStorage.Config` (estela 2: `colors` y `steps.color`). Guardado en la v938.
**Probado:** en Play, con captura de la estela corriendo.

## 2026-12-01 · seguo970 (Claude) · Estelas baratas (1-6) pulidas
**Qué:** las estelas más baratas usan ya los sprites nuevos y tienen más efectos. Siguen por debajo de las caras.
1. **Polvo:** nubes de polvo de dibujos y más piedrecitas.
2. **Huellas Brillantes:** un destello y una lucecita en cada huella.
3. **Burbujas:** pompas de dibujos que suben, además de las de cristal.
4. **Corazones:** sale un corazón de cada pisada.
5. **Jardín:** brotan flores de colores y hojas, además de la hierba.
6. **Melodía:** notas de colores que saltan del suelo (rastro nuevo `notes`), con alguna onda.

**Dónde:**
- `StarterPlayerScripts.TrailExtras`: `PATH.dust`, `PATH.bubbles`, `PATH.grass`, `PATH.notes`, `STEP.glow`, `STEP.heart`.
- `ReplicatedStorage.Config` (estelas 1-6).

Guardado en la v937.
**Probado:** en Play, una por una, sin errores.
**Notas:** el sprite de humo (`rbxassetid://104266780298521`) aún lo estaba procesando Roblox durante la prueba, así que el polvo de la estela 1 se veía flojo. Cuando termine de procesarse se verá bien.

## 2026-12-01 · seguo970 (Claude) · Estelas: sprites y cintas pintadas propias (ChatGPT)
**Qué:** las estelas tenían partículas genéricas de Roblox y una cinta de color plano. Ahora:
- **16 sprites propios de partículas**, hechos con ChatGPT: llama, brasa, copo, cristal de hielo, pétalo, hoja, nota, corazón, estrella, destello, calavera, fantasma, burbuja, rayo, pluma y humo. Los usan todas las estelas que tienen esas partículas.
- **8 cintas pintadas**: fuego, hielo, arcoíris, electricidad, galaxia, sakura, fantasma y luz divina. Las llevan las estelas de la 4 a la 20, con tintes (p. ej., Inframundo usa la de fuego en rojo y Tóxica la de fantasma en verde). La cinta es opaca y sin brillo añadido, para que se vea de día. Las estelas 1, 2, 3 y 5 siguen sin cinta pintada, para que haya progresión. Las cintas son más anchas cuanto más cara es la estela (de 1,5 a 4,2).
- **Rastros con sprites que brotan del suelo:**
  - Fuego, Dragón e Inframundo: llamas de verdad.
  - Ventisca: cristales de hielo.
  - Sakura: flores.
  - Estrellas Fugaces y Galaxia: estrellas.
  - Arcoíris y Supernova: estrellas de colores.
  - Divina: destellos dorados.
  - Fantasmal: fantasmas que salen del ectoplasma, más grandes.
  - Tormenta: rayos más gruesos, con núcleo blanco y chispas al caer.
- El juego **precarga** todos los sprites y cintas al entrar, para que nadie vea una cinta blanca la primera vez.
- La 21, Robux Dorado, no se ha tocado.

**Dónde:**
- `DiamondServer.Training`: `SPRITE`, `OWN_COLOURS`, preset `ice`, `def.tex` y `def.tint` en la cinta.
- `ReplicatedStorage.Config` (`tex`, `tint`, `w`, `life` de las estelas 4-20).
- `StarterPlayerScripts.TrailExtras`: `SPRITES`, `standSprites`, la precarga y el rayo.
- Imágenes en `tools/modelos/Estelas/`: `hoja1.png`, `hoja_cintas.png`, `sprites/`, `cintas/` e `IDS.txt` (con los asset ids). Script `recortar_hoja.ps1`.

Guardado en la v936.
**Copia para volver atrás:** la de antes de toda la mejora sigue en `ServerStorage.CopiasSeguridad.AntesDeEstelasMejoradas_2026-12-01`.
**Probado:** en Play, una por una (Fuego, Ventisca, Tormenta, Galaxia, Arcoíris, Corazones, Fantasmal) y el desfile de las 21, sin errores. No se ha probado el rendimiento con varios jugadores ni en el móvil.

## 2026-12-01 · seguo970 (Claude) · Estelas 1-20 mejoradas, más espectaculares cuanto más caras
**Qué:** las 20 estelas de la tienda tienen ahora más partículas y efectos, y van subiendo poco a poco de espectacularidad. La 21, Robux Dorado, no se ha tocado. Lo nuevo:
- **Rastros en el suelo que duran un rato:**
  - Polvo: nubes de polvo y piedrecitas.
  - Burbujas: pompas que suben y explotan.
  - Jardín: brota hierba.
  - Fuego, Dragón e Inframundo: fuego que sigue ardiendo.
  - Ventisca: camino de hielo.
  - Fantasmal: ectoplasma.
  - Tóxica: charcos de ácido.
  - Sakura: alfombra de pétalos.
  - Estrellas Fugaces y Galaxia: polvo de estrellas.
  - Tormenta: chispas eléctricas.
  - Arcoíris y Supernova: camino de colores.
  - Agujero Negro: agujeros que se tragan chispas.
  - Divina: camino de oro.
- **Del cielo:**
  - estrellas fugaces o bolas de fuego que caen y explotan (Estrellas Fugaces, Galaxia, Dragón, Agujero Negro, Supernova);
  - columnas de luz (Divina, Supernova).
- **Otros efectos:**
  - huellas de corazón;
  - notas en órbita;
  - más ondas;
  - fantasmitas en órbita;
  - más partículas en todas;
  - luces;
  - partículas nuevas `debris` (piedrecitas) y `leaf` (hojas).

**Dónde:**
- `ReplicatedStorage.Config` (`TRAINING.trails` 1-20).
- `DiamondServer.Training`: presets `debris` y `leaf`; el fuego es más grande y naranja.
- `StarterPlayerScripts.TrailExtras`: `PATH`, `meteor`, `lightBeam`, `STEP.dust`, `STEP.heart`.

Guardado en la v934.
**Copia para volver atrás:** `ServerStorage.CopiasSeguridad.AntesDeEstelasMejoradas_2026-12-01`, con `Config`, `S_Training`, `C_TrailExtras` y `TrailAssets`.
**Probado:** en Play, con capturas de Fuego, Ventisca, Dragón, Divina y Supernova y el desfile de las 21. Sin errores en la consola. No se ha probado el rendimiento con varios jugadores ni en el móvil.

## 2026-12-01 · seguo970 (Claude) · Comando de prueba para ponerse cualquier estela
**Qué:** nuevo comando de prueba, solo en Studio: `Request:InvokeServer("Debug", "trail", n)`. Te da la estela n y te la pone. Con él se hizo un desfile en Play de las 21 estelas: el icono y luego una carrera de ida y vuelta vista de lado. Para el jugador no cambia nada.
**Dónde:** `DiamondServer.Main` (`handlers.Debug`, usa `Training.grantTrail`) y `docs/PRUEBAS.md`. Guardado en la v932.
**Probado:** en Play, el desfile entero de las 21 estelas, sin errores.

## 2026-12-01 · seguo970 (Claude) · Ruleta Dorada: separadores rectos hacia el centro
**Qué:** las líneas que separan las casillas de la Ruleta Dorada no apuntaban al centro. La peor era la casilla dorada de la Estela: su borde con el Mítico iba de 149° (cerca del centro) a 160° (fuera), así que el pico se iba hacia un lado. Las líneas de la casilla azul del x2 también estaban torcidas. Ahora los 4 separadores son como en una ruleta de verdad:
- franjas de ancho fijo (~12 px en el x2 y ~18 px en la Estela);
- su eje pasa por el centro exacto;
- están en los ángulos exactos de las casillas: −2,7°, 2,7°, 135,9° y 159,3°.

El aro y el centro no se tocan.
**Dónde:**
- `ReplicatedStorage.Config` (`GOLD_WHEEL.face`).
- `Workspace.Map.GoldWheels.*`: `Face` y `FaceBack`.
- Imágenes `rbxassetid://70718878919220` (cara) y `rbxassetid://74217287209024` (espejo).
- Scripts nuevos en `tools/modelos/RuletaDorada/`:
  - `enderezar_separadores.ps1`: mide cada borde a cada radio, lo ajusta como recta y gira la imagen solo en ángulo;
  - `medir_separadores.ps1`.

Guardado en la v931.
**Probado:**
- El script vuelve a medir los bordes y caen en su sitio ideal (p. ej., el borde de la Estela en 162,8° a r=150 y 160,6° a r=390).
- Comparado con líneas guía desde el centro.
- Captura de la ruleta 3D en Edit.

## 2026-12-01 · seguo970 (Claude) · Ruleta Dorada: el aro entero redondo
**Qué:** a la cara de la Ruleta Dorada le quedaban imperfecciones en el aro dorado. La banda de gemas y bombillas ondulaba 22 px de radio (de 442 a 464) y el borde exterior 9 px (de 501 a 510). Ahora el borde interior, la banda de gemas y el borde exterior son círculos. Las casillas siguen en los mismos ángulos, porque la deformación es solo en la dirección del radio.

Resultado medido:
- banda de gemas: de 448 a 459 px (lo que queda es que unas gemas son más grandes que otras);
- borde exterior: de 504 a 506 px.

**Dónde:**
- `ReplicatedStorage.Config` (`GOLD_WHEEL.face`).
- `Workspace.Map.GoldWheels.*`: `Face` y `FaceBack`.
- Imágenes `rbxassetid://88415701776220` (cara) y `rbxassetid://119707466283380` (espejo).
- Scripts nuevos en `tools/modelos/RuletaDorada/`:
  - `redondear_aro.ps1`: mide 3 líneas por grado y las endereza;
  - `desenrollar.ps1`: saca la cara en una tira para ver si algo ondula.

Guardado en la v930.
**Probado:** medición antes y después, la tira desenrollada y una captura de la ruleta 3D en Edit.

## 2026-12-01 · seguo970 (Claude) · Tienda de estelas: imagen nueva de «Robux Dorado»
**Qué:** la carta «Robux Dorado» de la tienda de estelas usa el mismo icono que la casilla de la Ruleta Dorada: la zapatilla encima de un Robux dorado, con el estilo de las otras estelas. Antes era una imagen del personaje entero sobre fondo negro. El texto y la etiqueta «¡EXCLUSIVA!» no cambian.
**Dónde:** `DiamondClient.Menus` (`SHOP_IMG.trail[21] = rbxassetid://109995262177401`). Guardado en la v929.
**Probado:** en Play, abriendo la tienda de estelas: la carta se ve con la imagen nueva.

## 2026-12-01 · seguo970 (Claude) · Ruleta Dorada: el disco de dentro también redondo
**Qué:** tras el arreglo anterior, el contorno era redondo pero el disco de colores seguía algo torcido. No era una elipse: su borde iba de 392 a 417 px de radio. Ahora va de 404 a 408 px, un círculo a la vista. La corrección se hizo grado a grado y solo en la dirección del radio, así que las casillas siguen en los mismos ángulos.
**Dónde:**
- `ReplicatedStorage.Config` (`GOLD_WHEEL.face`).
- `Workspace.Map.GoldWheels.*`: `Face` y `FaceBack`.
- Imágenes `rbxassetid://102964113578106` (cara) y `rbxassetid://115256125712058` (espejo).
- Scripts nuevos en `tools/modelos/RuletaDorada/`:
  - `perfil_borde.ps1`: mide el radio del borde en cada grado;
  - `redondear_borde.ps1`: hace la corrección.

Guardado en la v928.
**Probado:** medición antes y después con el script, y captura de la ruleta 3D en Edit.

## 2026-12-01 · seguo970 (Claude) · Ruleta Dorada: la cara ahora es redonda
**Qué:** la imagen de la cara de la Ruleta Dorada estaba deformada: el disco de colores era un 6 % más ancho que alto y el aro un 2 %. Ahora es un círculo perfecto, en las dos ruletas 3D (las dos caras) y en la ventana. Las casillas siguen en los mismos ángulos (la del x2 de tickets, la Estela, etc.) y el centro no se ha tocado.
**Dónde:**
- `ReplicatedStorage.Config` (`GOLD_WHEEL.face`).
- `Workspace.Map.GoldWheels.GoldWheelE/W`: el `ImageLabel` de `Face` y de `FaceBack`.
- Imágenes nuevas: `rbxassetid://133713102388853` (cara) y `rbxassetid://113928885994614` (espejo).
- Script nuevo `tools/modelos/RuletaDorada/redondear.ps1`: ajusta una elipse al disco y al aro y deforma la imagen para dejarlos redondos. Después se recolocaron las casillas con `ajustar_sectores.ps1`. Detalles en `IDS.txt`.

Guardado en la v927.
**Probado:**
- `redondear.ps1` vuelve a medir la imagen nueva: ancho/alto = 1,000.
- `medir_sectores.ps1` da los mismos ángulos que antes.
- Captura de la ruleta 3D en Edit.
- No he abierto la ventana en Play.

## 2026-12-01 · seguo970 (Claude) · Pala Robux + estela: ritmo de fósiles propio, ~8 veces lo normal
**Qué:** con la Pala Robux y la estela Robux Dorado a la vez, la probabilidad de fósil ya no depende de tu nivel de pala ni del tope de 4 palas. Tiene su propio ritmo fijo, igual para un novato que para un pro:
- parcela 1: 1 fósil cada **1,5 s**;
- parcela 2: cada **2 s**;
- parcela 3: cada **2,5 s**;
- de la 4 a la 15: cada **3 s**.

Es unas 8 veces lo normal. Sigue cavando cada 0,2 s y con radio 17,4. La Pala Robux sin la estela se queda en ×2,5 la probabilidad de tu pala.
**Dónde:**
- `ReplicatedStorage.Config`: `FOSSIL.comboSeconds` y `FOSSIL.comboSecondsDefault`; `Config.fossilChance(level, plot, robux, combo)`.
- `DiamondServer.Fossils` (`Fossils.onDig`, que usa `Config.robuxCombo`).

Guardado en la v926.
**Probado:** en Play, cavando 10 s en el mismo sitio de la parcela 1: salieron 3 fósiles, 515 de tierra y ningún error. Salen menos que la teoría porque las paladas que ya no sacan tierra no cuentan; moviéndose salen más.
**Notas:** en el carril caben como mucho 12 fósiles sueltos (`FOSSIL.maxLoose`); si salen más rápido de lo que se recogen, los más viejos desaparecen.

## 2026-12-01 · seguo970 (Claude) · Fósiles: rampa al principio (parcelas 1-3 dan más)
**Qué:** para enganchar a los jugadores nuevos, las primeras parcelas dan fósiles más rápido con su pala justa:
- parcela 1: 1 cada **~10 s** (9 % por palada);
- parcela 2: 1 cada **~15 s**;
- parcela 3: 1 cada **~20 s**;
- de la 4 a la 15: cada **25 s**, como antes.

Así no hay un bajón de golpe al pasar de parcela.
**Dónde:** `ReplicatedStorage.Config`: `FOSSIL.plotSeconds = {[1] = 10, [2] = 15, [3] = 20}`, que usa `Config.fossilChance`. Guardado en la v925.
**Probado:** tabla calculada con `Config.fossilChance` en Studio. No se ha probado en partida.
**Notas:**
- En la parcela 1, la pala 30 da 1 fósil cada ~3,4 s.
- En la parcela 1, la Pala Robux con la estela da 1 fósil cada ~0,9 s.
- Son fósiles de poco valor, pero si se farmea, se puede poner un tope solo para la parcela 1.

## 2026-12-01 · seguo970 (Claude) · Fósiles: 1 cada ~25 s (antes 20)
**Qué:** con la pala que pide cada parcela, ahora sale 1 fósil cada **~25 s** cavando (antes cada ~20 s). Las bases de las parcelas se recalculan solas. Con la pala justa, la probabilidad por palada va del 3,6 % en la parcela 1 al 1,75 % en la 15. Ejemplos:
- La pala siguiente da 1 cada ~22,7 s.
- La pala 30 en la parcela 1 (con el tope de 4 palas) da 1 cada ~8,6 s.
- La Pala Robux con la estela da 1 cada 2-4 s.

**Dónde:** `ReplicatedStorage.Config` (`FOSSIL.secondsPerFossil = 25`). Guardado en la v924.
**Probado:** tabla calculada con `Config.fossilChance` en Studio. No se ha probado en partida.

## 2026-12-01 · seguo970 (Claude) · Probabilidad de fósil: parcela × pala, el mismo ritmo en todo el juego
**Qué:** antes la probabilidad de fósil solo dependía de la pala y bajaba con cada pala: de un 10 % con la pala 1 a un 0,4 % con la 30. Mejorar de pala hacía encontrar unas 12 veces menos fósiles por segundo. Ahora la probabilidad por palada es **base de la parcela × multiplicador de la pala**:
- **La base de la parcela baja** de la 1 a la 15: 4,5 %, 3,7 %, 3,1 %… hasta 0,25 %.
- **Cada pala sube** la probabilidad ×1,08 respecto a la anterior: la pala 30 tiene ×9,3 la de la pala 1.
- Las bases están calculadas para que, en cada parcela y con la pala que pide (contando también su velocidad de cavar), salga **1 fósil cada ~20 s cavando**, igual en la parcela 1 que en la 15.
- Mejorar de pala dentro de la parcela da algo más: la siguiente pala da 1 cada ~18 s. Como mucho cuentan 4 palas por encima de la que pide la parcela, para que no se pueda farmear la parcela 1 con la pala 30 (allí da 1 cada ~7 s).
- **Pala Robux:** ×2,5 la probabilidad de tu pala. Con la estela, que cava cada 0,2 s, sale 1 fósil cada 2-3 s.

**Dónde:**
- `ReplicatedStorage.Config`:
  - `FOSSIL`: `secondsPerFossil`, `shovelGrowth`, `overCap`, `robuxMult`, `maxChance`. Se quitan `chance`, `firstChance`, `secondChance`, `lastChance`, `chanceCurve` y `robuxChance`.
  - `Config.fossilChance(level, plot, robux)`.
- `DiamondServer.Fossils` (`Fossils.onDig`).

Guardado en la v923.
**Probado:**
- La tabla está calculada con `Config.fossilChance` en Studio.
- En Play, cavando 6 s en la parcela 1: sin errores.
- No se ha medido la tasa real en partida.

**Notas:** el ritmo general se cambia con `FOSSIL.secondsPerFossil`. El campo dorado y la Máquina de Fósiles no cambian.

## 2026-12-01 · seguo970 (Claude) · Ruleta Dorada: icono nuevo de la estela y el «x2» de tickets más visible
**Qué:**
- La casilla «Estela» de la ventana de la Ruleta Dorada tiene un icono propio: la zapatilla encima de un Robux dorado con su estela, en el mismo estilo que los iconos de las demás estelas. Antes salía el de la estela 18 de relleno. El icono es más grande que antes.
- La casilla de «2 Tickets» es muy estrecha y casi no se veía. Ahora el ticket va tumbado a lo largo del radio, más cerca del centro, con una insignia azul redonda que dice «x2» debajo. La parte de fuera (la más ancha) de la casilla azul queda a la vista, para que se vea dónde cae el premio (ajustado en la v922).
- Las ruletas 3D del mapa no cambian: su cara es una sola imagen.

**Dónde:** `DiamondClient.Menus` (`goldWheelPieces` y la colocación de las casillas en `buildGoldWheel`). Imagen subida `rbxassetid://109995262177401`, hecha con ChatGPT; el original está en `tools/iconos/estelas/estela21_robux_dorado.png`. Guardado en la v921.
**Probado:** en Play, abriendo la ventana y girando la cara a mano para ver las casillas. No se ha probado en el móvil.

## 2026-12-01 · bbogatell (Claude) · Miniaturas e icono nuevos, más explicativos
**Qué:** se rehacen las miniaturas y el icono al estilo de las miniaturas de Roblox que más funcionan: fondo simple, el personaje típico (pelo naranja), flecha roja, «¡TÚ!», «!!» rojos y texto grande con contorno. Hechas con ChatGPT, con miniaturas de otros juegos como referencia de estilo, sin copiar sus personajes.
- **Icono (cuadrado):** el personaje cavando en las monedas, el Robux Dorado saliendo del suelo y un T-Rex gigante dorado con rayos detrás. Sin texto.
- **Miniaturas, en la página del juego y en este orden:**
  1. «¡TÚ!» cavando, con el Robux Dorado y el T-Rex dorado viniendo (sin el texto «Robux Dorado»).
  2. «FÓSIL DIVINO +9B/s»: el personaje levanta un fósil al lado de un T-Rex morado.
  3. «¡TE LO ROBAN!»: otro jugador te persigue con el bate.
- **Página de inicio:** solo la 1.
- **Borradas:** las miniaturas del 01/12 por la mañana y las viejas del juego del diamante.

**Dónde:** Creator Dashboard → lugar → Ícono y Miniaturas. Las imágenes están en `tools/iconos/ficha/` (`icono_512.png` y `miniatura1_dino.png`, `miniatura2_fosil_divino.png`, `miniatura3_te_lo_roban.png`).
**Notas:** Roblox revisa cada imagen nueva antes de enseñarla.

## 2026-12-01 · seguo970 (Claude) · Pala Robux: más probabilidad de fósil que la pala 30
**Qué:** cavando con la Pala Robux en la mano, cada palada que saca tierra tiene un **1 %** de dar un fósil. Es 2,5 veces el de la pala 30, que tiene un 0,4 %. Si tu nivel ya da más (las primeras palas, p. ej. la 1 con un 10 %), se usa el de tu nivel. Va sumado a que, con la estela, la Pala Robux cava mucho más rápido: el resultado son unos 5 intentos por segundo.
**Dónde:** `ReplicatedStorage.Config` (`FOSSIL.robuxChance = 0.01`) y `DiamondServer.Fossils` (`Fossils.onDig`). Guardado en la v919.
**Probado:** en Play, en la parcela 1, cavando 3 s con la Pala Robux: 481 de tierra y ningún error. No se ha medido la tasa real de fósiles (haría falta cavar mucho rato).

## 2026-12-01 · seguo970 (Claude) · Estela Robux Dorado: el bate te baja del Robux mientras pegas
**Qué:** con la estela Robux Dorado, al pegar con el bate bajas al suelo al instante y pegas desde allí, como al cavar con las palas normales. Cuando acaba el golpe (~0,6 s) vuelves a estar encima del Robux, salvo que vuelvas a pegar. Los demás jugadores también lo ven.
**Dónde:** `StarterPlayerScripts.TrailExtras`:
- `hitUntil`, que se rellena con el `Activated` del bate (atributo `Item = "bat"`) y con el push `HitAnim` del servidor;
- `isDigging`, que cuenta el golpe de bate como cavar.

Guardado en la v918.
**Probado:** en Play, con el bate en la mano: al pegar, la altura pasa al instante de 7,48 a 2,48 y el Robux desaparece; a los 0,62 s vuelves encima del Robux.

## 2026-12-01 · bbogatell (Claude) · Precios reales de Roblox, ficha del juego completa, cuestionario y traducción
**Qué:**
- **Precios:** el que se cobra es el del Creator Dashboard. Ahora el servidor lee al arrancar el precio real de los 72 productos y del pase (`MarketplaceService:GetProductInfo`). Lo publica en el atributo `RobuxPrices` de `ReplicatedStorage` (JSON) y la tienda de todos lo usa. Los precios de `Config.PRODUCTS` quedan solo de respaldo, mientras no llegan los reales. **Para cambiar un precio basta con el Dashboard.**
- **Descripción del juego** puesta (la propuesta del 01/12).
- **Género:** Simulación → Simulador incremental. Solo se puede cambiar cada 3 meses.
- **Icono nuevo**, hecho con ChatGPT: el Robux Dorado brillando sobre monedas, un personaje con pala y un fósil dorado.
- **Miniaturas:**
  - 2 nuevas en la página del juego: el terreno dorado con dinamita y taladro, y otra llevando un fósil a la base con bichos.
  - La primera también en la página de inicio.
  - La vieja del diamante sigue en la lista: borrarla es para siempre y no se ha hecho.
- **Cuestionario de madurez** enviado. Roblox lo clasifica **Leve**, con «violencia repetida/leve» y «objetos aleatorios de pago (API de política seguida)».
- **Resultados de la IARC (pendientes de que se asignen):**

  | Zona | Clasificación |
  |---|---|
  | Europa (PEGI) | 7 |
  | América (ESRB) | 10+ |
  | Alemania (USK) | 12 |
  | Brasil | 18 con objetos aleatorios de pago / 14 sin ellos |
  | Resto del mundo | 7+ |

  - **Respuestas:** violencia fantástica, poco realista, sin sangre y vista de lejos (el bate y las explosiones); compras digitales con elementos aleatorios; chat de Roblox con bloquear, denunciar, moderación y solo amigos. Todo lo demás, No.
- **Traducción:** el español ya era el idioma de origen y la traducción automática estaba activa en todos los idiomas, junto con la captura automática de texto y el uso del texto traducido en el juego. El texto se captura cuando la gente juega en servidores reales; con eso el juego se traduce solo.

**Dónde:**
- `Config.applyRobuxPrices` y el atributo `RobuxPrices` en `Config`.
- `DiamondServer.Main`: tarea que lee los precios, antes de `ProcessReceipt`.
- Creator Dashboard: Detalles del juego, Clasificación de contenido, Localización y el lugar (icono, miniaturas).
- Imágenes en `tools/iconos/ficha/`.

**Probado:** Play en Studio: se leen los 73 precios (en unos 33 s) y el cliente los aplica (por ejemplo, Spin1 49). Sin errores.

## 2026-12-01 · seguo970 (Claude) · Pala Robux: la sierra para al momento al soltar el clic
**Qué:** con la Pala Robux y la estela Robux Dorado, al soltar el clic la sierra y la pose de cavar se quedaban unos 1,5 s. Ahora se acaba **en el mismo instante** en que sueltas: la sierra para, la pala montada se deshace y vuelves de golpe encima del Robux. Los demás jugadores lo ven parar a los ~0,3 s de tu último golpe. Con las otras palas no cambia nada.
**Dónde:** `StarterPlayerScripts.TrailExtras` (`isDigging(pl, char, fast)`, `st.levK` a 0 de golpe, `st.wasLev` para bajar la altura al instante). Guardado en la v917 (antes hubo un paso intermedio de 0,3 s, en la v916).
**Probado:** en Play, en el campo dorado, activando la pala por código (`tool:Activate()` / `tool:Deactivate()`): la sierra se apagó 0,017 s después de soltar (un fotograma).
**Notas:** en Studio, el «soltar» del ratón simulado por el MCP no llega al juego (la pala sigue cavando). Para probar, usa `tool:Deactivate()`.

## 2026-12-01 · seguo970 (Claude) · Pala Robux + estela Robux Dorado: cava mucho más rápido y más grande; sierra más rápida
**Qué:**
- Con la Pala Robux en la mano y la estela Robux Dorado puesta, cavas como una pala «por encima de la 30». El hoyo tiene radio 17,4 (la pala 30 tiene 8,85) y hay una palada cada 0,196 s (la pala 30, cada 0,42 s). Sale por regla de 3: de la pala 1 a la 30 el radio se multiplica por 1,97 y la espera se divide entre 2,14, y aquí se aplica ese mismo salto otra vez sobre la 30. Sin la estela, la Pala Robux sigue cavando como la pala de tu nivel.
- El Robux-sierra gira más rápido (55 en vez de 32 rad/s) y lleva un disco dorado transparente de desenfoque, para que se note la velocidad (si solo gira más deprisa, el hexágono parece quieto o que va hacia atrás).
**Dónde:** `ReplicatedStorage.Config` (`ROBUX_COMBO`, `Config.robuxCombo(char)`), `DiamondServer.Main` (Swing), `DiamondClient.Main` (doSwing) y `StarterPlayerScripts.TrailExtras` (`st.blur`, velocidad del giro). Guardado en la v914.
**Probado:** en Play, en la parcela 1, manteniendo el clic 2 s: palada cada 0,2 s, un hoyo enorme y 185 de tierra. Sin errores en la consola. No se ha probado si un hoyo tan grande da problemas de rendimiento con varios jugadores.
**Notas:** los números están en `Config.ROBUX_COMBO`, por si hay que bajarlos.

## 2026-12-01 · bbogatell (Claude) · Productos de Robux creados, 7 jugadores por servidor y nombre nuevo
**Qué:**
- **72 productos de desarrollador y el pase «x2 Monedas»** creados en el Creator Dashboard. Cada uno lleva:
  - su **icono**, que es la imagen de la tienda del juego;
  - el **precio** de `Config.PRODUCTS`;
  - una **descripción en español**. Los aleatorios dicen que las probabilidades se ven en el juego.
- Las estelas se llaman «Estela X» en Roblox. «Agujero Negro» salió tapado («#####») por el filtro de texto de Roblox, así que el producto se llama **«Estela Agujero Cósmico»**; dentro del juego sigue igual.
- Los ids están en `Config.ROBUX_IDS`, al final de `Config`, que los copia en `PRODUCTS` y `PASSES`. Ya no queda ninguno a 0.
- **Servidor de 7 jugadores** (antes 50).
- **Nombre del juego:** «🪙ENCUENTRA EL ROBUX DORADO🪙» (antes «💎ENCUENTRA EL DIAMANTE💎»).

**Dónde:**
- Creator Dashboard: Monetización → Productos del desarrollador y Pases.
- Ajustes del place: nombre y `serverSize`.
- `ReplicatedStorage.Config`: `ROBUX_IDS`.
- Iconos en `tools/iconos/robux/<assetId>.png`.

**Cómo se hizo:**
- **Productos y pase:** con la API de Roblox, desde la pestaña del Creator Dashboard abierta con la sesión del dueño.
- **Nombre y servidor:** con Open Cloud desde Studio.

**Probado:**
- La lista de la API devuelve los 72 productos, cada uno con su icono.
- En Play, `BuyRobux Spin1` abre la ventana de compra real de Roblox (no se compró nada).
- El pase sale «Ya lo tienes», porque el creador lo tiene siempre.

**Notas:**
- Un precio se cambia en los dos sitios: Dashboard y `Config`. Se cobra el del Dashboard.
- Las cintas usan todas el mismo icono de «mejorar cinta», hasta que haya una imagen para cada una.
- Los «Abrir fósil ya» usan la imagen del fósil Raro.
- Falta poner la descripción del juego: hay una propuesta pendiente de aprobar.

## 2026-12-01 · seguo970 (Claude) · Pala Robux: de pie sobre la pala al cavar, brazos cruzados, sin chocar con el Robux
**Qué:**
- Al cavar con la Pala Robux ya no levitas solo: las piezas se juntan bajo tus pies y vas de pie encima de la pala montada, que flota (pomo delante, hoja detrás). El Robux sigue girando delante como una sierra, ahora un poco más lejos.
- Los brazos ahora se cruzan de verdad sobre el pecho (antes parecía que rezaba).
- La pala montada ya no se mete dentro del Robux grande. Orbita más lejos y más alta, con la hoja inclinada hacia fuera. Además, las piezas van a su sitio siguiendo el círculo, no en línea recta por el centro.
**Dónde:** `StarterPlayerScripts.TrailExtras` (`stepAssemble`: `st.levK` y la interpolación polar; `levPose`; `SCATTER.big`). Guardado en la v912.
**Probado:** en Play: la pose de brazos cruzados, de pie sobre la pala montada y la sierra delante. Medí la distancia: ninguna pieza entra en el Robux durante unos 14 s de bucle. No se ha probado con 2 jugadores ni en el móvil.

## 2026-12-01 · seguo970 (Claude) · Robux Dorado + Pala Robux: pala que se monta y desmonta, y cavar levitando
**Qué:**
- Con la estela Robux Dorado y la Pala Robux en la mano, la pala ya no flota detrás. Sus piezas (mango, Robux pequeño, Robux grande y los 3 mini Robux) vuelan a tu alrededor dando vueltas. Cada pocos segundos se juntan, se forma la pala (con un destello) y orbita a tu alrededor; luego se separa y las piezas vuelven a volar sueltas. Así en bucle (unos 6,5 s por vuelta).
- Si cavas con ella, saltas del Robux al instante y levitas recto, con las piernas juntas y los brazos cruzados. El Robux no desaparece: se inclina delante de ti hacia el suelo y gira muy rápido como una sierra, soltando chispas doradas y tierra. Mientras tanto, las piezas de la pala giran mucho más rápido. Al dejar de cavar vuelves a surfear.
- Con cualquier otra pala sigue igual que antes: te bajas del Robux para cavar.
**Dónde:** `StarterPlayerScripts.TrailExtras` (`SHOVEL_GROUPS`, `SCATTER`, `setupAssemble`, `stepAssemble`, `levPose`, `st.lev`, chispas `st.sparks`). Guardado en la v910.
**Probado:** en Play, con un jugador: el montaje y desmontaje, la levitación, la sierra y la vuelta al surf. Sin errores en la consola. No se ha probado con 2 jugadores ni en el móvil.

## 2026-12-01 · seguo970 (Claude) · Parcela 1: quitados helechos metidos en la pared
**Qué:** en la parcela 1 (la de hierba) había 4 helechos flotando a media altura dentro de la pared izquierda (oeste). Los he borrado.
**Dónde:** `Workspace.Map.Lane.Plot01.Decor` (4 modelos `Fern` con X≈-105 e Y≈38-41). Guardado en la v909.
**Probado:** comprobado con captura en Edit que la pared queda limpia. Los helechos del suelo no se han tocado.

## 2026-11-30 · seguo970 (Claude) · Robux Dorado: arreglo de la pala, cavar se baja del Robux, brazos más vivos
**Qué:**
- **Bug arreglado:** con la pala en la mano el personaje daba vueltas y se rompía la animación. La copia flotante de la pala conservaba sus `WeldConstraint`, así que la pala de verdad (y tú) quedabas soldado a la copia. Ahora la copia no lleva soldaduras ni piezas duplicadas, y la pala flota detrás como el bate.
- **Cavar:** al cavar, el Robux desaparece y bajas al suelo al instante, con la pala en la mano. Al dejar de cavar, en menos de 1 segundo vuelves a estar encima del Robux con la pala flotando. Los demás lo ven gracias al atributo `DigAt` del personaje, que pone el servidor en cada golpe.
- **Brazos:** suben y bajan mucho más (unos ±35°), cada uno a su ritmo, y los codos y las muñecas se mueven también.

**Dónde:**
- `StarterPlayerScripts.TrailExtras`: `floatCopy`, `hookDig`, `isDigging`, la `HipHeight` local y `surfPose`.
- `DiamondServer.Main`: `Swing` pone `DigAt`.

**Probado:** en Play, con la pala equipada:
- quieto encima del Robux, en 1 s no se mueve ni gira (0,00 y 0,0°);
- la copia flota detrás;
- al cavar no hay Robux, la `HipHeight` vuelve a la normal (2,48) y no hay copia;
- al soltar vuelven el Robux y la `HipHeight` de 7,48.

No probado: 2 jugadores y móvil.

## 2026-11-30 · seguo970 (Claude) · Robux Dorado: más pequeño, surf más humano y objeto flotando
**Qué:**
- **Robux más pequeño:** mide 11 studs (antes 13) y el hueco 2,6 (antes 3,4). Ahora un vértice apunta hacia delante.
- **Surf más humano:** ya no es una pose fija.
  - Las rodillas se flexionan todo el rato con dos ritmos mezclados, y más cuando te mueves.
  - El peso pasa del pie de delante al de atrás.
  - En las curvas el cuerpo se inclina hacia dentro y la tabla se ladea con él.
  - La tabla sube o baja la punta con el peso.
  - Los brazos hacen equilibrio, cada uno con su ritmo, y la cabeza mira hacia donde vas.
- **Objeto flotando:** el objeto que llevas en la mano (pala, bate, ticket...) flota detrás de ti, por encima del hombro, como por telequinesis: te sigue con un poco de retraso, sube y baja, gira despacio y lleva un aura morada. El de la mano se oculta, solo en cada cliente.

**Dónde:**
- `ReplicatedStorage.TrailAssets.RobuxBoard` (rehecho).
- `StarterPlayerScripts.TrailExtras`: `surfPose`, `floatCopy`, `hideTool` y `stepFloat`; la tabla usa `boardRoll` y `boardPitch`.

**Probado:** en Play, con el Bate y con el Ticket Dorado en la mano:
- los pies quedan a 1,8 del centro (el hueco llega a 1,3);
- el objeto sale detrás y la mano queda vacía (también las imágenes y partículas del ticket).

No probado: 2 jugadores, móvil, y cavar mientras vas en la tabla.

**Notas:** mientras vas en la tabla, la herramienta sigue equipada (solo se ve flotando). Falta decidir qué pasa al cavar o usar el bate encima del Robux.

## 2026-11-30 · seguo970 (Claude) · Robux Dorado: Robux 3D, surf y onda al caer
**Qué:**
- **Robux 3D:** el Robux de la estela ya no es una imagen. Es un modelo 3D de oro: un hexágono con el hueco cuadrado, borde de neón, una ranura y un reborde en el hueco. Es el doble de grande (13 studs) y flota más alto, a unos 4,5 studs del suelo.
- **Surf:** el personaje va de lado, con las rodillas dobladas, las piernas abiertas (los pies sobre el oro, a los lados del hueco) y los brazos abiertos. Se balancea y se inclina en las curvas. Lo ven todos.
- **Partículas:** las estrellas de la estela ahora son iconos de Robux dorados.
- **Onda al caer:** al aterrizar de un salto sale una onda con forma de Robux (hexágono y cuadrado de neón dorado) que crece por el suelo.
- **Modo lento:** las monedas que caen al andar son ahora Robux 3D pequeños.

**Dónde:**
- `ReplicatedStorage.TrailAssets.RobuxBoard` (nuevo molde).
- `StarterPlayerScripts.TrailExtras`: el Robux, la pose, la onda y las monedas.
- `ReplicatedStorage.Config`: `ROBUX_RIDE` 1,5 → 5, `ribbonY`, partícula `robux`.
- `DiamondServer.Training`: preset de partícula `robux`.

**Probado:** en Play:
- el Robux sale bajo los pies, con los pies a 2,0–2,1 del centro (el hueco llega a 1,7) y 4,5 studs sobre el suelo;
- la pose se aplica (giro del torso de 78°);
- al saltar sale la onda (10 barras);
- las partículas son `sparkle` y `robux`.

No probado: 2 jugadores y móvil.

**Notas:** el avatar de prueba usa `AnimationConstraint` en vez de `Motor6D`. La pose acepta los dos tipos.

## 2026-11-30 · bbogatell (Claude) · Máquina de Fósiles más grande
**Qué:** la Máquina de Fósiles (Tierra → Fósiles) del lobby es 1,4 veces más grande: antes 18,9 × 23 × 21,5 studs y ahora 26,5 × 32,2 × 30,1. Sigue en el mismo sitio (centro x −66, z −444, simétrica con la ruleta) y apoyada en el suelo (y 18). No choca con nada.
**Dónde:**
- `Map.Lobby.FossilMachine` (`ScaleTo(1.4)`).
- Su prompt `MachinePrompt` tiene alcance 20 (antes 14).
- `Fossils.buyFromMachine` deja comprar hasta a 32 studs de la salida `Chute` (antes 25).

**Probado:** captura de antes y después. En Play, delante de la máquina, `BuyFossil` da el fósil en las manos y quita la tierra. Sin errores.

## 2026-11-30 · seguo970 (Claude) · Estela exclusiva «Robux Dorado» (premio de la Ruleta Dorada)
**Qué:** la estela que da la Ruleta Dorada ya existe:
- Vas de pie encima de un **Robux dorado** (hexágono con hueco, imagen de ChatGPT) que flota bajo tus pies, se balancea un poco y deja una cinta dorada con chispas. Tu personaje sube 1,5 studs y no hace la animación de andar. La hitbox es la normal.
- En **modo lento** te bajas del Robux, andas normal y vas soltando **monedas de Robux** que saltan y caen al suelo.
- Te la da la ruleta al pararse, con el aviso «🪙 ¡Estela Robux Dorado!», y te la pone. Quien la ganó antes de hoy la recibe al entrar.
- En la tienda de estelas sale la última, «¡EXCLUSIVA!», con el botón «🎡 RULETA DORADA» (no se puede comprar).

**Dónde:**
- `ReplicatedStorage.Config`: estela 21 con `exclusive = true` y `extras.robuxBoard`, `ROBUX_TRAIL`, `ROBUX_RIDE`, `ROBUX_COIN_IMG`; `ownsTrail` la busca en `rtrails`.
- `DiamondServer.Training`: `robuxRide`, que pone la `HipHeight` y guarda la normal en `BaseHip`; `ribbonY`; se la da a quien ya tenía `gold.wheelTrails`.
- `DiamondServer.Main`: la ruleta llama a `grantTrail` al pararse; nuevo request `SlowMode`.
- `DiamondClient.HUD`: el botón de modo lento avisa al servidor para que los demás lo vean.
- `DiamondClient.Menus`: la tarjeta de la tienda y su imagen.
- `StarterPlayerScripts.TrailExtras`: el Robux, las monedas y la pose.

**Probado:** en Play, girando la ruleta con el premio forzado:
- se pone la estela 21 y el Robux queda justo bajo los pies;
- en modo lento no hay Robux, la `HipHeight` vuelve a la normal y caen monedas;
- al quitar el modo lento vuelve el Robux.

No probado: 2 jugadores, móvil y la tienda abierta con el ratón.

**Notas:** las imágenes y sus ids están en `tools/modelos/EstelaRobux/`. `quitar_blanco.ps1` quita el fondo blanco del Robux y el del hueco sin quitar los brillos.

## 2026-11-30 · bbogatell (Claude) · Huecos en las esquinas del terreno dorado
**Qué:** en las esquinas del terreno dorado se podía caer al vacío:
- **Esquinas del fondo:** el terreno no llegaba a la pared y quedaba un hueco de ~6 × 6 studs sin suelo.
- **Esquinas de delante:** junto a la barrera había otro hueco pequeño, de ~2 × 3.

**Arreglo:**
- **Terreno:** relleno de `Salt` desde el fondo hasta la altura de alrededor (~92 detrás y 18 delante), con `FillBlock` en x ±199–212, z −3544…−3531 y x ±203–212, z −3131…−3121.
- **Suelo de seguridad:** debajo de todo el terreno dorado hay ahora `Map.GoldField.Walls.Floor`, una pieza de basalto de 436 × 6 × 512, de y −100 a −94. Así, aunque algún día un hoyo llegue al fondo o quede otro hueco, no se cae al vacío.

**Dónde:** `workspace.Terrain` (las 4 esquinas) y `Map.GoldField.Walls.Floor` (nuevo).
**Probado:**
- rayos hacia abajo cada 1 stud en todo el interior (x ±210, z −3542…−3047): antes 40 columnas sin suelo, ahora 0;
- rayos horizontales hacia fuera cada 2 studs de y −100 a 127 por las 4 paredes: las paredes ya estaban cerradas;
- Play: el personaje puesto en las 4 esquinas se queda encima (y 98/99 detrás y 24 delante).

## 2026-11-30 · bbogatell (Claude) · Los explosivos ya no dan fósiles dorados y quitan mucha más tierra
**Qué:** la dinamita, el barril y la carga en cadena daban probabilidad de fósil dorado en cada explosión: un 18,8 %, un 39,3 % y un 11,7 % por carga. Ahora **no dan ninguna**: solo quitan tierra. El taladro dorado sigue igual (cavar con la pala más rápido, con el doble de probabilidad por segundo).

Los hoyos son ×1,35 de radio, unas **2,5 veces más tierra**:

| Explosivo | Radio antes | Radio ahora |
|---|---|---|
| Dinamita | 14 | 19 |
| Barril | 22 | 30 |
| Cada carga de la cadena | 9 | 12 |

- Los 3 explosivos salen de `RANDOM_PRODUCTS`, porque ya no tienen nada al azar: se venden también donde Roblox restringe los objetos aleatorios.
- Sus tarjetas en la tienda ya no tienen botón %. El taladro lo mantiene.

**Dónde:**
- `Config.GOLD.boosts`: fuera `search`, radios nuevos.
- `Config.RANDOM_PRODUCTS`.
- `GoldHunt`: `blast(player, pos, radius)` ya no llama a `rollFossil`; cambia también la firma de `plant`.
- `Menus`: el botón % solo para el taladro.

**Probado:** Play en Studio: 9 dinamitas, el barril y la carga en cadena; 12 explosiones con radios 19, 30 y 12. **0 fósiles dorados** (antes habrían salido unos 2–3 de media). Sin errores.

## 2026-11-30 · bbogatell (Claude) · Explosiones del terreno dorado: temblor de pantalla y estruendo
**Qué:** cuando explota una dinamita, el barril o cada carga de la carga en cadena, todos los que están cerca oyen una explosión fuerte y la pantalla tiembla. Cuanto más grande la explosión y más cerca estás, más fuerte.
- **Sonido:** el «boom» del juego (rbxassetid://138533090376585) en el sitio de la explosión, a volumen 3, más otra copia más grave (tono 0,62, volumen 2,2) para el bajo. Se oye hasta 400 studs.
- **Temblor:** hasta unos 2,5° pegado al barril y nada a partir de 200 studs. Respeta el ajuste de temblor de pantalla.

**Dónde:**
- `GoldHunt.blast` manda a todos el push `GoldBlast(pos, radius)`.
- `DiamondClient.Main` lo recibe en `handlers.GoldBlast`.

**Probado:** Play en Studio con una dinamita: suenan las 2 capas (3,00 a tono 1,01 y 2,20 a tono 0,63) y la cámara salta hasta 1,47° por fotograma. Sin errores.

## 2026-11-30 · bbogatell (Claude) · Sonido nuevo al girar las ruletas
**Qué:** al girar la ruleta del lobby o la ruleta dorada sonaba fatal. El sonido «tick» (rbxassetid://117751546358455) dura 1 s, sonaba en cada casilla con un tono al azar y se amontonaban unos 50 a la vez. Ahora suena un clic corto y limpio, el `rbxasset://sounds/clickfast.wav` de Roblox (0,29 s). Va siempre al mismo tono, a volumen 0,5 y como mucho uno cada 45 ms.
**Dónde:**
- `DiamondClient.UIKit`: `UI.SOUNDS.wheelTick`.
- `DiamondClient.Menus`: función `wheelTick()`, que usan las dos ruletas.
- El sonido «tick» se queda en `UI.SOUNDS`, pero ya no lo usa nada.

**Probado:** Play en Studio, un giro de la ruleta dorada: 14 clics nuevos, ninguno del sonido viejo y 0,048 s como mínimo entre clics. Sin errores.
**Notas:** los 7 jugadores por servidor no se han podido poner. La API de Roblox (Open Cloud, `serverSize`) pide el permiso `universe.place:write`, que no está dado en Studio (Assistant → MCP Permissions). Ahora está en 50.

## 2026-11-30 · bbogatell (Claude) · Comando /ticket: tickets dorados enteros
**Qué:** nuevo comando de chat `/ticket [n]` que suma `n` tickets dorados enteros (por defecto 1, como mucho 100), directos al inventario. Sirve para probar la ruleta dorada sin tener que juntar las 5 piezas. Como los demás comandos de chat, solo funciona en Studio o para los admins.
**Dónde:** `DiamondServer.Main`, comando `GiveTicket` (suma a `p.gold.tickets`, `Data.publish` e `Items.refresh`).
**Probado:** Play en Studio: con 1 ticket, `/ticket 3` deja «Ticket Dorado» a x4 en la barra.
**Notas:** en el juego publicado, si lo usa un admin, los tickets se guardan de verdad.

## 2026-11-30 · seguo970 (Claude) · La pieza dorada que te toca sale encima de tu cabeza
**Qué:** cuando un fósil dorado trae una pieza de la Pala Robux o del Ticket Dorado, al acabar la animación de abrirlo sale el **icono de esa pieza encima de tu cabeza**. Crece, sube un poco y se desvanece en unos 3 s. Lo ven todos los que estén cerca.
**Dónde:** `DiamondServer.GoldHunt`:
- `partOverHead`: `BillboardGui` `GoldPartPop` en la cabeza, con la imagen de `Config.GOLD.parts[kind].images[i]`.
- La pieza se guarda en `partShown` y sale en `GoldHunt.shown`.
**Notas:** con `AlwaysOnTop = true` el `BillboardGui` no se dibujaba en el personaje; por eso va con `false`.
**Probado:** en Play en Studio, con pala 30, `Debug gold "pala"` y `gold 1`: al abrir el fósil con E, sale la pieza de la Pala Robux encima de la cabeza. Antes se probó también con una pieza del ticket. Guardado en Roblox (Team Create, sin publicar).

## 2026-11-30 · seguo970 (Claude) · Arreglado: «RULETA DORADA» salía encima de la ruleta del lobby
**Qué:** encima de la ruleta del lobby salía «👑 RULETA DORADA 👑» además de «✨ RULETA ✨». Ahora en el lobby solo sale «✨ RULETA ✨», y «RULETA DORADA» sale encima de cada ruleta dorada de la explanada, donde antes no se veía.
**Por qué:** los carteles de las ruletas doradas se copiaron del de la ruleta del lobby y seguían con `Adornee` apuntando a `Lobby.Wheel.TitleAnchor`.
**Dónde:** `Map.GoldWheels.*.TitleAnchor.Title.Adornee` = su propio `TitleAnchor`.
**Probado:** capturas en Studio del lobby y de la explanada. Guardado en Roblox (Team Create, sin publicar).

## 2026-11-30 · seguo970 (Claude) · Botón «🧩 Piezas» con las piezas de la Pala Robux y del ticket
**Qué:** encima de la Tienda hay un botón dorado **«🧩 Piezas»**, igual de alto que «Modo lento». Al pulsarlo se abre a la derecha el panel **«Tus piezas doradas»**, con dos filas de 5 casillas: **Pala Robux** y **Ticket dorado**.
- Cada pieza que tienes sale con su imagen y cuántas tienes (×N).
- Las que faltan salen en gris.
- El título de cada fila dice cuántas distintas tienes (p. ej. 4/5). En la del ticket sale también cuántos tickets enteros tienes, y en la de la pala, si ya la tienes.
- Se cierra con la X o pulsando otra vez el botón. Se actualiza solo si cambian tus piezas.
- La columna de la izquierda (Tienda, oferta y Modo lento) se ha subido un poco para que la Tienda siga en su sitio.
**Dónde:** `DiamondClient.HUD`: `partsBtn` y `PartsPanel`. Lee los atributos `GoldParts`, `GoldTickets` y `RobuxShovel`, y las imágenes de `Config.GOLD.parts`. `Left.Position` y = 0,30 (antes 0,36).
**Probado:** en Play en Studio con `/dorado completa` y `completaticket` (4/5 de cada uno) y 2 tickets: el panel sale con las piezas 1-4 y la 5 en gris. Sin errores. No se ha probado en móvil. Guardado en Roblox (Team Create, sin publicar).

## 2026-11-30 · seguo970 (Claude) · Truco para forzar el premio de la Ruleta Dorada (solo Studio)
**Qué:** nuevo `Debug` `"goldWheelNext"` para elegir el próximo premio de la Ruleta Dorada: 1 = 2 Tickets, 2 = Evento, 3 = Estela y 4 = Mítico. Solo funciona en Studio. Al jugador no le cambia nada.
**Dónde:** `DiamondServer.Main` (`goldWheelForce`, `handlers.Debug`, `SpinGoldWheel`). Está apuntado en `docs/PRUEBAS.md`.
**Probado:** en Play en Studio, con una demo con la cámara fija en la ruleta:
- Estela: para en el dorado y los diamantes brillan dorados.
- 2 Tickets: para en el azul, los diamantes brillan azules y los tickets suben de 2 a 3.

## 2026-11-30 · seguo970 (Claude) · Ruleta Dorada: los diamantes parpadean del color del premio
**Qué:** los dos diamantes de encima de las columnas de cada ruleta dorada siguen siendo blancos. Cuando la ruleta para en un premio, **parpadean del color de ese premio** durante toda la pausa (1,75 s) y luego vuelven a blanco. Lo ven todos.

| Premio | Color |
|---|---|
| Fósil Mítico | rojo anaranjado |
| Fósil de Evento | arcoíris (cambia de color) |
| Estela Exclusiva | dorado |
| 2 Tickets | azul eléctrico |

**Dónde:**
- `Config.GOLD_WHEEL.segments[i].color`.
- `DiamondClient.Main`, en el bucle de las ruletas doradas: pone en `Diamond` (y en su `PointLight`) el color y la transparencia, que alterna cada 0,15 s.
**Probado:** en Play en Studio: un giro que dio Mítico. Durante la pausa, los diamantes salieron (255, 80, 40) alternando la transparencia, y después volvieron a blanco. Guardado en Roblox (Team Create, sin publicar).

## 2026-11-30 · seguo970 (Claude) · Ruleta Dorada: se queda quieta en el premio antes de volver a girar
**Qué:** al terminar un giro, la Ruleta Dorada se para justo en el premio y se queda **quieta 1,75 s** para todos (la 3D y la ventana). Luego vuelve a girar despacio, cogiendo velocidad poco a poco (en 1,2 s). Hasta que acaba la pausa, nadie más puede girarla.
**Dónde:**
- `Config.GOLD_WHEEL_HOLD` (1,75) y `GOLD_WHEEL_RAMP` (1,2).
- `Config.goldWheelRot(wheel, at)`: ahora acepta una hora.
- `DiamondServer.Main.SpinGoldWheel`: para justo en el premio y `BusyUntil` = fin + pausa.
**Probado:** en Play en Studio: después de un giro, la rotación es igual a +0, +0,8 y +1,7 s, y luego vuelve a moverse. La casilla bajo el puntero es la del premio. Guardado en Roblox (Team Create, sin publicar).

## 2026-11-30 · seguo970 (Claude) · Ruleta Dorada: el fósil va directo a tu parcela
**Qué:** cuando en la Ruleta Dorada te toca un fósil (Mítico o de Evento), al parar la ruleta **va directo a tu base** y empieza a abrirse allí, en vez de ir a tus manos. Sale el aviso **«📦 ¡El fósil ha sido enviado a tu parcela!»**. Si la base está llena, va a tus manos como antes, con el aviso «🏠 Tu parcela está llena: el fósil va a tus manos». El cartel del premio ya no dice «¡Llévalo a tu base!».
**Dónde:**
- `DiamondServer.Main.SpinGoldWheel`: usa `Bases.put` cuando para la ruleta y avisa con un `Toast`. Si la base está llena, usa `Fossils.give`.
- `Menus.buildGoldWheel`: subtítulo del cartel.
**Probado:** en Play en Studio: un giro que dio Mítico. `BaseCount` pasó de 0 a 1 y el jugador no lo llevaba en las manos. Sin errores. No se ha probado con la base llena. Guardado en Roblox (Team Create, sin publicar).

## 2026-11-30 · seguo970 (Claude) · Ruleta Dorada: icono de la ventana y cara sin bordes cortados
**Qué:**
- La ventana de la Ruleta Dorada tiene un **icono nuevo arriba a la izquierda**. Es de ChatGPT, en estilo icono como el de la ruleta del lobby: ruleta inclinada, contorno grueso, puntero rojo, las 4 casillas y un Robux dorado.
- La imagen de la ruleta (en la ventana y en las 3D) tenía **bordecitos a izquierda y derecha**: las gemas del aro sobresalen un poco del círculo y el recorte las cortaba en plano. Ahora se recorta sin cortarlas y solo se quita el fondo.
**Dónde:**
- `Config.GOLD_WHEEL.icon` = `rbxassetid://136494502585778`. La ventana lo usa en `Menus.buildGoldWheel`.
- `Config.GOLD_WHEEL.face` = `rbxassetid://75004017206553` (`cara6.png`). Espejo para la cara de atrás: `rbxassetid://138881958607286` (`cara6_espejo.png`).
- `tools/modelos/RuletaDorada/recortar.ps1`: ahora usa el cuadrado que contiene todo.
- `ajustar_sectores.ps1`: con `-R1 0.244 -R2 0.803` para esta imagen.
**Probado:** en Play en Studio: la ventana sale con el icono nuevo y la cara con las gemas de los lados enteras. Guardado en Roblox (Team Create, sin publicar).

## 2026-11-30 · seguo970 (Claude) · Ruletas doradas: por detrás se ven en espejo, como una rueda de verdad
**Qué:** la cara de atrás de las ruletas doradas 3D se ve como una rueda de verdad mirada por detrás: el dibujo sale en espejo y gira al revés. Así cada casilla está en el mismo sitio por delante y por detrás (si por delante el Mítico está a la izquierda, por detrás está a la derecha), y el premio bajo el puntero es el mismo por los dos lados.
**Dónde:**
- `Map.GoldWheels.*.FaceBack`: imagen en espejo `rbxassetid://105646312838459` (`tools/modelos/RuletaDorada/cara5_espejo.png`).
- `DiamondClient.Main`: `FaceBack.Rotation` = −rotación.
**Notas:** si se cambia la cara (`Config.GOLD_WHEEL.face`), hay que hacer y subir también su espejo.
**Probado:** capturas en Studio con la cara girada 60°: por detrás sale en espejo y la misma casilla queda arriba. Guardado en Roblox (Team Create, sin publicar).

## 2026-11-30 · seguo970 (Claude) · Ruletas doradas: giran despacio siempre, como la del lobby
**Qué:**
- Las dos ruletas doradas (3D y ventana) **giran despacio todo el rato**, a la velocidad de la ruleta del lobby (0,6 rad/s, unos 34° por segundo). Todos las ven en la misma posición, porque se cuenta con la hora del servidor.
- Al girar con un ticket, el giro rápido se suma al lento: arranca y acaba sin saltos, para justo en el premio y sigue girando despacio.
- La cara de atrás va siempre igual que la de delante, con la misma rotación y el mismo premio bajo el puntero.
**Dónde:**
- `Config.GOLD_WHEEL_IDLE` y `Config.goldWheelRot`.
- `DiamondServer.Main.SpinGoldWheel`: calcula `SpinTo` para que el premio quede bajo el puntero al final, contando el giro lento.
**Probado:** en Play en Studio:
- En parado gira unos 34° por segundo.
- 2 giros: al parar, la casilla bajo el puntero es la del premio (4 → 4 y 2 → 2), y `Face` y `FaceBack` tienen la misma rotación.
- Capturas de frente y por detrás. Sin errores.
**Notas:** `screen_capture` con cámara en Play deja la cámara fija: está apuntado en los trucos de `PRUEBAS.md`.

## 2026-11-30 · seguo970 (Claude) · Ruleta Dorada: el giro lo ven todos y solo gira uno a la vez
**Qué:**
- Cuando alguien gira una ruleta dorada, la **ruleta 3D gira para todos** a la vez que en su ventana, y se queda parada donde cayó.
- **Solo una persona a la vez por ruleta.** Mientras gira, si otro pulsa E sale «⏳ *Nombre* está girando esta ruleta». Si alguien tiene la ventana abierta, ve el mismo giro y el botón dice «⏳ *Nombre* está girando».
- La ventana ya no da vueltas sola cuando está parada: enseña la ruleta 3D tal cual.
- Hay que estar a menos de 60 studs de la ruleta para girarla.
- Las dos ruletas (izquierda y derecha) van por separado: pueden girar dos personas a la vez, una en cada una.
**Dónde:**
- `DiamondServer.Main`: `SpinGoldWheel(player, p, wheelName)` pone en el modelo `SpinFrom`, `SpinTo`, `SpinT0` (hora del servidor + 0,3 s), `SpinDur` (5,2), `SpinBy`, `SpinIdx` y `BusyUntil`.
- `Config.goldWheelRot(wheel)` calcula la rotación en cada momento a partir de esos atributos.
- `DiamondClient.Main`: gira `Face` y `FaceBack` (`ImageLabel.Rotation`) de las dos ruletas para todos. El aviso abre la ventana con `Menus.openGoldWheel(modelo)`.
- `Menus.buildGoldWheel`: la ventana usa la misma rotación y enseña el premio cuando para.
**Probado:** en Play en Studio, con 1 jugador:
- 3 giros: la cara 3D gira (a mitad de giro va por unos 1580°), da el premio y gasta el ticket. Sin errores.
- **No probado:** con 2 jugadores (que el otro lo vea y le salga el aviso) y la ventana girando (no se abrió con E porque el jugador llevaba un fósil encima).
**Notas:** se descubrió por qué la cámara se quedaba fija en las pruebas. Está apuntado en `docs/PRUEBAS.md` → Trucos.

## 2026-11-30 · seguo970 (Claude) · Ruleta Dorada: más Evento, menos Mítico
**Qué:** cambian las probabilidades de la Ruleta Dorada, y las casillas de la cara se han redimensionado para que cada una siga midiendo lo que su probabilidad:

| Premio | Antes | Ahora | Ángulo |
|---|---|---|---|
| Fósil Mítico | 70 % | **55 %** | 198° |
| Fósil de Evento | 22 % | **37 %** | 133,2° |
| Estela Exclusiva | 6,5 % | 6,5 % | 23,4° |
| 2 Tickets Dorados | 1,5 % | 1,5 % | 5,4° |

**Dónde:**
- `Config.GOLD_WHEEL`: pesos y `face` = `rbxassetid://116271508092079`.
- `Map.GoldWheels.*.Face/FaceBack`: la cara nueva.
- La imagen es `tools/modelos/RuletaDorada/cara5_ajustada.png`, hecha a partir de `cara4.png` con `ajustar_sectores.ps1`.
**Probado:** en Play en Studio: la ventana sale con las casillas nuevas, y `goldWheelOdds()` da 55 / 37 / 6,5 / 1,5. Guardado en Roblox (Team Create, sin publicar).

## 2026-11-30 · seguo970 (Claude) · Ruleta Dorada con 4 casillas del tamaño de su probabilidad
**Qué:** la Ruleta Dorada (la ventana y las dos ruletas 3D de la explanada) tiene una cara nueva con **4 casillas**. Cada casilla mide lo que su probabilidad.

| Casilla | Color | Probabilidad | Ángulo |
|---|---|---|---|
| 2 Tickets Dorados | azul eléctrico | 1,5 % | 5,4° (arriba) |
| Fósil de Evento | arcoíris (como en la ruleta del lobby) | 22 % | 79,2° |
| Estela Exclusiva | dorado | 6,5 % | 23,4° |
| Fósil Mítico | rojo anaranjado (color Mítico, 255, 80, 40) | 70 % | 252° |

En las casillas estrechas (Estela y Tickets), el icono va pequeño, cerca del aro, y el nombre va a lo largo del radio.
**Dónde:**
- `Config.GOLD_WHEEL`: 4 casillas, en este orden, y `face` = `rbxassetid://84703288772334`. Nueva función `Config.goldWheelAngles()`.
- `Menus.buildGoldWheel`: usa esos ángulos.
- `Map.GoldWheels.*.Face/FaceBack`: la cara nueva.
- La imagen viene de ChatGPT (`tools/modelos/RuletaDorada/ruleta4_chatgpt.png`), pero ChatGPT no respeta los ángulos. Por eso se ajustó con `ajustar_sectores.ps1`, que deforma solo el anillo de las casillas (no toca el aro ni el centro) para que midan exacto. Resultado: `cara4_ajustada.png`.
- Si cambian los pesos, hay que rehacer la imagen con ese script.
**Probado:** en Play en Studio. La ventana sale con las 4 casillas, y los iconos y nombres caen en su color. Guardado en Roblox (Team Create, sin publicar).

## 2026-11-30 · seguo970 (Claude) · Ruleta Dorada: sin Legendario y probabilidades nuevas
**Qué:** en la Ruleta Dorada ya no sale el Fósil Legendario. Ahora los premios son:

| Premio | Probabilidad | Casillas |
|---|---|---|
| Fósil Mítico | 70 % | 4 |
| Fósil de Evento | 22 % | 2 |
| Estela Exclusiva | 6,5 % | 1 |
| 2 Tickets Dorados | 1,5 % | 1 |

**Dónde:** `ReplicatedStorage.Config.GOLD_WHEEL.segments`.
**Probado:** en Play en Studio: la ventana sale con las 8 casillas nuevas y `goldWheelOdds()` da esos porcentajes. Guardado en Roblox (Team Create, sin publicar).

## 2026-11-30 · seguo970 (Claude) · Ruleta Dorada: ventana, premios y giro con Ticket Dorado
**Qué:** con un Ticket Dorado, al pulsar E en una ruleta dorada se abre la ventana **«Ruleta Dorada»**. Es como la de la ruleta del lobby, pero:
- arriba a la izquierda sale el icono de la ruleta dorada;
- tiene la cara de gemas;
- no tiene botones para comprar más giros;
- sí tiene el botón de **📊 Probabilidades**;
- el botón dice **«GIRO CON TICKET DORADO»** y debajo pone **«Tickets: N»**.

Cada giro **gasta 1 ticket**. Sin tickets, el botón sale gris y al pulsarlo sale el aviso rojo.

| Premio | Probabilidad | Casillas |
|---|---|---|
| Fósil Legendario (L-III, Cráneo del Rey Dorado) | 60 % | 3 |
| Fósil Mítico (M-III, Corazón de Lava) | 28 % | 2 |
| Fósil de Evento (el del destacado) | 8 % | 1 |
| Estela Exclusiva | 3,5 % | 1 |
| 2 Tickets Dorados | 0,5 % | 1 |

- El fósil te llega a las manos cuando para la ruleta, igual que en la del lobby.
- **La estela exclusiva aún no existe:** se apunta en `p.gold.wheelTrails` (cuántas te han tocado) y su casilla usa de momento la imagen de la estela «Agujero Negro». Cuando seguo970 pase el diseño, hay que crearla y dársela a quien tenga `wheelTrails` > 0.

**Dónde:**
- `ReplicatedStorage.Config`: `GOLD_WHEEL` (8 casillas de 45°, `w` = peso de cada casilla) y `goldWheelOdds()`.
- `DiamondServer.Main`: `handlers.SpinGoldWheel`, y el `Debug` `"tickets"` para pruebas.
- `DiamondClient.Menus`: `buildGoldWheel`, `Menus.refreshGoldWheel` y `Menus.showGoldWheelOdds`.
- `DiamondClient.Main`: con ticket, el aviso abre `Menus.open("GoldWheel")`.

**Probado:** en Play en Studio:
- Con 2 tickets (`Debug tickets 2`) sale la ventana bien, con el texto «Tickets: 2».
- 2 giros (Legendario y Mítico): los tickets bajan a 0, el botón se pone gris y el fósil llega a las manos. Sin errores.
- **No probado:** pulsar el botón con el ratón de verdad (los clics simulados del MCP no llegan; se giró llamando a `SpinGoldWheel`) ni ver la animación del giro.

## 2026-11-30 · seguo970 (Claude) · Ruletas doradas: piden el Ticket Dorado
**Qué:** al acercarte a una ruleta dorada, por delante o por detrás, sale «👑 Ruleta Dorada · Usar Ticket Dorado» (tecla E).
- **Sin ticket:** sale en rojo «Necesitas el Ticket Dorado para acceder».
- **Con ticket:** sale en dorado «¡Tienes el Ticket Dorado! La Ruleta Dorada llega muy pronto». **El ticket no se gasta todavía,** porque aún no hay premios ni giro.
**Dónde:**
- `Map.GoldWheels.GoldWheelW/E`: `PromptFront` y `PromptBack`, cada uno con su `ProximityPrompt` `GoldWheelPrompt`.
- `DiamondClient.Main`, en `PromptTriggered`: mira el atributo `GoldTickets`.
**Probado:** en Play en Studio, pulsando E con 0 tickets (texto rojo) y con `GoldTickets` = 1 puesto a mano (texto dorado). Sin errores.

## 2026-11-30 · seguo970 (Claude) · Ruletas doradas: lo negro pasa a marrón dorado
**Qué:** en las dos ruletas doradas, el escalón de abajo y las bases de las columnas ya no son negros. Ahora son del mismo marrón dorado que las bases de las columnas del portón del terreno dorado.
**Dónde:** `Map.GoldWheels.GoldWheelW/E`: `Step1` y `ColumnBase` con el color de `GoldField.Gate.PillarBase` (196, 138, 52), también en sus texturas de studs.
**Probado:** captura en Studio. Guardado en Roblox (Team Create, sin publicar).

## 2026-11-30 · seguo970 (Claude) · Base de las ruletas doradas: sin alfombra, dorada y más ancha
**Qué:** en las dos ruletas doradas:
- Se ha quitado la alfombra roja.
- El escalón de arriba ya no es blanco: tiene el dorado del suelo de la explanada.
- La base es más ancha y ahora las columnas se apoyan encima, en vez de quedarse flotando.
**Dónde:** `Map.GoldWheels.GoldWheelW/E`: `Step1/2/3` de 46, 42 y 38 de ancho (antes 36, 32 y 28). `Step3` con el color del suelo de `Lane.FieldEnd`. Se han borrado `Carpet` y `CarpetEdge`.
**Probado:** captura en Studio. Guardado en Roblox (Team Create, sin publicar).

## 2026-11-30 · seguo970 (Claude) · Ruletas doradas rehechas con diseño de ChatGPT
**Qué:** las dos ruletas doradas se han hecho de nuevo. Lo nuevo:
- La cara es una imagen de ChatGPT: 8 sectores de gemas (morado, rubí, esmeralda y zafiro), un aro de oro con gemas y bombillas, y un **Robux dorado** en el centro.
- Se ve igual por delante y por detrás.
- La rueda está **entre** dos columnas de oro, sujeta por los lados, con una viga arriba, un rubí, diamantes en las columnas y el puntero colgando de la viga.
- Tiene una base de 3 escalones (morado oscuro, oro y perla) y una alfombra roja delante.
**Dónde:**
- `workspace.Map.GoldWheels.GoldWheelW/E`, nuevas: `Rim`, `Face`/`FaceBack` (cara), `Pointer`/`PointerBack`, `Column`, `Arm`, `Beam` y `TitleAnchor`.
- Cara: `rbxassetid://117566118174672`.
- Imagen original y recortada: `tools/modelos/RuletaDorada/` (`ruleta_chatgpt.png`, `cara.png`), y el recorte con `recortar.ps1`. ChatGPT pone un fondo de cuadros falso: el script lo quita.
- Las de antes están en `ServerStorage.CopiasSeguridad.AntesDeRuletaDoradaV2_2026-11-30`.
**Notas:** para girarla, hay que rotar a la vez `Face.SurfaceGui.ImageLabel.Rotation` y `FaceBack`, esta en sentido contrario. Siguen sin funcionalidad.
**Probado:** capturas de frente y por detrás en Studio. Guardado en Roblox (Team Create, sin publicar).

## 2026-11-30 · seguo970 (Claude) · Ruletas doradas de frente y con cara también por detrás
**Qué:**
- Las dos ruletas doradas ya miran de frente, hacia quien llega por el carril. Antes miraban al centro de la explanada.
- Ahora también tienen la cara por detrás, con su puntero, el centro, las bombillas y las gemas. Así lo que toque se ve desde los dos lados.
**Dónde:** `Map.GoldWheels.GoldWheelW/E`: se han girado y tienen piezas nuevas que acaban en `Back` (`FaceBack`, `PointerBack`, `HubBack`, `HubCapBack`, `Bulb*Back`, `Gem*Back` y `CrownGemBack`).
**Notas:** cuando se programe el giro, hay que girar también `FaceBack`, en sentido contrario para que coincida. Por detrás, las patas del soporte tapan un poco la parte de abajo de la cara.
**Probado:** capturas de frente y por detrás en Studio. Guardado en Roblox (Team Create, sin publicar).

## 2026-11-30 · seguo970 (Claude) · Dos ruletas doradas en la explanada (solo decorado)
**Qué:** en la explanada, antes del terreno dorado, hay **dos ruletas doradas**, una a cada lado (x ±70) y mirando al centro. Son la ruleta del lobby en versión de lujo:
- un 35 % más grandes;
- escalones negro, oro y perla;
- doble aro de oro con 12 gemas (rubí, zafiro, esmeralda y diamante);
- corona encima;
- dos columnas de oro con un diamante brillante;
- alfombra roja con bordes de oro y destellos dorados.

**Todavía no hacen nada:** no tienen el aviso para girar. La funcionalidad va después (la idea es girarla con el ticket dorado).
**Dónde:** `workspace.Map.GoldWheels` (`GoldWheelW` y `GoldWheelE`), copiadas de `Map.Lobby.Wheel`. La cara usa la misma imagen que la del lobby, un poco teñida de dorado (habrá que cambiarla cuando se decidan los premios).
**Probado:** capturas en Studio de cerca y desde la explanada. Las dos se ven bien.
**Guardado:** en Roblox (Team Create, sin publicar).

## 2026-11-30 · seguo970 (Claude) · Explanada antes del terreno dorado el doble de larga
**Qué:** todo el terreno dorado (terreno, paredes, portón y cartel) está **40 studs más atrás**. La explanada de studs entre la parcela 15 y el portón pasa de unos 36 studs a unos 76. No se ha recortado nada. Es el sitio para la futura ruleta dorada.
**Dónde:**
- Terreno: copiado con `CopyRegion` y pegado 40 studs más atrás (ahora va de z −3124 a −3540).
- `Map.GoldField`: `Gate`, `PrizeSign` y `Walls.Back` movidos. `Walls.East/West` y `PlazaFill.Plaza/StairHoleFill` alargados hacia atrás. `WallStrip`, `FrontWallFloor` y `GateFloor` movidos.
- `Map.Lane.FieldEnd`: 10 filas nuevas de `Plaza` (de studs).
- `Config.GOLD`: `center` z −3332, `min` z −3540, `max` z −3124, `gateZ` −3120 y `outside` (0, 21, −3100).
- Copia: `ServerStorage.CopiasSeguridad.AntesDeAlargarExplanada_2026-11-30` (con el terreno en `TerrenoDorado`).
**Probado:** en Play en Studio. Hay capturas desde arriba de la explanada y del terreno. Los rayos dan suelo de studs en toda la explanada. Si entras sin la pala 30, te saca a (0, 21, −3100). Sin errores.
**No probado:** la cinemática de entrada y la del ganador con la posición nueva.
**Guardado:** en Roblox como **versión 868** (Team Create, sin publicar).

## 2026-11-25 · seguo970 (Claude) · Grieta Dimensional: bloques morado oscuro con jeroglíficos rosas
**Qué:**
- La parcela 13 sigue cavándose en bloques, pero ahora son de ladrillo **morado casi negro**, como el suelo y las paredes del bioma.
- En la superficie hay **6 jeroglíficos** hechos con bloques rosas de ladrillo, el rosa del bioma (255, 90, 200): ankh, ojo, pirámide, sol, agua y bastón. Cada uno ocupa 7×7 bloques y se ven desde arriba.
- Al cavar se rompen los bloques rosas que hay dentro del hoyo. Cuando la parcela se rellena, vuelven a salir.
**Dónde:**
- `ReplicatedStorage.Config`:
  - `PLOTS[13].glyphs = true`.
  - `TERRAIN_COLORS.Brick = C(22, 16, 32)`; antes era lila 150, 60, 230.
- `DiamondServer.Lane`:
  - `GLYPHS`: los 6 dibujos.
  - `placeGlyphs`: se llama en `Lane.fill`. Vacía cada casilla del terreno y pone una `Part` de 4 × 4,4 × 4 que asoma 0,4 studs, para que no la tape el terreno.
  - `breakGlyphs`: se llama en `Lane.dig`.
  - Las piezas están en `workspace.LaneGlyphs.13`.
- Copia: `ServerStorage.CopiasSeguridad.AntesDeJeroglificosGrieta_2026-11-25`.
**Por qué son piezas y no terreno:** en Roblox cada material de terreno tiene un solo color, y los rosas tenían que salir en bloques como el ladrillo. `Limestone` sale redondeado y no encontré otro material libre que salga en bloques.
**Probado:** Play en Studio:
- 98 bloques, y captura desde arriba con los 6 jeroglíficos.
- Sin errores.
- **No se ha probado** cavar encima a mano para ver que se rompen.
**Guardado:** en Roblox como **versión 865** (Team Create, sin publicar). Incluye la nube, la galaxia, el oro, los cubos y la nebulosa por dentro.
**Notas:** con la luz de la parcela, el ladrillo oscuro se ve gris morado. Si se quiere más negro, se puede poner una `MaterialVariant` sobre `Brick` con una textura más oscura.

## 2026-11-25 · seguo970 (Claude) · Cubos en el templo y no en la nube; grieta solo lila; nebulosa por dentro
**Qué:**
- **Parcela 12 (nube):** ya no se cava en cubos, sino redondo como en casi todas las parcelas.
- **Parcela 11 (templo):** ahora sí se cava en cubos de ladrillo.
- **Parcela 13 (Grieta Dimensional):** solo ladrillos lilas. Se quita la capa gris de encima (`Asphalt`) y las vetas.
- **Parcela 14 (Nebulosa de los Dioses):** desde fuera solo se ve **noche estrellada** (azul oscuro con estrellas, sin nebulosa). Al cavar, por debajo de 8 studs, sale la nebulosa morada y rosa.
**Por qué los cubos:** no lo hace ningún script, todas las parcelas cavan igual (`FillBall`). Roblox dibuja algunos materiales de terreno **en bloques**: `WoodPlanks` y `Brick`, por ejemplo. La nube iba sobre `WoodPlanks` y el templo sobre `Cobblestone`, así que se han intercambiado.
**Dónde:**
- `MaterialService`:
  - `LadrilloTemplo.BaseMaterial` = `WoodPlanks`.
  - `Nube.BaseMaterial` = `Cobblestone`.
  - Overrides cambiados a juego.
  - `Estrellas` nueva, sobre `Asphalt`: textura de noche estrellada `135538327140093` (la normal y la rugosidad son las de `Galaxia`) y `StudsPerTile` 96.
- `Config.PLOTS`:
  - 11 = `{{"WoodPlanks"}}`.
  - 12 = `{{"Cobblestone"}}`.
  - 13 = `{{"Brick"}}`, sin `veins`.
  - 14 = `{{"Asphalt", 8}, {"Pavement"}}`.
- `Config.TERRAIN_COLORS.Asphalt` = blanco; antes era 30, 26, 38.
- Textura de estrellas: `tools/modelos/Galaxia/texturas.ps1 -Nebula 0 -Seed 23`, guardada en `tools/modelos/Estrellas/texturas/`.
**Probado:** Play en Studio:
- Hoyos hechos con `FillBall` en las 4 parcelas y capturas: la nube cava redondo, el templo en cubos, la grieta toda lila (también en cubos) y la nebulosa con estrellas arriba y nebulosa al fondo.
- Materiales del hoyo con `ReadVoxels`: 11 `WoodPlanks`, 12 `Cobblestone`, 13 `Brick`, 14 `Asphalt` + `Pavement`.
- Con la capa de 6 studs salía una franja de `Rock` entre las dos capas. Por eso son 8: las capas tienen que ser múltiplo de 4.
- Sin errores.

## 2026-11-25 · seguo970 (Claude) · Parcela 12 de nube; parcelas 14 y 15 sin patrón repetido
**Qué:**
- **Parcela 12** (Islas del Cielo, la de la Pala 23): el hoyo entero es de **nube**, con bultos blancos esponjosos de varios tamaños y sombras azuladas suaves. Antes tenía hierba arriba y piedra gris debajo.
- **Parcela 14** (galaxia): ya no se nota el patrón desde arriba. La textura ocupa 4 veces más (96 studs en vez de 24) y tiene 4 veces más estrellas, para que no quede vacía.
- **Parcela 15** (oro macizo): ya no se nota el patrón. La textura ocupa 4 veces más (64 studs en vez de 16), con 400 bloques en vez de 64 y cambios suaves de brillo por toda la textura.
**Dónde:**
- `MaterialService.Nube` (nueva): `MaterialVariant` sobre `WoodPlanks`, con `StudsPerTile` 64 y `SetBaseMaterialOverride(WoodPlanks, "Nube")`. `WoodPlanks` no lo usaba nada: ni piezas, ni parcelas, ni el terreno del mapa.
- `Config`:
  - `PLOTS[12].terrain = {{"WoodPlanks"}}`.
  - `TERRAIN_COLORS.WoodPlanks` = blanco (nuevo).
- `MaterialService.Galaxia`: `StudsPerTile` 96, color `72175773257964` y normal `101873375815619`.
- `MaterialService.OroMacizo`: `StudsPerTile` 64, color `122434176833335`, normal `114846160892022`, rugosidad `93335784408872` y metal `123133641395271`.
- Scripts de las texturas: `tools/modelos/Nube/texturas.ps1` (nuevo), `Galaxia/texturas.ps1` (v3, `-Seed 15`) y `OroMacizo/texturas.ps1` (v2, `-Cells 400 -Seed 12`). Los ids están en sus `IDS.txt`.
**Probado:** Play en Studio:
- Capturas de las 3 parcelas desde arriba.
- En la parcela 12 todo el hoyo es `WoodPlanks` (`ReadVoxels`).
- Sin errores. Los avisos «being generated» son de un asset que aún se estaba procesando.

## 2026-11-25 · seguo970 (Claude) · Parcela 11 (Templo Perdido): se cava en ladrillos de templo
**Qué:** el hoyo entero de la parcela 11 (la de la Pala Rúnica del Templo, pala 21) es de **ladrillos de arenisca**, en los colores del bioma del templo. Cada ladrillo tiene su tono, entre arena clara y ocre, con bordes gastados, grano y algún desconchón, y juntas de mortero. Antes tenía 6 studs de adoquín arriba y caliza debajo.
**Dónde:**
- `MaterialService.LadrilloTemplo`: `MaterialVariant` nueva sobre `Cobblestone`, con `StudsPerTile` 40 (128 ladrillos por repetición) y `SetBaseMaterialOverride(Cobblestone, "LadrilloTemplo")`.
- `Cobblestone` solo lo usaba esta parcela. `Limestone` no se ha tocado: la usan 114 piezas.
- `ReplicatedStorage.Config`:
  - `PLOTS[11].terrain = {{"Cobblestone"}}`.
  - `TERRAIN_COLORS.Cobblestone` = blanco; antes era 160, 150, 130.
- Texturas generadas con `tools/modelos/LadrilloTemplo/texturas.ps1`. Los ids están en `texturas/IDS.txt`.
**Probado:** Play en Studio: en el hoyo todo es `Cobblestone` (`ReadVoxels`). Captura del suelo de ladrillo. Sin errores.
**Guardado:** en Roblox como **versión 861** (Team Create, sin publicar).
**Notas:** `DiamondServer.Plots` (las parcelas personales antiguas) también puede usar `Cobblestone` (`Config.TERRAIN`). Si se vuelven a usar, saldrán con ladrillos.

## 2026-11-25 · seguo970 (Claude) · Parcela 7: la roca sin manchas repetidas
**Qué:** en la roca del volcán (parcela 7) se veían unas manchas oscuras grandes repetidas muchas veces. Ahora la roca es más uniforme y natural:
- Las manchas grandes son muy suaves.
- Tiene más detalle mediano y fino.
- La textura ocupa el doble (80 studs en vez de 40).
**Dónde:**
- `MaterialService.RocaVolcan`: `StudsPerTile` 80, color `112826062478022` y normal `71895642310226`.
- `tools/modelos/RocaVolcan/texturas.ps1` (v2, `-Seed 44`) e `IDS.txt`.
**Probado:** Play en Studio: captura de la parcela 7 desde arriba, sin repeticiones a la vista. Sin errores.
**Guardado:** en Roblox como **versión 860** (Team Create, sin publicar).

## 2026-11-25 · seguo970 (Claude) · Parcela 10: el cuarzo sin patrón repetido
**Qué:** el suelo de cuarzo rosado azulado de la parcela 10 ya no se ve como un mosaico con el mismo dibujo repetido muchas veces. Ahora parece más natural:
- La textura ocupa casi 3 veces más (64 studs en vez de 24).
- Las facetas son más pequeñas.
- Las manchas rosas y azules son de varios tamaños.
- Los brillos son más suaves.
**Dónde:**
- `MaterialService.CuarzoRosa`: `StudsPerTile` 64 y texturas nuevas (color `89366589418610`, normal `113177811501930`, rugosidad `138531765747769`).
- `tools/modelos/CuarzoRosa/texturas.ps1` (v2, `-Cells 400 -Seed 37`) e `IDS.txt`.
**Probado:** Play en Studio: captura de la parcela 10 desde arriba, sin repetición a la vista. Sin errores (los avisos «being generated» son de un asset que aún se estaba procesando).
**Guardado:** en Roblox como **versión 859** (Team Create, sin publicar).

## 2026-11-25 · seguo970 (Claude) · Parcela 10 (Cueva de Cristal): todo de cuarzo rosado azulado
**Qué:** el hoyo de la parcela 10 (la de la Pala de Cuarzo) es entero de **cuarzo rosado azulado**: facetas de cristal entre rosa y azul claro, con brillos blancos y aristas claras. Antes era piedra gris mezclada con cristal azul.
**Dónde:**
- `MaterialService.CuarzoRosa`: `MaterialVariant` nueva sobre `Glacier`, con `StudsPerTile` 24 y `SetBaseMaterialOverride(Glacier, "CuarzoRosa")`.
- `Glacier` solo lo usaba la parcela 10 (ni otras parcelas ni piezas).
- `ReplicatedStorage.Config`:
  - `PLOTS[10].terrain = {{"Glacier"}}`, sin `mix`; antes era `{{"Rock"}}, mix = {"Glacier", 0.5}`.
  - `TERRAIN_COLORS.Glacier` = blanco; antes era 120, 235, 255.
- Texturas generadas con `tools/modelos/CuarzoRosa/texturas.ps1`. Los ids están en `texturas/IDS.txt`.
**Probado:** Play en Studio: en el hoyo todo es `Glacier` (`ReadVoxels`) y hay captura del suelo de cuarzo. Al reconectar Studio, todo seguía puesto y en Play no salió ningún error.
**Guardado:** en Roblox como **versión 858** (Team Create, sin publicar). Incluye todo lo del 25/11 de seguo970: los 3 toques, abrir pulsando E y las parcelas 7, 10, 14 y 15.

## 2026-11-25 · bbogatell (Claude) · Iconos de las mejoras del terreno dorado
**Qué:** los 4 objetos de pago del terreno dorado ya tienen icono hecho con ChatGPT, en estilo 3D cartoon y con fondo transparente. Sustituyen al modelo 3D en la tienda y en la barra de objetos.
- Dinamita: rbxassetid://80682944499975
- Barril de Pólvora: rbxassetid://127990698508968
- Carga en Cadena: rbxassetid://110785997079063
- Taladro Dorado: rbxassetid://84018168903991

**Dónde:**
- `Config.GOLD.boosts[kind].image`.
- `Hotbar`: `IMG[kind]` sale de `Config`.
- `Menus`: las tarjetas usan `image`, y el modelo 3D solo si no hay imagen.
- Los PNG de 512 px están en `tools/iconos/mejoras_dorado/`.

**Probado:** Play en Studio con las 4 mejoras compradas (simulado): iconos bien en la tienda y en la barra, y sin errores.
**Notas:** con «dinamita»/«explosivo» ChatGPT rechaza la imagen; con «petardos de juguete de dibujos animados para un juego infantil» sí la hace.

## 2026-11-25 · bbogatell (Claude) · Mejoras de pago del terreno dorado: dinamita, barril, carga en cadena y taladro
**Qué:** 4 objetos de Robux para el terreno dorado. Se gastan al usarlos y se pueden comprar las veces que quieras. Solo funcionan dentro del terreno dorado con la pala 30; fuera sale un aviso y no se gastan.

| Objeto | Producto | Precio | Qué hace |
|---|---|---|---|
| Dinamita ×3 | `GoldDynamite3` | 99 R$ | Se pone 7 studs delante; a los 3 s explota: hoyo de radio 14 y un 18,8 % de fósil dorado. |
| Barril de Pólvora | `GoldBarrel` | 99 R$ | 14 studs delante; a los 5 s, cráter de radio 22 y un 39,3 % de fósil dorado. |
| Carga en Cadena | `GoldChain` | 129 R$ | 5 cargas en fila (cada 9 studs) que explotan una tras otra; radio 9 y un 11,7 % cada una. |
| Taladro Dorado | `GoldDrill` | 249 R$ | 3 min desde que lo usas: en el terreno dorado la pala cava el doble de rápido, hoyos ×1,4 y el doble de probabilidad por segundo cavando. Si usas otro, se suma el tiempo. |

- La probabilidad de cada explosión es la de cavar `search` segundos: 1 − e^(−search / 120).
- Se respeta el máximo de 3 fósiles dorados tuyos sin abrir en el suelo.
- Las explosiones no empujan ni hacen daño (`BlastPressure` 0).
- Tarjetas en la tienda, en «Fósiles Dorados» → «💥 Mejoras del terreno dorado»: modelo 3D, botón % con las probabilidades y regalo. Con menos de la pala 30 sale «🔒 PALA 30».
- En los países donde Roblox no deja vender objetos aleatorios se ocultan, porque pueden dar fósiles dorados.
- Contador «⚙️ Taladro dorado m:ss» arriba en el HUD.

**Dónde:**
- `Config.GOLD.boosts`, `Config.PRODUCTS.GoldDynamite3/GoldBarrel/GoldChain/GoldDrill` (id 0) y `RANDOM_PRODUCTS`.
- Nuevo `ReplicatedStorage.GoldBoostLook`: los 4 modelos hechos con piezas; los usan la herramienta, la carga en el suelo y la tienda.
- `GoldHunt`:
  - `useBoost`, `grantBoost`, `drilling`, `boostsOf`;
  - `clampIn` y `rollFossil`, sacados de `dig`;
  - carpeta `workspace.GoldCharges`.
- Datos en `p.gold.boosts` (cuántos te quedan de cada uno) y `p.gold.drillUntil` (en `os.time`, para que el taladro siga si vuelves enseguida). Atributo del jugador `GoldDrillUntil` (en tiempo de `GetServerTimeNow`).
- `Items`: `boostTool`, herramientas con el atributo `Count`.
- `Main` del servidor: cooldown ÷2 con el taladro, `grantProduct` (`prod.boost`) y `BuyRobux`, que exige pala 30 y terreno abierto, como los packs.
- Cliente:
  - `Main` (`doSwing` ÷2);
  - `HUD` (`DrillTimer`);
  - `Hotbar` (colores, orden y `Count` genérico);
  - `Menus` (tarjetas y probabilidades).

**Probado:** en Play en Studio, con la pala 30 y las compras simuladas:
- aparecen las 4 herramientas con su cantidad;
- la dinamita y el barril hacen sus cráteres;
- la carga en cadena pone 5 cargas y de ahí salió un fósil dorado;
- el taladro da 3:00 de contador y 17 paladas en 4 s (sin él, unas 9);
- precios y ventana de probabilidades en la tienda bien;
- sin errores en la consola.

**Notas:**
- Sin imágenes de ChatGPT: la sesión estaba cerrada; la tienda y la barra enseñan el modelo 3D.
- Faltan los ids de los 4 productos.
- El barril cerca de ti te mete en el cráter: sale «Salir del hoyo».

## 2026-11-25 · seguo970 (Claude) · Parcela 7 (Volcán): roca más clara y sin patrón repetido
**Qué:** la roca de la parcela 7 (Volcán Humeante) es ~15 % más clara. Ya no se ve el mismo dibujo pequeño repetido: ahora son manchas grandes y medianas de distinto tono, con grano y algunas grietas suaves. Las vetas de lava siguen igual.
**Dónde:**
- `MaterialService.RocaVolcan`: `MaterialVariant` nueva sobre `Basalt`, con `StudsPerTile` 40 y `SetBaseMaterialOverride(Basalt, "RocaVolcan")`.
- `Config.TERRAIN_COLORS.Basalt = C(66, 63, 70)`; antes era 44, 42, 50.
- Texturas generadas con `tools/modelos/RocaVolcan/texturas.ps1`. Los ids están en `texturas/IDS.txt`.
**Probado:** Play en Studio: capturas de antes y después de la parcela 7. Sin errores.
**Notas:** `Basalt` también es el **fondo de todos los hoyos**, y lo usan **63 piezas**: la Pala 16 (Diente de Megalodón) y su modelo en `ShovelSign`. Todo eso coge la textura nueva. No se ha mirado.

## 2026-11-25 · bbogatell (Claude) · Suelo del lobby: una sola pieza con la textura de cuadros
**Qué:** el suelo del lobby eran 1.848 baldosas de 8 × 8 (cuadros claros y oscuros con studs). Ahora es **una sola pieza** de 432 × 276 (x ±216, z −468 a −192, arriba en y = 18) con dos texturas encima: `Checker` (los cuadros de 8 × 8, imagen rbxassetid://78936773448807 a 16 studs, tono oscuro (110, 186, 44) sobre el color de la pieza (139, 214, 64)) y `Studs` (rbxassetid://6348166067, verde (118, 190, 50) al 45 %). Se ve igual que antes y son 1.847 piezas menos.
**Dónde:** `Map.Lobby.Floor` (ahora una `Part`, antes una carpeta de baldosas). El pasillo hacia el carril (`Lane.Gateway.FloorTiles`) sigue con baldosas.
**Probado:** rayos cada 2 studs: sin agujeros en todo el lobby; Play: se anda bien encima, sin errores; capturas.

## 2026-11-25 · bbogatell (Claude) · Fuera las losas blancas de debajo de los puestos
**Qué:** se quitan las 4 losas gris claro con borde marrón que había bajo la Tienda de Estelas, la Máquina de Fósiles, la Ruleta y el Diario. Los puestos quedan directamente sobre el césped (sin agujeros debajo).
**Dónde:** borrado `Map.Lobby.PlazaLayout` (solo tenía `ShopPads`, 15 piezas; ningún script lo usaba).
**Probado:** rayos: suelo entero bajo los 4 puestos; captura.

## 2026-11-25 · bbogatell (Claude) · Los 4 puestos del fondo del lobby, simétricos
**Qué:** la Tienda de Estelas, la Máquina de Fósiles, la Ruleta y la Recompensa Diaria estaban a distancias distintas de la puerta del carril (x −119, −72, 56 y 84). Ahora están en espejo respecto al centro: los de fuera a x ±112 (Estelas / Diario) y los de dentro a x ±66 (Máquina / Ruleta), todos en z −444 (medido por el centro de cada modelo; giros sin cambiar).
**Dónde:** `Map.Lobby.TrailShop`, `FossilMachine`, `Wheel`, `Daily`.
**Probado:** sin choques con otras piezas; captura; Play: comprar en la máquina funciona y los avisos de la ruleta, el diario y las estelas salen al acercarse.

## 2026-11-25 · bbogatell (Claude) · Fuera el podio del lobby
**Qué:** se quita el podio con los 3 jugadores más ricos del juego (el monumento del lobby, en x 123, z −453) y su script. El suelo de debajo ya estaba entero.
**Dónde:** borrados `Map.Lobby.Podium`, `DiamondServer.Podium` y `ServerStorage.PodiumBuilder`; quitada la línea que lo arrancaba en `DiamondServer.Main`. Se pueden recuperar del historial de versiones del place (versión 844 o anteriores).
**Probado:** Play en Studio sin errores; captura del lobby.
**Notas:** `Data` sigue guardando el ranking de dinero (`DiamondHunt_Coins_v1`) y el de nivel, aunque ya no se enseñan en ningún sitio.

## 2026-11-25 · seguo970 (Claude) · Fósil dorado: nuevo orden al abrirlo (pulsar E → 3 toques → resultado)
**Qué:**
1. El fósil dorado se abre **pulsando** E una vez. Antes había que mantenerla.
2. Sale **siempre** la pantalla «¡TOCA PARA ROMPERLO!» con los 3 toques. Mientras tanto, el fósil sigue en el suelo.
3. Después de los 3 toques:
   - **Si no hay nada:** el fósil roto sale un momento en pantalla, con chispas y temblor. En el mundo se deshace en polvo y la pantalla se cierra.
   - **Si hay algo:** el fósil agrietado brilla y tiembla en pantalla. Mientras, en el mundo (lo ven todos los de cerca) brilla y estalla. Luego sale la pantalla del premio de siempre: pieza, 5 piezas juntas o Robux dorado.
- Los demás ven el brillo o el polvo justo cuando el dueño acaba los toques, no al pulsar E.
**Dónde:**
- `DiamondServer.GoldHunt`:
  - El prompt tiene `HoldDuration = 0`.
  - `open` ya no borra el modelo: le pone el atributo `Opening`, apaga su prompt y guarda `pendingFx`.
  - `GoldHunt.tapped` (nuevo) borra el modelo y manda `GoldFx` a todos. Si no llega, se hace a los 15 s o en `shown`.
- `DiamondServer.Main`: `handlers.GoldTapped` (nuevo Request).
- `DiamondClient.GoldOpen.play`: ya no hace el efecto del mundo al empezar.
  - Después de los toques manda `GoldTapped` y borra en local su fósil `Opening`.
  - Vacío: imagen 6 (roto), sonido `break_`, `worldFx(at, false)` y cierre.
  - Premio: `worldFx(at, true)` y luego la revelación. La tensión y la revelación solo se hacen si hay premio.
- Copia: `ServerStorage.CopiasSeguridad.AntesDeAbrirConToques_2026-11-25`.
**Probado:** Play en Studio:
- Con premio (`/dorado pala`): basta pulsar una vez y sale la pantalla de toques con el fósil aún en el suelo (`Opening`). Luego el estallido y la pieza; la pantalla se cierra.
- Vacío: salen las chispas y el polvo, y se cierra.
- Sin errores.
- **No se ha probado** con 2 jugadores (lo que ve el otro) ni tocando a mano.

## 2026-11-25 · seguo970 (Claude) · Fósil dorado: vuelven los 3 toques cuando hay premio
**Qué:** cuando un fósil dorado lleva algo, después del brillo y el estallido sale la pantalla con el fósil y «¡TOCA PARA ROMPERLO!»: hay que tocarlo 3 veces (se va agrietando) y luego sale lo que te ha tocado. Si no tocas, se toca solo: el primero a los 4 s y luego cada 1,5 s. Los fósiles vacíos siguen igual: se deshacen en polvo, sin pantalla.
**Dónde:** `ReplicatedStorage.Config` → `GOLD.taps = true` (antes `false`). No hacía falta cambiar ningún script: el código estaba guardado en `DiamondClient.GoldOpen`.
**Probado:** Play en Studio con `/dorado pala`: captura de «¡TOCA PARA ROMPERLO!» con los 3 círculos. Se rompe sola, sale la pieza y la pantalla se cierra. Sin errores. **No se han probado** los toques a mano.

## 2026-11-25 · seguo970 (Claude) · Parcela 14: se cava en galaxia
**Qué:** el hoyo entero de la parcela 14 (Nebulosa de los Dioses) es ahora de **galaxia**: fondo azul oscuro, nubes de nebulosa moradas, magenta y azules, y muchas estrellas (las grandes con destello en cruz). Antes tenía 6 studs morados arriba y basalto negro debajo.
**Dónde:**
- `MaterialService.Galaxia`: `MaterialVariant` nueva sobre `Pavement`, con `StudsPerTile` 24 y `SetBaseMaterialOverride(Pavement, "Galaxia")`.
- `ReplicatedStorage.Config`:
  - `PLOTS[14].terrain = {{"Pavement"}}`; antes era `{{"Pavement", 6}, {"Basalt"}}`.
  - `TERRAIN_COLORS.Pavement` = blanco; antes era morado 110, 60, 190.
- Texturas generadas con `tools/modelos/Galaxia/texturas.ps1` (`Bright` 1,8). Los ids están en `texturas/IDS.txt`.
**Probado:**
- Antes de cambiarlo, en el terreno solo la parcela 14 usaba `Pavement`. En Play, el hoyo es todo `Pavement` (leído con `ReadVoxels`).
- Capturas: la primera versión salía muy oscura con la luz de la parcela; se aclaró (v2).
- Sin errores.
**Guardado:** todo lo del 25/11 hasta aquí está guardado en Roblox: **versión 844** del place (Team Create, sin publicar).
**Notas:** **una pieza también usa `Pavement`:** `ServerStorage.Finale.SkyPlatform.Part`, la plataforma del cielo de la cinemática del ganador. Ahora también se verá de galaxia. No se ha mirado.

## 2026-11-25 · seguo970 (Claude) · Parcela 15: se cava en oro macizo
**Qué:** el hoyo de la parcela 15 (Trono del Rey Galáctico, la de antes del terreno dorado) ya no es amarillo liso: es **oro macizo brillante**, bloques de oro pulido con juntas finas y brillos. Al cavar, por dentro también es oro.
**Dónde:**
- `MaterialService.OroMacizo`: `MaterialVariant` nueva sobre `Concrete`, con `StudsPerTile` 16 y `SetBaseMaterialOverride(Concrete, "OroMacizo")`.
- `Concrete` solo lo usa la parcela 15, así que no cambia nada más.
- `ReplicatedStorage.Config` → `TERRAIN_COLORS.Concrete = C(255, 255, 255)`; antes era 255, 196, 60.
- Texturas generadas con `tools/modelos/OroMacizo/texturas.ps1 -Cells 64`. Los ids están en `tools/modelos/OroMacizo/texturas/IDS.txt`.
**Probado:** Play en Studio: capturas de la parcela 15. El rayo al hoyo da `Concrete` y el color es blanco. Sin errores. **No se ha mirado** cavando dentro ni en móvil.
**Notas:** para volver atrás, borra `MaterialService.OroMacizo` y pon `Concrete` otra vez a 255, 196, 60.

## 2026-11-25 · seguo970 (Claude) · Ticket dorado: gira poco a poco en la mano
**Qué:** el ticket dorado que llevas en la mano gira despacio sobre sí mismo (una vuelta cada ~5 s), sin moverse de sitio. Todos lo ven girar.
**Dónde:** `StarterPlayer.StarterPlayerScripts.TicketSpin` (LocalScript nuevo): cada fotograma cambia `Tool.Grip` del ticket que tiene en la mano cada personaje (solo en ese cliente). Velocidad: `SPEED = 1.2` rad/s.
**Probado:** Play en Studio: gira 41° en 0,6 s y el centro no se mueve (0,02 studs). Captura. Sin errores. **No se ha visto** con 2 jugadores.

## 2026-11-25 · seguo970 (Claude) · Ticket dorado en el inventario
**Qué:**
- Cuando consigues el ticket dorado, al acabar la animación aparece en tu barra de herramientas, después de la pala, el bate y los objetos.
- La casilla lleva la imagen del ticket entero y cuántos tienes («x1», «x2»…).
- Al sacarlo lo llevas en la mano: un ticket plano con la imagen por los dos lados y unas chispitas.
- Todavía no hace nada al usarlo.
**Dónde:**
- `DiamondServer.Items`: `ticketTool(count)`; en `refresh` está `want.ticket`, con el atributo de herramienta `Count`.
- `DiamondServer.GoldHunt`: atributo del jugador `TicketPending` mientras dura la animación. En `shown` se quita y llama a `Items.refresh`; si no llega, se hace a los 40 s.
- `DiamondClient.Hotbar`: tipo `ticket` (imagen `Config.GOLD.parts.ticket.full`, color dorado, contador).
- Copia: `ServerStorage.CopiasSeguridad.AntesDeTicketInventario_2026-11-25`.
**Probado:** Play en Studio con `/dorado completaticket`:
- Durante la animación no está; al acabar sale en la casilla 3 con «x1».
- Captura con el ticket en la mano.
- Sin errores.
- **No se ha probado** salir y volver a entrar (DataStore apagado en Studio).

## 2026-11-25 · seguo970 (Claude) · Ticket dorado entero: el diamante ya no sale cortado
**Qué:** en la imagen del ticket entero, el marco tapaba la punta de abajo del diamante. Ahora el diamante es un poco más pequeño y se ve entero.
**Dónde:**
- Imagen nueva de ChatGPT: `rbxassetid://124966963850328` (antes `123608847761588`). En `tools/modelos/FosilDorado/premios/ticket_entero*.png` (cambiados) y `IDS.txt`.
- `Config.GOLD.parts.ticket.full`.
- `DiamondClient.GoldOpen`: tamaño de la imagen `1.6 × 0.711`, por la proporción nueva 1024×455.
**Probado:** Play en Studio con `/dorado completaticket`: captura del final con el diamante entero. Sin errores.

## 2026-11-25 · seguo970 (Claude) · Ticket dorado: al final sale el ticket entero
**Qué:** al juntar las 5 piezas del ticket, después del ¡pum! ya no se quedan las 5 piezas rotas en fila: sale una imagen del ticket entero, sin grietas. Es el mismo diseño: marco dorado, diamante azul en el centro y 4 estrellas.
**Dónde:**
- Imagen nueva hecha con ChatGPT (fondo transparente, recortada a 1024×432): `rbxassetid://123608847761588`. Archivos en `tools/modelos/FosilDorado/premios/ticket_entero.png` y `ticket_entero_original.png`, y el id en `IDS.txt`.
- `ReplicatedStorage.Config` → `GOLD.parts.ticket.full`.
- `DiamondClient.GoldOpen`: en el ¡pum! se quitan las piezas y sale `def.full`. Se precarga con las piezas. Las piezas se juntan en fila con separación 0,285.
**Probado:** Play en Studio con `/dorado completaticket`: captura del final con el ticket entero. Sin errores.

## 2026-11-25 · seguo970 (Claude) · Ticket dorado: animación al juntar las 5 piezas
**Qué:**
- Igual que con la Pala Robux: al conseguir la última pieza del ticket dorado, las 5 salen en círculo, giran y se colocan en fila de izquierda a derecha.
- Las piezas son las 5 partes del ticket, así que juntas forman el ticket entero.
- ¡Pum! Un destello, «¡¡TICKET DORADO!!» y «¡Ticket dorado conseguido!», con el ticket balanceándose.
- Las 5 piezas se gastan y te suma 1 ticket (se pueden tener varios).
- **Aún no sirve para nada:** falta decidir dónde se pone (lo dirá seguo970).
**Dónde:**
- `DiamondServer.GoldHunt.open`: rama `kind == "ticket"`, que suma 1 a `p.gold.tickets`, y `debug "completaticket"`.
- `DiamondServer.Data`: atributo `GoldTickets`.
- `DiamondServer.Main`: `/dorado completaticket`.
- `DiamondClient.GoldOpen`: `isTicket` dentro de la animación de juntar piezas.
- Copia: `ServerStorage.CopiasSeguridad.AntesDeTicketCompleto_2026-11-25`.
**Probado:** Play en Studio con `/dorado completaticket`:
- Capturas de las piezas juntándose y del ticket entero.
- `GoldTickets` = 1 y las piezas se quedan a 0.
- Sin errores.
- Después se juntaron un poco más las piezas (separación 0,285); eso no se ha vuelto a ver.

## 2026-11-25 · seguo970 (Claude) · Pala Robux: juntar las 5 piezas te da la pala
**Qué:**
- Al conseguir la última de las 5 piezas de la Pala Robux, después de la pantalla de la pieza aparecen las 5 en círculo.
- Giran y se juntan cada vez más rápido, con un tono que sube y más luz.
- ¡Pum! Un destello blanco y sale la Pala Robux en 3D girando, con «¡¡PALA ROBUX!!» y «¡Ya la tienes en tu inventario!».
- Al acabar, la pala está en tu barra de herramientas, al lado de tu pala normal, y se guarda.
- Las 5 piezas se gastan. Cava con la fuerza de tu nivel.
**Dónde:**
- `DiamondServer.GoldHunt`: `open` (pala completa, `part.complete`), `shown` (da la pala) y `debug "completa"`.
- `DiamondServer.Data` (atributo `RobuxShovel`), `DiamondServer.Shovels.give` (añade la Pala Robux) y `DiamondServer.Main` (`/dorado completa`).
- `DiamondClient.GoldOpen` (animación) y `DiamondClient.Main.doSwing` (ritmo de la Pala Robux = el de tu nivel).
- Copia: `ServerStorage.CopiasSeguridad.AntesDePalaRobuxCompleta_2026-11-25`.
**Probado:** Play en Studio con `/dorado completa`:
- Capturas de la pieza 5/5, las piezas juntándose y la pala saliendo.
- Al acabar tienes Bate, Pala Divina del Diamante y Pala Robux; la pantalla se cierra.
- Sin errores.
- **No se ha probado** cavar con la Pala Robux ni salir y volver a entrar (DataStore apagado en Studio).

## 2026-11-25 · seguo970 (Claude) · Fósil dorado: sonido nuevo al abrirlo (revelación legendaria)
**Qué:** el estallido al abrir un fósil dorado con premio suena ahora a «revelación legendaria» de gacha: un golpe fuerte, una segunda subida brillante y se apaga limpio a los ~3 s.
**Dónde:** `DiamondClient.UIKit` → `goldBurst` = `rbxassetid://71806017567681` («Skybound_Gacha_Reveal_Legendary», de N4W1N, Creator Store, gratis, 3,5 s).
- Antes (sin apuntar aquí) estaba «VC spin chime 5» (`81975878080511`). `GoldOpen` ya lo tocaba entero (`UI.sound("goldBurst", 0.7, 1)`), sin corte.
**Probado:** Play en Studio: carga, suena con fuerza (volumen hasta 315) y se apaga del todo a los 3,4 s. Abierto un fósil de verdad en el terreno dorado: sin errores. **seguo970 lo ha oído y le gusta.**
**Notas:** otra opción parecida, más corta (se apaga en ~1,5 s): «KKC Reveal Legendary» (`135848425992250`).

## 2026-11-25 · seguo970 (Claude) · Fósil dorado: sin las burbujitas del final del estallido
**Qué:** al final del sonido del estallido («4 Win Mythic») se oían unas burbujitas. Ahora el sonido se corta a los 0,7 s con un fundido de 0,15 s. También se han quitado las chispitas (`goldShimmer`) que sonaban al estallar y en la pantalla de la pieza. Siguen sonando al empezar el brillo.
**Dónde:** `DiamondClient.GoldOpen`:
- `worldFx`: `goldBurst` es ahora un `Sound` propio (grupo sfx) que se apaga a los 0,7 s.
- `play`, resultado «pieza»: `goldShimmer` solo suena si está encendida la tensión.
- Copia: `ServerStorage.CopiasSeguridad.AntesDeQuitarBurbujas_2026-11-25`.
**Probado:** Play en Studio con `/dorado pala`:
- El estallido dura 0,92 s en total y después no suena nada.
- `goldShimmer` solo suena al empezar el brillo.
- Sin errores.
- **No se ha podido oír.**

## 2026-11-25 · seguo970 (Claude) · Fósil dorado: estallido con sonido más lujoso
**Qué:** a seguo970 le gusta el «trrrr» que sube mientras brilla, pero no el sonido del estallido. Ahora el estallido suena a premio raro y lujoso, en vez de a golpe de energía.
**Dónde:** `DiamondClient.UIKit` → `goldBurst` = `rbxassetid://100618112435547`: «4 Win Mythic», de Inn_r (Creator Store, gratis, 1,6 s, fuerte desde el principio). Antes era `111341827543769`.
**Probado:** Play en Studio con `/dorado pala`: suena al estallar (volumen hasta 185) y se guarda la pieza. **No se ha podido oír.**
**Notas:** otra opción, si no convence, es «VC spin chime 4» (`85343009717356`), una campana de rareza que pega fuerte y se apaga en ~1 s.

## 2026-11-25 · seguo970 (Claude) · Fósil dorado: brillo de 1,5 s y estallido de energía
**Qué:**
- Cuando un fósil dorado lleva premio, brilla 1,5 s en vez de 0,5 s, cada vez con más luz y chispas, mientras suena un tono que va subiendo.
- Luego estalla con un sonido de **liberación de energía y luz**, en vez del de explosión de roca, y sale la pantalla del premio.
- Esa pantalla ya no vuelve a sonar a roca rota.
**Dónde:**
- `ReplicatedStorage.Config` → `GOLD.glowTime = 1.5` (nuevo).
- `DiamondClient.UIKit` → sonido `goldBurst` = `rbxassetid://111341827543769` («Energy Burst Swing Magic SFX 3», de GleonoffG, Creator Store, gratis, 1,3 s).
- `DiamondClient.GoldOpen` → `worldFx`:
  - Durante el brillo suena `goldRiser` desde los 2,3 s.
  - Al estallar suenan `goldBurst` y `goldShimmer`; antes eran `goldShatter` y `boom`.
  - En `play`, `goldShatter` solo suena si está encendida la tensión.
- Copia de antes: `ServerStorage.CopiasSeguridad.AntesDeBrillo15s_2026-11-25`.
**Probado:** Play en Studio con `/dorado pala`:
- Estalla a ~1,45 s de soltar la E y la pantalla del premio sale a ~2,35 s.
- El tono que sube suena (volumen > 0). Sin errores.
- **No se ha podido oír** cómo queda el sonido.
**Notas:** se miró también «Magic Energy Charge Burst» (`122439012218772`), pero tiene el golpe a mitad de pista y no encaja con el estallido.

## 2026-11-25 · seguo970 (Claude) · Fósiles dorados: sin mochila, se abren donde salen
**Qué:**
- Los fósiles dorados ya no se pueden guardar: se quedan en el suelo del terreno dorado hasta que los abres ahí mismo, como un cofre.
- Ya no se van a la mochila a los 90 s, y no hay botón «Fósiles Dorados ¡ABRIR! xN».
- Todos los que están cerca ven el brillo y la explosión, o el polvo. La pantalla del premio solo la ve el dueño.
- Mientras tengas 3 sin abrir en el suelo, no salen más.
- Los fósiles sin abrir que no están en el suelo aparecen a tu lado cuando entras en el terreno dorado: si saliste del juego, compras de la tienda, `/dorado n`, regalos del admin…
**Dónde:**
- `DiamondServer.GoldHunt`:
  - Sin el temporizador `keepSeconds` ni el atributo `Expires`.
  - `open` solo con `source == "found"`; desde la mochila da «Los fósiles dorados se abren donde salen».
  - Nuevo push para todos `GoldFx {at, prize, owner}`.
  - En el bucle de `start`, salen a tu lado los fósiles sin abrir que te faltan en el suelo (`p.gold.bag` > en el suelo, máx. 3).
  - El aviso de los packs dice que aparecen a tu lado.
- `DiamondClient.HUD` → `goldBtn` siempre oculto.
- `DiamondClient.GoldOpen.fx` (nuevo) y `DiamondClient.Main` → `handlers.GoldFx`.
- `Config.GOLD.keepSeconds` ya no se usa.
- Copia de antes: `ServerStorage.CopiasSeguridad.AntesDeSinMochilaDorada_2026-11-25`.
**Probado:** Play en Studio:
- El botón está oculto.
- Abrir desde la mochila se rechaza.
- `/dorado 2` en el lobby no saca ninguno; al entrar en el terreno salen 2 a tu lado.
- Abrir uno con E manda `GoldFx` y lo quita. Sin errores.
- **Sin probar:** que otro jugador vea el efecto (hacen falta 2 jugadores) y que no desaparezcan pasados 90 s.

## 2026-11-25 · seguo970 (Claude) · Fósil dorado: brilla y explota si tiene premio, se hace polvo si no
**Qué:** al terminar de mantener E sobre un fósil dorado:
- **Con premio** (pieza de la Pala Robux, pieza del ticket o el Robux dorado): el fósil brilla dorado medio segundo (contorno y relleno dorados, luz que crece, chispas, tiembla), explota con fragmentos y chispas, y sale directamente la pantalla del premio.
- **Sin premio:** suena a roca rota, el fósil se deshace en polvo y desaparece. No sale ninguna pantalla.

Si se abre desde la mochila, el fósil aparece delante del jugador y pasa lo mismo. Se ha quitado la fase de tensión de la pantalla (latidos, rayos), pero queda guardada con un interruptor, como los 3 toques.
**Dónde:**
- `ReplicatedStorage.Config` → `GOLD.tension = false` (nuevo; `true` la vuelve a poner).
- `DiamondServer.GoldHunt` → `open`: manda `at`, que es dónde estaba el fósil, en el push `GoldOpen`.
- `DiamondClient.GoldOpen`:
  - `worldFx` (nuevo): usa una copia local de `Assets.GoldFossil`. El brillo usa `Highlight`, `PointLight` y chispas, y la explosión 12 fragmentos de neón. Sonidos: `goldShimmer`, `goldShatter`, `boom`, `break_` y `goldCrack3`.
  - `play`: si no hay premio, termina ahí. Si lo hay, va directo al resultado, sin enseñar el fósil en la pantalla.
- Copia de antes: `ServerStorage.CopiasSeguridad.AntesDeBrilloFosilDorado_2026-11-25`.
**Probado:** Play en Studio:
- Con `/dorado pala`: brillo y luego la pantalla de la pieza.
- Vacío, en el suelo y desde la mochila: la copia del fósil aparece y desaparece en ~0,5 s, sin pantalla.
- Sin errores en la consola.
- **Sin oír** los sonidos. En el terreno dorado, el brillo dorado se distingue poco del suelo dorado.

## 2026-11-25 · seguo970 (Claude) · Piezas del fósil dorado: imágenes precargadas
**Qué:** la primera vez que salía una pieza solo se veía el brillo un momento, porque la imagen aún no había cargado. Ahora las 10 imágenes se cargan al entrar en el juego.
**Dónde:** `DiamondClient.GoldOpen` → `init`: `ContentProvider:PreloadAsync` de `Config.GOLD.parts[*].images`.
**Probado:** Play en Studio: a los pocos segundos de entrar, las 10 imágenes ya están cargadas (estado `Success`).

## 2026-11-25 · seguo970 (Claude) · Fósil dorado: piezas de la Pala Robux y del ticket dorado
**Qué:** un fósil dorado que no lleva el Robux dorado puede dar ahora una pieza de la **Pala Robux** (1 entre 200) o una pieza del **ticket dorado** (1 entre 150). Cada pieza es una de las 5 al azar y se pueden repetir. Al abrirlo sale la imagen de la pieza en grande con «¡PIEZA DE …!» y «Pieza N de 5 · Tienes X/5». Las piezas se guardan, pero **todavía no hacen nada**: falta decidir qué pasa al juntar las 5.
**Dónde:**
- `ReplicatedStorage.Config` → `GOLD.parts` (`shovel` y `ticket`: `chance`, `name` e `images` con las 5 imágenes).
- `DiamondServer.GoldHunt` → `open`: sortea la pieza y la guarda en `p.gold.parts[kind][i]`, que cuenta cuántas tienes de cada una. Manda `part = {kind, i}` en el push `GoldOpen`. `debug` acepta `pala` y `ticket`.
- `DiamondServer.Data` → atributo `GoldParts`, en JSON.
- `DiamondServer.Main` → `/dorado pala` y `/dorado ticket`.
- `DiamondClient.GoldOpen` → `play`: el resultado nuevo «pieza».
- Copia de los 5 scripts de antes en `ServerStorage.CopiasSeguridad.AntesDePiezasFosilDorado_2026-11-25`.
**Probado:** Play en Studio con `/dorado pala` y `/dorado ticket`: sale la imagen, se guarda la pieza (`GoldParts`) y no hay errores. No se han probado las probabilidades de verdad (hacen falta muchos fósiles).
**Notas:** **corrección de la entrada «sin los 3 toques»:** la copia `GoldOpen_con3toques` no se llegó a guardar porque `ServerStorage.CopiasSeguridad` no existía. Se ha creado la carpeta y se ha guardado ahí `GoldOpen` con los toques apagados. Los toques siguen en el código, así que no se ha perdido nada.

## 2026-11-25 · seguo970 (Claude) · Imágenes de los premios del fósil dorado (aún sin usar)
**Qué:** imágenes hechas con ChatGPT de las 5 partes de la **Pala Robux** y las 5 partes del **ticket dorado**, los premios que darán los fósiles dorados (además del Robux dorado). Están subidas a Roblox, pero **todavía no salen en el juego**: faltan los premios y en qué momento enseñarlas.
**Dónde:** `tools/modelos/FosilDorado/premios/`: hojas originales, las 10 piezas recortadas y los ids en `IDS.txt`.
**Probado:** las imágenes se han revisado a ojo. No hay nada en Studio que probar.

## 2026-11-25 · seguo970 (Claude) · Fósil dorado: sin los 3 toques (guardados)
**Qué:** al abrir un fósil dorado ya no hay que tocar 3 veces para romperlo. Sale el fósil y pasa directo a la tensión y al resultado. A seguo970 le gustan los toques y puede que los vuelva a querer, así que **no se ha borrado nada**: están apagados con un interruptor.
**Dónde:**
- `ReplicatedStorage.Config` → `GOLD.taps = false` (nuevo). **Ponerlo a `true` vuelve a poner los 3 toques.**
- `DiamondClient.GoldOpen` → `play`: si `taps` está apagado, no sale «¡TOCA PARA ROMPERLO!» ni los 3 puntos y espera 0,5 s en vez de los toques.
- Copia del script de antes: `ServerStorage.CopiasSeguridad.GoldOpen_con3toques_2026-11-25`.
**Probado:** Play en Studio: abrir uno de la mochila sale sin texto ni puntos, hace la tensión y termina bien. Sin errores en la consola.

## 2026-11-25 · seguo970 (Claude) · Fósil dorado: mantener E para abrirlo
**Qué:** para abrir un fósil dorado en el suelo ya no basta con pulsar E: hay que mantenerla medio segundo, como un cofre de Fortnite. La animación de abrirlo (3 toques) sigue igual.
**Dónde:** `ServerScriptService.DiamondServer.GoldHunt` → `spawnFossil`: `OpenPrompt.HoldDuration` 0,5 (antes 0).
**Probado:** Play en Studio: mantener 0,2 s no lo abre y mantener 0,65 s sí. La captura de Studio no dibuja el aviso de Roblox, así que la barra que se llena no se ha visto.

## 2026-11-25 · seguo970 (Claude) · Plataforma de antes del terreno dorado, en dorado
**Qué:** la plataforma de studs blanca que hay justo antes de la entrada al terreno dorado ahora es de studs dorados, del mismo dorado que sus paredes. Se mantienen las pequeñas diferencias de tono entre piezas.
**Dónde:**
- `Map.Lane.FieldEnd` → las 9 piezas `Plaza` (y sus texturas de studs).
- `Map.GoldField.PlazaFill` (FrontWallFloor, WallStrip, StairHoleFill, GateFloor y las 2 `Plaza` de los lados).
- Base `f0ba46`, más claro u oscuro según el tono que tenía cada pieza.
- Copia de antes en `ServerStorage.FieldEndPlazaBackup`.
**Probado:** capturas en Edit desde la parcela 15 mirando a la entrada.
**Notas:** `ServerStorage.LaneKit` menciona `FieldEnd`; si alguien vuelve a generar el carril con él, la plaza saldría blanca otra vez.

## 2026-11-24 · seguo970 (Claude) · Terreno dorado: sonido al cavar más grave
**Qué:** el tintineo al cavar en el terreno dorado era demasiado agudo. Ahora se toca más grave, a un 75 % de velocidad (unos 5 semitonos más bajo).
**Dónde:** DiamondClient.Main → handlers.Swing (terreno dorado): PlaybackSpeed 0,72–0,80 (antes 0,95–1,07), mismo sonido 134583420216867.
**Probado:** no se ha podido oír desde aquí.
## 2026-11-24 · seguo970 (Claude) · Terreno dorado: otro sonido al cavar (2)
**Qué:** tampoco convencía el de monedas chocando. Ahora suena un tintineo de moneda corto (0,45 s), flojito y con el tono un poco distinto en cada palada.
**Dónde:** DiamondClient.Main → handlers.Swing (terreno dorado): sonido «coin2» 
bxassetid://134583420216867 (Creator Store, gratis, de Scattz_1), volumen 0,18 y velocidad 0,95–1,07. Antes era 133570405319995.
**Probado:** el sonido carga en Studio. No se ha podido oír desde aquí.
## 2026-11-24 · seguo970 (Claude) · Terreno dorado: otro sonido al cavar
**Qué:** a seguo970 no le convencía el «clink» de antes, así que se ha cambiado por un sonido de monedas chocando, flojito y con el tono un poco distinto en cada palada.
**Dónde:** DiamondClient.Main → handlers.Swing (terreno dorado): sonido «Coin Clinking Sound» 
bxassetid://133570405319995 (Creator Store, gratis, de smashman65), dura 1 s, volumen 0,15 y velocidad 0,95–1,07. Antes era 4612374209 con notas pentatónicas.
**Probado:** el sonido carga en Studio. No se ha podido oír desde aquí.
## 2026-11-24 · seguo970 (Claude) · Terreno dorado: «clink» suave y 3 moneditas al cavar
**Qué:**
- **Sonido:** cada palada en las monedas del terreno dorado suena con un «clink» suave y bajito, con una nota distinta cada vez para que no canse aunque caves horas.
- **Moneditas:** salen 3 moneditas del hoyo que suben y se desvanecen en el aire. Antes saltaban 7 monedas con física que caían; además, nunca llegaban a salir porque faltaba el punto de la palada.
**Dónde:**
- `DiamondClient.Main` → `handlers.Swing`, bloque del terreno dorado:
  - Sonido `4612374209` a volumen 0,12, con una nota al azar de una escala pentatónica.
  - 3 piezas ancladas `CoinPop` que suben con una animación y se desvanecen en unos 0,6 s.
- `DiamondServer.Main`: en el resultado de la palada en el terreno dorado se manda `result.digPos`.
**Probado:** Play en Studio con la pala 30, 4 paladas en el terreno dorado: salen 3 monedas por palada (12 en total). El sonido no se ha podido oír desde aquí.

## 2026-11-24 · seguo970 (Claude) · Terreno dorado: paredes doradas
**Qué:** las paredes que rodean el terreno dorado ya no son azules. Ahora son doradas, con studs normales, del mismo dorado que los palos del cartel «Terreno dorado · Solo con la pala 30». Se ha quitado la capa de cuadros que tenían.
**Dónde:** `Map.GoldField.Walls` (East, West, Back, StepE, StepW):
- `Wall`: `f0ba46`.
- Remate `Part`: `ffd36e`, más claro.
- Zócalo `Skirt`: `c8962e`, más oscuro.
- La capa de cuadros que se ha quitado es la textura `78936773448807`.
- Copia de antes en `ServerStorage.TerrenoDoradoParedesBackup`.
**Probado:** capturas desde dentro del terreno dorado.

## 2026-11-24 · seguo970 (Claude) · Las monedas, al terreno dorado (no a la parcela 15)
**Qué:** seguo970 se refería al **terreno dorado**, la zona enorme del final, y no a la parcela 15. Ahora todo el terreno dorado es un montón de monedas de oro: lo de fuera y lo de dentro, al cavar. Al cavar ahí saltan monedas y suena a monedas. La parcela 15 (Trono del Rey Galáctico) vuelve a su amarillo liso de antes.
**Dónde:**
- **Terreno dorado:**
  - Todo su terreno pasa a `Salt`. Antes eran capas de `Limestone`, `Sandstone`, `Glacier` y `Salt`.
  - `MaterialService.MonedasOro` ahora va sobre `Salt`, no sobre `Concrete`.
  - Tinte blanco para `Salt`: `Config.GOLD.colors` (antes `Salt` naranja y `Glacier` dorado) y `DiamondServer.Plots`.
  - Lo que quedaba de `Salt` en el antiguo Abismo se cambió a `Sand`.
- **Parcela 15:** `Config.TERRAIN_COLORS.Concrete` vuelve a 255, 196, 60.
- **Monedas al cavar:** en `DiamondClient.Main`, ahora salen al cavar en el terreno dorado (`Config.inGoldField`).
**Probado:** Play en Studio: capturas del terreno dorado (monedas doradas) y de la parcela 15 (amarillo). **No probado:** las monedas saltando al cavar (hace falta la pala 30).
**Notas:** la copia de antes de todo esto es la **versión 817** del place.

## 2026-11-24 · seguo970 (Claude) · Última parcela: cavar en monedas de oro
**Qué:** el terreno de la parcela 15 (Trono del Rey Galáctico, pala 30) ya no es amarillo liso. Ahora tiene una textura de montón de monedas de oro, con relieve y brillo. Al cavar ahí saltan 7 monedas de oro por los aires y suena a monedas. Antes de hacerlo se guardó una copia del juego en Roblox: la **versión 817**, «Copia antes de las monedas en la parcela 15».
**Dónde:**
- `MaterialService.MonedasOro` (nueva `MaterialVariant`), puesta por encima de `Concrete` con `SetBaseMaterialOverride`.
- `ReplicatedStorage.Config` → `TERRAIN_COLORS.Concrete = C(255, 255, 255)`; antes era 255, 196, 60.
- `DiamondClient.Main`: las monedas que saltan al cavar.
- Texturas: `tools/modelos/Monedas/texturas.ps1`, con los IDs en `texturas/IDS.txt`.
**Probado:** Play en Studio: captura de la parcela con las monedas. Ninguna pieza ni ningún otro terreno usa `Concrete`, así que nada más cambia. **No probado:** las monedas saltando al cavar (hace falta la pala 30).
**Notas:** si no gusta, se puede volver a la versión 817 desde el historial de versiones, o solo quitar `MaterialService.MonedasOro`.

## 2026-11-24 · seguo970 (Claude) · Pala Robux: el pomo gira más lento
**Qué:** el Robux pequeño del pomo gira más despacio: algo más de media vuelta por segundo, en vez de una vuelta y media. A seguo970 le gustan los destellos de la hoja tal como están.
**Dónde:** `Models.Palas.Robux.Pommel.Orbit` (en ServerStorage y en ReplicatedStorage): `Speed = −200` (antes −540).
**Probado:** Play en Studio con la pala en la mano.

## 2026-11-24 · seguo970 (Claude) · Pala Robux: oro pulido, Robux más grandes y destellos de la hoja
**Qué:**
- **Oro pulido:** el dorado ya no se ve rugoso (era el material `Foil`). Ahora es un oro liso y pulido, con mapas PBR.
- **Tamaño:** el Robux de la hoja y el del pomo son un 50 % más grandes. Las monedas y los anillos de luz se han apartado un poco para no chocar.
- **Destellos:** de la hoja salen destellos. Cada ~2 s salta una estrella de luz grande, y van saliendo rayitas de luz disparadas.
**Dónde:** `ServerStorage.Models.Palas.Robux` y su copia en `ReplicatedStorage`: un `SurfaceAppearance` en cada pieza dorada, `Blade` y `Pommel` ×1,5, y `BladeFlash` + `BladeRays` en `Blade.BladeFx`. Texturas nuevas en `tools/modelos/Robux/texturas.ps1`, con los IDs en `texturas/IDS.txt`.
**Probado:** Play en Studio con la pala en la mano. Capturas: oro liso, hoja más grande y rayitas de luz. La consola no da errores (solo los avisos de DataStore).

## 2026-11-24 · seguo970 (Claude) · Pala Robux: hoja girando, destellos y mango arreglado
**Qué:** cambios en la Pala Robux de prueba, que pidió seguo970:
- **Hoja:** da vueltas enteras sobre su eje, en vez de balancearse.
- **Pomo:** el Robux pequeño gira más rápido.
- **Portal y torbellino:** se han quitado el fondo oscuro del agujero y los remolinos; el agujero vuelve a ser hueco.
- **Destellos:** ahora dos estrellas doradas brillantes, con estela y chispitas, dan vueltas al borde del Robux.
- **Mango:** las caras que se veían al revés ahora se ven por los dos lados.
**Dónde:** `ServerStorage.Models.Palas.Robux` (y su copia en `ReplicatedStorage`):
- Quitados `SwirlHoleBase`, `SwirlHoleFront/Back` y `SwirlRingFront/Back`.
- 2 `Glint` nuevos.
- `Orbit` de la `Blade`: `Speed = 200` (sin `Swing`). `Orbit` del `Pommel`: `Speed = −540`.
- `DoubleSided` en todas las mallas.
- La luz de la hoja ahora va en `BladeFx`.
- Textura `glint.png` añadida a `tools/modelos/Robux/texturas.ps1`.
**Probado:** Play en Studio con la pala en la mano. Captura con los destellos girando alrededor del Robux y el agujero hueco, y captura de cerca del mango en Edit.

## 2026-11-24 · seguo970 (Claude) · Pala Robux (de prueba)
**Qué:** nueva pala aparte con forma de símbolo de Robux, toda de oro. En la hoja tiene un remolino dorado girando, como el de la Pala Galáctica: dentro del agujero cuadrado hay una nebulosa dorada fija con un remolino que gira encima, y sobre la cara de la hoja hay otro remolino más grande que gira al revés, así que parece que se hunde hacia el centro.
- La hoja se balancea y flota, y el pomo gira.
- Tres monedas Robux dan vueltas alrededor.
- Tres anillos de luz dorada giran alrededor de la hoja.
- Tiene chispas, luz que respira y la cinta del mango brilla.
- De momento solo se consigue con el comando `/palarobux`; cambia el aspecto, no la fuerza.
**Dónde:**
- `ServerStorage.Models.Palas.Robux` y `ReplicatedStorage.Models.Palas.Robux` (nuevas). El modelo importado está en `ServerStorage.RobuxShovel`.
- `DiamondServer.Main`: comando `/palarobux`.
- `ShovelFx`: `DIG_FX.Robux = coinDig`.
- Texturas: `tools/modelos/Robux/texturas.ps1`, con los IDs en `texturas/IDS.txt`. El `.glb` está en `tools/modelos/Robux/`.
- Detalles en `docs/IMPORTAR_MODELOS.md`.
**Probado:** Play en Studio: la pala se pone en la mano y la consola no da errores (solo los avisos de DataStore). Capturas de cerca de la hoja (se ven los remolinos, las monedas y un anillo de luz) y de cómo la sujeta el personaje. No se ha probado cavar con ella, ni el comando escrito en el chat (se probó llamando a `Shovels.build` directamente), ni en móvil, ni con otro jugador.
**Notas:**
- Del prompt del paquete no se ha hecho: el Tool en `StarterPack` (el juego crea las palas solo), el `Highlight` (son caros), el `Bloom`, ni una animación de golpe propia.
- La hoja se balancea ±30° en vez de dar vueltas enteras, para que el remolino se vea casi siempre.

## 2026-11-24 · bbogatell (Claude) · Probabilidad corta en la tienda y llevar el fósil con los brazos arriba
**Qué:**
- En la sección de fósiles dorados de la tienda la probabilidad pasa a ser solo «1 entre 140.000», en letra pequeña.
- Al llevar un fósil, el personaje lo sujeta con los dos brazos por encima de la cabeza y sin la pala: el servidor guarda la herramienta al cogerlo y la vuelve a guardar si alguien la saca mientras lo lleva; cada cliente pone los brazos arriba a quien lleva uno (a menos de 250 studs).
- El texto «Clic en el suelo para dejarlo» quedaba debajo del botón «Soltar fósil»: ahora va justo encima.
**Dónde:** `DiamondClient.Menus` (banner de los dorados), `DiamondServer.Fossils` (`pickUp` y el bucle de entrega), `StarterPlayerScripts.CarryPose` (nuevo), `DiamondClient.Main` (`placeHint`).
**Probado:** Play en Studio: coger un fósil con la pala en la mano → la pala se guarda, brazos arriba sujetando el fósil (captura); tienda (captura).

## 2026-11-24 · bbogatell (Claude) · Premio = Robux dorado, probabilidades, bloqueo de guardado, estadísticas, límite de peticiones, limpieza y panel de admin
**Qué:**
- **Premio**: ya no se dice «10.000 Robux» en ningún sitio del juego; el premio es «el Robux dorado» (cartel del terreno con la imagen del Robux dorado + «ROBUX DORADO», banner de la tienda, pantalla de premio al abrir un fósil y cinemática del ganador). `Config.GOLD.prize` se queda pero no se enseña.
- **Pack de 10Q monedas**: de 1.499 a 2.998 R$.
- **Probabilidades (política de objetos aleatorios de pago de Roblox)**: ventana «📊» con las probabilidades exactas en la ruleta (botón «Probabilidades»), en cada fósil de la máquina (tipo I/II/III y cada bicho) y en cada fósil del reabastecimiento (botón «%»). El destacado y los dorados ya las enseñaban. Se calculan en `Config.creatureOdds/machineOdds/wheelOdds` con la misma lógica que `Fossils.rollCreature`; comprobado con 60.000 sorteos reales por fósil (diferencia máxima 0,27 puntos).
- **Países donde no se puede vender lo aleatorio**: el servidor mira `PolicyService.ArePaidRandomItemsRestricted` al entrar (si falla, se considera restringido) y pone el atributo `NoPaidRandom`. Entonces la tienda oculta los fósiles de evento, el reabastecimiento, los giros y los fósiles dorados, y `BuyRobux` los rechaza («No disponible en tu país»), también para regalos. `Config.RANDOM_PRODUCTS` dice cuáles son.
- **Bloqueo de sesión del guardado**: cargar y guardar con `UpdateAsync` y un sello `_lock` por servidor. Si otro servidor tiene la partida, espera (cada 5 s) a que la suelte; a los 40 s la coge igualmente (servidor caído). Un servidor que ha perdido la partida ya no escribe y manda al jugador a reconectar. Al salir y al cerrar se suelta.
- **Estadísticas** (`DiamondServer.Analytics`, `AnalyticsService`): embudo del tutorial (11 pasos + terminado), economía de Monedas y Tierra (de dónde vienen y en qué se gastan; lo frecuente se suma y se envía cada minuto), eventos Pala, Bicho (por rareza), FosilDorado y CompraRobux. Solo se ven en el Creator Dashboard con el juego publicado.
- **Límite de peticiones**: cada jugador puede hacer 30 seguidas y luego 12 por segundo (`Request`); un fallo en una petición responde `{ok = false}` en vez de un error.
- **Copias de seguridad fuera del place**: guardada antes la versión 810 del place («Antes de quitar copias de seguridad (24/11)») y quitadas de `ServerStorage` todas las copias (`CopiasSeguridad`, `MapBackup_Clipping`, `DecoracionExteriorBackup`, los `*Backup`, `PlotFrames*`, `PruebasSueltas_workspace`…): de 766.000 a 290.000 instancias. Se quedan los kits (`LaneKit`, `LaneThemes`, `LobbyKit`, builders), `Models`, `ItemModels`, `MapAssets`, `Finale`, `LaneArchesBackup` (lo usa `LaneKit`), las animaciones y los modelos originales de las palas.
- **Panel de administración**: botón 🛡 junto a Ajustes e Invitar (o F2), solo para admins. Lista de jugadores con sus datos; ir a / traer / ver (cámara) / congelar / reaparecer; dar o quitar monedas, tierra, fósiles dorados, trampas, hielos y velocidad; poner pala; expulsar, banear (horas o para siempre, `Players:BanAsync`) y quitar baneo; anuncio para todo el servidor (filtrado por Roblox); regenerar parcela; empezar/terminar evento de fósil raro; cerrar el servidor; registro de las últimas 50 acciones. Todo lo comprueba el servidor (`DiamondServer.Admin`, remote `Remotes.Admin`, límite de 8 por segundo).
**Dónde:** `Config` (`GOLD`, `PRODUCTS.Coins10q`, `RANDOM_PRODUCTS`, `creatureOdds`, `machineOdds`, `wheelOdds`, `ADMINS`), `DiamondServer.Main` (PolicyService, `BuyRobux`, `Request`, admin), `Data` (bloqueo), `Analytics` y `Admin` (nuevos), ganchos en `Bases`, `Training`, `Lane`, `Fossils`, `Tutorial`, `GoldHunt`; `DiamondClient.Menus` (ventana de probabilidades), `AdminPanel` (nuevo), `HUD`, `Main` (aviso `Announce`), `GoldOpen`, `Cinematic`; `Map.GoldField.PrizeSign`.
**Probado (Play en Studio):** probabilidades frente a 60.000 sorteos del servidor; ventanas de la ruleta y de la máquina (capturas); modo «país restringido» (tarjetas ocultas, compras rechazadas, lo demás a la venta); bloqueo con un DataStore falso en memoria y dos servidores simulados (el segundo espera 10 s hasta que el primero suelta, carga 777 monedas, y una escritura vieja del primero se rechaza); límite (de 80 peticiones de golpe pasan 30); panel de admin (todas las acciones sobre mí mismo, anuncio, regenerar, banear/desbanear) y capturas; cartel del terreno y banner de la tienda; 46 scripts sin errores de sintaxis; consola sin errores.
**Notas:** el usuario «seguo970» no existe en Roblox con ese nombre (se habrá cambiado): hay que poner su nombre o id en `Config.ADMINS`. En la prueba se baneó y desbaneó la cuenta 1 (la de Roblox) durante unos segundos: `BanAsync` funciona desde Studio. Las copias quitadas se recuperan desde el historial de versiones (versión 810).

## 2026-11-24 · bbogatell (Claude) · Revisión para el lanzamiento
**Qué:** revisión completa (código, mapa, rendimiento, economía, monetización y normas de Roblox, con búsqueda en internet) de lo que falta para publicar. Sin cambios en el juego.
**Dónde:** `docs/LANZAMIENTO.md` (nuevo).
**Probado:** mediciones en Studio: instancias, piezas y texturas del mapa, tamaño de ServerStorage, latido del servidor, memoria del cliente, precios de palas frente a ingresos y packs de monedas.

## 2026-11-24 · bbogatell (Claude) · Cinemática del principio centrada, cartel «10.000 + logo» e interfaz para consola y VR
**Qué:**
- **Primer plano de la intro**: la cámara empezaba en un lado de la plaza y miraba en diagonal: no se veía ni el terreno ni el cartel. Ahora sale centrada por encima de la plaza (pasada la decoración de la parcela 15, que tapaba si empezaba más atrás) y avanza por el eje del terreno, con el terreno dorado y el cartel «10.000» en el plano. El subtítulo «El terreno dorado / al final del carril» va abajo para no taparlo.
- **Cartel grande del terreno**: «10.000» y detrás el logo de Robux (antes logo + «10.000 ROBUX»). Igual en el cartel de premio de la cinemática del ganador.
- **Consola (mando)**: en las ventanas el mando selecciona el primer botón (cruceta para moverse, A para pulsar) y **B cierra**; **Y** abre la tienda; **L1/R1** cambian de objeto (la barra de Roblox está oculta); con un fósil en la base, **cruceta abajo** lo deja delante de ti, y **cruceta arriba** lo suelta (los textos de ayuda cambian a los botones del mando). En la tele el HUD se separa un 5 % de los bordes (la tele puede recortarlos).
- **VR**: sin cinemática de entrada ni la cámara movida en las cinemáticas (marea con gafas) y sin desenfoque al abrir un fósil dorado. En pantallas casi cuadradas el HUD se encoge en proporción para caber.
**Dónde:** `DiamondClient.Cinematic` (intro, cartel del premio, `camFn` en VR), `Map.GoldField.PrizeSign`, `DiamondClient.Menus` (`open`, `close`, B), `DiamondClient.Hotbar` (L1/R1), `DiamondClient.Main` (Y, cruceta), `DiamondClient.HUD` (`IsTenFootInterface`, `FitScale`), `DiamondClient.GoldOpen` (`blur`).
**Probado:** simulador de Studio en Play: Xbox One 1920 × 1080 (HUD separado del borde, intro con el plano centrado, capturas) y Meta Quest 3 (686 × 734, VR activado: la intro se salta, ningún bloque del HUD fuera de pantalla). Captura del cartel en Edit. Consola sin errores. Studio devuelto a su tamaño normal.
**Notas:** los botones del mando no se han podido pulsar de verdad (el MCP no simula un mando); sin probar con unas gafas reales.

## 2026-11-24 · bbogatell (Claude) · Interfaz para móvil
**Qué:**
- **Solo horizontal**: el juego dejaba girar el móvil (`ScreenOrientation = Sensor`) y el HUD se mide por la altura de la pantalla, así que en vertical los botones se hacían enormes y tapaban casi toda la pantalla (comprobado con el simulador). Ahora `StarterGui.ScreenOrientation` y el `PlayerGui` son `LandscapeSensor`.
- **Joystick libre**: en pantallas táctiles la velocidad, el dinero y la tierra (abajo a la izquierda, justo donde sale el joystick de moverse) pasan arriba a la derecha, bajo la barra de Roblox; el Diario baja un poco (y 0,64) y el botón dorado de «Fósiles dorados» se aparta a la derecha (x 0,6) para no tocar Ajustes e Invitar.
- **Tienda en pantallas pequeñas** (alto < 500): ventana más grande (74 % × 84 %) y títulos de sección más bajos (28 en vez de 44), para ver más contenido.
- El marco de los botones de arriba mide lo que miden los dos botones (100 en vez de 200).
**Dónde:** `StarterGui.ScreenOrientation`, `DiamondClient.Main` (`playerGui.ScreenOrientation`), `DiamondClient.HUD` (`HUD.touchLayout`, `Stats`, `Right`, `GoldBag`, `TopButtons`), `DiamondClient.Menus` (`header`, tamaño de la ventana `Shop`).
**Probado:** con el simulador de dispositivos de Studio, en Play: iPhone 17 Pro en vertical (antes: los botones tapaban la pantalla) y en horizontal, Samsung Galaxy A06 (el más pequeño, 705 × 338: sin solapes entre bloques del HUD, joystick libre) e iPad 10.ª generación; tienda y diario en el iPhone. Consola sin errores. Studio devuelto a su tamaño normal.
**Notas:** en el móvil, los botones de la izquierda (Tienda, oferta, modo lento) siguen a media altura; si estorban al joystick se pueden subir.

## 2026-11-24 · bbogatell (Claude) · Agujero en el suelo entre el lobby y el carril
**Qué:** había una ranura de 4 studs sin suelo entre la última fila de baldosas del lobby (acaba en z −464) y la primera del pasillo del carril (empieza en z −468), a lo ancho de la puerta (x −37 a 37). Tapada con 12 baldosas de 8 × 4 iguales a las del lobby (atributo `GapFix`). La revisión del 23/11 miraba cada 4 studs y no la vio: ahora se ha repasado todo el suelo cada 1 stud.
**Dónde:** `Map.Lobby.Floor` (12 baldosas nuevas en z −466).
**Probado:** rayos cada 1 stud (cada 0,5 en la junta): sin agujeros en el lobby, el pasillo, las 15 parcelas fuera de los hoyos (también la franja junto a las paredes) y la plaza del final.

## 2026-11-23 · bbogatell (Claude) · Arreglo del tutorial (paso 5) y revisión completa del juego
**Qué:**
- **Tutorial atascado en el paso 5 («Llévalo a tu base»)**: ese paso solo avanzaba cuando el cliente avisaba de que estabas en tu base; si dejabas el fósil enseguida, el aviso llegaba tarde (ya sin fósil, `InOwnBase` borrado) y fallaba para siempre, y el gancho de «dejarlo» esperaba el paso 6. Ahora: (1) al dejar el fósil en la base estando en el paso 5, el servidor completa el 5 y el 6; (2) el servidor detecta él mismo que entras en tu base con el fósil (bucle de `Fossils`, sin depender del cliente); (3) quien ya se quedó atascado (paso 5 o 6, sin llevar nada y con un fósil o bicho en la base) se desatasca solo al paso 7 u 8.
- **Guardado agrupado**: el juego pedía guardar después de casi cada acción (22 sitios) y Roblox solo deja escribir la misma clave cada 6 s; con jugadores reales muchas escrituras se encolarían o perderían. Ahora como mucho un guardado cada 8 s por jugador (el que se pide entre medias se hace al acabar ese tiempo, no se pierde nada) y los rankings cada 2 min. Al salir, al cerrar el servidor y al comprar con Robux se guarda al momento.
- **Compras con Robux sin duplicar**: Roblox puede reenviar el mismo recibo; ahora se apuntan las últimas 50 compras (`p.receipts`) y un recibo repetido no se da dos veces.
- **Partida protegida si el DataStore falla al entrar**: antes, si no se podía leer la partida, empezabas de cero y al guardar se **borraba la partida de verdad**. Ahora ese perfil no se guarda nunca (`noSave`) y, en el juego publicado, se expulsa al jugador con «No se pudo cargar tu partida. Vuelve a entrar en un momento».
- **Entrada del terreno dorado**: al quitar la pared delantera quedaba un escalón de terreno de hasta 36 studs a lo largo de toda la entrada (solo el centro era llano). Ahora el borde baja en rampa hasta la altura de la plaza en todo el ancho (como mucho 1,7 de diferencia) y la superficie es arena dorada.
- **Cuenta atrás «Se rellena en…» del carril** tapada por el botón dorado del HUD (estaban en el mismo sitio): bajada justo debajo.
- **Emoji 🥚 fuera** de los textos del fósil dorado (avisos, tutorial, productos): ahora 🦴 (el usuario pidió quitar «huevo» del juego).
- **Pruebas sueltas fuera del mapa**: `workspace.Scene` (x2) y `workspace.Guadana_NeonArcoiris` (bajo tierra, delante del lobby) movidos a `ServerStorage.PruebasSueltas_workspace` (no borrados).
**Dónde:** `DiamondServer.Bases` (`place`), `Fossils` (bucle de entrega), `Tutorial` (`unstick`), `Data` (`save`, `load`), `Main` (`ProcessReceipt`), `StarterPlayerScripts.LaneFx`, textos en `GoldHunt`, `DiamondClient.Main`, `DiamondClient.Tutorial`, `Config`; terreno de `Map.GoldField`.
**Probado (Play en Studio):** tutorial entero (bienvenida → parcela 1 → 9 paladas → fósil → base → dejarlo → se abre → monedas → cinta → pala 2 → resumen); diario, ruleta (y que no deja girar sin giros), estelas, cinta (dinero y Robux), 5 mejoras de base, palas 2-6, máquina de fósiles → base → abrir → cobrar → vender bicho; los 69 productos y pases de Robux (solo rechaza los esperados); trampa, hielo y bate; cavar en las 15 parcelas con la pala 30; regenerar una parcela estando dentro (te saca al borde); «Salir del hoyo»; morir y reaparecer con pala, bate y barra de objetos; las 11 ventanas; terreno dorado (entrar andando por varios puntos, fósil, abrir). Mapa: ninguna pieza suelta, sin agujeros en el lobby, el carril ni la entrada al terreno, y ningún hueco en las paredes. Consola sin errores de scripts.
**Notas:** sin probar con 2 jugadores (golpes, robos, regalos, trampa/hielo sobre otro) ni en móvil. No hay bloqueo de sesión del guardado (ver `PENDIENTES.md`). `workspace.Lighting` es una carpeta con efectos que dentro de `workspace` no hacen nada (resto inofensivo, no tocado).

## 2026-11-19 · bbogatell (Claude) · Terreno dorado: sin pared delantera y paredes azul cielo
**Qué:** se quita la pared delantera del terreno dorado (la que daba a la plaza del final del carril, con el portón pequeño): ahora la entrada es de todo el ancho. La barrera que solo deja pasar con la pala 30 va de pared a pared (422 de ancho y 112 de alto). El arco con el cartel «TERRENO DORADO · Solo con la PALA 30» se queda en el centro, como entrada. Suelo nuevo donde estaba la pared. Las paredes que quedan (lados, fondo y los tramos que las unen con el carril) pasan de dorado a **azul cielo** (pared, cuadros, zócalo y remate).
**Dónde:** `Map.GoldField.Walls` (fuera `FrontE`, `FrontW`, `GateTop`; copia en `CopiasSeguridad.CazaDiamante_quitada_2026-11-19.GoldField_ParedDelantera_quitada`), `GoldField.Gate.GateBarrier`, `GoldField.PlazaFill.FrontWallFloor`.
**Probado:** rayos: suelo sin agujeros en toda la entrada; Play con la pala 1: andando hacia el terreno a 150 studs del arco se queda en la barrera (z −3078,9); captura.

## 2026-11-19 · bbogatell (Claude) · Botones de arriba: negros del todo y quietos
**Qué:** los botones de Ajustes e Invitar de la barra de arriba botaban porque `UIFx` (la animación de la interfaz) les ponía su efecto de «respirar» a los iconos, brillos y chispas. Ahora `UIFx` no toca nada dentro de `TopButtons`. El fondo es negro del todo (antes semitransparente); al pasar el ratón se pone gris oscuro y al pulsar un poco más claro, sin moverse.
**Dónde:** `DiamondClient.UIFx` (`consider`), `DiamondClient.HUD` (`topButton`).
**Probado:** Play en Studio: a los 14 s ningún efecto (`FxBreath`/`UIScale`/chispas) dentro de los botones, fondo (0, 0, 0) sin transparencia, captura.

## 2026-11-19 · bbogatell (Claude) · Fuera el botón VIP; Ajustes e Invitar arriba, como los botones de Roblox
**Qué:** se quita el botón **VIP** del HUD (la tienda sigue teniendo todo lo de Robux). **Ajustes** e **Invitar** salen de la columna de la derecha y pasan arriba a la izquierda, justo después de los botones de Roblox: pequeños (44 px), redondos, negros semitransparentes con el icono blanco (los iconos de rueda dentada y de añadir amigo del propio Roblox), y se aclaran al pasar el ratón o pulsarlos, como los de Roblox. A la derecha solo queda el Diario.
**Dónde:** `DiamondClient.HUD` (`TopButtons`, colocado con `GuiService.TopbarInset`; `HUD.settingsBtn`/`HUD.inviteBtn` son ahora esos botones; `HUD.vipBtn`/`robuxBtn` ya no existen), `DiamondClient.Main` (sin el clic del VIP).
**Probado:** Play en Studio: los dos botones arriba a la izquierda en x 208 y 264 (la zona libre de la barra de Roblox empieza en 208), el de Ajustes abre su ventana, sin errores. Las capturas de Studio no enseñan los botones de Roblox: falta verlo en un servidor real o en móvil.

## 2026-11-19 · bbogatell (Claude) · Sonidos nuevos al abrir un fósil dorado y variantes raras mucho más raras
**Qué:**
- **Sonidos nuevos** (los de antes no le gustaban al usuario), todos de la Creator Store y comprobados que cargan: cada toque = roca que se agrieta (3 versiones de «Rock Cracks Rock Hitting Rock Impact Debris», ProSoundEffects); al romperse = «Rock Impact 7» (ProSoundEffects); tensión = latido «Slow Heartbeat»; en las variantes raras además una subida («REVERSE HARD STOP - Noise Build 02», APM) y un brillo («bling_diamond_pickup_3»); premio = «Prepare For Glory E» (APM) con el brillo. Fuera los «hit», «break_», «tick», «boom», «success» y «error» que se usaban. El aviso de fósil dorado encontrado en el terreno también usa el brillo + una grieta.
- **Probabilidades de las animaciones raras** mucho más bajas (`Config.GOLD.variants`, pesos sobre 1000): normal 97,5 %, dorada 2 %, arcoíris 0,4 %, latido 0,1 % (antes 88 / 8 / 3 / 1). Si toca el premio sigue saliendo siempre una rara.
**Dónde:** `DiamondClient.UIKit` (`UI.SOUNDS.goldCrack1-3`, `goldShatter`, `goldHeart`, `goldRiser`, `goldShimmer`, `goldWin`), `DiamondClient.GoldOpen`, `DiamondClient.Main` (`GoldFound`), `Config.GOLD.variants`.
**Probado:** en Play, los 14 sonidos candidatos cargan (duraciones 1-10 s). Variante «latido» con premio: suenan las 3 grietas, 5 latidos, la subida, la rotura, el brillo y la fanfarria (17 s); variante «dorada» sin premio: 3 grietas, 7 latidos, subida, brillo y rotura (12 s), sin errores.

## 2026-11-19 · bbogatell (Claude) · Fósil dorado vacío: sin texto
**Qué:** cuando el fósil dorado no lleva el Robux dorado, la animación ya no enseña nada más: el fósil explota, se ve roto y vacío 1,4 s y se cierra. Sin «Vacío…», sin «¡Sigue cavando!», sin el contador de fósiles abiertos y sin el sonido de error.
**Dónde:** `DiamondClient.GoldOpen.play` (rama sin premio).
**Probado:** Play en Studio: captura del final sin premio (solo el fósil roto).

## 2026-11-19 · bbogatell (Claude) · Fósil dorado nuevo (3D e imágenes) y animación de abrir con imágenes planas
**Qué:**
- **Dibujo de referencia** del fósil dorado con ChatGPT: ya no es un huevo, es una losa redonda de roca de oro facetada con un cráneo de T-Rex, costillas, garra, vértebras y cristales.
- **Modelo 3D nuevo** (`Assets.GoldFossil`) hecho a partir de ese dibujo (113 piezas). El de huevo queda en la copia de seguridad.
- **Animación de abrir con imágenes planas**: 6 fotogramas del mismo fósil (entero → grietas → más grietas → a punto de romper → explotando → roto y vacío). Cada toque pasa al siguiente; al final, explosión con destello y el **Robux dorado** (imagen) o el fósil roto vacío. Las esquirlas que saltan son trozos de roca dorada.
- **Iconos**: el fósil dorado (lateral de la tienda, cartel de la sección y botón del HUD), los 3 packs (cojín con 1, cofre con 5, montaña con corona de 15) y el Robux dorado.
- **Arreglo**: la arena dorada salía blanca en Play porque el color del material cambiado en Edit no llega al juego; ahora lo pone el código al arrancar (`Config.GOLD.colors`).
**Dónde:** `ReplicatedStorage.Assets.GoldFossil`, `DiamondClient.GoldOpen` (`IMG`), `Menus` (`SHOP_IMG.railDorados/goldFossil/goldPacks`), `HUD` (icono del botón dorado), `Config.GOLD.colors`, `GoldHunt.start`.
**Probado:** Play en Studio: línea de tiempo de la animación (F1 0 s → F2 4 s → F3 5,6 s → F4 7,1 s → F5 9,7 s → Robux 10,2 s) y capturas del resultado vacío y del premio; tienda con los 3 packs; botón del HUD; fósil 3D saliendo en el terreno; arena dorada en Play.

## 2026-11-19 · bbogatell (Claude) · GRAN CAMBIO: fuera la caza del diamante, llega el TERRENO DORADO
**Qué:** se quita entera la caza del diamante (barrera, cuenta atrás, diamante escondido, reloj de arriba, pantalla gigante, cartel de la estatua, lobby de después de la caza, `/empezar`, `/rayosx`). En su lugar, al final del carril:
- **Terreno dorado** de 416 × 416 (el triple de superficie que el campo de 240 × 240) con montañas en los bordes y colinas dentro, todo excavable; arena dorada, montañas de arenisca y vetas de oro bajo tierra. Paredes doradas de studs y un portón con barrera: **solo se entra con la pala 30** (y el servidor saca a quien entre sin ella).
- **Fósiles dorados**: salen cavando, uno cada ~2 min de media (por tiempo, no por clics), con un haz de luz, y se abren allí mismo («¡Abrir!»). Si no se abren en 90 s quedan en la mochila; botón dorado «¡ABRIR! xN» arriba en el centro del HUD (donde estaba el reloj).
- **Apertura con animación**: 3 toques para romperlo (se rompe solo si no tocas), tensión y resultado: **Robux dorado** o «Vacío». 4 variantes: normal (88 %) y 3 raras (dorada 8 %, arcoíris 3 %, latido con 3-2-1 1 %); si toca el premio siempre sale una rara.
- **Robux dorado = 10.000 Robux**: 1 entre 140.000 por fósil, **un solo ganador** en todo el juego (DataStore + aviso a todos los servidores). Entonces: cinemática del ganador bailando (la de antes, con el Robux dorado en vez del diamante), terreno cerrado y cartel «PRÓXIMAMENTE · Lo encontró …».
- **Tienda**: apartado nuevo «Fósiles Dorados» (2.º en la barra lateral): packs de 1 / 5 / 15 por 199 / 799 / 1.999 R$ (ids a 0), solo con la pala 30, con la probabilidad a la vista; «AGOTADO» cuando ya hay ganador.
- **Cinemática de entrada**: vuela sobre el terreno dorado y el Robux dorado baja del cielo, choca y se mete en la tierra («¡Encuéntralo con la Pala 30!»).
- Modelos nuevos hechos desde cero: `Assets.GoldFossil` y `Assets.GoldRobux`.
**Dónde:** servidor `DiamondServer.GoldHunt` (nuevo), `Main` (cavar, `OpenGold`, `GoldShown`, packs, `/dorado`, `/finalizar`), `Finale`, `Data` (`p.gold`, atributo `GoldBag`); cliente `DiamondClient.GoldOpen` (nuevo), `Main`, `HUD`, `Cinematic`, `Menus`, `Tutorial` (paso 1); `Config.GOLD` y `Config.inGoldField`; mapa `Map.GoldField` (sustituye a `Map.Field`; `Walls.Field` y la escalera/barandillas de `FieldEnd` quitadas). Borrados: `DiamondServer.Event`, `DiamondServer.PostHunt`, `StarterPlayerScripts.StatueBoard`, `ServerStorage.Secret`, `ServerStorage.PostHunt`. Copia de todo lo quitado (scripts, campo, paredes, `FieldEnd`, estatua y terreno del campo) en `ServerStorage.CopiasSeguridad.CazaDiamante_quitada_2026-11-19`.
**Probado:** Play en Studio: intro nueva; barrera cerrada con pala 1 y abierta con pala 30; cavar en el terreno → fósil dorado (con `/dorado fosil`), sale en el hoyo y cuenta en la mochila; las 4 animaciones con y sin premio (capturas); ganador forzado (`/dorado gana`) → cinemática del ganador → vuelta al lobby con las herramientas, terreno cerrado, cartel PRÓXIMAMENTE, botón dorado oculto, tienda «AGOTADO» y compra rechazada; jugador con pala 5 dentro → el servidor lo saca a la plaza; rayos: la plaza sin agujeros.
**Notas:** las imágenes de ChatGPT del fósil dorado y los packs están pendientes (la sesión de ChatGPT del navegador se cerró): ahora se usa el modelo 3D y 🥚. Vender fósiles que pueden dar Robux puede chocar con las normas de Roblox (ver `PENDIENTES.md`). Salt y Glacier quedan reservados al terreno dorado (color global por material). Sin probar con 2 jugadores ni publicado (ganador entre servidores).

## 2026-11-17 · bbogatell (Claude) · Iconos nuevos en el lateral de la tienda
**Qué:** la barra de saltos de la derecha de la tienda (Destacado, Palas, Velocidad, Dinero, Objetos) usaba iconos provisionales (UI.ICONS y emojis). Ahora lleva imágenes hechas con ChatGPT en el mismo estilo que las cartas: corona, pala dorada con diamante, zapatilla con alas, saco de dinero y mochila con bate, hielo y trampa. También el botón de regalo, que era el emoji 🎁, pasa a una caja de regalo.
**Dónde:** `DiamondClient.Menus` → `SHOP_IMG.railDestacado/railPalas/railVelocidad/railDinero/railObjetos` y `SHOP_IMG.gift`.
**Probado:** Play en Studio: captura de la tienda con la barra lateral nueva.

## 2026-11-17 · bbogatell (Claude) · Arreglo: las estelas de dinero compradas con Robux no se daban
**Qué:** al comprar con el botón morado (Robux) una estela que también se vende por dinero (`TrailR2-16`), el servidor la apuntaba en `rtrails` (la lista de las estelas solo-Robux 17-20), pero `Config.ownsTrail` mira `owned` para las de dinero: no contaba como tuya ni se equipaba. Ahora `grantTrail` la guarda en `owned` (o en `rtrails` si es solo-Robux), y `ownsTrail` también acepta las que quedaron en `rtrails` en guardados anteriores.
**Dónde:** `DiamondServer.Training.grantTrail`, `Config.ownsTrail`.
**Probado:** Play en Studio (compra simulada): `TrailR5` y `Trail17` → `TrailsOwned` pasa de `[]` a `[5,17]` y se equipa la última.

## 2026-11-17 · bbogatell (Claude) · Imágenes de las 8 últimas estelas (20 de 20)
**Qué:** hechas con ChatGPT (otra cuenta) las imágenes que faltaban: Tormenta Eléctrica, Inframundo, Galaxia, Dragón, Arcoíris, Agujero Negro, Divina y Supernova, mismo estilo que las 12 primeras. Ya no queda ninguna estela con la franja + emoji.
**Dónde:** `DiamondClient.Menus` → `SHOP_IMG.trail[13..20]`.
**Probado:** Play en Studio: tienda de estelas recorrida hasta el final, las 20 con su imagen.

## 2026-11-17 · bbogatell (Claude) · Imágenes de las estelas en la tienda (12 de 20)
**Qué:** las cartas de la tienda de estelas llevan una imagen hecha con ChatGPT (zapatilla corriendo con su efecto, estilo de la tienda) en vez de la franja de color + emoji. Hechas las 12 primeras: Polvo, Huellas Brillantes, Burbujas, Corazones, Jardín, Melodía, Fuego, Ventisca, Fantasmal, Tóxica, Sakura y Estrellas Fugaces. Las 8 restantes (Tormenta Eléctrica, Inframundo, Galaxia, Dragón, Arcoíris, Agujero Negro, Divina, Supernova) siguen con la franja y el emoji: la cuenta de ChatGPT llegó al límite de imágenes.
**Dónde:** `DiamondClient.Menus` → `SHOP_IMG.trail[n]` y la carta de `buildTrails` (si hay imagen, oculta la franja).
**Probado:** Play en Studio: captura de la tienda de estelas con las imágenes.

## 2026-11-17 · bbogatell (Claude) · Bases del lobby más juntas y lobby más pequeño
**Qué:** las 7 bases, casi pegadas: 58 studs entre centros (8 de hueco entre vallas) tanto en la fila del fondo como en los lados; las laterales más cerca de la puerta y las 3 del fondo a la misma distancia de ellas que antes. Lobby de 440 × 319 a 428 × 272. Respetado el espacio para agrandar cada base al máximo (50 hacia atrás) y su cinta/carteles delante: comprobado por cálculo que ninguna huella se solapa ni toca las paredes.
**Dónde:** `Lobby.PlotFrames` (fondo z −272, x 0/±58; lados x ±134, z −337/−395), `Lobby.Floor` (1.836 baldosas), `Walls.Lobby`, `Map.Bounds`.
**Probado:** captura desde arriba; rayos: suelo sin agujeros y paredes cerradas salvo la puerta; Play: base del fondo agrandada al máximo sin tocar la pared.

## 2026-11-17 · bbogatell (Claude) · Las 3 bases del fondo, más atrás
**Qué:** las 3 bases del fondo del lobby (las más lejanas de la puerta) quedaban justo delante de las 2 laterales más cercanas. Se alejan 40 studs (z −265 → −225) y la pared del fondo del lobby con ellas (z −185 → −145): el lobby pasa a 440 × 319 (sigue más corto que el original, 334). Suelo, paredes laterales y muros invisibles ajustados.
**Dónde:** `Lobby.PlotFrames.Plot1-3`, `Lobby.Floor` (+275 baldosas), `Walls.Lobby` (Front, West, East), `Map.Bounds`.
**Probado:** captura desde arriba; rayos: sin agujeros en el suelo y paredes cerradas salvo la puerta.

## 2026-11-17 · bbogatell (Claude) · Lista de cambios (parte 2): lobby en U con 7 bases, puestos orientados
**Qué:**
- **Lobby más ancho y más corto:** de 300 × 334 a 440 × 279 (paredes en x ±220 y z −185; la del fondo, con la puerta del carril, sigue en z −464). Suelo rehecho con las mismas baldosas de cuadros (1.925); muros invisibles (`Map.Bounds`) movidos a las paredes nuevas.
- **7 bases en U** abierta hacia la puerta de la caza: 3 al fondo, frente a la puerta (x −62, 0, 62), y 2 en cada lado (x ±140). **Todas con la entrada hacia el centro**; crecen hacia la pared al agrandarlas y la cinta y los carteles quedan delante, mirando al centro. La base 8 se ha quitado.
- **Código:** cada base tiene su giro (atributo `Yaw`); nuevo `Config.baseFrame(model)`. `Bases` (dentro/fuera, colocar, dibujar, valla, cartel de agrandar), `Training` (cinta y cartel), `Plots` (`plot.frame`), `Tutorial` (atributo `BaseYaw`) y el cliente (aviso de no cavar en tu base) lo usan en vez del antiguo `BASE.facing` (que solo permitía mirar a −Z o +Z).
- **Cofre del diario y tienda de estelas:** girados para mirar hacia las bases (antes miraban a los lados).
**Dónde:** `Map.Lobby` (Floor, PlotFrames, Daily, TrailShop), `Map.Walls.Lobby`, `Map.Bounds`; `Config`, `DiamondServer.Bases/Plots/Training/Tutorial`, `DiamondClient.Main`. Copia completa de antes (lobby, paredes, límites y scripts): `ServerStorage.CopiasSeguridad.Lobby_antes_U_2026-11-17`.
**Probado:** Play en Studio en una base del fondo (Plot1) y en una lateral (Plot4, `Yaw` 90): base asignada, valla con la entrada hacia el centro, agrandada al máximo (crece hacia la pared), 7 fósiles/bichos dentro, colocar un fósil con clic, cinta (+12 de velocidad en 3 s). Rayos: sin agujeros en el suelo y paredes cerradas salvo la puerta del carril. Sin errores.
**Notas:** con 7 bases hay que poner **7 jugadores por servidor** en Game Settings (PENDIENTES). Sin probar con varios jugadores a la vez.

## 2026-11-17 · bbogatell (Claude) · Lista de cambios (parte 1): economía, fallos y mejoras
**Qué:**
- **Probabilidad de fósil:** la Pala 1 sigue en 10 %; desde la Pala 2 baja exponencialmente (mismo factor cada pala) de 4,5 % a 0,4 % con la última (antes 9,3 % → 2 %): Pala 5 3,5 %, 10 2,25 %, 15 1,5 %, 20 0,95 %, 25 0,6 %. Nuevos `FOSSIL.secondChance` y `lastChance`.
- **Precio de las palas:** cada una cuesta al menos el doble que antes y al menos 2,5 veces la anterior (curva exponencial sin rellanos): 3 = 10K, 5 = 63K, 10 = 11M, 15 = 3B, 20 = 330B, 25 = 33T, 30 = 3,3Q.
- **×2 Monedas:** 149 → 449 Robux.
- **Botón rojo de la oferta de 50 fósiles:** ahora verde como los demás.
- **Mapa sin cargar a trozos:** `StreamingMinRadius` 64 → 3600 y `StreamingTargetRadius` 3600 → 4000 (todo el mapa se carga a la vez).
- **Palas de la tienda cortadas:** la cámara de la vista 3D se aleja lo justo para que quepan enteras al girar (alto y giro más ancho).
- **Icono de la pala en la barra que se descolocaba:** usa el modelo guardado de la pala (antes copiaba las piezas de la herramienta, a veces antes de que estuvieran en su sitio) y la cámara se ajusta a su tamaño.
- **Fósiles/bichos que se desmontaban:** sus modelos ahora llegan al cliente de una pieza (`ModelStreamingMode = Atomic`), porque el cliente los mueve (flotar, girar, animar) y las piezas que llegaban tarde se quedaban atrás.
- **Fósil perdido al rellenarse la parcela:** justo antes de rellenarse, los fósiles sueltos que hay en el hoyo suben al borde (y se reinicia su tiempo para desaparecer). Nuevo `Lane.onBeforeRegen`.
- **Tutorial atascado en el paso 5:** si se caía el fósil camino a casa, el tutorial volvía al paso 4 pero el cliente recordaba que ya había avisado del paso 5 y no volvía a avisar; ahora lo olvida al cambiar de paso.
- **Tutorial, comprar la Pala 2:** el botón Tienda tiene un halo amarillo grueso que late, el botón crece y encoge, una mano grande y una burbuja «¡PULSA AQUÍ!».
- **Diamante gigante del campo:** gira y flota despacio, con una capa brillante (ForceField azul), destellos dorados, estrellas que suben y un aura; luz más fuerte. (Se probaron anillos de luces alrededor: tapaban el diamante, quitados.)
- **Ruleta:** el fósil que toca te lo da en la mano al parar la ruleta («¡Llévalo a tu base!»); si llevabas otro, ese cae al suelo.
- **Sonido al encontrar un fósil según su rareza:** uno por rareza, cada vez más épico (`UIKit.RARITY_SOUNDS`, 12 sonidos de la Creator Store; todos cargan).
- **Icono de fósiles en espera:** al comprar fósiles que no caben, sale grande en el centro 1 s y vuela pequeño abajo a la derecha con el número; al pasar el ratón (o tocar) explica «Vende un bicho o amplía tu base y aparecerán solos». Desaparece cuando caben todos. Quitado el aviso «Base llena».
**Dónde:** `Config` (FOSSIL, `fossilChance`, SHOVELS, PASSES); `workspace` streaming; `DiamondClient.Menus` (`shovelViewport`, botón destacado, ruleta); `DiamondClient.Hotbar`; `DiamondServer.Looks`; `DiamondServer.Lane` + `Fossils`; `DiamondClient.Tutorial`; `Map.Field.PrizeShow` (`DiamondShine`, `DiamondFx`) + animación en `DiamondClient.Main`; `DiamondServer.Main` (`SpinWheel`, toast); `DiamondClient.UIKit`; nuevo `DiamondClient.PendingFossils`. Copias: `CopiasSeguridad.PrizeShow_antes_brillo_2026-11-17`.
**Probado:** Play en Studio: sonidos (12 cargan), icono de espera (grande → derecha, texto al pasar el ratón), ruleta (Fósil Épico en la mano), diamante (captura), tutorial paso 10 (captura), palas de la tienda (captura). Sin errores en la consola. Sin probar con jugadores reales: el fallo del paso 5 (era intermitente) y el de la parcela rellenada.

## 2026-11-17 · bbogatell (Claude) · Tamaño de los bichos progresivo, del Dodo al T-Rex Galáctico
**Qué:** antes cada bicho medía lo que tuviera su modelo (y solo los que dan más de 1.000 M crecían), así que había saltos y algunos de rareza alta eran más pequeños que otros más baratos. Ahora todos los bichos, ordenados por lo que dan por segundo (empates por número), crecen poco a poco: el primero (Dodo Corriente) mide 3,8 studs y el último (T-Rex Galáctico) 96, y cada uno es un poco más grande que el anterior (mismo factor de uno a otro). «Tamaño» = el alto, o el 60 % del largo en los bichos largos y bajos (para que una serpiente no salga enorme a lo largo). Ejemplos: 22 → 5,6 · 44 → 8,5 · 66 → 12,8 · 89 → 19,3 · 113 → 29 · 126 → 43,7 · 152 → 65,8 · 174 → 96.
**Dónde:** `DiamondServer.Looks` (nuevo `Looks.sizeScale`, usado por `Looks.creature` y `Looks.creatureLod`; constantes `SIZE_FIRST`, `SIZE_LAST`). `Config.creatureScale` y `Config.CREATURE_EXTRA_SCALE` ya no se usan. Copia de antes: `ServerStorage.CopiasSeguridad.Looks_antes_escala_progresiva_2026-11-16`.
**Probado:** Play en Studio: los 198 bichos (y su versión de lejos) se crean sin errores y su tamaño crece siempre en ese orden (0 fallos); captura de una base con 6 bichos de rarezas distintas.
**Notas:** los más grandes sobresalen de la base (ya pasaba). Para cambiar el tamaño del primero o del último, tocar `SIZE_FIRST` / `SIZE_LAST`.

## 2026-11-16 · bbogatell (Claude) · T-Rex Galáctico sin base, en el suelo y otro 25 % más grande
**Qué:** al T-Rex Galáctico (174) se le quita su base (63 piezas `Role = "Base"`), se baja 2,56 studs para que las patas toquen el suelo (con sus puntos de giro) y se hace un 25 % más grande que antes: `Config.CREATURE_EXTRA_SCALE[174]` de 1,75 a 2,1875 (unos 96 studs de alto ya sin base). Regenerada su versión de lejos.
**Dónde:** `ServerStorage.Models.Bichos.174`, `Models.BichosLod.174`, `Config`. Copia de antes: `ServerStorage.CopiasSeguridad.Bicho174_antes_sin_base_2026-11-16`.
**Probado:** Play en Studio: colocado como en una base, lo más bajo queda a 0,00 del suelo; captura. Sin errores.

## 2026-11-16 · bbogatell (Claude) · T-Rex Galáctico +75 % y todos los bichos apoyados en el suelo
**Qué:**
- **T-Rex Galáctico (174):** `Config.CREATURE_EXTRA_SCALE[174]` de 1,25 a 1,75 (unos 108 studs de alto).
- **Ningún bicho flota:** 116 bichos tenían la pieza visible más baja por encima del suelo de su base (hasta 6,7 studs, el 122; muchos por haber perdido la base redonda). Bajadas todas sus piezas (menos la `Root`, que marca el suelo) para que lo más bajo toque el suelo, y bajados con ellas los puntos de giro del rig (atributos `...Pivot`, relativos a la `Root`) para que las animaciones sigan cuadrando. Cada modelo guarda cuánto se bajó en el atributo `GroundShift`. Los que tienen base tocan el suelo con la base. Quedan por debajo a propósito: 41 y 47 (la cola en su agua), 174 (rocas bajo su base) y 93 (la concha 0,7 hundida). Regeneradas las 198 versiones de lejos.
**Dónde:** `ServerStorage.Models.Bichos` (116 modelos), `Models.BichosLod`, `Config`.
**Probado:** Play en Studio, pasarela de prueba con los bichos colocados como en una base (la `Root` sobre el suelo): medido que ninguno queda por encima del suelo; captura del 122. Sin errores en la consola.
**Notas:** los constructores (`CreatureBuilders`) no tienen este ajuste: si se regenera un bicho, hay que volver a bajarlo.

## 2026-11-16 · bbogatell (Claude) · T-Rex Galáctico más grande, casco del 64 y fuera las bases redondas
**Qué:**
- **T-Rex Galáctico (174):** un 25 % más grande que antes (unos 77 studs de alto), en el modelo completo y en el de lejos. Nuevo `Config.CREATURE_EXTRA_SCALE = {[174] = 1.25}`, que multiplica en `Config.creatureScale`.
- **Gorilasaurio Cósmico (64):** el aro del cuello del casco estaba horizontal bajo la barbilla y el cuello sale por detrás de la cabeza. Girado 90° alrededor del centro del casco: ahora rodea el cuello por detrás. Arreglado en el modelo y en su constructor (`CreatureBuilders.Gorilasaurio`).
- **Bases redondas:** quitadas de todos los bichos (las piezas con `Role = "Base"`), salvo las de 41, 47, 60, 67, 72, 76, 88, 102, 103, 107, 116, 119, 125, 138, 140, 141, 142, 158 y 174. Son 10.021 piezas de 149 bichos (30 bichos ya no tenían base). Regeneradas las 198 versiones de lejos (`Models.BichosLod`) para que tampoco la lleven.
**Dónde:** `ServerStorage.Models.Bichos`, `Models.BichosLod`, `CreatureBuilders.Gorilasaurio`, `Config`. Copias: `ServerStorage.CopiasSeguridad.BasesBichos_quitadas_2026-11-16` (las piezas quitadas, por id) y `Bicho64_antes_casco_2026-11-16`.
**Probado:** Play en Studio: los 198 bichos se crean sin errores en la pasarela de prueba; captura del 64 con el casco nuevo y del 15 sin base. Sin errores en la consola.
**Notas:** los constructores de `ServerStorage.CreatureBuilders` siguen creando la base: si se vuelve a generar un bicho, hay que quitarle las piezas `Role = "Base"` (salvo los de la lista).

## 2026-11-16 · bbogatell (Claude) · Menos brillo; tienda: trampas/hielo solo de 3 en 3 y ×2 Monedas en Dinero
**Qué:**
- **Brillo:** Bloom de intensidad 0,6 → 0,3, umbral 1,6 → 2 y tamaño 30 → 24; rayos de sol 0,12 → 0,06.
- **Alfombra voladora:** ya estaba quitada del juego y de la tienda (12/11); comprobado que no queda nada (solo la línea que se la quita a quien la tuviera guardada).
- **Tienda:** quitadas las ofertas de 10 trampas y 10 hielos (también de `Config.PRODUCTS`): solo «3 Trampas» y «3 Hielos». La carta «×2 MONEDAS» pasa de Objetos al principio de la sección Dinero.
**Dónde:** `Lighting.Bloom`, `Lighting.SunRays`; `Config.PRODUCTS` (fuera `Traps10`, `Freeze10`); `DiamondClient.Menus` (secciones dinero y objetos, `refreshShop`); `docs/PENDIENTES.md`.
**Probado:** Play en Studio: capturas de Dinero (×2 Monedas arriba) y Objetos (3 Trampas, 3 Hielos y los giros). Sin errores.

## 2026-11-16 · bbogatell (Claude) · Cartel «10.000 ROBUX» del campo con símbolo de Robux y arcoíris
**Qué:** el cartel gigante sobre el diamante del campo decía «$10.000 ROBUX». Ahora: símbolo de Robux (icono rbxassetid://11560341132, con borde oscuro) + «10.000 ROBUX», los dos con un arcoíris que fluye sin parar a lo largo del cartel.
**Dónde:** `Map.Field.PrizeShow.TextAnchor.Prize` (nueva fila `Row` con `IconBox.RobuxIcon` y `Amount`; copia de antes en `ServerStorage.CopiasSeguridad.PrizeShow_Prize_antes_2026-11-16`); animación en `DiamondClient.Main`.
**Probado:** Play en Studio: captura del cartel con el icono y los colores cambiando.

## 2026-11-13 · seguo970 (Claude) · Nebulosa: la constelación en la pared izquierda
**Qué:** en la parcela 14, la constelación (estrellas unidas con líneas) ya no está al final de la parcela, delante del arco. Ahora flota junto a la pared izquierda, a mitad de la parcela, enfrente del agujero negro de la pared derecha, y mira hacia el hoyo.
**Dónde:** `Lane.Plot14.Decor`, `Line` + `ConStar` (24 piezas): giradas 90° y movidas juntas a x −96, z −2836..−2740, y 22..78.
**Probado:** captura desde el hoyo mirando a la pared izquierda: se ve entera sobre la pared, encima de los cristales.

## 2026-11-13 · seguo970 (Claude) · Nebulosa de los Dioses: 3 cristales por lado, planetas y agujero negro
**Qué:** en la parcela 14:
- **Cristales:** de cada fila solo quedan 3, en espejo a los dos lados (al principio, en medio y al final del hoyo) y girados igual.
- **Dos planetas de bloques flotando:** uno grande rosa y morado con anillo dorado, a la izquierda, y otro más pequeño azul, a la derecha y más adelante.
- **Agujero negro en la pared derecha,** a mitad de la parcela: centro negro con anillos de neón blanco, naranja y morado, trocitos de materia girando alrededor y una luz morada.
**Dónde:** `Lane.Plot14.Decor`:
- `Crystals`: 6, en x ±86 y z −2734, −2788 y −2842. Las 13 de antes están en `ServerStorage.NebulosaCristalesBackup`.
- `BlockPlanet`: 2, de 142 y 62 bloques, sin choque.
- `BlackHole`: 14 piezas en la pared x 104, z −2788, y 46.
**Probado:** capturas desde la entrada de la parcela.

## 2026-11-13 · seguo970 (Claude) · Grieta Dimensional: jeroglíficos brillantes en vez de grietas
**Qué:** en la parcela 13, las rayas moradas brillantes del suelo (grietas torcidas y descolocadas) se han cambiado por 12 jeroglíficos de neón morado. Cada uno es un símbolo dentro de un marco cuadrado; hay 6 diseños propios, no copiados de ningún juego. Están en fila, centrados en el pasillo de cada lado y a la misma distancia unos de otros. Los dos lados quedan en espejo.
**Dónde:** `Lane.Plot13.Decor.Glyphs`: 12 modelos `Glyph` hechos de piezas `GlyphLine` de neón (sin choque), en x ±81 y z −2562 a −2678, cada 23 studs. Las 16 `Crack` de antes están en `ServerStorage.GrietaGrietasBackup`.
**Probado:** captura del pasillo derecho.

## 2026-11-13 · seguo970 (Claude) · Bordillo de cada hoyo del color de su suelo
**Qué:** el borde de studs que rodea la zona de cavar ya no es gris en todas las parcelas. Ahora es del color del suelo que lo rodea, un 12 % más oscuro para que se siga viendo el borde. Por ejemplo: blanco en el Abismo, naranja en el Cañón y arena en la Playa.
**Dónde:** `Lane.PlotNN.Floor.Curb` y `CurbBack` de las 15 parcelas (color y `Color3` de sus texturas). Colores de cada parcela, de la 1 a la 15: 57933b, 3f6139, ccb682, ba8358, 407c36, cdd2db, 332e30, bfbaab, 4b4d51, 36284c, bbad8c, ced4dd, 1f1929, 251c45 y d0a739.
**Probado:** captura del Abismo Marino Seco en Play: el borde sale blanco grisáceo, como el suelo.

## 2026-11-13 · seguo970 (Claude) · Sin hierba asomando entre los hoyos
**Qué:** en la franja de suelo entre un hoyo y el siguiente asomaba hierba del terreno de antes, porque ahí acababa el hoyo viejo. Se ha quitado: en esa franja y en la de la entrada de las 15 parcelas, el terreno de debajo del suelo es ahora el material de relleno de cada parcela, solo hasta y 16. Por encima no queda nada. seguo970 probó a cavar en los hoyos nuevos y va bien.
**Dónde:** terreno de `workspace.Terrain` en z S..S−16 y S−152..S−168 de cada parcela, con x ±64. Debajo hay el último material de `Config.PLOTS[n].terrain`.
**Probado:** Play en Studio, captura entre la parcela 1 y la 2: ya no sale hierba.

## 2026-11-13 · seguo970 (Claude) · Hoyos de las 15 parcelas más largos y centrados
**Qué:** en las 15 parcelas del carril, la zona que se cava es más larga: 136 studs en vez de 112, con el mismo ancho. Está centrada en su parcela, así que entre un hoyo y el siguiente solo quedan 32 studs de suelo (16 al final de cada parcela y 16 al principio de la siguiente), como marcó seguo970. Antes había 56 de plaza delante del hoyo y el hoyo llegaba hasta el final de la parcela. Los carteles de la pala están ahora en la franja de suelo de la entrada.
**Dónde:**
- `ReplicatedStorage.Config`:
  - `LANE.pitHalfZ = 68` (nuevo).
  - `Config.plotCenter`: ahora da el centro del tramo.
- `ServerScriptService.DiamondServer.Lane`: `insidePit`, `restoreShell`, `fill` (capas, `mix`, `veins`), `dirtIn`, `dig`, `edgeSpot` y `voxels` usan `pitHalfZ` para el largo.
- `DiamondServer.Fossils`: los fósiles de evento salen dentro del hoyo nuevo.
- `DiamondClient.HUD`: detecta que estás dentro del hoyo.
- En las 15 parcelas:
  - `Floor`: las 5 filas de plaza que ahora son hoyo se partieron en dos trozos laterales, y lo que era el final del hoyo pasa a ser 2 filas de suelo.
  - Bordillos movidos a los bordes nuevos.
  - `ShovelSign` movido a 8 studs del inicio de la parcela.
  - 3 plumas de la parcela 12 que quedaban dentro del hoyo, quitadas.
- Copia de todo lo de antes en `ServerStorage.HoyosAntesBackup`. El terreno de Edit se rellenó con el hoyo nuevo.
**Probado:** Play en Studio:
- El terreno de las parcelas 1, 3, 8 y 15 llena el hoyo nuevo.
- Captura de la parcela 3 desde un lado: igual que el dibujo de seguo970.
- Consola sin errores.
- **No probado** cavar a mano en la parte nueva, el aviso de dentro del hoyo ni los fósiles de evento.
**Notas:**
- Cada hoyo tiene un 21 % más de tierra, así que tarda algo más en llegar al 80 % y rellenarse.
- `ServerStorage.LaneKit` construiría el diseño viejo si se rehace una parcela.
- Las decoraciones que cruzan por encima del hoyo (puente de mosasaurio, arco de costillas, anillos del Trono) no se han tocado.

## 2026-11-13 · seguo970 (Claude) · Templo Perdido: el T-Rex con corona a la derecha y mirando al jugador
**Qué:** la estatua del T-Rex con corona de la parcela 11 se ha movido 34 studs a la derecha, como las demás estatuas, para dejar libre el camino del medio. Su cuerpo se ha girado para que mire hacia la entrada, esperando al jugador que llega, y así la cola ya no da con la pared. La losa solo se ha movido, no se ha girado.
**Dónde:** `Lane.Plot11.Decor.RexGuardian`: girado ~105° alrededor del centro de la losa y movido a x 80. `HeroPlinth` y `HeroTrim` movidos a x 80 sin girar. Copia de antes en `ServerStorage.TemploRexBackup`.
**Probado:**
- El cuerpo ocupa x 71..89 (la pared está en 103,5).
- `GetPartsInPart`: no choca con ninguna pieza (columnas, braseros, pared).
- En la captura mira hacia la entrada.

## 2026-11-13 · seguo970 (Claude) · Estatuas de 5 parcelas más a la derecha
**Qué:** las estatuas del centro de entrada de estas parcelas se han movido 34 studs a la derecha (entrando desde el lobby), con su pedestal, igual que el dodo de la parcela 1:
- 3: la cáscara (amonites).
- 4: el esqueletito sobre la losa.
- 6: el perezoso gigante de hielo.
- 7: el dinosaurio negro del volcán.
- 9: la calavera de ojos verdes.
**Dónde:** `Lane.Plot03/04/06/07/09.Decor`: la estatua (`Ammonite`, `Triceratops`, `Megatherium`, `Spinosaurus`, `Skull`), `HeroPlinth` y `HeroTrim`, de x 46 a x 80.
**Probado:** se comprobó que en el sitio nuevo de cada una no había nada. Hay una captura de la calavera (parcela 9) ya movida.

## 2026-11-13 · seguo970 (Claude) · Pantano Jurásico: el esqueleto en el sitio del charco
**Qué:** en la parcela 2 se ha quitado el charco grande con tres nenúfares de la derecha. En su sitio se ha puesto la estatua de las dos rocas con el esqueletito de dinosaurio encima, con su pedestal. El charco igual de la izquierda se queda.
**Dónde:**
- `Lane.Plot02.Decor`: `BigPuddle` y 3 `GiantLily` de x > 0, movidos a `ServerStorage.PantanoCharcoBackup`.
- `Rock`, `Compsognathus`, `HeroPlinth` y `HeroTrim`: de (46, −720) a (84, −722).
**Probado:** captura de la zona.

## 2026-11-13 · seguo970 (Claude) · El dodo de la parcela 1, más a la derecha
**Qué:** la estatua del dodo de la parcela 1 (Bosque de Helechos), con su pedestal, se ha movido 34 studs a la derecha (entrando desde el lobby), hacia la esquina junto a la pared.
**Dónde:** `Lane.Plot01.Decor.Dodo`, `HeroPlinth` y `HeroTrim`: de x 46 a x 80 (z −552).
**Probado:** se comprobó que en el sitio nuevo no había nada, y hay una captura.

## 2026-11-13 · seguo970 (Claude) · Carteles de pala flotando, sin palos ni franjas
**Qué:** los carteles «Necesitas la pala N» de las 15 parcelas ya no tienen los dos palos de madera ni las dos franjas de color de arriba y abajo. Ahora solo queda el recuadro blanco flotando en el aire, con el texto y la pala.
**Dónde:** `Lane.PlotNN.ShovelSign`: se borraron `Post` (2) y `Frame` (2) de cada cartel, 60 piezas en total. Quedan `Board`, `ShovelSpot` y la pala, que pone `Lane` al arrancar. Copia de antes de los 15 en `ServerStorage.CartelesPalaBackup`.
**Probado:** Play en Studio. Los 15 carteles salen solo con `Board`, `ShovelModel` y `ShovelSpot`, y la consola no da errores (solo los avisos de DataStore). Captura del cartel de la parcela 12: texto y pala bien.
**Notas:** `ServerStorage.LaneKit` volvería a crear los palos y las franjas si se rehace una parcela.

## 2026-11-13 · seguo970 (Claude) · Suelo dorado en el Trono del Rey Galáctico
**Qué:** el suelo que no se cava de la parcela 15 era blanco crema. Ahora es del mismo dorado que sus paredes, en franjas de 8 studs que alternan dorado claro y dorado oscuro, igual que antes alternaban los tonos de crema.
**Dónde:** `Lane.Plot15.Floor`, piezas `Plaza` y `Walk` (35), con su color y el `Color3` de sus texturas:
- Claro: `ffcd46` (el de la pared).
- Oscuro: `dbb03c` (el de la pared con la capa de cuadros encima).
- El bordillo gris del hoyo no cambia.
- Copia de antes en `ServerStorage.TronoSueloBackup`.
**Probado:** captura de la parcela.

## 2026-11-13 · seguo970 (Claude) · Fuera decoración suelta entre la Nebulosa y el Trono
**Qué:** se han quitado las cuatro cosas que marcó seguo970:
- El arco blanco del cielo (el anillo de un planeta que ya no tenía planeta).
- El cubo azul flotante (restos del T-Rex Galáctico).
- Las dos columnas blancas de luz de los lados de la entrada al Trono del Rey Galáctico.
**Dónde:** `Lane.Plot14.Decor.Planet` (el de los 6 `Seg`), `Lane.Plot15.Decor.GalacticRex` y los 2 `Lane.Plot15.Decor.LightCascade`. Están en `ServerStorage.NebulosaTronoDecorBackup`.
**Probado:** captura desde la misma zona: ya no salen.
**Notas:** si se rehacen las parcelas con `LaneThemes`, volverían a salir.

## 2026-11-13 · seguo970 (Claude) · Nebulosa de los Dioses: estrellas y constelación a la altura de los jugadores
**Qué:** en la parcela 14, la constelación (estrellas unidas con líneas) y las estrellas blancas sueltas estaban muy arriba (y 82 a 215). Ahora están a la altura por donde pasan los jugadores, de y 24 a 82. No chocan, así que se atraviesan al pasar.
**Dónde:** `Lane.Plot14.Decor`:
- `Line` + `ConStar` (24 piezas): bajadas 107 studs juntas, sin deformarse.
- `Star` (20): sus alturas se han repartido entre y 24 y 80.
- `CanCollide` y `CanTouch` desactivados.
- Copia de antes en `ServerStorage.NebulosaEstrellasBackup`.
**Probado:** captura desde la entrada de la parcela: la constelación se ve delante del arco del final y las estrellas, por encima del hoyo. No se ha probado atravesarlas en Play.

## 2026-11-13 · seguo970 (Claude) · Nebulosa de los Dioses: fila de cristales completa
**Qué:** en la parcela 14 (Nebulosa de los Dioses), las filas de cristales rosas de los lados empezaban a mitad de la parcela. Ahora van de principio a fin en los dos lados.
**Dónde:** `Lane.Plot14.Decor.Crystals`: 7 grupos más, copias de los que ya había, girados para que no se repitan iguales. Se añadieron 3 a la izquierda y 4 a la derecha, cada ~17 studs, desde z −2712.
**Probado:** captura desde la entrada de la parcela: las dos filas llegan hasta el principio.

## 2026-11-13 · seguo970 (Claude) · Plumas de Islas del Cielo el triple de grandes
**Qué:** las 28 plumas del suelo de la parcela 12 son ahora el triple de grandes, de unos 8 a 13 studs de largo. Siguen en el mismo sitio y apoyadas en el suelo.
**Dónde:** `Lane.Plot12.Decor.Feathers`: cada `Feather` escalado ×3 (`Model:ScaleTo`) desde el punto del suelo que tiene debajo.
**Probado:** captura del pasillo derecho. La parte más baja de las plumas queda a y 18,01, justo sobre el suelo.

## 2026-11-13 · seguo970 (Claude) · El doble de plumas en Islas del Cielo
**Qué:** en el suelo blanco de la parcela 12 hay ahora 28 plumas sueltas (antes 14), igual de pequeñas y de los mismos tres colores. Ninguna está en el hoyo.
**Dónde:** `Lane.Plot12.Decor.Feathers`: 14 `Feather` más, a 10 studs como mínimo unas de otras.
**Probado:** las nuevas se pusieron comprobando con rayos que debajo hay suelo blanco. También hay una captura del pasillo derecho.

## 2026-11-13 · seguo970 (Claude) · Plumas sueltas en el suelo de Islas del Cielo
**Qué:** en el suelo blanco de la parcela 12 (no en el hoyo que se cava) hay ahora 14 plumitas sueltas, rojas, naranjas y amarillas. Están repartidas por los pasillos de los lados y la entrada, cada una girada a su manera.
**Dónde:** `Lane.Plot12.Decor.Feathers`: 14 modelos `Feather` de 5 piezas pequeñas cada uno (cañón blanco, tres trozos de pluma que se estrechan y un plumón más claro), de 2,8 a 4,2 studs de largo. No chocan ni se pueden pisar: `CanCollide`, `CanQuery` y `CanTouch` están desactivados.
**Probado:** puestas comprobando con rayos que debajo hay suelo blanco (`Plaza`/`Walk` a y 18) y no el borde del hoyo; separadas al menos 16 studs entre sí. Captura de cerca y desde arriba.

## 2026-11-13 · seguo970 (Claude) · Islas flotantes: tierra pegada a la hierba
**Qué:** en las dos islas flotantes de Islas del Cielo, la parte de tierra quedaba separada de la capa de hierba de encima. Ahora están juntas.
**Dónde:** `Lane.Plot12.Decor.FloatIsland` (las 2): las piezas `Earth` subieron 2,26 studs en la del árbol y 1,64 en la pequeña, hasta tocar `Top`.
**Probado:** captura de cada isla: sin hueco.

## 2026-11-13 · seguo970 (Claude) · Dos islas flotantes en Islas del Cielo
**Qué:** la parcela 12 tiene ahora dos islas flotando sobre los pasillos de los lados, sin tapar el hoyo:
- A la izquierda (entrando desde el lobby), la isla del árbol.
- A la derecha, más adelante, una isla pequeña de hierba.
Son copias de las islas que se quitaron antes, pero más bajas y dentro de la parcela.
**Dónde:** `Lane.Plot12.Decor.FloatIsland` (2 modelos): en (−80, 74, −2420) y (80, 66, −2500). Copiadas de `ServerStorage.IslasGrietaDecorBackup`.
**Probado:** captura desde la entrada de la parcela: se ven las dos flotando y el hoyo queda despejado.

## 2026-11-13 · seguo970 (Claude) · Islas del Cielo sin nidos ni puentes flotantes
**Qué:** en la parcela 12 se han quitado los 6 nidos marrones con forma de media luna (tres a cada lado) y los dos puentecitos de tablas que flotaban en el aire. Las nubes blancas de los lados se quedan.
**Dónde:** `Lane.Plot12.Decor`: 6 `Nest` (con sus huevos) y 20 `Plank` sueltas. Están en `ServerStorage.IslasNidosPuentesBackup`.
**Probado:** captura de la parcela desde arriba: ya no salen.
**Notas:**
- Si se rehace la parcela con `LaneThemes`, volverían a salir.
- En Edit, el hoyo aún se ve de tierra. En el juego se rellena con la hierba nueva.

## 2026-11-13 · seguo970 (Claude) · Fuera decoración flotante de Islas del Cielo y Grieta Dimensional
**Qué:** se han quitado las cuatro cosas que marcó seguo970:
- La isla flotante con cascada.
- La isla flotante con árbol.
- El pájaro blanco de alas amarillas (Quetzalcoatlus).
- El dragón oscuro de alas rosas de la Grieta Dimensional, con la islita de hierba que tenía encima.
**Dónde:** `Lane.Plot12.Decor`: `Quetzal` y 3 `Island` (las de (69, −2546), (−60, −2520) y (0, −2630)). `Lane.Plot13.Decor.FracturedDragon`. Están en `ServerStorage.IslasGrietaDecorBackup`.
**Probado:** captura desde el mismo ángulo antes y después: ya no salen, y el resto de la decoración sigue igual.
**Notas:** si se rehacen las parcelas con `LaneThemes`, volverían a salir.

## 2026-11-13 · seguo970 (Claude) · Cueva de Cristal sin el estegosaurio de cristal
**Qué:** en la parcela 10 (Cueva de Cristal) se ha quitado el dinosaurio con cresta de cristales que había al entrar, a la derecha. También se ha quitado su pedestal.
**Dónde:** `Lane.Plot10.Decor.CrystalStego` (101 piezas), `HeroPlinth` y `HeroTrim` (el borde de arriba del pedestal). Están en `ServerStorage.CuevaCristalDinoBackup`.
**Probado:** captura del sitio: el suelo queda limpio.
**Notas:** si se rehace la parcela con `LaneThemes`, volverían a salir.

## 2026-11-13 · seguo970 (Claude) · Fuera los carámbanos flotantes de la Tundra
**Qué:** en la parcela 6 (Tundra de los Mamuts) había una fila de 16 carámbanos de hielo flotando en el aire (y 67), porque el arco del que colgaban ya no existe. Se han quitado.
**Dónde:** `Lane.Plot06.Decor.Icicle` (16 piezas): movidas a `ServerStorage.CarambanosBackup`.
**Probado:** captura desde donde los vio seguo970: el cielo sale limpio.
**Notas:** si se rehace la parcela con `LaneThemes`, volverían a salir.

## 2026-11-13 · seguo970 (Claude) · Abismo Marino Seco: mitad arena y mitad roca gris
**Qué:** la parcela 8 ya no tiene la capa blanca de arriba. La mitad de arriba es arena y la de abajo, roca gris. Sustituye a las tres capas de la entrada de abajo.
**Dónde:** `ReplicatedStorage.Config` → `PLOTS[8].terrain = {{"Sand", 16}, {"Rock"}}`.
**Probado:** Play en Studio. Se leyó el terreno de la parcela capa a capa: arena de y 16 a 0 y roca de 0 al fondo, sin ningún otro material.

## 2026-11-13 · seguo970 (Claude) · Abismo Marino Seco: tres capas (blanca, arena y piedra)
**Qué:** la parcela 8 (Abismo Marino Seco) tiene ahora tres capas al cavar: arriba la blanca de siempre, en medio arena y abajo piedra gris. Antes eran 6 studs de blanco y caliza beige debajo.
**Dónde:** `ReplicatedStorage.Config` → `PLOTS[8].terrain = {{"Salt", 12}, {"Sand", 12}, {"Rock"}}`.
**Probado:** Play en Studio. Se leyó el terreno de la parcela capa a capa (rejilla de 4):
- Sal blanca de y 16 a 4.
- Arena de 4 a −8.
- Piedra de −8 al fondo.
Ningún vóxel de otro material. Captura con un corte: blanco arriba y arena debajo.
**Notas:** los grosores tienen que ser múltiplos de 4. Con 11/11/10 salían rayas de la caliza de antes entre capa y capa.

## 2026-11-13 · seguo970 (Claude) · Cueva de Cristal: cristal y piedra mezclados
**Qué:** en la parcela 10 (Cueva de Cristal), el cristal azul y la piedra gris salen mezclados en manchas por todo el hoyo, más o menos mitad y mitad, desde la superficie hasta el fondo. Antes había 4 studs de cristal encima y todo piedra debajo. Cada vez que la parcela se rellena, las manchas cambian de sitio.
**Dónde:**
- `ServerScriptService.DiamondServer.Lane` → `Lane.fill`: opción nueva `def.mix = {material, parte}`, con ruido 3D por vóxel (`math.noise`).
- `ReplicatedStorage.Config` → `PLOTS[10].terrain = {{"Rock"}}, mix = {"Glacier", 0.5}`.
**Probado:** Play en Studio. Se leyó el terreno de la parcela 10 después de rellenarse:
- Todo el hoyo: 2323 de cristal y 2409 de piedra.
- En la superficie: 329 de cristal y 347 de piedra.
- Abajo: 331 de cristal y 345 de piedra.
En la captura se ven las manchas mezcladas. No he medido si rellenar tarda más (lee y escribe una vez todos los vóxeles del hoyo).

## 2026-11-13 · seguo970 (Claude) · Islas del Cielo: hierba encima en vez de tierra
**Qué:** en la parcela 12 (Islas del Cielo), la capa de arriba que se cava es ahora hierba en vez de tierra. Debajo sigue la misma piedra gris.
**Dónde:** `ReplicatedStorage.Config` → `PLOTS[12].terrain = {{"Grass", 6}, {"Rock"}}` (antes `{{"Ground", 6}, {"Rock"}}`). `Grass` es la misma hierba de la parcela 1.
**Probado:** Play en Studio. Se leyó el terreno del centro de la parcela 12: hierba arriba, piedra gris debajo y el fondo de basalto de siempre. En la captura, la superficie se ve de hierba.

## 2026-11-13 · seguo970 (Claude) · Parcela del Rey Galáctico: todo el terreno amarillo
**Qué:** en la parcela 15 (Trono del Rey Galáctico), todo lo que se cava es ahora del mismo amarillo que la superficie. Antes, por debajo de los 6 primeros studs, salía piedra beige con vetas azules.
**Dónde:** `ReplicatedStorage.Config` → `PLOTS[15].terrain = {{"Concrete"}}`, sin `veins` (antes `{{"Concrete", 6}, {"Limestone"}}` y `veins = "Glacier"`). `Concrete` solo lo usa esta parcela, así que las demás no cambian.
**Probado:** Play en Studio. Se leyó el terreno del hoyo de la parcela 15 después de rellenarse: todo `Concrete` (6160 vóxeles y nada más). Captura desde arriba: todo amarillo.

## 2026-11-13 · seguo970 (Claude) · Lobby 24,5 studs más largo por el fondo
**Qué:** con las bases al máximo, la fila de atrás llegaba casi a la pared del fondo (2 studs). El lobby es ahora 24,5 studs más largo por ese lado, así que detrás de las bases quedan 26,5 studs, lo mismo que hay entre las bases y las paredes de los lados.
**Dónde:**
- `Walls.Lobby.Front`: ahora en z −133,5..−127,5.
- `Walls.Lobby.East/West`: van de −461 a −133,5, con 20 cuadros de 16,38.
- `Lobby.Floor`: 152 baldosas nuevas en la misma rejilla de ajedrez.
- `Bounds.MapBound` de delante: también movido.
- Copia de antes en `ServerStorage.LobbyLargoBackup`.
**Probado:**
- Rayos: el suelo no tiene huecos.
- Captura de la esquina en Edit.
- Play con las 8 bases puestas al máximo a mano para verlas: caben con el espacio igual por los tres lados.
**Notas:** `workspace.Scene` y `workspace.Guadana_NeonArcoiris` (de bbogatell) quedan ahora casi dentro de la pared del fondo (z ≈ −127/−121).

## 2026-11-13 · seguo970 (Claude) · Base mejorable 5 veces, hasta el doble de larga
**Qué:** la base del lobby se puede agrandar 5 veces en lugar de 2. Cada mejora la alarga 10 studs hacia atrás; al máximo mide 50×100, el doble de larga que al principio, y tiene el doble de sitios (24).

| Mejora | Largo | Sitios | Precio |
|---|---|---|---|
| Base grande | +10 | 14 | 25K |
| Base muy grande | +20 | 17 | 300K |
| Base enorme | +30 | 19 | 1,5M |
| Base gigante | +40 | 22 | 8M |
| Base colosal | +50 | 24 | 40M |

Para que quepan al máximo, la fila de bases de delante se ha movido 14 studs hacia los puestos.

**Dónde:** `ReplicatedStorage.Config` → `BASE.upgrades` (y los comentarios de al lado); `Lobby.PlotFrames` Plot5-8 movidas a z −361. El código de `Bases` ya servía para cualquier número de mejoras: no se ha tocado.
**Probado:** Play en Studio con `Debug baseLevel` del 1 al 6 en una base de la fila de atrás: crece de 10 en 10 y al máximo llega a z −160, a 2 studs de la pared, con 0/24 sitios (captura). La fila de delante, por cuentas, llega a z −286 al máximo, y la cinta de la base de detrás empieza en −281.
**Notas:**
- Los precios son una primera propuesta: conviene revisarlos con la economía.
- Una partida guardada con «Base grande» (antes +15) pasa a +10. Si tenía fósiles más atrás, se recolocan solos.
- No probado con una base de la fila de delante al máximo ni con varios jugadores.

## 2026-11-13 · bbogatell (Claude) · El K.O. tira el fósil · la ruleta del lobby gira
**Qué:**
- **Fósil al noquear:** antes el bate quitaba «vida» al fósil y solo se caía cuando se agotaba. Ahora, si noqueas a alguien que lleva un fósil, se le cae al suelo **siempre** y lo puede coger cualquiera (también él mismo). Sigue protegido mientras el jugador hace el tutorial.
- **Ruleta 3D del lobby:** ahora gira despacio (~34°/s): cara, centro y bombillas giran alrededor del eje; la flecha y el soporte se quedan quietos. Se anima en cada cliente y solo si estás a menos de 400 studs.
**Dónde:** `DiamondServer.Items` (`useBat`: `Fossils.drop` en vez de `Fossils.hit`); `DiamondClient.Main` (giro de `Lobby.Wheel`).
**Probado:** Play en Studio: la ruleta gira 34° en 1 s sin moverse de sitio (captura). Sin errores en la consola. La caída del fósil al noquear necesita 2 jugadores: sin probar aquí.

## 2026-11-13 · bbogatell (Claude) · K.O. del bate sin ragdoll: el cuerpo cae tieso y rueda
**Qué:** fuera el ragdoll (se buguea). Ahora el golpeado se queda **tieso** (no se sueltan las articulaciones) y cae rodando por el suelo como un bloque durante 2,5 s, con el aviso «💫 ¡K.O.!»; luego se levanta donde ha caído. Técnica de los foros de Roblox: `Humanoid.PlatformStand = true` (el humanoide deja de mantener el equilibrio) + empuje y giro de lado. Al levantarse se para el cuerpo (velocidad 0) y se pone derecho antes de quitar `PlatformStand`, para que no salga disparado (el fallo típico de este método).
**Dónde:** `DiamondClient.Main` (`handlers.Knock`); `DiamondServer.Items` (`useBat` ya no suelta articulaciones; marca `Ragdoll` 2,5 s para no poder volver a golpear en el suelo; borrada `Items.ragdoll`).
**Probado:** Play en Studio sobre mi personaje: da la vuelta en el aire, cae y se queda tumbado; a los 2,5 s se levanta derecho con velocidad 0 y anda. Sin errores. Falta verlo con 2 jugadores (cómo lo ve el que pega).

## 2026-11-13 · bbogatell (Claude) · Pala para todos (también tras la caza) y bate que noquea con ragdoll
**Qué:**
- **Jugadores sin pala:** (1) `Shovels.give` no daba nada si la caza había terminado, así que tras la cinemática del ganador nadie recuperaba la pala y quien entraba después aparecía sin ella; también se bloqueaba comprar palas. Quitado (se sigue cavando después de la caza). (2) Red de seguridad en el servidor: cada 3 s, cualquier jugador vivo sin pala la recibe de nuevo (y el bate/objetos con `Items.refresh`); espera mientras dura la cinemática del ganador (atributo `FinalePlaying`), que quita las herramientas a propósito.
- **Bate:** (1) ignoraba a cualquier jugador en el tutorial (en una prueba con 2 jugadores nuevos nunca pegaba a nadie). Ahora pega a todos; a los del tutorial solo se les protege el fósil (`Fossils.hit`). (2) El golpe ahora **noquea**: el golpeado sale despedido (62 de empuje + 34 hacia arriba) y queda como un **ragdoll 2,5 s** (aviso «💫 ¡K.O.!»), luego se levanta solo. Las articulaciones se sueltan en el servidor (todos lo ven), tanto con `Motor6D` como con las `AnimationConstraint` de los avatares nuevos, con colisionadores invisibles para que el cuerpo quede sobre el suelo. No se puede volver a golpear a alguien mientras está en el suelo.
**Dónde:** `DiamondServer.Shovels.give`, `DiamondServer.Main` (`BuyShovel`, red de seguridad tras `PlayerAdded`), `DiamondServer.Finale` (`FinalePlaying`), `DiamondServer.Items` (`Items.ragdoll`, `useBat`), `Config.ITEMS.bat` (`knock`, `lift`, `ragdoll`), `DiamondClient.Main` (`handlers.Knock`).
**Probado:** Play en Studio con 1 jugador: ragdoll sobre mi personaje (15 articulaciones sueltas, sale despedido, cae y a los 2,5 s se levanta y anda con la pala); quitada la pala desde el servidor → vuelve en ≤3 s, también con `EventState = Ended`. Sin errores.
**Notas:** el golpe real entre 2 jugadores (y cómo se ve el ragdoll desde el otro) no se puede probar desde aquí: hay que probarlo en Studio con 2 jugadores.

## 2026-11-13 · bbogatell (Claude) · Barra de objetos con imágenes, bate clásico y tutorial más bonito
**Qué:**
- **Barra de objetos nueva:** fuera la barra gris de Roblox. Ahora, abajo en el centro, una casilla de color por objeto: la pala y el bate en 3D girando un poco, la trampa y el hielo con sus imágenes de la tienda; cada una con su tecla (1, 2, 3, 4) en una bolita y la cantidad que te queda (×10). La que llevas en la mano se agranda con borde amarillo. Clic o número para sacarla o guardarla. «Soltar fósil» y «Salir del hoyo» suben un poco para no taparla.
- **Bate:** el modelo pasa a ser el bate de madera clásico de Roblox (malla 54983181 con su textura, el que usan casi todos los juegos; sacado del modelo «Baseball Bat» de Rufus14 sin sus scripts ni sonidos).
- **Tutorial (solo aspecto):** tarjeta en forma de píldora con un color vivo distinto en cada paso, rayas que se mueven y borde blanco; el icono va en una medalla redonda que sobresale a la izquierda y se balancea; etiqueta «PASO 3/10»; el progreso es una barra de segmentos (verde hecho, amarillo el actual); botón «Saltar» rojo en píldora. La pantalla «¡LISTO!» lleva degradado rosa-morado-azul, título dorado, el premio en una cinta naranja y botón redondo. La tarjeta baja un poco para no pisar el contador de arriba.
**Dónde:** nuevo `DiamondClient.Hotbar` (lo arranca `DiamondClient.Main`); `DiamondServer.Items` (`batTool`) + `ServerStorage.ItemModels.BatHandle`; `DiamondClient.Tutorial` (`buildCard`, `STEP_COLORS`, `paint`, `showSummary`; copia de antes en `ServerStorage.CopiasSeguridad.Tutorial_antes_estilo_2026-11-13`); posiciones en `Main` y `HUD`.
**Probado:** Play en Studio: 4 casillas con `/objetos`, la tecla 2 saca el bate (se ve en la mano) y su casilla se marca; tutorial paso 2 y pantalla final vistos en captura. Sin errores en la consola.
**Notas:** no probado en móvil (las teclas no aplican; se toca la casilla).

## 2026-11-13 · bbogatell (Claude) · Prueba completa del juego y arreglos
**Qué:** partida entera en Studio de principio a fin (tutorial de 11 pasos, máquina, diario, ruleta, tienda y sus secciones, VIP, promo ×2, estelas, ajustes, modo lento, palas 2-5, cinta, base, trampa/hielo/bate, carril completo hasta el campo, `/empezar`, cavar hasta el diamante, cinemática del ganador y lobby de después con la estatua). Arreglado:
- **Tienda de estelas:** solo se podía desplazar hasta la 9.ª de 20 estelas (las 11 últimas, todas las de Robux, no se veían). El ancho se medía mientras la ventana se abría encogida; ahora se calcula del contenido real.
- **Avisos grandes encimados:** dos avisos a la vez (p. ej. «¡Bien!» del tutorial y «¡COMÚN!» de la máquina, o el bicho que nace con la tienda abierta) salían uno encima del otro y tapaban el título de la ventana. Ahora el nuevo sustituye al anterior y, con una ventana abierta, sale más arriba.
- **Mayúsculas con tilde:** `string.upper` no cambia las letras con tilde y salía «COMúN», «MíTICO», «CóSMICO», «POCO COMúN». Nueva `Config.upper` y usada en máquina, avisos, carteles de parcela, etiquetas de rareza, base, ruleta y pedestal del ganador.
- **Contador de arriba:** al hacerse pequeño se iba a y=−6 y la línea «LA BARRERA SE ABRE EN» quedaba fuera de la pantalla. Ahora a y=4.
- **Estela Burbujas:** el emoji 🫧 no se dibuja en Roblox (salía vacía); ahora 🧼.
- **Ajustes:** quitada la opción «Correr con Shift», que ya no hacía nada (ahora siempre se corre).
- **Textos largos:** la frase de la máquina pasa a «🟫 Tierra ➜ 🦴 Fósil ➜ 🏠 Tu base» y el aviso del minitutorial a «¡Ve a la máquina!».
- **Z-fighting (parpadeo de caras pegadas):** detectadas por código 2.006 parejas de caras coplanarias y arregladas encogiendo unas centésimas la pieza menor: lobby (cofre, tienda de estelas, plaza, vallas de las bases), las 15 parcelas, final del carril, campo y paredes. Ahora 0.
**Dónde:** `DiamondClient.Menus` (`buildTrails`, ajustes, máquina), `DiamondClient.Fx` (`banner`), `DiamondClient.HUD` (contador), `DiamondClient.Main`, `DiamondClient.Tutorial`, `Config` (`Config.upper`, estela 3), `DiamondServer.Plots/Lane/Looks/Bases/PostHunt` (mayúsculas; `PostHunt` ahora carga `Config`); mapa. Copias: `ServerStorage.CopiasSeguridad.Lobby_antes_zfighting_2026-11-13`, `Lane_Field_antes_zfighting_2026-11-13`, `Walls_antes_zfighting_2026-11-13`.
**Probado:** todo lo de arriba en Play, sin errores de scripts en la consola (solo los avisos de DataStore de Studio). Los 60 fósiles y los 198 bichos se construyen sin errores y todos los fósiles dan un bicho válido; 8 fósiles ★★ de rarezas altas abiertos en la base. Rayos: sin huecos en las paredes del carril ni del campo y sin agujeros al vacío en el suelo del lobby y del carril, también después del arreglo del z-fighting.
**Notas:** sin probar (necesitan 2 jugadores o el juego publicado): regalos, bate/trampa/hielo sobre otro jugador, guardado real, compras de Robux reales. Los clics simulados por coordenadas fallan en Studio (desplazamiento de la barra superior): es de la herramienta, no del juego.

## 2026-11-13 · bbogatell (Claude) · Ruleta 3D con su imagen de antes · Fósil de Evento al 0,1 %
**Qué:**
- La ruleta 3D del lobby vuelve a la imagen de antes (8 casillas iguales). La de la ventana se queda con las casillas proporcionales.
- El Fósil de Evento de la ruleta baja de 2 % a **≈0,1 %** (peso 0,1). Su casilla en la ventana mide lo mismo (18°): los ángulos calculados no cambian. Los demás suben un poco: Trampas/Raro/Hielos 20,4 %, Épico 14,3 %, 5+5 11,2 %, Legendario 8,2 %, Mítico 5,1 %.
**Dónde:** `Config.WHEEL.segments` (peso del Fósil de Evento); `Lobby.Wheel.Face.SurfaceGui` (rbxassetid://105512305313801).
**Probado:** cálculo de `Config.wheelAngles()` con el peso nuevo: mismos ángulos que antes (69,7 / 69,7 / 69,7 / 48,8 / 38,3 / 27,9 / 18 / 18). Captura de la ruleta 3D en Edit.

## 2026-11-13 · bbogatell (Claude) · Estatua del ganador en la entrada a las parcelas · ruleta más grande y proporcional
**Qué:**
- **Estatua del ganador:** al acabar la caza ya no sale en el sitio del antiguo diamante (ahora está la ruleta), sino **en el centro de la entrada que separa el lobby de las parcelas** (pasillo de 76 studs entre el lobby y la Parcela 1, x 0, z −491), en el suelo, mirando al lobby. El pedestal mide 26 y deja 25 studs libres a cada lado, así que no corta el paso.
- **Ruleta:** la ventana y la rueda son más grandes. Cada casilla mide **lo que su probabilidad**: Trampas/Raro/Hielos 69,7° (20 %), Épico 48,8° (14 %), 5+5 38,3° (11 %), Legendario 27,9° (8 %), Mítico 18° (5 %). El Fósil de Evento (2 %) mediría 7° y no se vería, así que tiene el mínimo de 18°, y el resto se reparte en proporción. En las casillas estrechas el premio va más hacia fuera y su nombre en sentido radial, sin pisar el centro. La ruleta 3D del lobby usa la misma imagen nueva. Las probabilidades reales no cambian (las decide el servidor con los pesos).
**Dónde:** `ServerStorage.PostHunt.StonePedestal` movido a (0, 18, −491) y girado 180° (copia de antes en `ServerStorage.StonePedestal_antes_entrada`); `DiamondServer.PostHunt` (`buildStatue`: la figura mira a +Z). `Config.WHEEL.minAngle` y `Config.wheelAngles()`; `DiamondClient.Menus` (`buildWheel`: tamaño de la ventana, casillas, `segAt` y el ángulo de parada); `Lobby.Wheel.Face` (imagen rbxassetid://130942375846121).
**Probado:** estatua: capturas en Edit del pedestal en la entrada (la figura de piedra se crea durante el juego; el código que la coloca es el de antes, cambiando solo la dirección). Ruleta: Play en Studio, captura de la ventana nueva; un giro cayó en «3 Trampas» y el servidor dio 3 trampas; simulación de 160 paradas (8 casillas × 5 desvíos × 4 giros de partida): la flecha cae siempre en la casilla del premio.
**Notas:** si se cambian los pesos o `minAngle`, hay que volver a dibujar la imagen de la ruleta con los ángulos nuevos.

## 2026-11-12 · bbogatell (Claude) · Ruleta de premios en el lobby (en lugar del diamante pequeño)
**Qué:**
- Quitado (de momento) el diamante pequeño del lobby con el cartel «LA CAZA DEL DIAMANTE». En su sitio hay una **ruleta** 3D hecha a mano: escalones con studs (azul, blanco, dorado), soporte dorado, rueda de 8 colores con aro dorado, bombillas que parpadean, flecha roja y cartel «✨ RULETA ✨». El modelo no gira.
- Al pulsar «Girar la ruleta» se abre la **ventana de la ruleta**: la rueda con los premios (imagen de cada uno), luces que persiguen mientras gira, flecha que da golpecitos en cada casilla con un «tic», frenada suave de ~5 s, confeti, destello y cartel con el premio. Quieta, gira despacio.
- **Giros:** 1 gratis cada semana (se reinicia cada 7 días, con cuenta atrás «Gratis en Xd Yh») + giros comprados: +1 (49 R$), +3 (129 R$), +10 (349 R$), en la ventana y en la tienda (sección Objetos, con regalo).
- **Premios (sin dinero):** 3 Trampas 20 % · Fósil Raro 20 % · 3 Hielos 20 % · Fósil Épico 14 % · 5 Trampas + 5 Hielos 11 % · Fósil Legendario 8 % · Fósil Mítico 5 % · Fósil de Evento 2 %. El servidor decide el premio; los fósiles van a la base al parar la rueda (o a la cola si está llena).
- Imágenes nuevas: cara de la ruleta y flecha (hechas con código), 3 iconos de packs de giros (ChatGPT).
**Dónde:** `Config.WHEEL`, `Config.PRODUCTS.Spin1/3/10`; `DiamondServer.Data` (`wheelWeek`, `wheelSpins` → atributos `WheelWeek`, `WheelSpins`); `DiamondServer.Main` (`handlers.SpinWheel`, rama `prod.spins` en `grantProduct`); `DiamondClient.Menus` (`buildWheel`, `Menus.refreshWheel`, cartas de giros en la tienda, `SHOP_IMG.spins`); `DiamondClient.Main` (prompt `WheelPrompt` y bombillas); `Map.Lobby.Wheel`. El diamante está guardado en `ServerStorage.LobbyStatueBackup`; `Lobby.Statue` queda vacío (lo buscan `Main`, `Cinematic` y `PostHunt`). `Main` ya no espera 20 s al diamante.
**Probado:** Play en Studio: la ventana se abre; giro gratis → 3 trampas y pasa a «Sin giros · Gratis en 6d 13h»; compra simulada de 3 giros → «Giros: 3»; otro giro → cae en Fósil Raro con confeti y el fósil R-II aparece en la base. Las cartas de giros salen en la tienda con su precio.
**Notas:** los productos tienen id 0 (en Studio se simulan; ver PENDIENTES). Pendiente decidir dónde va la estatua del ganador tras la caza (PostHunt la pone en este sitio). No se usó ninguna ruleta de la galería: las gratis traían scripts de cuentas dudosas y no pegaban con el estilo.

## 2026-11-12 · bbogatell (Claude) · Fuera el «tienes X» de las ofertas de 3 trampas y 3 hielos
**Qué:** las cartas de la tienda «3 Trampas» y «3 Hielos» ya no añaden «· tienes X» al nombre.
**Dónde:** `DiamondClient.Menus` → `Menus.refreshShop` (textos de `shop.cards.Traps3` y `Freeze3`).
**Probado:** Play en Studio, sección Objetos de la tienda: pone «3 Trampas» y «3 Hielos».

## 2026-11-12 · bbogatell (Claude) · Interfaz animada: rayas, arcoíris, destellos y chispas
**Qué:** las tiendas, ventanas y botones ahora se mueven solos, para dar más «dopamina»:
- Las rayas blancas de botones y carteles se deslizan sin parar.
- Lo multicolor (¡Nuevo!, ¡EVENTO!, marcos arcoíris, MEJORAR…) va cambiando y fluyendo de color.
- Cada botón tiene cada 3-5 s un destello blanco que lo cruza.
- Chispas doradas (imagen nueva) aparecen, crecen, giran y se apagan: muchas en lo arcoíris y en las cartas «Los mejores», bastantes en los botones grandes y alguna de vez en cuando en botones, iconos e imágenes grandes (fósiles, bichos).
- Los iconos de las cartas «respiran» (suben y bajan de tamaño un 4 %).
**Dónde:** nuevo `DiamondClient.UIFx` (lo arranca `DiamondClient.Main` con `UIFx.attach(hudGui)` y `UIFx.attach(menuGui)`); no hace falta tocar cada ventana: reconoce las piezas por su forma (`Stripes`, `UIGradient` de ≥4 colores, `UIStroke` `TopGlow`, botones, iconos). Chispa: rbxassetid://80072353946983. `docs/ARQUITECTURA.md` actualizado.
**Probado:** Play en Studio con la tienda y la máquina abiertas: los arcoíris cambian de color, se ve el destello en los botones de precio y salen chispas en el cartel destacado y en las cartas; sin errores en la consola. Los fps de Studio eran los mismos (14) con y sin menús, así que no se nota en el rendimiento.
**Notas:** solo se anima lo que está en una ventana abierta y en pantalla (lo que queda fuera al desplazar una lista no saca chispas). Máximo 45 chispas a la vez. Primera versión usaba tablas débiles y perdía casi todo: ya corregido.

## 2026-11-12 · bbogatell (Claude) · Las ventanas ya no se cierran al pulsar dentro fuera de un botón
**Qué:** antes, en la tienda, la máquina de fósiles, el diario, los rastros y los ajustes, pulsar en una zona de la ventana que no fuera un botón (cabecera, fondo de un cartel, texto…) cerraba la ventana. Ahora solo se cierra al pulsar fuera de la ventana (o en la X).
**Dónde:** `DiamondClient.Menus` → `Menus.build`: el fondo oscuro `Dim` (botón a pantalla completa que recibía esos clics) comprueba con `inside()` si el clic cae dentro de la ventana abierta o de alguno de sus elementos visibles; si es así, no cierra. Lo que un marco con `ClipsDescendants` esconde (la parte desplazada de una lista) no cuenta como dentro.
**Probado:** Play en Studio con clics de ratón reales: máquina → clic en el texto de arriba y entre cartas: sigue abierta; clic fuera: se cierra. Tienda → clic en la cabecera, en el fondo del cartel y en el título «DESTACADO»: sigue abierta; clic debajo de la tienda: se cierra.
**Notas:** no he probado en móvil (táctil), pero usa la misma posición del toque.

## 2026-11-12 · seguo970 (Claude) · Suelo del lobby con el patrón siempre seguido
**Qué:** el suelo de cuadros del lobby se rompía en algunos sitios: había piezas de muchos tamaños (4×4, 12×8, tiras de 1×26…) y algunas se pisaban. Ahora todo el lobby y el pasillo de la puerta, hasta la parcela 1, son cuadros iguales de 8×8 que siguen el mismo ajedrez sin cortes.
**Dónde:** `Lobby.Floor` (rehecho: 1482 baldosas) y `Lane.Gateway.FloorTiles` (nuevo: 182 baldosas). Quitados `Lane.Gateway.Floor` y `GapFill`. Copia de todo lo de antes en `ServerStorage.SueloLobbyBackup`.
**Probado:** comprobación por script (todas las baldosas en la rejilla y con su color; ningún hueco con rayos) y captura desde el spawn hacia el pasillo. Hay menos piezas que antes (1664 en vez de 2574).

## 2026-11-12 · bbogatell (Claude) · Iconos de fósil por rareza en la máquina de fósiles
**Qué:** cada carta de la máquina de fósiles lleva ahora la imagen de su fósil en vez del emoji 🦴. Se han hecho con ChatGPT 9 iconos nuevos (cráneo de dinosaurio en piedra, como los de la tienda): Común (piedra gris), Poco común (musgo y esmeraldas), Raro (zafiro y amonites), Épico (amatista), Legendario (oro y corona), Mítico (lava), Cósmico (galaxia), Brainrot (bola disco, pizza y cappuccino) y Mutante (tóxico con tubos). Secreto, Eterno y Divino reutilizan los que ya había en la tienda (no se han rehecho). Las tarjetas del diario con fósil (días 4 y 7) usan también el icono de su rareza.
**Dónde:** `DiamondClient.Menus` → `SHOP_IMG.fossil[rareza]` (ids rbxassetid), cartas de `buildMachine` y `rewardList`.
**Probado:** Play en Studio: la máquina muestra las 12 cartas con su imagen (todas `IsLoaded = true`).
**Notas:** si falta una imagen, la carta vuelve al emoji de antes.

## 2026-11-12 · bbogatell (Claude) · Diario sin dinero (objetos + fósiles) y fuera los «huevos»
**Qué:**
- Recompensas diarias: ya no dan monedas. Día 1: 2 trampas · Día 2: 2 hielos · Día 3: 3 trampas · Día 4: fósil Raro (R-III) · Día 5: 3 hielos · Día 6: 4 trampas + 4 hielos · Día 7: fósil Épico (E-III) + 5 trampas + 5 hielos. Las tarjetas muestran la imagen de cada recompensa con su cantidad (fósil = 🦴 + rareza). El fósil va a la base como los de la tienda (o a la cola si está llena).
- Todo lo que decía «huevo» ahora dice fósil: Huevo Petrificado → Fósil Petrificado, Huevo de Amatista → Fósil de Amatista, Huevo de Oro → Fósil de Oro, Huevo Rúnico → Fósil Rúnico, Huevo del Origen → Fósil del Origen, Huevo Divino → **Fósil Sagrado** (para no confundirlo con la oferta «Fósil Divino» de la tienda), Huevo Disco → Fósil Disco. El emoji 🥚 pasa a 🦴 en avisos, tienda, máquina, tutorial y el cartel de la máquina.
**Dónde:** `Config.DAILY`, `Config.Fossils`, `Config.PRODUCTS` (iconos); `DiamondServer.Main` (`handlers.ClaimDaily` usa `Items.grant` y `giveFossils` vía `giveFossilsRef`; toasts); `DiamondClient.Menus` (`rewardList`, tarjetas del diario, máquina); `DiamondClient.Main` y `Tutorial` (emoji); `workspace.Map.Lobby.FossilMachine.Sign`; `docs/PARCELAS_Y_FOSILES.md`.
**Probado:** Play en Studio: ventana del diario con las 7 tarjetas nuevas; reclamar día 1 → Traps=2, Coins=0. El reparto del fósil (días 4 y 7) usa la misma función que la tienda, ya probada; no lo he forzado en Play.
**Notas:** los ids no cambian (los guardados siguen valiendo). Los modelos con `look = "egg"` siguen teniendo forma de huevo; solo se ha cambiado el texto. Las copias en ServerStorage no se han tocado.

## 2026-11-12 · seguo970 (Claude) · Lobby más corto por delante
**Qué:** el lobby se ha acortado 49 studs por el lado de detrás de las bases, hasta la línea que marcó seguo970. La pared del fondo (la de detrás de la segunda fila de bases) está ahora a unos 50 studs de esas bases. Detrás de ellas sigue habiendo sitio para «Base enorme» (crece 20).
**Dónde:**
- `Walls.Lobby.Front`: movida a z −158..−152.
- `Walls.Lobby.East/West`: ahora van de −461 a −158, con 18 cuadros de 16,83.
- `Lobby.Floor`: se quitaron 188 baldosas y se recortaron 36.
- `Bounds.MapBound` de delante: ahora en z −158..−114.
- Copia de antes en `ServerStorage.LobbyCortoBackup`.
**Probado:** capturas, rayos (el suelo que queda no tiene huecos) y Play: apareces y se te asigna una base, y solo salen los avisos normales del DataStore.
**Notas:** `workspace.Scene` y `workspace.Guadana_NeonArcoiris` (z ≈ −121/−127) no son del mapa y quedan fuera de la pared nueva, flotando. Parecen pruebas de bbogatell y no se han tocado.

## 2026-11-12 · seguo970 (Claude) · Bases del lobby más cerca de los puestos
**Qué:** las 8 bases del lobby (las dos filas) se han acercado 60 studs hacia los puestos y la puerta, hasta la línea que marcó seguo970. La primera fila acaba ahora en z −372. Entre las dos filas queda el mismo espacio de antes y detrás de la segunda fila hay más sitio libre.
**Dónde:** `Lobby.PlotFrames` (Plot1-8): ahora en z −235 (fila de atrás) y −347 (fila de delante). Copia de antes en `ServerStorage.PlotFramesAntesDeAcercar`.
**Probado:** Play en Studio: la base se asigna y su cinta sale en su sitio nuevo. Por cuentas, la cinta de la primera fila acaba en z ≈ −393, a 35 studs de las plataformas de los puestos. No probado con varios jugadores ni con «Base grande/enorme».

## 2026-11-12 · seguo970 (Claude) · Puestos del lobby pegados a la pared del fondo, mirando al spawn
**Qué:** al aparecer y mirar hacia el pasillo de las parcelas, ahora ves los 5 puestos pegados a la pared del fondo, a los dos lados del pasillo, mirándote. A la derecha, de dentro afuera: la caza del diamante (estatua), la recompensa diaria y el podio. A la izquierda: la máquina de fósiles y la tienda de Estelas.
**Dónde:** `Lobby.Statue`, `Lobby.Daily`, `Lobby.Podium`, `Lobby.FossilMachine`, `Lobby.TrailShop` y sus plataformas de `Lobby.PlazaLayout.ShopPads`: ahora en z −460..−425. El podio y la máquina se han girado para que miren a +Z. Copia de antes en `ServerStorage.TiendasParedBackup`.
**Probado:** capturas desde el spawn: los 5 se ven de frente, con los números del podio (2, 1, 3) y los sitios de los avatares (`Spot1-3`) mirando a +Z. Ningún script usa las posiciones antiguas. No probado en Play (que los avisos de «pulsa E» y el podio con avatares funcionen igual).

## 2026-11-12 · seguo970 (Claude) · Huecos junto al pasillo de la puerta cerrados con pared verde
**Qué:** al principio de la parcela 1, entre la pared del pasillo de la puerta y la pared verde de la parcela, quedaban dos huecos sin pared. Ahora están cerrados con la misma pared verde de la parcela (mismo color, cuadros y remate), a ras del final del pasillo.
**Dónde:** `Walls.Lane.Plot01.GapE` y `GapW` (nuevas, pared y remate): x ±44..±104, z −520..−514, 4 cuadros de 15.
**Probado:** captura desde la parcela 1. No probado en Play.

## 2026-11-12 · seguo970 (Claude) · Quitadas las paredes de detrás del lobby
**Qué:** se quitan, en los dos lados, las dos copias de la pared del fondo que se habían puesto detrás del lobby, junto al pasillo de la puerta. Lo pidió seguo970 porque no quedaban donde quería. Vuelve a verse el hueco de hierba entre el pasillo y la pared de la parcela 1.
**Dónde:** `Walls.Lobby.BackECopy/BackWCopy` movidas a `ServerStorage.ParedesDetrasBackup`, por si se quieren recuperar. Las paredes del pasillo (`Lane.Gateway.SideWalls`) siguen de z −461 a −520.
**Probado:** captura desde la parcela 1.

## 2026-11-12 · seguo970 (Claude) · Pared de detrás: 0,4 studs hacia el lobby
**Qué:** la pared de detrás del lobby (vista desde la parcela 1) se mete todavía menos: 0,4 studs hacia el lobby, en vez de los 3 de antes (también se probaron 1,5 y 0,75). La pared del pasillo sobresale 0,4 studs por delante. Es así en los dos lados.
**Dónde:** `Walls.Lobby.BackECopy/BackWCopy`: z −519,6..−513,6.
**Probado:** captura desde la parcela 1. No probado en Play.

## 2026-11-12 · seguo970 (Claude) · Pared de detrás: 3 studs hacia el lobby en vez de 6
**Qué:** la pared de detrás del lobby (vista desde la parcela 1) ya no se mete tanto: ahora está 3 studs hacia el lobby en vez de 6. La pared del pasillo sobresale 3 studs por delante. Es así en los dos lados.
**Dónde:** `Walls.Lobby.BackECopy/BackWCopy`: z −517..−511.
**Probado:** captura desde la parcela 1. No probado en Play.

## 2026-11-12 · seguo970 (Claude) · Pared de detrás 6 studs hacia el lobby, pegada a la del pasillo
**Qué:** la pared de detrás del lobby (vista desde la parcela 1) se ha movido 6 studs hacia el lobby, hasta donde marcó seguo970 en la foto. La pared del pasillo de la puerta vuelve a acabar donde empieza la parcela y sobresale por delante. Es así en los dos lados.
**Dónde:** `Walls.Lobby.BackECopy/BackWCopy`: x ±44..±104, z −514..−508, con 4 cuadros de 15. `Lane.Gateway.SideWalls` (pared y remate): otra vez hasta z −520, con 4 cuadros de 14,75.
**Probado:** captura desde la parcela 1. No probado en Play.

## 2026-11-12 · bbogatell (Claude) · Fósiles comprados buscan el sitio más libre de la base
**Qué:** al comprar varios fósiles (packs x3/x10/x50) salían todos pegados en la misma fila. Ahora cada fósil nuevo recorre todo el suelo útil de la base (rejilla de 3 studs, ±(half-5), incluida la ampliación trasera `extraOf`) y se coloca en el punto más alejado de todo lo que ya hay (fósiles y bichos). Con la base vacía, el primero va al centro. Si ningún punto está a ≥ `BASE.minGap`, devuelve «No queda sitio» como antes.
**Dónde:** `ServerScriptService.DiamondServer.Bases` → `Bases.put`.
**Probado:** Play en Studio, compra simulada de `Featured10`: los 10 fósiles quedan repartidos por toda la base (X -114…-75, Z -155…-194), separados y dentro de la valla.
**Notas:** no cambia `Bases.place` (colocación manual del jugador).

## 2026-11-12 · seguo970 (Claude) · Pared de detrás fusionada con la del pasillo de la puerta
**Qué:** vista desde la parcela 1, la pared de detrás del lobby acababa antes de la esquina del pasillo y se veía la junta. Ahora llega hasta la esquina y se ve como una sola pared, igual que la del fondo del lobby desde el spawn. Está en los dos lados, y vuelve a estar donde empieza la parcela (z −520), como antes del cambio de abajo.
**Dónde:** `Walls.Lobby.BackECopy/BackWCopy`: x ±38..±104, z −520..−514, 4 cuadros de 16,5. `Lane.Gateway.SideWalls` acaban en z −514 (remate en −513,5), justo donde empieza la copia, sin solaparse.
**Probado:** captura desde la parcela 1. No probado en Play.

## 2026-11-12 · seguo970 (Claude) · El final del pasillo de la puerta, 6 studs más hacia el lobby
**Qué:** las paredes del pasillo de la puerta y las copias de la pared del fondo que hay detrás acababan donde empieza la parcela 1. Ahora acaban 6 studs antes, más cerca del lobby, en los dos lados.
**Dónde:** `Lane.Gateway.SideWalls` (pared y remate): ahora van de z −461 a −514, con 4 cuadros de 13,25 por fila (mismo orden de colores que antes). `Walls.Lobby.BackECopy/BackWCopy`: movidas a z −514..−508.
**Probado:** capturas desde el lado de la parcela; rayos hacia abajo: el suelo que queda al descubierto no tiene huecos. No probado en Play.

## 2026-11-12 · seguo970 (Claude) · Copia de la pared del fondo detrás del lobby
**Qué:** detrás de la pared del fondo del lobby, a cada lado del pasillo de la puerta, había un hueco abierto de hierba hacia la parcela 1. Ahora hay ahí una copia de la pared del fondo (mismo color, cuadros y remate verde) que lo cierra por detrás, en los dos lados.
**Dónde:** `Walls.Lobby.BackECopy` y `BackWCopy` (nuevas, pared y remate): x ±44..±104, z −520..−514, 4 cuadros de 15 por fila.
**Probado:** capturas desde arriba de los dos lados. No probado en Play.

## 2026-11-12 · seguo970 (Claude) · Deshecho: esquinas del pasillo de la puerta
**Qué:** se deshace el cambio de abajo («Sin mancha oscura en las esquinas…») a petición de seguo970. Las paredes del fondo vuelven a estar como antes.
**Dónde:** `Walls.Lobby.BackE/BackW` (pared y remate): vuelven a empezar en x ±38. Cada cara grande vuelve a tener 7 cuadros de 15,50 (`StudsPerTileU = 31`).
**Probado:** captura desde el lobby.

## 2026-11-12 · seguo970 (Claude) · Sin mancha oscura en las esquinas del pasillo de la puerta
**Qué:** en la entrada del pasillo, la pared del fondo del lobby y la pared del pasillo se solapaban, y salía un recuadro más oscuro en cada esquina. Ahora ya no se solapan y el color es el de la pared.
**Dónde:** `Walls.Lobby.BackE/BackW` (pared y remate): ahora empiezan en x ±44, donde acaba la pared del pasillo. Cada cara grande queda con 6 cuadros de 17,08.
**Probado:** captura desde el lobby.

## 2026-11-12 · seguo970 (Claude) · Pasillo de la puerta: el mismo orden de cuadros en las dos paredes
**Qué:** la pared derecha del pasillo empezaba la fila de arriba con un cuadro oscuro y la izquierda con uno claro. Ahora las dos empiezan igual (claro, oscuro, claro, oscuro), en espejo.
**Dónde:** `Lane.Gateway.SideWalls.Wall` de la derecha (x +41): textura de cuadros desplazada un cuadro (`OffsetStudsU`).
**Probado:** captura desde el lobby.

## 2026-11-12 · bbogatell (Claude) · Tope de velocidad ×3 (400 → 1200) y no se puede comprar más al llegar; aviso al comprar fósiles
**Qué:**
- **Tope de velocidad:** antes no se podía correr a más de 400. Ahora el tope es 1200. Hasta 400 todo sigue igual (misma curva). A partir de ahí la velocidad sigue subiendo, de 400 a 1200, mientras la velocidad entrenada se multiplica por 1.000:
  - ~2,8·10¹⁴ → 400;
  - 10¹⁵ → 548;
  - 10¹⁶ → 815;
  - 10¹⁷ → 1081;
  - 2,8·10¹⁷ → 1200.
- **Al llegar al tope:** la velocidad entrenada ya no sube (ni en la cinta, ni con packs, ni con /velocidad). No se pueden comprar packs de velocidad ni multiplicadores («🏁 Velocidad al máximo»; tampoco regalárselos a quien ya está al máximo). En la tienda esos botones ponen «🏁 MÁXIMO».
- **Fósiles comprados:** al comprar fósiles en la tienda sale un aviso «🥚 +N fósiles en tu base», o «🏠 Base llena: N esperan sitio» si no caben.

**Dónde:**
- `ReplicatedStorage.Config`: `TRAINING.walkCap` 1200, `walkSoftCap`, `walkCapDecades`, `speedStatSoft`, `speedStatCap` y `walkSpeedOf`.
- `DiamondServer.Training` (los pasos se paran en el tope).
- `DiamondServer.Main` (`BuyRobux`, `grantProduct`, /velocidad y avisos de fósiles).
- `DiamondClient.Menus`.

**Probado:** en Play:
- /velocidad 10¹⁵ da WalkSpeed 548; con 10¹⁸ se queda en el tope (2,77·10¹⁷ → 1200) y comprar un pack o el x2 da «Velocidad al máximo»;
- a 1200 te paras contra las paredes del lobby y del carril;
- comprar un fósil haciendo clic en el botón de la tienda lo pone en la base;
- ningún error.

**Notas:** la compra de fósiles funciona en Studio. En el juego publicado ninguna compra con Robux funciona todavía, porque los productos tienen id 0 (hay que crearlos en Roblox).

## 2026-11-12 · seguo970 (Claude) · Paredes del pasillo de la puerta, a ras de la pared del lobby
**Qué:** las paredes a los lados de la abertura empezaban 6 studs por detrás de la pared del fondo del lobby. Ahora llegan hasta su cara de dentro y quedan a ras, sin escalón.
**Dónde:** `Lane.Gateway.SideWalls`: ahora van de z −520 a −461 (remate hasta −460,5), con 4 cuadros de 14,75 por fila.
**Probado:** captura desde el lobby.

## 2026-11-12 · seguo970 (Claude) · Paredes a los lados de la abertura hacia el carril
**Qué:** a cada lado de la abertura del lobby hacia el carril hay ahora una pared igual que la del fondo del lobby, girada 90°. Va desde la pared del fondo hasta el carril, así que vuelve a haber un pasillo, esta vez con las paredes del mismo patrón que el resto.
**Dónde:** `Lane.Gateway.SideWalls` (nuevo): pared y remate copiados de `Walls.Lobby.BackE/BackW`, en x ±38…44 y z −520…−467, con 3 cuadros de 17,7 por fila.
**Probado:** captura desde el lobby.

## 2026-11-12 · seguo970 (Claude) · Extremo de la pared de la abertura con los cuadros del lobby
**Qué:** el canto de la pared del lobby junto a la abertura hacia el carril tenía los cuadros a otra escala. Ahora usa el mismo tamaño de cuadro que el resto de las paredes del lobby.
**Dónde:** `Walls.Lobby.BackE/BackW.Wall`: textura de cuadros de las caras `Left`/`Right` a 32×32.
**Probado:** captura desde el carril.

## 2026-11-12 · bbogatell (Claude) · Imágenes de la tienda hechas con ChatGPT
**Qué:** la tienda ya tiene sus 24 imágenes de verdad en vez de emojis:
- los 6 Dragosaurios de evento del fósil destacado;
- los 3 fósiles que se reabastecen (Secreto, Eterno y Divino); el Divino es también la imagen del fósil destacado;
- el icono de mejorar la cinta de correr;
- los 6 packs de velocidad (de 1 zapatilla al cofre lleno);
- los 5 packs de dinero (del fajo a la caja fuerte);
- x2 Monedas, la trampa de oso y el hielo.

Se hicieron en 4 hojas de 6 con ChatGPT (cuenta gratis, fondo transparente), se recortaron una a una y se subieron a Roblox.
**Dónde:** `DiamondClient.Menus` (tabla `SHOP_IMG` con los rbxassetid). El cartel de la cinta enseña el icono grande mientras no haya una imagen por cada cinta.
**Probado:** en Play se ven todas las secciones con sus imágenes y no hay ningún error.

## 2026-11-12 · seguo970 (Claude) · Puerta del carril sin pasillo: el lobby da directo al carril
**Qué:** la pared que había a cada lado de la puerta, en el lado del carril, se ha pegado a la pared del fondo del lobby y ahora son una sola pared. Ya no hay pasillo: del lobby se sale por una abertura de 76 studs directamente a la entrada del carril, que ahora empieza pegada al lobby, con el mismo césped en damero.
**Dónde:**
- `Walls.Lobby.BackE/BackW`: ahora llegan hasta x ±38, con 7 cuadros de 15,5 y cuadros también en el extremo de la abertura.
- Quitados `Walls.Link` y `Lane.Gateway.GateWalls`.
- `Walls.Lane.Plot01.East/West`: alargadas hasta z −467, la pared del lobby.
- `Lane.Gateway`: 80 baldosas nuevas de suelo en x ±38…104, z −507…−467.
- Copia de antes en `ServerStorage.PuertaJuntaBackup`.
**Probado:** rayos hacia abajo en toda la zona sin ningún hueco; en Play, corriendo hacia los lados y las esquinas, las paredes del carril frenan (x ±102) sin caer. Captura desde el carril.

## 2026-11-12 · bbogatell (Claude) · Fuera la Alfombra Mágica; los fósiles de la tienda se llaman por su rareza
**Qué:** la Alfombra Mágica ya no existe: ni en la tienda ni como pase, y si alguien la tenía en la mochila se le quita. En la tienda, los 3 fósiles que se reabastecen se llaman «Fósil Secreto», «Fósil Eterno» y «Fósil Divino» (antes salía el nombre propio del fósil, por ejemplo «Huevo del Origen»).
**Dónde:** `DiamondServer.Items` (sin herramienta ni modelo de alfombra), `DiamondServer.Main` (/objetos), `ReplicatedStorage.Config` (quitados `ITEMS.carpet` y el pase `MagicCarpet`) y `DiamondClient.Menus`. El script `CarpetFly` y el `Items` de antes están en `ServerStorage.CopiasSeguridad`.
**Probado:** sin probar en Play todavía (no queda ninguna referencia a la alfombra en los scripts).

## 2026-11-12 · seguo970 (Claude) · Pared de la puerta (lado del carril) de una sola pieza
**Qué:** la pared que se ve desde el carril a cada lado de la puerta eran dos piezas juntas: el extremo de la pared del pasillo y la pared de unión. Por eso el patrón no cuadraba. Ahora es una sola pared con 4 cuadros enteros por fila.
**Dónde:** `Walls.Link.E/W` (pared y remate): ahora van de x 38 a 104, con 4 cuadros de 16,5. `Lane.Gateway.GateWalls` (pared y remate): acaban en z −514, detrás de la de unión; sus lados tienen 3 cuadros de 17,7.
**Probado:** captura desde el carril, con los dos lados.

## 2026-11-12 · seguo970 (Claude) · Pared junto a la puerta (lado del carril) con cuadros enteros
**Qué:** las dos paredes marrones que se ven desde el carril a los lados de la puerta tenían el último cuadro cortado, porque la pared del carril tapaba un trozo. Ahora cada una tiene 3 cuadros enteros por fila.
**Dónde:** `Walls.Link.E` y `Walls.Link.W` (pared y remate): recortadas a x 51…104, donde empieza la pared del carril, con la textura ajustada a 3 cuadros de 17,7.
**Probado:** captura desde el carril.

## 2026-11-12 · seguo970 (Claude) · Paredes del lobby con cuadros enteros y simétricos
**Qué:** en las paredes marrones del lobby y del pasillo de la puerta, los cuadros ya no salen cortados ni unos más largos que otros. Cada pared tiene cuadros enteros de unos 16 studs, siempre 3 filas en altura, que empiezan y acaban justo en sus bordes.
**Dónde:**
- `Walls.Lobby` (los 5 tramos), `Walls.Link` y `Lane.Gateway.GateWalls`: la textura de cuadros (`StudsPerTileU/V`) se ajusta en cada cara para que entre un número exacto de cuadros, con los desplazamientos a 0.
- Para que la cara visible sea la pared entera, la pared del fondo pasa a x[−146,5, 146,5] y las del lado de la puerta `BackE`/`BackW` a x[51, 146,5] (de −51 a −146,5 la del oeste). Hay 4 bloques `Corner` nuevos, sin cuadros, en las esquinas.
- Copia de antes en `ServerStorage.ParedesLobbyBackup`.
**Probado:** capturas de la esquina del fondo y del pasillo de la puerta.

## 2026-11-12 · seguo970 (Claude) · Quitado el cartel de la puerta
**Qué:** fuera el cartel de encima de la puerta del carril («PARCELAS · FÓSILES» por un lado y «VOLVER AL LOBBY» por el otro).
**Dónde:** borrado `Lane.Gateway.Board`. Copia en `ServerStorage.LobbyAvenueBackup.Gateway.Board`.

## 2026-11-12 · seguo970 (Claude) · Punto de aparición invisible
**Qué:** el bloque amarillo de delante de la puerta de las parcelas era el punto de aparición del lobby. Ya no se ve ni se tropieza con él, pero se sigue apareciendo ahí.
**Dónde:** `Lobby.LobbySpawn` (`Transparency` 1, `CanCollide` desactivado, textura invisible).
**Probado:** en Play, al reaparecer sales en (4, −437), encima del césped.

## 2026-11-12 · bbogatell (Claude) · Tienda nueva, copiada de «Roba un huevo»
**Qué:** la tienda es ahora una sola ventana con scroll (cabecera verde «Tienda», X roja, fondo oscuro con studs) y una barra a la derecha para saltar a cada sección: Destacado, Palas, Velocidad, Dinero y Objetos.
- **Destacado:** «FÓSIL DE EVENTO» de tiempo limitado (¡Nuevo!, cuenta atrás hasta el 26/11) con los 6 Dragosaurios y su probabilidad (39 / 24 / 18 / 12 / 6,5 / 0,5 %, el último en marco arcoíris). Se compra en packs de 50 (3.499, con el precio tachado), 10 (799), 3 (249) y 1 (99). Debajo, 3 fósiles raros (Secreto, Eterno y Divino) que cambian cada 3 días, con «Se reabastece en…».
- **Palas:** ya no salen las 30. Un solo cartel «MEJORAR PALA!» con tu pala ➜ la siguiente y su precio; se actualiza al comprar.
- **Velocidad:** «DOBLA tu VELOCIDAD» (x1 ▶ x2 con el siguiente multiplicador), «MEJORAR CINTA DE CORRER!» (Robux o dinero) y 6 packs de velocidad al instante (+10K, +50K, +250K, +1M, +5M y +25M por 79 a 2.999 Robux).
- **Dinero:** 3 + 2 packs (1M, 100M, 10B, 1T y 100T: los de siempre, con sus precios).
- **Objetos:** x2 Monedas, Alfombra, Trampas y Hielos.
- **Regalar:** cada oferta de Robux tiene un botón de regalo morado para comprarla a otro jugador del servidor.
- **Tienda de estelas:** mismo estilo; las estelas de dinero también se pueden comprar con Robux (segundo botón morado).

Los fósiles comprados van a tu base. Si está llena, esperan en una cola (`p.fossilQueue`) y se colocan solos cuando hay sitio.

**Dónde:**
- `DiamondClient.Menus` (tienda y estelas reescritas; `SHOP_IMG` = placeholders de las imágenes). Copia de antes en `ServerStorage.CopiasSeguridad.Menus_antes_tienda_2026-11-11`.
- `ReplicatedStorage.Config`: `SHOP`, `restockOffer` y los productos nuevos `Featured1/3/10/50`, `Restock1-3`, `SpeedPack1-6` y `TrailR2-16` (id 0: simulados en Studio).
- `DiamondServer.Main`: `grantProduct`, regalos y cola de fósiles.

**Probado:** en Play, con capturas de todas las secciones:
- comprar un pack de velocidad (+10.000 SpeedStat);
- comprar 3 fósiles de evento y un fósil reabastecido: van a la base y al abrirse salen Dragosaurios (195, 193, 195);
- el salto de la barra lleva a cada sección;
- ningún error.

**Sin probar:** regalar con 2 jugadores y las compras reales (faltan los ids de los productos).

## 2026-11-12 · seguo970 (Claude) · Paredes de la puerta: los extremos con la textura del lobby
**Qué:** los extremos de las dos paredes del pasillo de la puerta (la cara que da al lobby y la que da al carril) se veían lisos. Ahora tienen la misma textura de cuadros con studs que el resto de paredes.
**Dónde:** `Lane.Gateway.GateWalls.Wall` (las dos): añadidas las texturas en las caras `Front` y `Back`.
**Probado:** captura desde el lobby.

## 2026-11-12 · seguo970 (Claude) · Pasillo de la puerta: sin muesca en las esquinas del final
**Qué:** al final del pasillo, en el lado del carril, las dos paredes se quedaban 6 studs cortas y dejaban una muesca en cada esquina. Ahora llegan hasta las paredes del carril.
**Dónde:** `Lane.Gateway.GateWalls` (`Wall` y `Cap` de los dos lados: ahora de z −520 a −461).
**Probado:** captura desde el carril mirando al pasillo.

## 2026-11-12 · seguo970 (Claude) · Pasillo de la puerta: sin rendijas y todo en verde claro
**Qué:** en el pasillo de la puerta del carril había una rendija de 2 studs a cada lado (x ±32…34) por la que se podía caer; ya está tapada. Las franjas de verde oscuro de las esquinas, al final del pasillo, ahora tienen el mismo damero verde claro del lobby, que llega hasta la plaza de la parcela 1.
**Dónde:** `Lane.Gateway` (baldosas `Floor` del borde: de 4 a 6 studs de ancho) y `Lane.Gateway.GapFill` (los 4 `Fill` rehechos en 36 trozos con los colores del damero).
**Probado:** rayos hacia abajo cada medio stud por todo el pasillo: ningún punto sin suelo. Captura desde arriba.

## 2026-11-11 · seguo970 (Claude) · Vuelve el cartel «PARCELAS · FÓSILES» a la puerta
**Qué:** el cartel de la puerta del carril vuelve, ahora encima de la abertura entre las dos paredes nuevas (arriba a ras de ellas), mirando al lobby.
**Dónde:** `Lane.Gateway.Board`, sacado de `ServerStorage.LobbyAvenueBackup`; x[−45, 45], y[55, 66].
**Probado:** captura desde el lobby. Por debajo quedan 37 studs de paso.

## 2026-11-11 · seguo970 (Claude) · Lobby: avenida hacia las bases, puerta sin pasadizo gris y más fondo
**Qué:**
- **Puerta del carril:** ya no tiene el pasadizo gris (pilares, techo, bandas doradas, dintel con el cartel «PARCELAS · FÓSILES» y antorchas). Ahora son dos paredes como las del lobby (marrones con remate verde) y el suelo es el césped en damero. Se sigue pasando igual.
- **Avenida:** la Recompensa diaria, el diamante y el podio van en fila a la derecha; las Estelas y la máquina de tierra, a la izquierda. Todos miran al centro, y la avenida queda libre desde la aparición hasta las bases. El podio está girado: los avatares miran a la avenida.
- **Más fondo:** el lobby es 32 studs más largo por detrás y la fila de bases del fondo se ha retrasado 20. Con la base al máximo, la del fondo llega a z −130 (pared en −109) y no choca con la cinta de la otra fila.
**Dónde:**
- `Lane.Gateway`: quitados `Roof`, `Pillar`, `Band`, `Lintel`, `Board` y `Torch`. Nuevo `GateWalls`. Los `Path` pasan a baldosas `Floor` de césped.
- `Walls.Lobby` (pared del fondo +32; laterales alargados) y `Map.Bounds` (igual).
- `Lobby.Floor`: 152 baldosas nuevas.
- `Lobby.PlotFrames`: fila del fondo a z −175.
- Estelas (−48, −440), Diario (48, −440), máquina (−48, −396), estatua (48, −396), podio (48, −355, girado 90°), aparición (0, −440); cada puesto lleva su plataforma.
- Copia de todo lo de antes en `ServerStorage.LobbyAvenueBackup`.
**Probado:**
- En Play, el avatar del podio sale encima mirando a la avenida y los botones de los 3 puestos funcionan en su sitio nuevo.
- La base al máximo cabe.
- La puerta deja pasar: rayos sin choque hasta el carril y suelo en todo el pasillo.
- No hay errores nuevos.

## 2026-11-11 · seguo970 (Claude) · Bases giradas: la entrada mira al diamante
**Qué:** las 8 bases tienen ahora la entrada hacia el diamante y la puerta, en vez de hacia la pared del fondo. La cinta de correr y el cartel de «agrandar base» salen delante de la entrada, mirando al diamante. Al agrandar la base, crece hacia la pared.
**Dónde:**
- `ReplicatedStorage.Config` (`BASE.facing = -1`, nuevo): lado al que mira la entrada. Todos los desplazamientos de `BASE` (cinta, cartel) son en el espacio de la base y se multiplican por él.
- `DiamondServer.Bases`: dentro/fuera, posición de bichos y fósiles, valla, crecimiento y cartel.
- `DiamondServer.Training`: cinta y su cartel.
- `DiamondClient.Main`: la comprobación de «estás en tu base» al cavar.
- `Lobby.PlotFrames.*.Fence`: girada 180° la valla de las bases sin dueño.
**Probado:** en Play:
- La base 1 tiene la entrada hacia el diamante; la cinta va en z −242…−228 y el cartel mira hacia el diamante.
- Ampliar la base (`Debug baseLevel 3`) la alarga hacia la pared (z −220…−150) con la valla bien.
- 3 bichos puestos con `/bicho … base` y `/abrir` quedan dentro de la base.
- Captura y consola sin errores nuevos.
**Notas:**
- Las posiciones guardadas de los bichos (`ox`, `oz`) son en el espacio de la base, así que siguen valiendo: solo quedan girados con la base.
- Para volver a la orientación de antes: `facing = 1` y volver a girar las vallas de `PlotFrames`.

## 2026-11-11 · seguo970 (Claude) · Lobby al revés: bases al fondo, diamante y puestos junto a la puerta
**Qué:**
- Las 8 bases están ahora en la mitad del lobby del lado del fondo (donde estaba el diamante).
- El diamante, el podio, la Recompensa diaria, las Estelas, la máquina de tierra y el punto de aparición están en la mitad de la puerta del carril.
- Quitados todos los caminos grises del lobby, que ahora son césped en el mismo damero.
- Es una primera colocación: seguo970 dirá si algo va en otro sitio.
**Dónde:**
- `Lobby.PlotFrames`: +110 en z (filas en z −195 y −287).
- `Daily`, `TrailShop`, `FossilMachine`, `Statue`, `Podium`, `PlazaLayout` y `LobbySpawn`: −190 en z.
- `Lobby.Floor`: 376 `Path` pasadas a `Grass`; 133 baldosas nuevas donde estaban las bases (que no tenían suelo debajo). Todo recoloreado con el damero de 8×8.
- No se ha cambiado ningún script: las bases, la cinta y los carteles se colocan a partir de la posición del `Floor`/`Platform` de cada base.
- Copia de todo lo de antes en `ServerStorage.LobbySwapBackup`.
**Probado:** en Play apareces junto a la puerta. Te toca la base 1 en su sitio nuevo con su cartel; la cinta de correr y el cartel de mejora salen delante de la base, sin chocar con la pared (cinta en z −163…−149). Ampliar la base con `Debug baseLevel 3` funciona. Sin errores nuevos.
**Notas:** las bases siguen con la entrada mirando a +Z, o sea, hacia la pared del fondo y no hacia el diamante (los scripts dan por hecho esa orientación; girarlas pide cambiar `Bases`, `Training` y `Config.BASE`).

## 2026-11-11 · seguo970 (Claude) · Fuera el terreno de alrededor del mapa y los bloques sueltos junto a la puerta
**Qué:** alrededor del mapa ya no hay terreno de tierra y roca gris: por fuera de las paredes solo se ve cielo. También se han quitado los bloques que asomaban por fuera junto a la puerta del carril: uno alto oscuro, uno verde y uno marrón a cada lado, más un bloque verde pequeño.
**Dónde:**
- Terreno: borrado todo menos el de los hoyos de cavar del carril (|x| ≤ 60, z −3040…−520) y el del campo del diamante (|x| ≤ 130, z −3340…−3080), que es el que se excava. Celdas de terreno: de 1.070.200 a 278.480. Copia en `ServerStorage.TerrenoAlrededorBackup` (TerrainRegion; se recupera con `Terrain:PasteRegion`).
- `Map.Lane.Gateway.GapFill`: quitados `Mountain`, `Cliff1`, `Cliff2` y `Cliff3` de cada lado (copia en `ServerStorage.GapFillBlocksBackup`). Quedan los 4 `Fill` de suelo, que no se ven.
**Probado:** queda terreno en el hoyo de la parcela 1 y en el campo. Las paredes invisibles siguen cerrando los lados de la puerta (rayos desde dentro). Captura general: el mapa flota sobre el cielo, sin nada alrededor.

## 2026-11-11 · seguo970 (Claude) · Lobby sin plaza gris; diamante centrado
**Qué:**
- Quitada la plaza gris del centro del lobby (con su anillo dorado y el trozo de camino gris que tenía debajo), los caminitos que iban a la Recompensa diaria, a las Estelas y a la máquina de tierra, el camino corto a las bases y un borde suelto de la antigua fuente. Ahora todo eso es césped.
- La Recompensa diaria, las Estelas y la máquina de tierra no se han movido ni tocado (siguen con sus plataformas).
- El suelo de alrededor del podio, que no seguía el damero, ahora sigue el mismo patrón que el resto. Todo el césped del lobby usa un solo damero de casillas de 8×8.
- El diamante con su pedestal se ha movido 8 studs hacia las bases, al centro entre los puestos.
**Dónde:**
- `Lobby.PlazaLayout`: quitados `Floor`, `StatueRing` y de `ShopPads` los `Path`, `PathBases` y un `PadBorder` suelto.
- `Lobby.Floor`: el rectángulo x[−64, 64] · z[−268, −140] rehecho con 256 baldosas `Grass` de 8×8 (antes eran 574 piezas mezcladas). Colores: casilla par/impar con bordes en x = 8k y z = 8k + 4.
- `Lobby.Statue`: de z −205 a −213.
- Copias en `ServerStorage.LobbyCleanupBackup` (`Plaza_11-11` y `SueloCentro_11-11`).
**Probado:** en Play el diamante gira en su sitio nuevo y se anda por la zona sin tropezar; captura desde arriba. Consola sin errores nuevos.

## 2026-11-11 · seguo970 (Claude) · Lobby más limpio y podio minimalista
**Qué:**
- **Quitado del lobby:** la línea gris del borde del suelo, los arbustos y pinos, la barandilla roja y blanca, los rectángulos con flores de alrededor del diamante, la fuente con su plataforma, los setos y las 14 farolas.
- **Suelo:** donde estaban esas cosas, y bajo el antiguo podio, ahora hay césped en damero como el resto. El suelo llega hasta las paredes.
- **Podio nuevo:** 3 bloques con studs, sin decoración. Oro en el centro (el más alto, con un «1»), plata a la derecha («2») y bronce a la izquierda («3»). Los avatares de los 3 más ricos salen encima, como antes.
**Dónde:**
- `workspace.Map.Lobby`: borrado `Props.Gutter`, `Props.Flowers` y las 72 piezas `Props.Rail`. En `PlazaLayout`, borrado `Hedges`, `FlowerBeds`, `Fountain`, `Lamps` y la plataforma de la fuente de `ShopPads`.
- `Lobby.Podium`: rehecho (`First`, `Second`, `Third`, `Spot1-3`, `Characters`; `PrimaryPart` = `First`).
- `Lobby.Floor`: baldosas del borde estiradas hasta |x| = 148 y z = −463. Las 176 baldosas blancas sueltas de la plaza antigua pasan a césped (guardan `OldColor`).
- Terreno: quitado el que había debajo del suelo del lobby (asomaba en manchas marrones).
- Copia de todo lo quitado en `ServerStorage.LobbyCleanupBackup` (incluido el terreno y el podio antiguo). `ServerStorage.PodiumBuilder` queda marcado como obsoleto: rehace el monumento antiguo.
**Probado:** en Play el avatar del 1.º sale de pie encima del bloque de oro, mirando al lobby. Se anda por todo el lobby y la pared lateral sigue frenando. Capturas desde arriba y de cerca. Consola sin errores nuevos.

## 2026-11-11 · seguo970 (Claude) · Lobby: césped verde claro en damero
**Qué:** todo el césped del lobby es ahora un damero de dos verdes lima claros (como el de la foto de referencia que pasó seguo970). Antes eran muchos verdes oscuros sueltos. Los caminos grises, la plaza, las bases y la tierra no cambian.
**Dónde:** `workspace.Map.Lobby.Floor` (las 1.859 piezas `Grass`; colores (139, 214, 64) y (122, 199, 52), alternando cada 8 studs). Cada pieza guarda su color anterior en el atributo `OldColor`.
**Probado:** capturas desde arriba y a ras de suelo.

## 2026-11-11 · bbogatell (Claude) · Paredes de una sola pieza por tramo (misma textura de cuadros)
**Qué:** las paredes planas se ven igual (cuadros de dos tonos con studs), pero cada tramo es ahora una sola pieza en vez de muchos cuadrados. `Map.Walls` pasa de 1.505 piezas a 89 (42 paredes, sus remates y los 5 faldones del campo).
**Cómo:** cada pared lleva dos texturas: los studs y, encima, al 50 % de transparencia, una imagen de cuadros 2×2 que he subido a Roblox (rbxassetid://78936773448807). El tono de la imagen está calculado para que la mezcla dé el mismo segundo color de antes.
**Dónde:** `workspace.Map.Walls`. Copia de las paredes de cuadraditos en `ServerStorage.WallsTilesBackup`.
**Probado:** vistas del lobby y del carril en Edit y en Play (los cuadros se ven, también en partida). En Play te sigues parando en la pared del carril (x ≈ 103,4) y en la del fondo del campo (z ≈ −3383). Ningún error.
**Notas:** las texturas de cuadros de la galería de Roblox no cargaban, por eso se ha subido una propia.

## 2026-11-11 · bbogatell (Claude) · Arreglado: hueco junto a la pared del fondo del campo del diamante
**Qué:** al fondo del campo había una franja de 6 studs sin suelo entre el final del césped (z −3384) y la pared nueva (empezaba en −3390), y te caías por ahí. Además, a los lados y al fondo del campo el suelo está más bajo que la base de las paredes, así que quedaban rendijas por debajo.
**Dónde:** `Map.Walls.Field`: la pared `Back` se ha movido 6 studs hacia dentro y las 5 paredes del campo tienen un faldón (`Skirt`) que llega hasta y = −20.
**Probado:**
- Revisado con rayos todo el borde del mapa (lobby, carril y campo), 901 puntos junto a las paredes: en todos hay suelo y ningún hueco.
- En Play, corriendo contra la pared del fondo en 3 sitios te paras en ella (z ≈ −3383) sin caer; también contra las de los lados.

## 2026-11-11 · bbogatell (Claude) · Paredes planas en todo el mapa (sin montañas ni decoración de fuera)
**Qué:** como en «Roba un huevo», el mapa ya no tiene montañas ni acantilados de bloques ni decoración fuera de los límites. Todo queda cerrado por paredes planas a cuadros de dos tonos con un remate arriba:
- **Lobby:** naranja arena con remate verde.
- **Parcelas del carril:** cada una con el color de su bioma.
- **Campo del diamante:** verde.

**Quitado:**
- `workspace.Mountains`, `Map.FrontMountains` y los acantilados del lobby (`Cliffs`: Back, West, East).
- La cascada y las flores de fuera de los límites.
- Los acantilados de las 15 parcelas (menos la barrera invisible `Bound`) y la decoración de las parcelas que quedaba fuera del paseo.
- Las montañas, remates y acantilados del final del carril.

En total 3.589 objetos (modelos y piezas). Ahora quedan unas 11.400 piezas en el `workspace`, contando ya las paredes nuevas.

**Dónde:**
- `workspace.Map.Walls` (nuevo, 1.500 piezas).
- Copia de todo lo quitado en `ServerStorage.DecoracionExteriorBackup`. ServerStorage no se envía a los jugadores, así que no afecta al rendimiento. Para volver atrás, cada pieza tiene el atributo `From` con la ruta de donde estaba.

**Probado:**
- Vistas del lobby, del carril, del final y de la puerta del lobby al carril.
- En Play, al correr contra la pared del carril te paras en ella (x ≈ 103,4).
- Ningún error.

**Notas:** si se rehace una parcela con `LaneKit.buildPlot`, volverían a salir sus acantilados.

## 2026-11-11 · bbogatell (Claude) · Lobby: plaza redistribuida con simetría
**Qué:** la zona central del lobby (entre el podio y las bases) es ahora simétrica, en espejo a ambos lados del eje podio → estatua → aparición → bases:
- **Plaza:** más grande, de baldosas en damero de dos grises con borde. Alrededor de la estatua hay un anillo dorado.
- **Plataformas:** 4 iguales con su camino a la plaza, 2 a cada lado: Diario y Tienda de Estelas delante, y detrás la Máquina de Fósiles a la izquierda y una **fuente nueva** con un diamante a la derecha.
- **Decoración:** 4 parterres de flores en las esquinas de la plaza, setos a los lados y 14 farolas colocadas por parejas.
- **Quitado:** las flores sueltas, jardineras y pinos que había repartidos por esa zona, y el borde antiguo de la plaza.

**Dónde:**
- `workspace.Map.Lobby.PlazaLayout` (nuevo: suelo, anillo, plataformas, parterres, setos, farolas y fuente).
- Movidos: `Daily`, `TrailShop` y `FossilMachine` (girada para mirar a la plaza).
- Quitado: flores de `Props.Flowers` y piezas de `Floor`.
- Copia de todo lo de antes en `ServerStorage.LobbyLayoutBackup`.

**Probado:** en Play, comprar un fósil en la máquina en su sitio nuevo funciona; los botones del Diario, las Estelas y la máquina están delante de cada puesto, mirando a la plaza. Ningún error.
**Notas:** pendiente de que el usuario lo mire y dé su opinión.

## 2026-11-11 · bbogatell (Claude) · Cuenta atrás de la caza a 30 días
**Qué:** la barrera del campo del diamante se abre el 11 de diciembre de 2026 a las 18:00 UTC (19:00 en Madrid), 30 días a partir de hoy. Antes la fecha era el 25/10, que ya había pasado, así que el juego estaba en modo «¡CAVA!» sin cuenta atrás. Ahora arriba sale «LA BARRERA SE ABRE EN 30 días…».
**Dónde:** `ReplicatedStorage.Config` (`EVENT_TIME`).
**Probado:** en Play, estado `Waiting` y faltan 30,06 días; captura del reloj de arriba.
**Notas:** en `PENDIENTES` sigue «Confirmar fecha y hora definitivas del evento».

## 2026-11-11 · bbogatell (Claude) · Arreglado: tras encontrar el diamante seguías en el hoyo con el diamante al lado
**Qué:** al acabar la cinemática del ganador, quien estaba dentro del campo del diamante (el ganador siempre) vuelve a su base en vez de al hoyo, que además queda cerrado detrás de la muralla nueva. El diamante desenterrado y su rayo de luz ya no se quedan en el campo.
**Dónde:**
- `DiamondServer.Finale`: parámetro `home`; quien estaba más allá de z −3070 va a su base.
- `DiamondServer.Main`: le pasa `Plots.spotOf`.
- `DiamondServer.Event`: la variable `revealed` estaba declarada más abajo que `Event.finish`, así que el diamante desenterrado nunca se borraba.
- `DiamondServer.PostHunt`: borra `HiddenDiamond` y `DiamondBeam` si quedan.

**Probado:** en Play, el caso real:
- `/empezar`, cavar hasta el diamante (sale «revealed») y recogerlo con la E;
- después de la cinemática el jugador está en su base, con la pala y la cámara normal (servidor y cliente);
- no queda ningún diamante fuera del lobby y no hay errores.

## 2026-11-11 · bbogatell (Claude) · El lobby después de la caza: estatua de piedra del ganador y portón con la próxima caza
**Qué:** cuando alguien encuentra el diamante (al acabar la cinemática del ganador, y en todos los servidores que se abran después) el juego cambia así:
- **Lobby:** la estatua del diamante pasa a ser la **estatua de piedra del ganador**: su avatar gigante en piedra con los brazos en alto y el diamante de verdad (azul, brillando) encima, sobre un pedestal de piedra con su nombre grabado en los 4 lados («NOMBRE · ENCONTRÓ EL DIAMANTE»). Desaparecen el diamante que giraba y su cartel de cuenta atrás.
- **Final del carril:** desaparecen el diamante gigante con «$10.000 ROBUX», el marcador, el arco y la escalera del campo. En su lugar hay una muralla de piedra con torres, antorchas y un portón cerrado con un candado de oro y cadenas, y encima el cartel «🔒 PRÓXIMA CAZA» con la cuenta atrás.
- **Reloj de arriba:** «🔒 PRÓXIMA CAZA EN» con días, horas, minutos y segundos.
- **Cinemática de entrada:** gira alrededor de la estatua del ganador («👑 nombre») y acaba en el portón cerrado («🔒 Próxima caza»).
- **Próxima caza:** 30 días después de encontrarse el diamante (`Config.NEXT_HUNT_DAYS`, para cambiarlo). Se calcula con la hora guardada del hallazgo, así que todos los servidores muestran la misma.

**Dónde:**
- Servidor: `DiamondServer.PostHunt` (nuevo), `DiamondServer.Event` (`NextHuntAt`) y `DiamondServer.Main` (`Event.onWinner` aplica `PostHunt`; comando `/finalizar`).
- Modelos: `ServerStorage.PostHunt` (`Gate` y `StonePedestal`, nuevos).
- `ReplicatedStorage.Config` (`NEXT_HUNT_DAYS`).
- Cliente: `DiamondClient.HUD` (reloj), `StarterPlayerScripts.StatueBoard` (reescrito: ya no se queda esperando el cartel del lobby y rellena el del portón), `DiamondClient.Main` (giro del diamante del lobby) y `DiamondClient.Cinematic` (intro).

**Probado:** en Play con `/finalizar` (con la cinemática del ganador) y `/finalizar ya`:
- sale la estatua de piedra con el nombre grabado y el diamante encima;
- el portón muestra la cuenta atrás en marcha («29d 23:59:36») y el reloj de arriba también;
- el campo ya no tiene el diamante, el marcador ni el arco;
- ningún error.

**Sin probar:** la cinemática de entrada en un servidor que ya ha terminado (en Studio no se guarda el final, así que no se puede volver a entrar con él), ni con un ganador de otro servidor.

**Notas:** todo esto se hace en la partida (no cambia el lugar en Studio), así que no hay nada que deshacer si se reinicia el evento. La estatua usa el avatar del ganador con la pose «cheer» de Roblox congelada.

## 2026-11-11 · bbogatell (Claude) · Vuelve la cinemática del ganador (sin derrumbe ni infierno)
**Qué:** cuando alguien encuentra el diamante vuelve la cinemática del ganador:
- el diamante sale de la tierra;
- el ganador aparece bailando en la plataforma del cielo con el diamante al lado;
- el diamante explota en «10.000 ROBUX», con lluvia de Robux, fuegos artificiales y confeti.

Después, en vez del derrumbe y el infierno, todo el mundo vuelve justo a donde estaba, con sus herramientas, y sigue jugando (cavar, fósiles…). Dura 18 s.

**Dónde:**
- `ServerScriptService.DiamondServer.Finale`: recuperado de la copia, sin la parte del infierno, y con el regreso de los jugadores.
- `ServerStorage.Finale.SkyPlatform` (recuperada).
- `DiamondServer.Main` (`Event.onWinner` → `Finale.run` con la función que devuelve pala y objetos).
- `DiamondClient.Main` (`handlers.Finale`, quitado `WinnerFound`) y `DiamondClient.Cinematic` (`play` acaba con un fundido tras el premio).
- El infierno sigue guardado en `ServerStorage.CopiasSeguridad.FinaleInfierno_desactivado_2026-11-10`.

**Probado:** en Play, lanzando el final con el jugador como ganador:
- se ven el diamante saliendo, el baile en la plataforma, la explosión y el premio;
- al acabar el jugador está exactamente donde estaba (también en el cliente), con la pala, la cámara normal y el HUD, sin infierno y sin errores.

**Notas:** la primera prueba dejó al jugador caer desde la plataforma (el cliente manda en la posición de su personaje). Ahora se le coloca mientras aún está anclado y otra vez al soltarlo. Sin probar: con varios jugadores y con un ganador de otro servidor.

## 2026-11-11 · bbogatell (Claude) · Arreglado: el botón «Saltar» del tutorial no hacía nada
**Qué:** el botón «Saltar ⏭» de la tarjeta del tutorial vuelve a funcionar: el primer clic pregunta «¿Seguro?» y el segundo lo salta.
**Dónde:** `DiamondClient.Tutorial` (el clic del botón).
**Probado:** en Play, con dos clics de ratón sobre el botón, el tutorial se salta y la tarjeta desaparece.
**Notas:** el fallo venía del cambio del 9/11 (segundo tutorial): el botón elegía qué tutorial saltar con la variable `step`, que está declarada más abajo en el script y ahí siempre valía nil, así que siempre pedía saltar el de la máquina. Ahora mira el atributo `Tutorial` del jugador.

## 2026-11-11 · bbogatell (Claude) · Textos en pantalla cortos y más pequeños
**Qué:**
- **Textos:** todos los carteles y avisos que salen en pantalla son ahora de una o dos palabras, sin explicaciones. Por ejemplo:
  - «🥚 ¡ÉPICO!» en vez de «🥚 ¡FÓSIL ÉPICO!» con instrucciones;
  - «🏠 ¡A tu base!» sin el «🐢 Vas más lento · 🏏 ¡que no te peguen!»;
  - «✅ ¡A salvo!»; «🔒 Pala 5»; «💰 +1,2K»; «🔄 ¡Se rellena!»; «👑 ¡X lo encontró!».
- **Bienvenida:** quitado el cartel de bienvenida (ya lo dice la cinemática).
- **Final del tutorial:** la ventana es pequeña: «🎉 ¡LISTO!», el premio y «¡A jugar!», sin las 3 filas de explicaciones.
- **Tamaño:** los carteles grandes (`Fx.banner`) ocupan menos (máx. 44 px el título, 20 px el subtítulo), y los avisos (`Fx.toast`) y los textos de la cinemática también son más pequeños.
- **Emoji de la trampa:** 🪤 no se ve en Roblox y se ha cambiado por 🐻, también en la tienda.

**Dónde:**
- Cliente: `DiamondClient.Fx` (`banner`, `toast`), `DiamondClient.Main`, `DiamondClient.Menus`, `DiamondClient.Tutorial` (resumen final) y `DiamondClient.Cinematic` (`caption` y textos de la intro).
- Servidor (mensajes): `DiamondServer.Lane`, `DiamondServer.Fossils`, `DiamondServer.Bases`, `DiamondServer.Training`, `DiamondServer.Main` y `DiamondServer.Items`.
- `ReplicatedStorage.Config` (iconos de las trampas).

**Probado:** en Play salen bien «🥚 ¡ÉPICO!», el aviso «🏠 Ya llevas uno» y la ventana «¡LISTO!» del final del tutorial. Ningún error.

**Notas:** los comandos de prueba (/dinero, /fosil…) no se han tocado.

## 2026-11-10 · bbogatell (Claude) · Cinemática al entrar, sin final del infierno, venta más baja, bichos top más grandes y cuenta atrás de rellenado
**Qué:**
- **Cinemática al entrar** (unos 6 s, botón «Saltar ⏭»):
  - vuela por el final del carril hasta el campo del diamante («LA CAZA DEL DIAMANTE · Al final del camino…»);
  - después gira alrededor del diamante gigante con el cartel «$10.000 ROBUX» («El primero que encuentre el diamante, ¡gana!»);
  - luego salen la bienvenida y el diario, como antes. El tutorial espera a que acabe.
- **Fuera el final del infierno:** ya no hay cinemática final ni cambio al infierno. Cuando alguien encuentra el diamante, sale confeti y un cartel para todos («👑 ¡X HA ENCONTRADO EL DIAMANTE!») y todo el mundo sigue cavando y sacando fósiles.
- **Vender bichos:** da lo que generan en 20 s en vez de 60 s.
- **Bichos top más grandes:** los que generan más de 1B/s se escalan × (ingresos / 1B) ^ 0,3. Por ejemplo:
  - Erizosaurio Tóxico (1,8B): de 19 a 22,5 studs;
  - Gigantosaurio Esqueleto (4B): de 26 a 39;
  - T-Rex Galáctico (9B): de 32 a 62.

  Los de menos de 1B/s no cambian.
- **Parcelas del carril:** se rellenan cada 8 min en vez de 5 (o antes si se cava el 80 %, como antes). Mientras estás en una parcela ya cavada, debajo del reloj del evento sale pequeño «🔄 Se rellena en m:ss».

**Dónde:**
- Cinemática: `DiamondClient.Cinematic` (`intro`), `DiamondClient.Main` (arranque, `handlers.WinnerFound`, quitado `handlers.Finale`) y `DiamondClient.Tutorial` (espera con `IntroPlaying`).
- Final: `DiamondServer.Main` (`Event.onWinner` solo avisa). El módulo `DiamondServer.Finale` y `ServerStorage.Finale` (plataforma del cielo e infierno) se han movido a `ServerStorage.CopiasSeguridad` (`…_desactivado_2026-11-10`).
- Economía y tamaño: `ReplicatedStorage.Config` (`BASE.sellMult` 20, `LANE.regenTime` 480, `CREATURE_BIG` y `creatureScale`) y `DiamondServer.Looks` (escala en `creature` y `creatureLod`).
- Rellenado: `DiamondServer.Lane` (atributo `PlotNextRegen_<n>`) y `StarterPlayerScripts.LaneFx` (la cuenta atrás).

**Probado:** en Play:
- la cinemática entera (capturas de las dos tomas); al acabar la cámara vuelve a ti y el HUD reaparece;
- cavando en la parcela 1 sale «🔄 Se rellena en 6:38»;
- los tamaños de 4 bichos y el precio de venta (T-Rex Galáctico: 180B);
- ningún error.

**Sin probar:** que alguien encuentre el diamante de verdad (el aviso `WinnerFound`), ni la cinemática en móvil.

## 2026-11-10 · seguo970 (Claude) · Se ve todo el mapa: radio de carga a 3600
**Qué:** desde cualquier sitio se carga el mapa entero, del lobby al campo del final: ya no aparecen trozos de golpe al avanzar.
**Dónde:** `Workspace.StreamingTargetRadius`: de 320 a 3600.
**Probado:** en Play el cliente tiene las mismas 24.840 piezas en el lobby, a mitad del carril y al final, o sea, todo el mapa. La simulación va a 59/s. Los FPS de dibujo no se pueden medir desde las herramientas (Studio los da siempre en 15, también sin cambios): hay que mirarlos con Shift+F5.
**Notas:** deshace la bajada a 320 que se hizo para los móviles de gama baja: en el lobby el móvil vuelve a cargar todo el mapa (unas 24.800 piezas en vez de ~13.000 de mapa). Los bichos no cambian: siguen en versión sencilla de lejos.

## 2026-11-10 · seguo970 (Claude) · Carteles de las parcelas: «NECESITAS LA PALA X» en amarillo claro
**Qué:** en el cartel de cada parcela, la línea «⛏️ NECESITAS LA PALA X» ya no sale en marrón oscuro, casi negro con su borde: ahora es amarillo claro con el mismo borde oscuro y se lee bien. El nombre de la pala sigue en el color de su rareza.
**Dónde:** `ServerScriptService.DiamondServer.Lane` (texto del cartel `ShovelSign`, `TextColor3` de (60, 40, 30) a (255, 220, 70)).
**Probado:** en Play, cartel de la parcela 1 (captura) y color comprobado en las 15 parcelas.

## 2026-11-10 · seguo970 (Claude) · Lobby: la pared invisible de los lados, pegada a la pared de verdad
**Qué:** en los laterales del lobby ya no te paras antes de llegar a la pared: chocas contra las piedras, sin pared invisible delante.
**Dónde:** `Map.Bounds` (los `MapBound` de los lados del lobby y `BoundPocketE/W`): su cara de dentro pasa a |x| = 146,5. Antes estaban en 130, 143-144, 145 y 156-158 según el tramo; los ladrillos de la pared empiezan en 146,6-147,4. La cara de fuera no se mueve.
**Probado:** en Play, a velocidad máxima, corriendo hacia los dos lados en 8 puntos del lobby: siempre se para en |x| ≈ 145,3, pegado a la pared, sin atravesarla ni caerse. Lo comprueba también una captura.

## 2026-11-10 · seguo970 (Claude) · Bordes del mapa con colisión de verdad
**Qué:** las paredes del borde del mapa ya no se atraviesan a medias ni dejan caer al vacío al correr muy rápido. Al chocar te paras en seco, como contra cualquier pared. Solo se han tocado los bordes: lo demás del mapa (decorado, carteles, etc.) sigue igual y se puede atravesar como antes.
**Dónde:**
- Paredes invisibles del borde (eran de 4 studs de grosor): ahora tienen 44 de grosor hacia fuera y llegan hasta y = −60. Son `Map.Bounds.MapBound` (lobby), `Map.Lane.PlotNN.Cliffs.Bound` (los dos lados del carril) y `Map.Lane.FieldEnd.Bound` (el final). La cara de dentro no se ha movido; cada una guarda su tamaño y posición anteriores en los atributos `OldSize` y `OldPos`.
- Nuevas en `Map.Bounds`: `BoundLinkE` y `BoundLinkW`, que unen las paredes del lobby con las del carril detrás de los acantilados del fondo, y `BoundPocketE` y `BoundPocketW`, que tapan un hueco junto a la esquina del fondo del lobby por donde se caía.
- Todas sin `CanQuery`, para que la cámara no choque con ellas.
**Probado:** en Play, a la velocidad máxima (400), corriendo contra las paredes en 12 direcciones desde 10 sitios (lobby y sus esquinas, puerta, carril, final): 120 pruebas sin atravesar nada ni caer. La primera prueba encontró la caída de la esquina, que es lo que tapan `BoundPocket`.
**Notas:** no se ha tocado la barrera del campo del diamante (`Field.Barrier`) ni el techo (`SkyLimit`).

## 2026-11-10 · seguo970 (Claude) · Borrada la exposición temporal de los 198 bichos
**Qué:** ya no existe la parcela larga con los bichos en fila; al empezar en Studio vuelves a salir en el lobby y vuelve el tutorial.
**Dónde:** borrado `ServerScriptService.TEMP_ExpoBichos` (la parcela y los bichos los creaba ese script al empezar; no había nada guardado en `workspace`).
**Probado:** no queda nada en `workspace` ni en `ServerScriptService`.

## 2026-11-10 · seguo970 (Claude) · Más distancia con los bichos completos (quietos)
**Qué:** los bichos se ven completos hasta mucho más lejos.
- Hasta 120 studs: completos y animados.
- De 120 a 260 studs: completos pero quietos.
- Más allá: la versión sencilla.

Con «Modo rendimiento» (por defecto en móviles) no cambia: 70 y 90.
**Dónde:**
- `StarterPlayerScripts.CreatureSwap`: se cargan completos a 230 studs y vuelven a sencillos a 260 (antes 130 y 160).
- `DiamondServer.Main` (`CreatureFull`): se aceptan bichos hasta a 330 studs del jugador (antes 250) y hasta 40 copias en camino (antes 30).
**Probado:**
- En la parcela larga se ven completos hasta unos 200 studs.
- Con `/llenar 12` (96 bichos), en tu base: 85 completos y 58.281 piezas en el cliente (antes de este cambio 26 y 33.364; sin optimizar, 96 y 63.574).
- Consola sin errores nuevos.
**Notas:** en PC, con el lobby lleno, casi todos los bichos salen completos, así que ahí ya casi no se ahorra. En móviles sigue ahorrando porque el Modo rendimiento usa 70 y 90.

## 2026-11-10 · seguo970 (Claude) · Bichos completos en un radio más grande
**Qué:** los bichos se ven completos desde más lejos. Ahora cambian a la versión sencilla más allá de 160 studs; antes era a 70-90.
**Dónde:** `StarterPlayerScripts.CreatureSwap`:
- Normal: se cargan completos a 130 studs y vuelven a sencillos a 160 (antes 70 y 90).
- Modo rendimiento: 70 y 90 (antes 45 y 60).
**Probado:** en Play, en la parcela larga, los completos llegan hasta la fila que toca y el resto se ve sencillo. Con `/llenar 12` (96 bichos), de pie en tu base:

| Modo | Bichos completos | Piezas en el cliente |
|---|---|---|
| Antes de este cambio | 13 | 24.641 |
| Ahora, normal | 26 | 33.364 |
| Ahora, Modo rendimiento | 18 | 27.914 |
| Todo completo (sin optimizar) | 96 | 63.574 |

**Notas:** `CreatureAnim` solo anima los bichos a menos de 120 studs, así que los que están entre 120 y 160 se ven completos pero quietos. Las partículas siguen apagándose a 90 (`CreatureLOD`).

## 2026-11-10 · seguo970 (Claude) · Exposición temporal de los 198 bichos (para ver cómo se ven de lejos)
**Qué:** al empezar en Studio apareces en una parcela larga en el cielo con los 198 bichos en dos filas, en orden de número. Cada uno lleva su cartel y te pone con velocidad alta. De cerca se ven completos y de lejos en su versión sencilla, igual que en las bases.
**Dónde:** `ServerScriptService.TEMP_ExpoBichos` (nuevo, solo funciona en Studio). Crea `workspace.TEMP_ExpoBichos` en (−1500, 500, 0): 3.806 studs de largo, 400 de ellos vacíos al final para alejarse y mirar atrás.
**Probado:** en Play salen los 198 sin errores y te pone al principio de la parcela; los cercanos se cargan completos.
**Notas:** es temporal; bórralo cuando acabes de mirarlo. Mientras exista, al empezar en Studio no sales en el lobby ni sale el tutorial.

## 2026-11-10 · seguo970 (Claude) · Bichos lejanos en versión sencilla; el modelo completo solo de cerca (fase 3B)
**Qué:** los bichos de las bases se ven con su versión sencilla (unas 21 piezas) y cada jugador recibe el modelo completo, animado y con efectos, solo de los que tiene cerca. Así un móvil ya no carga las ~500 piezas de cada bicho lejano. De cerca se ven igual que antes, con su cartel y su brillo de siempre.
**Dónde:**
- `DiamondServer.Looks`: nuevas `Looks.creatureLod(b)`, que es la versión sencilla con el `Root`, el cartel, el brillo de rareza y los atributos `CreatureId` y `Lod`, y `Looks.creatureFull(b)`, el completo sin cartel ni brillo.
- `DiamondServer.Bases`: los bichos de las bases salen con `creatureLod`, igual que `/llenar` en `DiamondServer.Main`.
- `DiamondServer.Main`: nuevas peticiones `CreatureFull` y `CreatureFullDone`. `CreatureFull` comprueba que sea un `BaseCreature` y que el jugador esté a menos de 250 studs, con un máximo de 30 copias en camino.
- `StarterPlayerScripts.CreatureSwap` (nuevo).
**Cómo:**
- Cuando un bicho está a menos de 70 studs de la cámara (45 con Modo rendimiento), el cliente pide el completo.
- El servidor lo deja en `PlayerGui.CreatureFull` del jugador, que solo le llega a él.
- El cliente lo clona en `workspace.CreatureFull` y oculta los bloques en local, sin cambiar nada en el servidor; la copia del servidor se borra al momento.
- Al pasar de 90 studs (60 con Modo rendimiento) se borra el completo y vuelven los bloques.
- `CreatureAnim` y `CreatureLOD` lo animan como siempre. Vender sigue en el `Root` de la versión sencilla, que siempre está.
**Probado** en Play con 12 bichos pesados en la base:
- De cerca están los 12 completos y animados; lejos, 0 completos y los sencillos a la vista; al volver, otra vez completos, sin bichos dobles.
- Vender de cerca y vender antes de que llegue el completo funcionan, y el completo desaparece con él.
- Con `/llenar 12` (96 bichos), piezas en el cliente:

  | | Antes (todo completo) | Ahora |
  |---|---|---|
  | En tu base | 63.574 | 24.641 |
  | En el centro del lobby (37 completos cerca) | 62.449 | 38.163 |

- La memoria total de Studio no sirve para comparar (sube y baja con el servidor y el editor en el mismo proceso).
- Consola sin errores nuevos.
- No probado: 2 jugadores a la vez ni un móvil real.
**Notas:**
- Al acercarse el completo tarda una fracción de segundo en llegar (se piden 2 a la vez, los más cercanos primero).
- Los bichos completos ya no existen en el servidor, solo en cada cliente: si algo nuevo necesita el modelo completo en el servidor, hay que tenerlo en cuenta.
- Robar, bate, hielo y trampa no usan el modelo del bicho (solo hay referencias en `Bases`).

## 2026-11-10 · seguo970 (Claude) · Versión sencilla (LOD) de los 198 bichos, aún sin usar (fase 3A)
**Qué:** cada bicho tiene ahora una versión sencilla de bloques con studs para verse de lejos: de media 21 piezas en vez de 515. Todavía **no se usa en el juego** (eso es la fase 3B); para el jugador no cambia nada.
**Dónde:** `ServerStorage.CreatureLodBuilder` (nuevo: `build(model)` y `buildAll()`) y `ServerStorage.Models.BichosLod.<id>` (198 modelos nuevos). No se han tocado los bichos originales ni ningún script del juego.
**Cómo funciona:**
- Agrupa las piezas por su `Role`. Brazos, patas, alas y cuernos van separados por lado; los tentáculos del Mecha Krakenoide, por sectores.
- Parte los grupos según la posición y el color, hasta 22 bloques.
- Cada grupo es un bloque con su color dominante, del tamaño que ocupan sus piezas. Las extremidades largas o planas van giradas a lo largo.
- Los anillos (`Ring`) se quitan, salvo cuando son la forma del bicho (p. ej. el 75, que es un tornado).
- Mismo `Root` que el original. Sin colisión, sin sombra, sin partículas, sin luces y sin la etiqueta `CreatureRig`.
**Probado:** 198 generados, sin fallos. Comparados con su original en capturas a 60 y 120 studs: 1, 2, 20, 50, 75, 80, 91, 154, 174, 188, 191 y 196. 120 y 140 se generaron con el resto pero no se miraron.
**Notas:**
- Con 96 bichos de media en el lobby se pasaría de unas 49.400 a unas 2.000 piezas.
- Los que peor quedan son los de formas raras o con muchos adornos: 174 (los anillos y el aura no salen), 191 (tentáculos como palos), 196 (pierde casi todo el amarillo) y 17/16/154 (más estrechos o bajos que el original).
- De lejos se reconocen por la forma y el color; de cerca no se parecen. Por eso solo deben usarse lejos.

## 2026-11-10 · seguo970 (Claude) · Bichos: partículas y luces según la distancia + «Modo rendimiento»
**Qué:** los bichos ya no sueltan cientos de partículas por segundo. De cerca cada bicho emite como máximo 80 partículas por segundo en total (antes hasta 1.342); de lejos se le apagan las partículas continuas y las luces. Nueva opción en Ajustes, «⚡ Modo rendimiento», que viene encendida en móviles y tabletas: menos distancia de efectos, tope de 25 partículas por segundo y menos luces.
**Dónde:**
- `StarterPlayer.StarterPlayerScripts.CreatureLOD` (nuevo, solo cliente). Actúa sobre los modelos con la etiqueta `CreatureRig`.
- Ajuste `perf`: en `DiamondServer.Main` (`SETTING_KEYS`), `DiamondClient.UIKit` (valor inicial según el dispositivo), `DiamondClient.Main` (pone el atributo `PerfMode` en el jugador) y `DiamondClient.Menus` (la fila nueva en Ajustes).
**Probado:** en Play con 6 bichos de los más pesados en la base (174, 163, 162, 164, 161 y uno común):
- Normal: 80 partículas/s cada uno, con sus luces.
- Modo rendimiento: 25 partículas/s y sin luces.
- Al alejarse 130 studs: todo apagado.
- Al volver: se encienden otra vez.
El ajuste se guarda en el servidor. No se ha visto la fila de Ajustes en pantalla (la ventana se cerraba en la prueba), pero existe y tiene su botón ON/OFF.
**Notas:**
- Distancias desde la cámara: normal 90 (luces 90); rendimiento 55 (luces 35).
- Los emisores de ráfaga (Rate 0, los que lanzan los rigs con `:Emit`) y los que llevan alguna etiqueta no se tocan.
- No se cambia ningún modelo de `ServerStorage.Models.Bichos`.

## 2026-11-10 · seguo970 (Claude) · Optimización para móviles: radio de carga y texturas; exposición de fósiles borrada
**Qué:** el juego pesa menos en móviles. El móvil carga menos mapa a la vez y se quitaron las texturas de studs que nunca se ven. Por fuera el mapa se ve igual. También se borró la exposición temporal de los 60 fósiles (solo existía en Studio).
**Dónde:**
- `Workspace.StreamingTargetRadius`: de 1024 a 320.
- `workspace.Map` y `workspace.Mountains`: 24.395 `Texture` borradas, de 79.691 a 55.296. Son 23.453 caras tapadas por otro bloque o por terreno y 942 tiras de menos de 0,6 studs. Cada pieza guarda en `NoStudFaces` las caras que perdieron la textura.
- `ServerScriptService.TEMP_Expo`: borrado.
**Probado:** capturas del lobby antes y después (iguales) y de cerca en el carril. En Play, en el lobby el cliente tiene 12.983 piezas cargadas (antes 19.375) y 20.413 texturas (antes 60.340). En medio del carril carga 2.733 piezas y el jugador se queda de pie en el suelo. La consola solo muestra los avisos normales de DataStore. Falta probarlo en un móvil de verdad.
**Notas:** no se han tocado los bichos de las bases ni la tienda de palas (se harán más adelante). Como ya no hay exposición, al empezar en Studio vuelve a salir el tutorial.

## 2026-11-09 · seguo970 (Claude) · Tapado el hueco a los dos lados de la puerta del carril
**Qué:** entre el fondo del lobby y la primera plaza del carril quedaba una zanja de terreno rocoso a cada lado de la puerta. Ahora el suelo de hierba con studs llega hasta la pared y los acantilados del carril continúan hasta el lobby.
**Dónde:** `workspace.Map.Lane.Gateway.GapFill` (carpeta nueva con 12 piezas, z −520…−507: 4 de suelo y, a cada lado, acantilados y montaña).
**Probado:** capturas de los dos lados y andando en Play desde la plaza y el camino hasta el relleno y contra los acantilados.
**Notas:** está en `Gateway` y no en `Plot01`, para que `LaneKit.buildPlot(1)` no lo borre.

## 2026-11-09 · seguo970 (Claude) · Ya no se cae al vacío por los lados de la escalera del campo
**Qué:** las paredes de la escalera que baja al campo ahora frenan al jugador; antes se podía salir por un lado y caer al vacío bajo la plaza final.
**Dónde:** `workspace.Map.Field.Stairs` (dos piezas invisibles nuevas `StairCollider`, en x ±17). Las `SideWall` visibles siguen igual.
**Probado:** en Play, andando hacia los dos lados en varios puntos de la escalera y por la rendija de abajo: el jugador se queda dentro. Se sube, se baja y se cruza por arriba bien.

## 2026-11-09 · seguo970 (Claude) · Clipping del mapa arreglado (caras que parpadeaban)
**Qué:** casi todas las caras solapadas que cambiaban de color según desde dónde se miraban ya no parpadean: en la puerta del carril, el final del carril, los carteles de las 15 parcelas, los acantilados del lobby, la tienda de estelas, las escaleras y las flores. De 863 solapes visibles quedan 112.
**Dónde:** piezas de `workspace.Map` (salen o entran entre 0,06 y 0,3 studs, en la cara que chocaba; no cambian color ni material) y `ServerStorage.LaneKit` (carteles: `Board` de 19,88 de ancho y `Frame` de 2,12 de fondo). Copia de antes en `ServerStorage.MapBackup_Clipping` (19.190 piezas).
**Probado:** medición geométrica antes y después; capturas de la puerta (antes y después), los carteles y el final del carril. En Play se anda bien por la puerta, la plaza final y el lobby, sin errores nuevos en la consola (solo los avisos normales de DataStore).
**Notas:** quedan 45 que se notan y 67 con el color casi igual (no se aprecian). De los 45, 15 son del `Lobby.Podium`, que no se ha tocado porque bbogatell lo rehízo hoy y `PodiumBuilder` lo regeneraría; los demás son flores y piezas sueltas. No se han tocado `PlotFrames` (lo usan scripts), `Bounds`, `SkyLimit` ni `Field.Barrier`. No cubre piezas giradas, cilindros ni cuñas. En la puerta se bajaron 0,08 los `Path` de `Lane.Gateway` para que la hierba y la canaleta sigan viéndose como antes.

## 2026-11-09 · bbogatell (Claude) · Podio nuevo: el trono de los dinosaurios, detrás del diamante
**Qué:** el podio de los 3 más ricos se ha rehecho según la imagen de concepto del usuario y se ha movido al centro del lobby, detrás de la estatua del diamante. Es un monumento de bloques con studs:
- **1.º:** sobre una calavera de T-Rex dorada gigante con las fauces abiertas, cristales de ámbar alrededor (uno con un mosquito dentro) y una corona con un diamante flotando encima.
- **2.º:** sobre una calavera de tricerátops de plata con la gola llena de gemas.
- **3.º:** sobre un estegosaurio de bronce.
- **Base:** roca volcánica con vetas y cascadas de lava, escalinatas y fósiles incrustados.
- **Arco:** el esqueleto de un T-Rex gigante con su calavera de perfil y el cartel «🏆 LOS MÁS RICOS 🏆».
- **Alrededor:** estandartes rojos con una huella de dinosaurio dorada, antorchas, cofres abiertos con oro y gemas, huevos de dinosaurio rotos llenos de monedas, montones de monedas, palmeras y focos sobre los ganadores.

**Dónde:** `ServerStorage.PodiumBuilder` (nuevo, lo construye en Edit), `workspace.Map.Lobby.Podium` (682 piezas, en (0, 18, −160)), `DiamondServer.Podium` (avatares ×2,3; se colocan desde la raíz y la altura de las piernas, porque la caja del modelo no es fiable con accesorios; busca la base por `PrimaryPart`). Copias de los podios anteriores en `ServerStorage.LobbyBoardsBackup` (`Podium_v1`, `Podium_v2`). Quitadas unas flores que quedaban debajo.

**Probado:** en Play con 3 avatares de prueba (Roblox, builderman y Shedletsky, metidos a mano solo en esa partida): cada uno de pie en su sitio, con su pose, nombre y dinero; sin errores.

**Notas:** desde justo delante de la estatua, su cartel flotante (cuenta atrás y 10.000 Robux) tapa parte del centro del podio; desde los lados se ve entero.

## 2026-11-09 · bbogatell (Claude) · Sonido de tierra, fósiles que desaparecen, probabilidad por pala, nombres de zona, 2.º tutorial, cinta, podio de los más ricos y diamante gigante
**Qué:**
- **Tierra:** al cavar ya no sale el texto «+N tierra», solo los iconitos que vuelan al contador, y cada icono que llega suena con el «pop» de recoger un objeto de Minecraft (`UI.SOUNDS.dirtPickup` = 134602992766192, «minecraft item pickup»).
- **Fósiles sueltos:** los de estrella (★ y ★★) ya no se quedan para siempre: desaparecen a los 300 s (los normales siguen a los 120 s) y cuentan para el tope de 12 sueltos. No se ve ninguna cuenta atrás.
- **Probabilidad de fósil según la pala (oculta):** `Config.fossilChance(level)`: 10 % con la Pala 1 y baja en curva hasta el 2 % de antes con la Pala 30 (pala 5: 7,5 %, 10: 5,2 %, 15: 3,5 %, 20: 2,6 %). Ajustable con `FOSSIL.firstChance` y `FOSSIL.chanceCurve`.
- **Carril:** quitados los 15 arcos con el nombre de la parcela. Al entrar en una parcela sale su nombre arriba, pequeño, y se va en unos 3 s, con un emoji cada vez más preocupado (😄 … 😱 💀), como «Roba un huevo».
- **Segundo tutorial:** al acabar el primero, la primera vez que tienes 1.000 de tierra (lo que cuesta un fósil Común) sale la tarjeta «¡Ya tienes tierra! Ve a la máquina» con flechas hasta la Máquina de Fósiles; allí «Canjea tu tierra [E]» y, con la ventana abierta, «Compra un fósil Común». Termina al comprar (banner «¡ASÍ SE COMPRAN FÓSILES!») o con Saltar.
- **Cinta:** la primera mejora (Cinta Sci-Fi) baja de 15.000 a 3.000.
- **Podio de los más ricos:** en el sitio del cartel TOP NIVEL hay un podio de bloques (oro, plata y bronce) con los 3 jugadores con más dinero de todo el juego: su avatar (×1,8), su nombre, su dinero y una pose de emote de Roblox (Superhero Reveal, Stadium, Salute). Quitados los carteles TOP NIVEL y GANADOR.
- **Campo del diamante:** encima, un diamante gigante (60 studs) que flota y gira, con brillo y destellos, y un texto enorme «$10.000 ROBUX».

**Dónde:** `DiamondClient.UIKit` (sonido), `DiamondClient.Fx` (`flyIcons`), `DiamondClient.Main` (`handlers.Swing`, `Tutorial2Done`), `DiamondClient.Menus` (`isOpen(name)`), `DiamondClient.Tutorial`, `StarterPlayerScripts.LaneFx`, `ReplicatedStorage.Config` (`FOSSIL.firstChance/chanceCurve/looseLifeStar`, `fossilChance`, `ZONE_EMOJI`, precio de la Cinta Sci-Fi), `DiamondServer.Fossils`, `DiamondServer.Tutorial`, `DiamondServer.Data` (`DiamondHunt_Coins_v1`, `topRich`), `DiamondServer.Podium` (nuevo), `DiamondServer.Main` (quitado el código del cartel TOP NIVEL, `Tut2Skip`, arranca `Podium`), `ServerStorage.LaneKit` (ya no pone arcos), `Map.Lobby.Podium`, `Map.Field.PrizeShow`. Copias: `ServerStorage.LaneArchesBackup` (arcos), `ServerStorage.LobbyBoardsBackup` (carteles TOP NIVEL y GANADOR y una jardinera que estaba en el sitio del podio).

**Probado en Play:**
- Cavando en la parcela 1: sube la tierra, vuelan los iconos, suena el pop y no sale el número.
- El aviso «😀 Pantano Jurásico» al entrar en la parcela 2.
- El segundo tutorial completo: con /tierra 1200 sale la tarjeta y las flechas a la máquina; al llegar cambia el texto; al comprar un C-I se cierra.
- El podio contigo en el 1.º, con la pose congelada y el nombre y el dinero.
- Ningún error.

**Sin probar:**
- El podio con 2 o 3 jugadores y con el ranking global real (en Studio el DataStore está apagado; ahí salen los del servidor).
- Que los fósiles de estrella desaparezcan a los 300 s.

**Notas:** el texto del campo dice «$10.000 ROBUX» tal cual se pidió. El cartel flotante de la estatua del lobby (cuenta atrás y premio) no se ha tocado.

## 2026-11-09 · seguo970 (Claude) · La exposición de fósiles ya no te lleva allí al empezar
**Qué:** al empezar la partida en Studio ya no te manda a la plataforma de los fósiles: apareces en el lobby, como en el juego normal. La plataforma con los 60 fósiles sigue en el cielo.
**Dónde:** `ServerScriptService.TEMP_Expo` (quitado el paso que te colocaba en la plataforma).
**Probado:** en Play apareces en tu parcela del lobby, en (−60, 21, −275), y `workspace.TEMP_Expo` sigue con los 60 fósiles.
**Notas:** el script sigue dando velocidad alta (`SpeedStat` 25000) y quitando el tutorial mientras exista; solo funciona en Studio. La plataforma está en (−1500, 500, 0).

## 2026-11-09 · seguo970 (Claude) · Brillo de los fósiles progresivo por rareza
**Qué:** la luz de los fósiles sube poco a poco con la rareza: Común es el que menos brilla y Mutante el que más. Todos los fósiles de una rareza brillan igual; antes el brillo iba a saltos y dependía también de la variante.
**Dónde:** `ServerScriptService.DiamondServer.Looks` (en `fossil`, justo después de `rarityEffects`; sustituye al `if` de Eterno, Divino, Brainrot y Mutante).
**Probado:** en Play los 60 fósiles dan los valores esperados, de 0,10 a 0,65. Vistos en pantalla los III de Secreto, Eterno y Mutante.
**Notas:** brillo `0,05 + índice × 0,05` (Común 0,10 … Eterno 0,50 … Mutante 0,65) y alcance `5,5 + índice × 0,55` (de 6,1 a 12,1). Solo cambia la luz: las partículas y el neón siguen igual.

## 2026-11-09 · seguo970 (Claude) · Menos brillo en los fósiles Divino, Brainrot y Mutante
**Qué:** los fósiles Divino, Brainrot y Mutante llevan ahora la misma luz suave que los Eternos, así que ya se ven sus colores en vez de casi blanco.
**Dónde:** `ServerScriptService.DiamondServer.Looks` (en `fossil`, justo después de `rarityEffects`).
**Probado:** en Play, las 4 rarezas (20 fósiles) dan brillo 0,4 y las demás siguen como estaban. Vistos en pantalla los III de Divino, Brainrot y Mutante.
**Notas:** brillo 0,4 y alcance 10. Solo cambia la luz: las partículas y el neón siguen igual.

## 2026-11-09 · seguo970 (Claude) · Menos brillo en los fósiles Eternos
**Qué:** los 5 fósiles Eternos ya no se ven casi blancos: su luz de rareza es mucho más suave y se distinguen los azules del hielo.
**Dónde:** `ServerScriptService.DiamondServer.Looks` (en `fossil`, justo después de `rarityEffects`).
**Probado:** en Play salen los 5 con la luz nueva y se ven bien sus colores. Un fósil Divino sigue con su brillo de antes (1,35).
**Notas:** la `PointLight` de los Eternos pasa a brillo 0,4 y alcance 10. Solo cambia la luz: las partículas y las piezas de neón siguen igual.

## 2026-11-04 · bbogatell (Claude) · Exposición temporal: ahora enseña los fósiles

**Qué:** el script temporal de la exposición (antes `TEMP_ExpoBichos`) ya no pone los 198 bichos: ahora pone en fila los 60 fósiles de `Config.FOSSILS`, en su orden, con `Looks.fossil`. Cada uno lleva un cartel con su id, su nombre y su rareza. La plataforma sigue igual (gris oscuro, lisa, en el cielo) y te pone ahí con velocidad alta.

**Dónde:** `ServerScriptService.TEMP_Expo` (cambia de nombre), que solo funciona en Studio. No toca nada del juego ni los datos guardados.

**Probado:** en Play salen los 60 fósiles, en una fila de 773 studs, y no hay ningún error.

**Notas:** es temporal; se borra cuando ya no haga falta.

## 2026-11-03 · seguo970 (Claude) · Fósiles revisados en una pasarela (ya borrada)
**Qué:** Se montó una pasarela flotante con los 60 fósiles en fila para que seguo970 los recorriera en Play. Le gustaron todos sin cambios y se borró después.
**Dónde:** `workspace.PasarelaFosiles` (temporal, ya borrada). No queda nada de pruebas en `workspace`, y los 60 modelos siguen en `ServerStorage.Models.Fosiles`.
**Probado:** recorrida en Play por seguo970.

## 2026-11-03 · seguo970 (Claude) · Fósiles Brainrot y Mutante nuevos (según sus fichas de ChatGPT) — rarezas completas
**Qué:** Con estas dos, las 12 rarezas tienen ya su diseño hecho a partir de una ficha de ChatGPT.
- **Brainrot (pista de baile de caramelo):** losetas de colores con studs, borde de bastones de caramelo, ojos saltones, gominolas, ositos de goma y notas musicales; el III y el ★★ llevan además piruletas gigantes y un altavoz con ojos. Encima: I huevo disco de espejitos con ojos, II porción de pizza fosilizada con pepperoni y ojos, III **Cappuccino Jurásico** (taza sonriente con ojos saltones, brazos, cucharilla de hueso, espuma y bailarina), ★ bola disco colgando con un cráneo dentro y rayos de colores, ★★ pizza de oro con pepperoni de rubí, gafas de sol y corona.
- **Mutante (laboratorio de contención):** plataforma de metal con franjas de peligro, rejilla, charcos de ácido, barriles tóxicos y tubos de ensayo; el III y el ★★ llevan detrás la pared del laboratorio (pantalla con dino, alarmas, tuberías y brazo robótico amarillo). Cada uno va sobre un pedestal con franjas de peligro. Encima: I vial con un hueso, II cápsula con embrión de dino, III **Núcleo Mecha** (esfera verde en una jaula de metal con mangueras), ★ tanque de clonación con dino y cable, ★★ reactor Omega con anillos de energía, chispas, alarmas y símbolo de radiación.
**Dónde:** `ServerStorage.FossilBuilder` (funciones nuevas `buildBrainrot` y `buildMutant`) y `ServerStorage.Models.Fosiles.B-*`, `MU-*` (regenerados).
**Probado:** las 10 vistas en Edit. En Play se crean los **60 fósiles** sin errores, 5 por cada diseño.
**Notas:** el problema de la luz de rareza sigue: en Play la `PointLight` de `Looks` quema mucho los colores claros (Brainrot, Eterno y Divino casi blancos). Se arregla bajando su brillo (pendiente).

## 2026-11-03 · seguo970 (Claude) · Fósiles Mítico, Cósmico, Secreto, Eterno y Divino nuevos (según sus fichas de ChatGPT)
**Qué:** Claude generó las fichas en ChatGPT y construyó cada rareza a partir de ellas, con la misma base de ladrillos con studs que las anteriores.
- **Mítico (volcán):** basalto con grietas de lava, rocas negras y brasas; el III y el ★★ llevan detrás un cono de volcán con lava y humo. Encima: I ámbar rojo con un bicho dentro, II garra chamuscada con punta de rubí, III **corazón de lava** (esfera de bloques negros con lava entre ellos), ★ ámbar de fénix con pluma y alas de fuego, ★★ corazón en un cráter con anillo y corona de llamas.
- **Cósmico (cráter lunar):** roca lunar con cráteres, estrellas, cristales violeta y cian; los superiores llevan un planeta con anillo. Encima: I meteorito con vetas violetas, II geoda con una galaxia dentro, III **cráneo de nebulosa** violeta con ojos de estrella y anillo orbital, ★ meteorito en llamas violetas, ★★ ojo de la galaxia con dos anillos.
- **Secreto (cripta de obsidiana):** runas brillantes en el frente, velas moradas, calaveras, niebla y «?» flotando; el III y el ★★ llevan detrás un altar con pilares de runas y una cadena. Encima: I bloque sellado con runa y cadenas, II cráneo sombrío con humo, III **reliquia prohibida** (cofre entreabierto con cadenas y candado), ★ sarcófago con cara de dino, ★★ grial del vacío con remolino.
- **Eterno (santuario de hielo):** círculo de runas en el suelo, cristales de hielo, relojes de arena dorados y copos; el III y el ★★ llevan detrás un arco de cristal con un reloj de arena. Encima: I racimo de cristales, II huevo con runas, III **núcleo eterno** con tres anillos de runas, ★ cristal del tiempo con reloj y engranajes, ★★ huevo del origen con galaxia, anillo y alas de cristal.
- **Divino (nube):** nube de bloques con franja dorada, plumas, arpas y destellos; el III y el ★★ llevan detrás un templo griego con escalera. Encima: I ámbar celestial con pluma, II huevo con halo y alas, III **corona del primer rey** (cráneo perla con corona de gemas, halo y alas), ★ lágrima de oro con rayos, ★★ corazón con galaxia, alas, halo y corona.
**Dónde:** `ServerStorage.FossilBuilder` (funciones nuevas `buildMythic`, `buildCosmic`, `buildSecret`, `buildEternal` y `buildDivine`; `FB.build` las usa por rareza) y `ServerStorage.Models.Fosiles.M-*`, `CO-*`, `S-*`, `ET-*`, `D-*` (regenerados).
**Probado:** cada rareza vista en Edit (los III y ★★ de cerca; algunos I/II solo de lejos). En Play los 25 se crean sin errores con su cartel.
**Notas:** en Play, la luz de rareza de `Looks` (PointLight 1,5) quema los colores claros: Eterno y Divino casi se ven blancos. Faltan **Brainrot** y **Mutante**: ChatGPT agotó las imágenes de la cuenta «Seguo Si» (vuelven el 04/11 a las 16:54).

## 2026-11-03 · seguo970 (Claude) · Fósil Legendario nuevo (según su ficha de ChatGPT)
**Qué:** Los 5 fósiles Legendario siguen ahora su ficha de santuario de oro. La base es de ladrillos con studs (capa de abajo marrón oscuro con un ribete dorado, encima arenisca, con un escalón de altar detrás y una alfombra roja con bordes de oro por el centro), con montones de monedas, rubíes, lingotes y destellos dorados. El III y el ★★ llevan detrás el templo: dos columnas con capiteles de oro, una pared de ladrillo, un arco con un sol dorado y dos antorchas. Encima: I, hueso de oro sobre un cojín rojo con borlas; II, huevo de oro grabado sobre un soporte de piedra; III, **cráneo de T-Rex de oro** con ojos de rubí, mandíbula abierta y corona de rey; ★, lingote gigante con un hueso grabado; ★★, trono de huesos con cojín rojo y un cráneo de oro pequeño arriba.
**Dónde:** `ServerStorage.FossilBuilder` (función nueva `buildLegendary`; `FB.build` la usa para «Legendario») y `ServerStorage.Models.Fosiles.L-I/L-II/L-III/L-S1/L-S2` (regenerados).
**Probado:** las 5 vistas de cerca en Edit. En Play salen con su cartel en la base.

## 2026-11-03 · seguo970 (Claude) · Fósil Épico nuevo (según su ficha de ChatGPT)
**Qué:** Los 5 fósiles Épico siguen ahora su ficha de geoda de amatista. La base es de ladrillos con studs (capa de abajo morado oscuro, encima gris oscuro, gris y lila), con racimos de cristales de amatista y destellos morados flotando. El III y el ★★ llevan detrás el arco de la geoda partida (corteza gris y lila, forro de cristales y fondo morado). Encima: I, huevo de piedra agrietado; II, cuerno marfil con punta de amatista brillante; III, **cráneo de triceratops** (gola con pinchos y gemas, cuernos de ceja y de nariz, pico ganchudo, ojos de amatista); ★, huevo de amatista con marco dorado; ★★, el cráneo con corona dorada de gemas.
**Dónde:** `ServerStorage.FossilBuilder` (función nueva `buildEpic`; `FB.build` la usa para «Épico») y `ServerStorage.Models.Fosiles.E-I/E-II/E-III/E-S1/E-S2` (regenerados).
**Probado:** las 5 vistas de cerca en Edit. En Play salen con su cartel en la base.
**Notas:** en Play la `PointLight` de rareza que pone `Looks` (brillo 1,5, alcance 15, en el `Root`) satura mucho los colores, sobre todo con varios fósiles juntos. Pasa en todas las rarezas; no lo he tocado.

## 2026-11-03 · seguo970 (Claude) · Fósil Raro nuevo (según su ficha de ChatGPT)
**Qué:** Los 5 fósiles Raro siguen ahora su ficha del fondo del mar. La base es una losa de ladrillos con studs (capa de abajo azul marino, encima roca gris azulada y arena, con terrazas detrás), con corales rosa y naranja, algas verdes onduladas, conchas, una estrella de mar y burbujas. Encima: I, amonites azul de piedra; II, vértebra marfil; III, **cráneo de mosasaurio** con ojos y gemas de zafiro y la mandíbula abierta con dientes; ★, amonites de zafiro con aro plateado y cristales; ★★, Corazón del Océano: perla azul brillante dentro de una concha abierta, con cristales y burbujas.
**Dónde:** `ServerStorage.FossilBuilder` (función nueva `buildRare`; `FB.build` la usa para «Raro») y `ServerStorage.Models.Fosiles.R-I/R-II/R-III/R-S1/R-S2` (regenerados).
**Probado:** vistos de cerca en Edit el II, el III, el ★ y el ★★ (el I es el mismo amonites con colores de piedra). En Play salen los 5 con su cartel y sus piezas, comprobado desde el servidor; la captura de Play salió negra porque Studio no estaba delante.
**Notas:** el hocico del cráneo apunta a −X (a la derecha mirando desde el frente).

## 2026-11-03 · seguo970 (Claude) · Fósil Poco común nuevo (según su ficha de ChatGPT)
**Qué:** Los 5 fósiles Poco común siguen ahora su ficha. La base es una losa de piedra con musgo hecha de ladrillos con studs (capa de abajo gris oscuro, encima bloques grises y verde musgo, con terrazas que suben hacia atrás a la izquierda), con rocas grises, setas rojas con puntos blancos y helechos de bloques. Encima: I, losa de piedra de pie con un helecho grabado; II, diente de raptor marfil curvo; III, **garra** grande curva de marfil con la punta esmeralda y un grupo de cristales verdes; ★, helecho esmeralda brillante (neón) con cristales; ★★, colmillo de jade en media luna con cristales.
**Dónde:** `ServerStorage.FossilBuilder` (función nueva `buildUncommon`; `FB.build` la usa para «Poco común») y `ServerStorage.Models.Fosiles.PC-I/PC-II/PC-III/PC-S1/PC-S2` (regenerados).
**Probado:** las 5 vistas de cerca en Edit; en Play salen con su cartel en la base.
**Notas:** la garra y el colmillo se dibujan con `arc()`, que va en espejo para que la punta quede a la derecha mirando desde el frente (−Z).

## 2026-11-03 · seguo970 (Claude) · Fósil Común nuevo (según su ficha de ChatGPT)
**Qué:** Los 5 fósiles comunes siguen ahora la ficha de seguo970. La base es una losa de tierra de ladrillos con studs (capa de abajo oscura, dos marrones encima) con un montículo detrás, piedras grises y matas de hierba. Encima: I, huella de 3 dedos hundida en la tierra; II, huesito marfil; III, **cráneo de dodo** grande (pico ganchudo hacia abajo, cuenca del ojo oscura, mandíbula con dientes); ★, huella de oro con pepitas de oro; ★★, huevo moteado en un nido de ramitas con pepitas.
**Dónde:** `ServerStorage.FossilBuilder` (función nueva `buildCommon`; `FB.build` la usa para la rareza Común en vez del objeto genérico) y `ServerStorage.Models.Fosiles.C-I/C-II/C-III/C-S1/C-S2` (regenerados; el resto de rarezas no se ha tocado).
**Probado:** en Play los 5 aparecen con su cartel en la base. Vistos de cerca en Edit: la huella, el hueso, el cráneo y la huella de oro. El nido ★★ solo se vio de lejos.
**Notas:** el cráneo va escalado ×1,3 dentro de `buildCommon` (`local k = 1.3`). `buildAll()` regenera también estos cinco igual.

## 2026-11-03 · seguo970 (Claude) · Un diseño de fósil para cada rareza

**Qué:** cada una de las 12 rarezas tiene ahora su propio diseño de fósil. Antes todos eran la misma roca de studs con un relieve. Encima de cada base va el objeto propio del fósil: huella, hueso, cráneo, huevo, orbe, cristal, cofre, diente, garra, cuerno, helecho, amonites, ámbar, roca, pizza, taza, vial o cápsula. Los niveles I, II y III llevan más detalle según suben, y los ★ y ★★ llevan gemas y anillos de más.

| Rareza | Diseño |
|---|---|
| Común | Terrón de tierra con piedrecitas y hierba. |
| Poco común | Piedra con musgo, helechos y esmeraldas. |
| Raro | Roca marina azul sobre arena, con corales, conchas y zafiros. |
| Épico | Geoda abierta con amatistas de neón alrededor. |
| Legendario | Altar dorado escalonado, con columnas, vetas y pepitas de oro. |
| Mítico | Roca volcánica negra con grietas de lava y un charco de lava. |
| Cósmico | Meteorito con estrellas de neón y anillos en órbita. |
| Secreto | Altar de obsidiana con runas moradas, púas y cadena. |
| Eterno | Santuario blanco con cristales y un anillo rúnico dorado flotando. |
| Divino | Nube con disco de oro, alitas, halo y rayos de luz. |
| Brainrot | Bloque de caramelo arcoíris con virutas, ojos saltones y una cereza. |
| Mutante | Cápsula de contención con baba tóxica, tuberías y franjas de peligro. |

**Dónde:**
- Módulo nuevo `ServerStorage.FossilBuilder`. `buildAll()` crea los 60 modelos en `ServerStorage.Models.Fosiles.<id>`, que `Looks.fossil` ya usaba si existían.
- `Looks` no cambia: sigue añadiendo la luz, las partículas de rareza, el contorno de los raros y el letrero.

**Probado:**
- En Edit, vista del III de cada rareza.
- En Play, con `/fosil … base`: C-III, M-S2, CO-S1, B-II, MU-S2 y D-III. Salen en la base con su diseño, el temporizador y el letrero, sin errores.
- No se han mirado los 60 uno a uno ni cómo se ven al llevarlos encima.
## 2026-11-03 · bbogatell (Claude) · Bichos: caras que parpadean (z-fighting) y humo que parpadea, arreglados en los 198

**Qué:**
- **Z-fighting:** había muchas piezas con una cara exactamente en el mismo plano que otra de distinto color o material, y en pantalla parpadeaban. Nueva función `Kit.unZFight(m)`: busca en el modelo las caras planas (bloques, cuñas y tapas de cilindros) que miran al mismo lado, están en el mismo plano (a menos de 0,004) y se solapan, y solo si se ven distintas (color, material o transparencia). A cada cara le da una «capa»: las que se tocan, capas distintas, empezando por las grandes, así el detalle queda encima del cuerpo y una cadena de paneles alterna 0/1. Cada capa ensancha la pieza 0,015 por lado en ese eje. Pasada en los 198 modelos: de **28.648** parejas que parpadeaban quedan **378** (casi todas en sitios tapados). La mayoría de piezas crecen 0,015 por lado; como mucho, 43 piezas 0,075 por lado.
- **Humo y niebla que parpadeaban:** casi todos los emisores de humo nacían ya medio visibles (transparencia 0,4 en el instante 0), así que cada partícula aparecía de golpe. Nueva función `Kit.softParticles(m)`: a las partículas suaves (humo, almas, orbes, y cualquiera de tamaño ≥ 0,5) les añade una entrada suave (el primer 15 % de su vida) y una salida que termina en 1. Aplicado a 1.063 emisores.
- `Kit.finish` ahora llama a las dos funciones, así que los bichos nuevos o reconstruidos ya salen arreglados.

**Dónde:** `ServerStorage.CreatureBuilders.Kit` (unZFight, softParticles, finish) y los 198 modelos de `ServerStorage.Models.Bichos`. Copia de los modelos de antes en `ServerStorage.CopiasSeguridad.2026-11-03_Bichos_antes_zfighting`.

**Probado:** en Play, con los 198 en fila: se ven igual que antes, sin piezas raras, y no hay ningún error.

**Notas:** también hay un script temporal `ServerScriptService.TEMP_ExpoBichos`, que solo funciona en Studio: monta una plataforma en el cielo con los 198 bichos en fila para verlos todos y te da velocidad alta, cambiando solo el atributo SpeedStat, sin tocar los datos guardados. No es parte del juego: se puede borrar cuando ya no haga falta.

## 2026-11-03 · bbogatell (Claude) · Bicho 198 · Dragosaurio Ascua (Evento), hecho desde cero · LISTA COMPLETA

**Qué:** el bicho 198, el último de la lista, construido desde cero siguiendo su ficha de ChatGPT: un DRAGÓN-DINOSAURIO COLOSAL DE FUEGO, rojo y naranja. Tiene:
- ARMADURA DE ROCA FUNDIDA partida por vetas de lava que brillan, con llamas en el lomo y un núcleo de fuego en el pecho;
- las ALAS ABIERTAS POR COMPLETO HECHAS DE LLAMAS: 3 filas de plumas de fuego naranjas, rojas y de lava con puntas amarillas;
- una COLA DE LAVA con costra y llamas;
- una CORONA DE LLAMAS;
- ojos ardientes, cuernos y garras incandescentes;
- como base, un volcán en erupción con ríos de lava, peñascos, un cono con cráter y una COLUMNA DE FUEGO (Beam).

Partículas: fuego enorme 250, brasas 200, explosiones 5, humo 120, ceniza 100, lava 80, chispas 150, calor, rocas incandescentes 10, relámpagos rojos 3, anillos de fuego y pulsos.

Animaciones:
- WingBurst: las alas de fuego estallan en llamas (BurstFx);
- FireBreath: escupe fuego y ruge (FlameFx);
- Stomp: temblor.

**Dónde:** `ServerStorage.CreatureBuilders.DragosaurioAscua` (Kit.new(198)) y `ServerStorage.Models.Bichos.198`. Tiene 375 piezas y mide 22 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Las alas, la cabeza y las patas se mueven y no hay ningún error.

**Notas:** con este quedan hechos LOS 198 BICHOS de docs/BICHOS_DINOSAURIOS.md: hay un modelo en `ServerStorage.Models.Bichos` para cada número del 1 al 198. Queda pendiente en los scripts del juego la aparición especial de los Divinos y del 174 (temblor de cámara, explosión al aparecer).

## 2026-11-03 · bbogatell (Claude) · Bicho 197 · Dragosaurio del Vacío (Evento), hecho desde cero

**Qué:** el bicho 197, construido desde cero siguiendo su ficha de ChatGPT: un DRAGÓN-DINOSAURIO COLOSAL negro espacial salpicado de estrellas, con bordes morados de neón. Tiene:
- AGUJEROS EN EL CUERPO por los que se ve EL ESPACIO: 4 portales con borde morado y una galaxia en espiral rosa, azul y morada que GIRA dentro (Ring siguiendo el cuerpo);
- ALAS DE VACÍO con grietas de energía morada y estrellas;
- CUERNOS DE CRISTAL OSCURO con puntas de neón;
- crestas de cristal en el lomo;
- ojos morados brillantes;
- como base, una roca flotando en el espacio con un portal morado de anillos, fragmentos y rocas flotantes, además de una columna morada.

Partículas: estrellas 150, portales pequeños 20, destellos 100, polvo cósmico 100, nebulosa 40, cometas 5, distorsión, relámpagos morados 3, absorción (emisor esférico hacia dentro), anillos morados y pulsos.

Animaciones:
- las galaxias de los agujeros giran;
- GlowMove "flare": los agujeros absorben estrellas y brillan (GlowFx);
- Roar: abre las alas y ruge (RoarFx).

**Dónde:** `ServerStorage.CreatureBuilders.DragosaurioVacio` (Kit.new(197)) y `ServerStorage.Models.Bichos.197`. Tiene 455 piezas y mide 19 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Las alas y la cabeza se mueven, las galaxias cambian de brillo y no hay ningún error.

**Notas:** —

## 2026-11-03 · bbogatell (Claude) · Bicho 196 · Dragosaurio Taladro (Evento), hecho desde cero

**Qué:** el bicho 196, construido desde cero siguiendo su ficha de ChatGPT: un DRAGÓN-DINOSAURIO COLOSAL amarillo minero y negro SALIENDO DE UN AGUJERO en el suelo de una mina. Tiene:
- un TALADRO GIGANTE plateado en el hocico, con espiral, que GIRA (Ring siguiendo la cabeza);
- GARRAS DE PICO DE MINERO en guanteletes;
- un CASCO DE MINERO con LINTERNA encendida (SpotLight);
- blindaje de minero en bandas con remaches y ojos naranjas;
- la cola enroscada saliendo del agujero;
- alrededor del agujero, rocas, grietas brillantes, gemas de colores, vías de mina y un puntal de madera con farol.

Partículas: chispas del taladro 150, rocas que saltan 30, polvo 100, gemas que salen 10, humo 50, destellos 50, luz de la linterna y anillos.

Animaciones:
- el taladro gira;
- Pounce: excava y salen gemas (SwipeFx).

**Dónde:** `ServerStorage.CreatureBuilders.DragosaurioTaladro` (Kit.new(196)) y `ServerStorage.Models.Bichos.196`. Tiene 192 piezas y mide 17 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). El taladro da la vuelta completa (12 sectores), los brazos se mueven y no hay ningún error.

**Notas:** lleva NoWander, porque está metido en su agujero.

## 2026-11-03 · bbogatell (Claude) · Bicho 195 · Dragosaurio Chamuscado (Evento), hecho desde cero

**Qué:** el bicho 195, construido desde cero siguiendo su ficha de ChatGPT: un DRAGÓN-DINOSAURIO ENORME de escamas quemadas, negras y gris carbón. Tiene:
- GRIETAS DE BRASAS naranjas de neón en zigzag por todo el cuerpo;
- pinchos carbonizados y el pecho que brilla;
- ojos rojos;
- ALAS ROTAS Y HUMEANTES, con agujeros que echan humo, un dedo partido con la punta en brasa y bordes quemados;
- como base, un campo de rocas volcánicas quemadas con vetas de lava y peñascos con brasas.

Partículas: humo 100, brasas 80, ceniza 80, chispas 60, fuego pequeño 40, calor, grietas brillantes, rocas 10 y aura naranja.

Animaciones:
- GlowMove "flare": las grietas se encienden (GlowFx);
- WingBurst: sacude las alas rotas y suelta ceniza (BurstFx).

**Dónde:** `ServerStorage.CreatureBuilders.DragosaurioChamuscado` (Kit.new(195)) y `ServerStorage.Models.Bichos.195`. Tiene 377 piezas y mide 15 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Las alas y la cabeza se mueven, las grietas cambian de brillo y no hay ningún error.

**Notas:** —

## 2026-11-03 · bbogatell (Claude) · Bicho 194 · Dragosaurio Sombra (Evento), hecho desde cero

**Qué:** el bicho 194, construido desde cero siguiendo su ficha de ChatGPT: un DRAGÓN-RAPTOR ENORME HECHO DE SOMBRA negra. Tiene:
- los BORDES DESHACIÉNDOSE EN HUMO: jirones semitransparentes por el cuerpo, las patas, la cola y la cabeza;
- costuras moradas tenues;
- OJOS MORADOS DE NEÓN que brillan;
- ALAS DE SOMBRA rasgadas, con huecos, borde morado y jirones;
- garras de raptor con la garra en hoz y la boca abierta que brilla en morado;
- contorno morado (Highlight);
- como base, unas ruinas oscuras con pilares rotos, runas moradas y una LUNA MORADA detrás.

Partículas: humo negro 100, sombras 60, destellos morados 50, ojos en la niebla, niebla 60, estrellas negras 30 y distorsión.

Animaciones:
- WingBurst: se deshace en una nube de humo y reaparece (BurstFx);
- Roar: abre las alas y ruge (RoarFx).

**Dónde:** `ServerStorage.CreatureBuilders.DragosaurioSombra` (Kit.new(194)) y `ServerStorage.Models.Bichos.194`. Tiene 264 piezas y mide 14 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Las alas, la cabeza y las patas se mueven y no hay ningún error.

**Notas:** —

## 2026-11-03 · bbogatell (Claude) · Bicho 193 · Dragosaurio Aurora Bebé (Evento), hecho desde cero

**Qué:** el bicho 193, el primero de Evento, construido desde cero siguiendo su ficha de ChatGPT: un DRAGÓN-DINOSAURIO BEBÉ chibi muy mono, blanco y azul hielo. Tiene:
- ojazos azules con brillos, mofletes rosas y la boquita abierta;
- una cresta de CRISTALES DE HIELO en la cabeza y el lomo;
- marcas de copo de nieve;
- ALITAS azul hielo y una COLA ESPONJOSA con cristales y una borla brillante;
- una AURORA BOREAL ENORME detrás, con 3 capas de cortinas verdes, rosas y moradas de neón que ondulan;
- como base, un pequeño glaciar con nieve, bloques de hielo y cristales.

Partículas: cortinas de aurora 40, copos 60, destellos 50, estrellas 40, vaho 20, corazones 10 y luz pulsante.

Animaciones:
- aletea con las alitas (Wing);
- GlowMove "flare": la aurora brilla y salen corazones (GlowFx);
- Waddle.

**Dónde:** `ServerStorage.CreatureBuilders.DragosaurioAuroraBebe` (Kit.new(193)) y `ServerStorage.Models.Bichos.193`. Tiene 234 piezas y mide 12 studs contando la aurora.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Las alas y la cabeza se mueven, la aurora cambia de brillo y no hay ningún error.

**Notas:** las cortinas de la aurora son de la base (Role Base), así que no se mueven con el bicho.

## 2026-11-03 · bbogatell (Claude) · Bicho 192 · Mecha Escamaterror (Mutante), hecho desde cero

**Qué:** el bicho 192, el último Mecha, construido desde cero siguiendo su ficha de ChatGPT: el Escamaterror convertido en ROBOT DE GUERRA COLOSAL, erguido sobre dos patas. Tiene:
- ESCAMAS DE ACERO negras y plateadas con pinchos de borde verde y tiras de luz verde de neón;
- ALAS DE REACTOR con cuchillas, paneles de FUEGO AZUL y propulsores;
- un LÁSER VERDE en la boca (CosmicBeam, con partículas que se cargan hacia dentro);
- MISILES EN LOS HOMBROS: dos lanzadores de 4 misiles con punta roja;
- un NÚCLEO DE REACTOR verde en el pecho, con marco;
- patas enormes con pistones y garras, brazos robot, cola de segmentos y ojos rojos;
- como base, una base militar destruida con escombros, luces de alarma, bidones en llamas, franjas de peligro y una COLUMNA DE LUZ verde.

Partículas: fuego de los reactores 250, chispas 200, humo 150, láser que se carga, misiles de humo 5, vapor 100, destellos 150, relámpagos 5, luces de alarma, anillos verdes, pulsos y fuego del suelo.

Animaciones:
- WingBurst: enciende los reactores de las alas (BurstFx de fuego azul);
- Uncoil: carga y dispara el láser de la boca;
- Stomp: temblor.

**Dónde:** `ServerStorage.CreatureBuilders.MechaEscamaterror` (Kit.new(192)) y `ServerStorage.Models.Bichos.192`. Tiene 453 piezas y mide 24 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Las alas y la cabeza se mueven, el láser se dispara (transparencia hasta 0,1) y no hay ningún error.

**Notas:** con este quedan hechos todos los Mutantes y Mecha (181-192). Los siguientes son los de Evento (193-198).

## 2026-11-03 · bbogatell (Claude) · Bicho 190 · Mecha Cocodonte (Mutante), hecho desde cero

**Qué:** el bicho 190, construido desde cero siguiendo su ficha de ChatGPT: el Cocodonte convertido en COCODRILO ROBOT COLOSAL. Tiene:
- BLINDAJE CON REMACHES verde militar y plateado, con crestas y tiras de luz amarilla de neón;
- MANDÍBULAS DE SIERRA: filas de dientes de sierra arriba y abajo, y dos SIERRAS CIRCULARES que GIRAN en las comisuras (Ring siguiendo la cabeza);
- un TANQUE DE COMBUSTIBLE doble amarillo en la espalda, con bandas, tapones, franjas y un tubo hasta el cuello;
- ojos amarillos y rodillas con luz;
- como base, un taller de robots con caja de herramientas, llave inglesa, focos amarillos y franjas de peligro.

Partículas: chispas de la sierra 150, humo 80, vapor 60, aceite 20, destellos 60, luces, polvo 60, virutas 40, anillos y pulsos.

Animaciones:
- las sierras giran;
- Chomp: muerde con las mandíbulas de sierra.

**Dónde:** `ServerStorage.CreatureBuilders.MechaCocodonte` (Kit.new(190)) y `ServerStorage.Models.Bichos.190`. Tiene 357 piezas y mide 18 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Anda, las sierras dan la vuelta completa (12 sectores), la mandíbula se abre hasta unos 58° y no hay ningún error.

**Notas:** el 191 (Mecha Krakenoide) ya estaba hecho, así que el siguiente es el 192.

## 2026-11-03 · bbogatell (Claude) · Bicho 189 · Mecha Reptador (Mutante), hecho desde cero

**Qué:** el bicho 189, construido desde cero siguiendo su ficha de ChatGPT: el Reptador Mutante convertido en ROBOT. Tiene:
- cuerpo de cocodrilo blindado gris metal y negro, con tiras de luz roja de neón, aletas y un núcleo rojo en el pecho;
- SEIS PATAS MECÁNICAS DE ARAÑA, con rodillas altas, pistones y luces;
- un CAÑÓN GATLING en el lomo cuyos 6 cañones GIRAN (Ring), con caja y cinta de munición;
- la cola de segmentos enroscada hacia arriba, acabada en cuchilla;
- cabeza de cocodrilo robot con ojos rojos y la boca brillante;
- como base, un hangar militar con luces de alarma rojas, una diana roja y franjas de peligro.

Partículas: chispas 100, humo 60, casquillos 20, fogonazos del cañón 5, vapor 40, luces de alarma, destellos 50, polvo 40 y ondas.

Animaciones:
- el gatling gira;
- corretea con las patas de araña (StepRate rápido);
- Uncoil: dispara el gatling (CosmicBeam y BeamFx).

**Dónde:** `ServerStorage.CreatureBuilders.MechaReptador` (Kit.new(189)) y `ServerStorage.Models.Bichos.189`. Tiene 220 piezas y mide 16 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Anda, los cañones giran, dispara (el rayo llega a transparencia 0,1) y no hay ningún error.

**Notas:** —

## 2026-11-03 · bbogatell (Claude) · Bicho 188 · Mecha Sapo-saurio (Mutante), hecho desde cero

**Qué:** el bicho 188, construido desde cero siguiendo su ficha de ChatGPT: el Sapo-saurio convertido en SAPO ROBOT plateado y naranja. Tiene:
- blindaje en placas con rejillas azules y tornillos;
- una CABEZA DE CERATOPSIO metálica con gola de pinchos, tres cuernos y OJOS AZULES DE NEÓN;
- PATAS DE RESORTE HIDRÁULICO: muelles en espiral con pistón y pies con luces;
- una LENGUA MECÁNICA EXTENSIBLE de eslabones que acaba en una pinza;
- un CAÑÓN gordo en el lomo sobre una torreta, con bobinas azules;
- como base, una plataforma de pruebas robótica con luces azules y franjas de peligro.

Partículas: chispas 80, vapor de los resortes 50, humo 40, destellos 40, rayos 3, luces, polvo al saltar 40 y ondas.

Animaciones:
- Pounce: salta con los resortes (SwipeFx de polvo);
- Uncoil: dispara el cañón (CosmicBeam y BeamFx).

**Dónde:** `ServerStorage.CreatureBuilders.MechaSapoSaurio` (Kit.new(188)) y `ServerStorage.Models.Bichos.188`. Tiene 263 piezas y mide 14 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Anda, el cañón dispara (el rayo llega a transparencia 0,1) y no hay ningún error.

**Notas:** —

## 2026-11-03 · bbogatell (Claude) · Bicho 187 · Mecha Larva-saurio (Mutante), hecho desde cero

**Qué:** el bicho 187, el primer Mecha, construido desde cero siguiendo su ficha de ChatGPT: la Larva-saurio convertida en GUSANO ROBOT. Tiene:
- 8 segmentos metálicos plateados y verdes, con anillos de neón verde, placas, remaches y luces en la barriga;
- ORUGAS DE TANQUE en lugar de patas: dos unidades con eslabones, luces y 5 ruedas cada una que GIRAN (Ring siguiendo el cuerpo);
- tubos de escape y bracitos robot;
- cabeza de dinosaurio robot con ojos verdes de neón, rejillas y una ANTENA con luz;
- MANDÍBULA DE PINZA: dos garras curvas con dientes;
- como base, una plataforma de fábrica robótica con franjas de peligro, luces verdes y dos brazos mecánicos.

Partículas: chispas 60, humo de escape 50, vapor 30, luces parpadeantes, aceite 10, destellos 30 y polvo de las orugas 30.

Animaciones:
- las ruedas de las orugas giran;
- Chomp: cierra la pinza y suelta chispas;
- se retuerce (TailSway, Waddle).

**Dónde:** `ServerStorage.CreatureBuilders.MechaLarvaSaurio` (Kit.new(187)) y `ServerStorage.Models.Bichos.187`. Tiene 221 piezas y mide 12 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Las ruedas dan la vuelta completa (12 sectores), la pinza se abre hasta unos 62° y no hay ningún error.

**Notas:** —

## 2026-11-03 · bbogatell (Claude) · Bicho 186 · Escamaterror (Mutante), hecho desde cero

**Qué:** el bicho 186, el último Mutante orgánico, construido desde cero siguiendo su ficha de ChatGPT: un DRAGÓN-DINOSAURIO COLOSAL negro. Tiene:
- ESCAMAS AFILADAS COMO CUCHILLOS con bordes verdes de neón por el cuerpo, las patas, las alas, la cola y la cabeza;
- grietas verdes brillantes;
- CUATRO OJOS ROJOS de neón;
- una BOCA PARTIDA EN TRES: la mandíbula de arriba y dos mitades de abajo que se abren, con dientes y carne roja;
- ALAS DE CARNE ROJA con venas y pinchos de hueso;
- garras de hueso;
- como base, las ruinas de un laboratorio destruido con escombros, baba, una tubería rota y una COLUMNA VERDE de luz (Beam).

Partículas: vapor tóxico 150, chispas verdes 100, baba 100, burbujas 80, esporas 60, relámpagos verdes 5, niebla 80, gotas 40, anillos verdes y pulsos.

Animaciones:
- Roar: abre la boca en tres y ruge (RoarFx);
- WingBurst: despliega las alas y lanza vapor tóxico (BurstFx);
- Stomp: temblor.

**Dónde:** `ServerStorage.CreatureBuilders.Escamaterror` (Kit.new(186)) y `ServerStorage.Models.Bichos.186`. Tiene 447 piezas y mide 22 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Las alas y la cabeza se mueven, la boca se abre hasta unos 64° y no hay ningún error.

**Notas:** con este quedan hechos los 6 Mutantes orgánicos (181-186). Los siguientes son los Mecha (187-192; el 191 ya estaba hecho).

## 2026-11-02 · bbogatell (Claude) · Bicho 185 · Krakenoide (Mutante), hecho desde cero

**Qué:** el bicho 185, construido desde cero siguiendo su ficha de ChatGPT: una MASA COLOSAL DE TENTÁCULOS morado oscuro. Tiene:
- 10 tentáculos que suben y se enroscan alrededor, con VENTOSAS ROSAS;
- OJOS AMARILLOS repartidos por los tentáculos;
- una CABEZA DE MOSASAURIO grande en el centro, con las fauces abiertas llenas de dientes, ojos amarillos y baba;
- un manto con manchas;
- como base, un tanque de contención roto con agua verde tóxica, cristales rotos, tornillos y baba que se derrama.

Partículas: tinta 80, baba 80, burbujas 80, ojos que parpadean, niebla 60, gotas 60, esporas 40, relámpagos verdes 3, anillos y pulsos.

Animaciones:
- los tentáculos se retuercen (Arm con ArmRaise);
- GlowMove "flare": los ojos se encienden a la vez (GlowFx);
- Roar: lanza tinta y ruge (RoarFx, nube de tinta).

**Dónde:** `ServerStorage.CreatureBuilders.Krakenoide` (Kit.new(185)) y `ServerStorage.Models.Bichos.185`. Tiene 448 piezas y mide 18 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Los tentáculos y la cabeza se mueven, los ojos cambian de brillo y no hay ningún error.

**Notas:** lleva NoWander, porque es una masa que no camina. No tiene nada que ver con el 191 Mecha Krakenoide, que ya estaba hecho.

## 2026-11-02 · bbogatell (Claude) · Bicho 184 · Cocodonte (Mutante), hecho desde cero

**Qué:** el bicho 184, construido desde cero siguiendo su ficha de ChatGPT: un COCODRILO COLOSAL verde oscuro. Tiene:
- DIENTES BLANCOS QUE SALEN POR TODAS PARTES: en las fauces, torcidos hacia los lados, en las mejillas, en las patas y en filas por el LOMO y la cola;
- BULTOS ROJIZOS que palpitan;
- grietas verdes brillantes;
- ojos amarillos y las fauces enormes abiertas, con lengua y baba;
- contorno verde (Highlight);
- como base, una alcantarilla de laboratorio con rejilla, baba y dos tuberías rotas que la derraman.

Partículas: baba 60, burbujas 50, vapor 40, gotas 40, moscas 10, palpitaciones y aura verde.

Animaciones:
- GlowMove "bellow": los bultos palpitan (GlowFx);
- Chomp: abre las fauces y muerde.

**Dónde:** `ServerStorage.CreatureBuilders.Cocodonte` (Kit.new(184)) y `ServerStorage.Models.Bichos.184`. Tiene 274 piezas y mide 14 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Anda, los bultos cambian de color, la mandíbula se abre hasta unos 61° y no hay ningún error.

**Notas:** es muy largo, de unos 34 studs, porque es un cocodrilo bajo con la altura marcada en 14.

## 2026-11-02 · bbogatell (Claude) · Bicho 183 · Reptador Mutante (Mutante), hecho desde cero

**Qué:** el bicho 183, construido desde cero siguiendo su ficha de ChatGPT: una criatura de SEIS PATAS. Tiene:
- CUERPO DE COCODRILO gris verdoso, partido por VENAS VERDES DE NEÓN en el cuerpo, las patas, la cola y la cabeza;
- una CRESTA DE HUESOS por el lomo y la cola;
- ojos rojos y las fauces de cocodrilo abiertas con colmillos y baba;
- como base, una rejilla de laboratorio con charcos de baba y un barril volcado que derrama baba.

Partículas: baba 40, vapor verde 40, burbujas 30, esporas 20 y aura verde.

Animaciones:
- corretea con las seis patas (StepRate rápido);
- GlowMove "flare": las venas brillan (GlowFx);
- Roar con RoarFx.

**Dónde:** `ServerStorage.CreatureBuilders.ReptadorMutante` (Kit.new(183)) y `ServerStorage.Models.Bichos.183`. Tiene 213 piezas y mide 11 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Anda, las venas cambian de brillo y no hay ningún error.

**Notas:** es largo, de unos 25 studs, porque es un cocodrilo bajo con la altura marcada en 11.

## 2026-11-02 · bbogatell (Claude) · Bicho 182 · Sapo-saurio (Mutante), hecho desde cero

**Qué:** el bicho 182, construido desde cero siguiendo su ficha de ChatGPT: un SAPO ENORME verde. Tiene:
- CABEZA DE CERATOPSIO, con gola rodeada de verrugas naranjas, dos cuernos en la frente y uno en la nariz;
- VERRUGAS NARANJAS por el cuerpo, la cabeza y los muslos;
- barriga y papada color crema;
- ojos negros saltones;
- una LENGUA ROSA LARGUÍSIMA que cuelga hasta la charca, con baba;
- como base, una charca tóxica verde con nenúfares podridos.

Partículas: burbujas tóxicas 30, gotas 20, vapor 15 y salpicadura de baba al saltar.

Animaciones:
- Pounce: salta y salpica (SwipeFx);
- Waddle.

**Dónde:** `ServerStorage.CreatureBuilders.SapoSaurio` (Kit.new(182)) y `ServerStorage.Models.Bichos.182`. Tiene 153 piezas y mide 9 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). El cuerpo y la cabeza se mueven y no hay ningún error.

**Notas:** —

## 2026-11-02 · bbogatell (Claude) · Bicho 181 · Larva-saurio (Mutante), hecho desde cero

**Qué:** el bicho 181, el primer Mutante, construido desde cero siguiendo su ficha de ChatGPT: un GUSANO GORDO Y SEGMENTADO verde pálido. Tiene:
- 9 segmentos con rebordes que forman una espiral en el suelo y suben hasta un torso erguido;
- MANCHAS MORADAS, bultos y venas;
- CABEZA DE DINOSAURIO con ojos negros, la boca abierta con dientes y baba que gotea;
- dos bracitos con garras;
- como base, un charco de baba verde tóxica con un tubo de ensayo roto y cristales.

Partículas: babas 20, burbujas 20 y moscas 5.

Animaciones:
- se retuerce (TailSway, Waddle);
- escupe baba (FireBreath con FlameFx verde).

**Dónde:** `ServerStorage.CreatureBuilders.LarvaSaurio` (Kit.new(181)) y `ServerStorage.Models.Bichos.181`. Tiene 133 piezas y mide 8 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). La cola y la cabeza se mueven y no hay ningún error.

**Notas:** —

## 2026-11-02 · bbogatell (Claude) · Bicho 180 · Brachio Fragolini (Brainrot), hecho desde cero

**Qué:** el bicho 180, el último Brainrot, construido desde cero siguiendo su ficha de ChatGPT: un braquiosaurio gigante. Tiene:
- el CUERPO hecho de una FRESA COLOSAL roja con unas 110 semillas amarillas y un brillo;
- cuello largo y patas rojas con semillas;
- una CORONA DE HOJAS verde lima con rabito;
- NATA MONTADA a lo largo del lomo, el cuello y la cola;
- ojos saltones con mofletes rosas y la boca abierta;
- 8 fresitas que orbitan y un anillo de energía rosa;
- como base, una tarta de dos pisos con nata, mermelada y fresas.

Partículas: fresas que caen 30, corazones 40, brillos rosa 80, azúcar glas 60, nata 20, mariposas 10, destellos 40 y arcoíris pastel.

Animaciones:
- las fresas giran a su alrededor (Ring);
- Waddle.

**Dónde:** `ServerStorage.CreatureBuilders.BrachioFragolini` (Kit.new(180)) y `ServerStorage.Models.Bichos.180`. Tiene 622 piezas y mide 14 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Anda, las fresas dan la vuelta completa (12 sectores) y no hay ningún error.

**Notas:** con este quedan hechos todos los Brainrot (175-180).

## 2026-11-02 · bbogatell (Claude) · Bicho 179 · Bombardino Rexodilo (Brainrot), hecho desde cero

**Qué:** el bicho 179, construido desde cero siguiendo su ficha de ChatGPT: un T-Rex cocodrilo enorme verde militar convertido en AVIÓN BOMBARDERO. Tiene:
- escamas con placas en el lomo;
- ALAS GRISES con ESTRELLAS BLANCAS, flaps y remaches;
- dos MOTORES con hélices de 4 palas que GIRAN de verdad (Ring siguiendo el cuerpo);
- TREN DE ATERRIZAJE en las patas, con puntales, pistones y ruedas;
- estrellas pintadas en el cuerpo y alerones de cola;
- una CABINA de cristal sobre la cabeza;
- un hocico largo de cocodrilo con dientes y ojos saltones;
- como base, una pista militar con líneas, conos y una torre de control.

Partículas: humo de motores 60, estelas 40, chispas 30, nubes 20, destellos 30, casquillos 10 y brillo verde, además de un Highlight verde (contorno).

Animaciones:
- las hélices giran;
- TakeOff: despega y suelta casquillos.

**Dónde:** `ServerStorage.CreatureBuilders.BombardinoRexodilo` (Kit.new(179)) y `ServerStorage.Models.Bichos.179`. Tiene 260 piezas y mide 12 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Anda, despega (la cabeza sube unos 3,5 studs), las hélices dan la vuelta completa (12 sectores) y no hay ningún error.

**Notas:** con esta ficha la cuenta nueva de ChatGPT también ha llegado al límite de imágenes de hoy.

## 2026-11-02 · bbogatell (Claude) · Bicho 178 · Stegoccino Cappuccino (Brainrot), hecho desde cero

**Qué:** el bicho 178, construido desde cero siguiendo su ficha de ChatGPT: un estegosaurio color galleta. Tiene:
- el CUERPO hecho de una TAZA DE CAPUCHINO gigante blanca, con asa, café, espuma crema, un CORAZÓN dibujado y un chorrito por el lado;
- 11 PLACAS DE GALLETA con puntitos que se abren en abanico desde el borde;
- una CUCHARILLA plateada que remueve dando vueltas a la taza;
- 10 granos de café en órbita;
- ojos saltones, mofletes rosas y lengua;
- como base, un platito blanco lleno de granos de café.

Partículas: vapor de café 40, aroma en espiral 20, corazones 10, azúcar 30, destellos 20, granos 15 y aura marrón.

Animaciones:
- la cucharilla remueve (Ring siguiendo el cuerpo);
- los granos orbitan;
- Waddle.

**Dónde:** `ServerStorage.CreatureBuilders.StegoccinoCappuccino` (Kit.new(178)) y `ServerStorage.Models.Bichos.178`. Tiene 230 piezas y mide 10 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Anda, la cucharilla da la vuelta entera a la taza (pasa por los 12 sectores) y no hay ningún error.

**Notas:** —

## 2026-11-02 · bbogatell (Claude) · Bicho 177 · Pterodattilo Spaghettini (Brainrot), hecho desde cero

**Qué:** el bicho 177, construido desde cero siguiendo su ficha de ChatGPT: un pterodáctilo grande color pasta. Tiene:
- ALAS HECHAS DE ESPAGUETIS (cortinas de fideos colgando del brazo, con enredos cruzados y gotas de salsa de tomate);
- una ALBÓNDIGA GIGANTE con salsa y una hoja de albahaca en la cabeza;
- ojos saltones y el pico largo abierto con la lengua;
- un TENEDOR ENORME plateado en la pata, con pasta enrollada;
- debajo, flotando, un plato blanco de espaguetis con salsa y albóndigas.

Partículas: gotas de tomate 20, parmesano 20, vapor 15, destellos 10 y luz cálida.

Animaciones:
- aletea con las alas de espagueti (Wing);
- flota sobre el plato (Float);
- enrolla pasta con el tenedor (ArmRaise).

**Dónde:** `ServerStorage.CreatureBuilders.PterodattiloSpaghettini` (Kit.new(177)) y `ServerStorage.Models.Bichos.177`. Tiene 187 piezas y mide 8 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Las alas, la cabeza y el tenedor se mueven y no hay ningún error.

**Notas:** la ficha se ha hecho con una cuenta nueva de ChatGPT, en un chat nuevo con el prompt de estilo completo.

## 2026-11-02 · bbogatell (Claude) · Bicho 176 · Triceratopsina Pizzerina (Brainrot), hecho desde cero

**Qué:** el bicho 176, construido desde cero siguiendo su ficha de ChatGPT: un triceratops verde rechoncho. Tiene:
- la GOLA convertida en una PIZZA entera (borde de masa en dos tonos, tomate, queso, 9 pepperonis, trozos de queso y cortes);
- queso fundido que gotea por debajo;
- un gorro de chef alto y blanco entre los cuernos;
- ojos medio dormidos de meme y la boca abierta con la lengua fuera.

Partículas: gotas de queso (6) y vapor (6).

Animaciones:
- la pizza de la gola gira (Ring siguiendo la cabeza, eje Z);
- Waddle.

**Dónde:** `ServerStorage.CreatureBuilders.TriceratopsinaPizzerina` (Kit.new(176)) y `ServerStorage.Models.Bichos.176`. Tiene 120 piezas y mide 6 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Anda, mueve la cabeza y no hay ningún error.

**Notas:** no lleva pedestal, como los bichos baratos. La cuenta de ChatGPT de la pestaña seed ya ha llegado al límite de imágenes de hoy.

## 2026-11-02 · bbogatell (Claude) · Bicho 175 · Raptorino Tralalerino (Brainrot), hecho desde cero

**Qué:** el bicho 175, el primer Brainrot, construido desde cero siguiendo su ficha de ChatGPT: un raptor de bloques azul celeste. Tiene:
- barriga crema;
- ojos saltones enormes que miran cada uno a un lado;
- una sonrisa abierta con lengua rosa y dientes;
- TRES PATAS con zapatillas blancas con rayas, suela y cuello rojos y cordones;
- baila sobre una sola pata mientras las otras dos patean en el aire;
- bracitos saludando y cola levantada.

Partículas: notas musicales de colores, ritmo 4.

Animaciones:
- Waddle: baila.
- Whirl: da una vuelta y patea, con WhirlFx.

**Dónde:** `ServerStorage.CreatureBuilders.RaptorinoTralalerino` (Kit.new(175)) y `ServerStorage.Models.Bichos.175`. Tiene 101 piezas y mide 5 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Se mueve, baila y no hay ningún error.

**Notas:** no lleva pedestal, como los demás bichos baratos. Las notas usan la textura de destellos con colores chillones, porque Roblox no trae una textura de nota musical.

## 2026-11-02 · bbogatell (Claude) · Bicho 174 · T-Rex Galáctico (Divino), hecho desde cero y muy épico

**Qué:** el bicho 174, el más valioso del juego, construido desde cero siguiendo su ficha de ChatGPT: el T-Rex definitivo rugiendo triunfal. Tiene:
- el cuerpo hecho de galaxia (morado y azul profundo, con estrellas blancas de neón y nebulosas rosa y azul dentro);
- armadura cósmica dorada en capas con cristales de estrella y un orbe de galaxia en el pecho;
- una mano levantada sosteniendo un AGUJERO NEGRO con disco de acreción;
- una corona de 6 planetas que orbita la cabeza (Ring follow head);
- dos anillos de Saturno que giran alrededor del torso (Ring follow body);
- una capa de estrellas que cae por la espalda;
- ojos de sol y dientes blancos de neón;
- como base, un trozo de planeta flotante con grietas cósmicas y cristales de estrella.

Extras de Divino: halo galáctico, columna de luz, 4 anillos de energía arcoíris, onda de choque cada 3 s, purpurina 150 y 3 luces.

Partículas: estrellas 300, nebulosas 150, polvo cósmico arcoíris 300, el agujero negro absorbiendo partículas 200 (emisor esférico hacia dentro), supernovas 3, cometas 10, meteoritos 10, rayos de luz, destellos 200, auroras y constelaciones.

Animaciones:
- GlowMove "flare": la galaxia brilla y estalla una supernova.
- Roar con RoarFx.
- Stomp: temblor.

**Dónde:** `ServerStorage.CreatureBuilders.TRexGalactico` (Kit.new(174)) y `ServerStorage.Models.Bichos.174`. Tiene 924 piezas y mide 32 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Anda, los planetas orbitan, las estrellas cambian de brillo y no hay ningún error (aparte de los avisos de DataStore de Studio).

**Notas:** con este bicho quedan hechos todos los Divinos. Todavía falta en los scripts del juego la aparición especial «al aparecer» (explosión de estrellas, lluvia de cometas y onda enorme).

## 2026-11-02 · bbogatell (Claude) · Bicho 173 · Mecha-Rex Omega (Divino), hecho desde cero y muy épico

**Qué:** el bicho 173, construido desde cero siguiendo su ficha de ChatGPT: un T-Rex robot colosal de guerra en metal plateado y azul. Tiene:
- blindaje en capas con tiras de luz roja de neón;
- dos cañones láser en cada hombro, con bobinas y puntas azules;
- dos propulsores en la espalda con fuego azul;
- el pecho abierto con un núcleo de energía azul y costillas metálicas;
- mandíbula hidráulica con pistones y visores rojos;
- patas con pistones y garras, y bracitos con pinzas.

La base es una plataforma de lanzamiento futurista: paneles hexagonales con juntas de neón, luces de alarma, franjas de peligro y dos torres de celosía con balizas.

Extras de Divino: halo, columna de luz, 4 anillos de energía, onda de choque cada 3 s, purpurina 150 y 3 luces.

Partículas: fuego de propulsores 250, chispas 200, humo 150, vapor hidráulico 100, destellos 150, casquillos 20, rayos 5, luces de alarma y brillo del núcleo.

Animaciones:
- Uncoil: dispara los cañones láser (CosmicBeam y BeamFx).
- Roar: ruge con el núcleo a tope (RoarFx).

**Dónde:** `ServerStorage.CreatureBuilders.MechaRexOmega` (Kit.new(173)) y `ServerStorage.Models.Bichos.173`. Tiene 582 piezas y mide 31 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Anda, los láseres se encienden (transparencia hasta 0,2), la mandíbula se abre unos 23° y no hay ningún error (aparte de los avisos de DataStore de Studio).

**Notas:** los rayos láser son piezas ocultas que salen hacia delante, así que la caja del modelo es larga en Z, pero no suben por encima de la altura.

## 2026-11-02 · bbogatell (Claude) · Bicho 172 · Aetheron, Braquio del Éter (Divino), hecho desde cero y muy épico

**Qué:** el bicho 172, construido desde cero siguiendo su ficha de ChatGPT: un braquiosaurio colosal hecho de nubes blancas y luz dorada. Tiene:
- patas delanteras largas;
- armadura celestial dorada con gemas azules;
- una ESCALERA DE LUZ en espiral por todo el cuello (34 peldaños);
- alas de plumas de luz en los hombros (3 filas de plumas);
- casco dorado con alas y gema;
- TRES HALOS sobre la cabeza que siguen a la cabeza y giran en sentidos alternos;
- como base, un templo de mármol y oro con columnas, escalinata y un mar de nubes.

Extras de Divino: columna de luz, 4 anillos de energía, onda de choque cada 3 s, purpurina 150 y 3 luces.

Partículas: nubes 150, rayos de sol, estrellas 200, plumas de luz 150, polvo dorado 200, arcoíris, orbes 60 y notas celestiales 10.

Animaciones:
- GlowMove "flare": la escalera de luz brilla y suben estrellas.
- WingBurst: abre las alas de luz.
- Rear: se alza sobre las patas traseras.

**Dónde:** `ServerStorage.CreatureBuilders.AetheronBraquio` (Kit.new(172)) y `ServerStorage.Models.Bichos.172`. Tiene 780 piezas y mide 31,4 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Se mueve, la cabeza sube unos 3 studs al alzarse, la escalera cambia de brillo y no hay ningún error (aparte de los avisos de DataStore de Studio).

**Notas:** las luces van más suaves que en otros Divinos porque el blanco de las nubes se quemaba con el brillo. El SpotDown queda por debajo de los halos.

## 2026-11-02 · bbogatell (Claude) · Bicho 171 · Cthulhu Luminoso (Divino), hecho desde cero y muy épico

**Qué:** el bicho 171, un Cthulhu-plesiosaurio abisal todo bioluminiscente, construido desde cero siguiendo su ficha de ChatGPT. Tiene:
- un cuerpo ancho y encorvado sobre cuatro aletas enormes;
- alas de murciélago abiertas con runas;
- una cabeza de calamar con una barba de 14 tentáculos luminosos y ojos violeta;
- dibujos neón turquesa y rosa por todo el cuerpo (bandas, anillos de glifos y espirales);
- una corona dorada con gemas;
- ruinas hundidas brillantes como base, con pilares, corales y losas con glifos.

Lleva los extras de Divino: halo gigante (RingFollow head), columna de luz, 4 anillos de energía, onda de choque cada 3 s, purpurina 150 y 3 luces.

Partículas de la ficha: pulsos de luz, burbujas brillantes (250), orbes (60), polvo bioluminiscente (200), destellos (150), runas (30), tinta luminosa (80) y ojos en el aire.

Animaciones:
- GlowMove "bellow": todo el cuerpo se ilumina en ondas.
- WingBurst: abre las alas y lanza tinta luminosa.

**Dónde:** `ServerStorage.CreatureBuilders.CthulhuLuminoso` (Kit.new(171)) y `ServerStorage.Models.Bichos.171`. Tiene 901 piezas y mide 30,4 studs.

**Probado:** en Play colocado en la base (Looks.creature + etiqueta BaseCreature). Se mueve, las alas aletean, los dibujos cambian de color en ondas y no hay ningún error (aparte de los avisos de DataStore de Studio). Se probó así porque los comandos de chat no respondían en esa sesión.

**Notas:** está hecho desde cero, sin copiar el 165 (CthulhuPlesiosaurio). El SpotDown queda por debajo del halo para no pasarse de altura.

## 2026-11-02 · bbogatell (Claude) · Bicho 170 · Dientes de Sable Divino (Divino), hecho desde cero y muy épico

- **Qué:** Divino **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 27,4 studs y tiene 471 piezas. Es un **smilodon colosal y majestuoso** que avanza sobre las cuatro patas, de **pelaje dorado con rayas blancas**. Tiene **colmillos de cristal cian de neón** muy largos, una **melena de luz** blanca de neón en tres capas alrededor de la cabeza (×1,3) y ojos cian. Lleva **armadura de guerrero celestial** dorada con gemas cian: yelmo, peto, hombreras, placas en el lomo y en las patas, y grebas. Tiene **garras de diamante** brillantes. Está en una **cima de montaña celestial** de roca blanca sobre las nubes, con columnas de capitel dorado. Lleva lo de los Divinos: **halo doble** que gira sobre la cabeza, **columna de luz** desde el cielo (`Beam`), purpurina (ritmo 150), **onda de choque cada 3 s**, **4 anillos de energía** dorados y cian (`Ring`) y **3 luces potentes** (`PointLight` de radio 24, un `SpotLight` hacia arriba y otro hacia el bicho). Sus efectos: brillos (ritmo 200), destellos de cristal (ritmo 150), polvo dorado (ritmo 150), zarpazos de luz (ritmo 5), rugido, estrellas (ritmo 80), orbes (ritmo 40) y anillos. **Animaciones:** las cuatro patas son `Leg`. `Pounce`: **da un zarpazo de luz con las garras de diamante** (`SwipeFx`). `GlowMove "flare"` con `Roar`: **ruge y la melena estalla en luz** (melena con `GlowColor`, `GlowFx`, `RoarFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.SableDivino` → `Models.Bichos["170"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las patas, la cabeza, la mandíbula, la cola y los anillos se mueven, y la melena se ilumina. Sin errores en la consola.
- **Notas:** el temblor de cámara y la aparición épica de los Divinos siguen pendientes en los scripts del juego. El siguiente es el 171 (Cthulhu Luminoso); su hoja ya se ha pedido.

## 2026-11-02 · bbogatell (Claude) · Bicho 169 · Quemamundos Rex (Divino), hecho desde cero y muy épico

- **Qué:** Divino **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 30 studs y tiene 533 piezas. Es un **T-Rex colosal hecho de magma**: un núcleo de lava de neón cubierto por **armadura de roca volcánica** negra, de modo que la lava naranja y amarilla solo asoma por las grietas. Tiene pinchos de roca con la punta brillante en el lomo y un corazón de magma en el pecho. La cabeza (×1,25) tiene la boca abierta con colmillos de lava y, dentro, un **planeta pequeño rojo ardiendo** con su corona de fuego. Alrededor orbitan **10 meteoritos** de roca con grietas de lava. Está sobre un **planeta en llamas**, con rocas volcánicas y grietas de lava. Lleva lo de los Divinos: **halo de fuego** doble que gira sobre la cabeza, **columna de fuego** desde el cielo (`Beam`), purpurina (ritmo 150), **onda de choque cada 3 s**, **4 anillos de energía** de fuego (`Ring`) y **3 luces potentes** (`PointLight` de radio 24, un `SpotLight` hacia arriba y otro hacia el bicho). Sus efectos: lluvia de meteoritos (ritmo 20), fuego (ritmo 250), ceniza (ritmo 150), lava (ritmo 100), humo (ritmo 150), brasas (ritmo 200), rocas (ritmo 30), explosiones (ritmo 5), calor, grietas de lava y anillos. **Animaciones:** los brazos son `Arm` y los meteoritos `Ring`. `Uncoil`: **escupe el planeta en llamas como un cometa** (partes `CosmicBeam`, `BeamFx`). `Stomp`: **pisa y llueven meteoritos** (`StompFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.QuemamundosRex` → `Models.Bichos["169"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cabeza, la mandíbula, los brazos, las patas, la cola, los meteoritos y los anillos se mueven, y el cometa se ve (96 muestras visibles). Sin errores en la consola.
- **Notas:** el temblor de cámara y la aparición épica de los Divinos siguen pendientes en los scripts del juego. El siguiente es el 170 (Dientes de Sable Divino); su hoja ya se ha pedido.

## 2026-11-02 · bbogatell (Claude) · Bicho 168 · Arcángel-Ptero (Divino), hecho desde cero y muy épico

- **Qué:** Divino **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 30,4 studs y tiene 695 piezas. Es un **pterosaurio colosal blanco y dorado de pie** con **seis alas de ángel inmensas en tres pares**: el de arriba apunta hacia arriba, el del medio a los lados y el de abajo hacia abajo, todas de plumas blancas con puntas doradas. Lleva **armadura dorada completa con gemas azules**: peto con gema, hombreras, faldones, rodilleras y placas en las patas, los brazos, el cuello y la cola. En una garra empuña una **espada de luz gigante** de neón blanco con guarda y pomo dorados y gemas; en la otra lleva un **escudo dorado** con una gema azul. La cabeza (×1,35) tiene un pico largo, un yelmo dorado con cresta y ojos azules. Está en un **altar celestial** de mármol blanco y oro sobre las nubes, con agujas de punta dorada y gemas. Lleva lo de los Divinos: **tres halos** que giran sobre la cabeza, **columna de luz** desde el cielo (`Beam`), purpurina dorada (ritmo 150), **onda de choque cada 3 s**, **4 anillos de energía** dorados y blancos (`Ring`) y **3 luces potentes** (`PointLight` de radio 24, un `SpotLight` hacia arriba y otro hacia el bicho). Sus efectos: plumas doradas (ritmo 200), rayos celestiales, destellos (ritmo 200), coros de luz (ritmo 20), nubes (ritmo 60), estrellas (ritmo 100), orbes (ritmo 40), estela de la espada (ritmo 80) y anillos. **Animaciones:** los brazos son `Arm`, las seis alas `Wing` y tiene `NoWander`. `Uncoil`: **alza la espada de luz y lanza un rayo celestial** (partes `CosmicBeam`, `BeamFx`). `TakeOff`: **abre las seis alas y se eleva** (`TakeOffFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.ArcangelPtero` → `Models.Bichos["168"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las alas, los brazos, la cabeza, las patas y los anillos se mueven, y el rayo celestial se ve (64 muestras visibles). Sin errores en la consola.
- **Notas:** el temblor de cámara y la aparición épica de los Divinos siguen pendientes en los scripts del juego. El siguiente es el 169 (Quemamundos Rex); su hoja ya se ha pedido.

## 2026-11-02 · bbogatell (Claude) · Bicho 167 · Octo-Mamut (Divino), hecho desde cero y muy épico

- **Qué:** Divino **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 28,6 studs y tiene 719 piezas. Es un **mamut colosal de pelo morado**, con flecos de pelo, joroba y patas enormes con grebas de coral. Tiene **ocho trompas como tentáculos de pulpo gigantes**, rosas con **ventosas blancas**, que se enroscan arriba y abajo a ambos lados. Los **colmillos enormes en espiral son de oro**, con anillos. Lleva **armadura de coral rojo con perlas** en el lomo y una **corona de perlas** con puntas doradas. Está en un **arrecife de coral rojo** bajo el mar, con perlas y conchas. Lleva lo de los Divinos: **halo doble** que gira sobre la cabeza, **columna de luz** desde el cielo (`Beam`), purpurina (ritmo 150), **onda de choque cada 3 s**, **4 anillos de energía** rosas y dorados (`Ring`) y **3 luces potentes** (`PointLight` de radio 24, un `SpotLight` hacia arriba y otro hacia el bicho). Sus efectos: tinta morada (ritmo 150), burbujas (ritmo 200), destellos (ritmo 120), perlas (ritmo 20), agua (ritmo 100), estrellas (ritmo 80), polvo dorado (ritmo 100), barritos (ondas) y anillos. **Animaciones:** las cuatro patas son `Leg` y los ocho tentáculos `Arm`. `ArmRaise`: **los tentáculos se agitan**. `GlowMove "bellow"`: **lanza tinta morada** (ventosas con `GlowColor`, `GlowFx`). `Stomp`: **barrita y pisa haciendo temblar el arrecife** (`StompFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.OctoMamut` → `Models.Bichos["167"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: los tentáculos se mueven hasta 41 studs, y la cabeza, las patas, la cola y los anillos también se mueven. Las ventosas se iluminan. Sin errores en la consola.
- **Notas:** el temblor de cámara y la aparición épica de los Divinos siguen pendientes en los scripts del juego. El siguiente es el 168 (Arcángel-Ptero); su hoja ya se ha pedido.

## 2026-11-02 · bbogatell (Claude) · Bicho 166 · Coloso Fracturado (Divino), hecho desde cero y muy épico

- **Qué:** Divino **muy épico**, el más grande en volumen, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 30 studs y tiene 477 piezas. Es un **argentinosaurio gigantesco** de cuello largo con el **cuerpo partido en enormes bloques de cristal blanco y azul que flotan separados**. Cada bloque tiene facetas y un núcleo cian, y los une **columnas de luz cian de neón**. Las patas son columnas de bloques unidas por luz y acaban en pies con borde de neón. El cuello, la cabeza (×1,2) y la cola también son bloques unidos por luz, y alrededor del cuerpo flotan fragmentos de cristal. Está en una **llanura de cristal brillante** con grietas cian y agujas de cristal blanco, azul y violeta. Lleva lo de los Divinos: **halo doble** que gira sobre la cabeza, **columna de luz** desde el cielo (`Beam`), purpurina (ritmo 150), una **onda de choque cada 3 s**, **4 anillos de energía** cian y dorados (`Ring`) y **3 luces potentes** (`PointLight` de radio 24, un `SpotLight` hacia arriba y otro hacia el bicho). Sus efectos: fragmentos girando, rayos de luz entre los bloques, polvo de diamante (ritmo 200), destellos (ritmo 150), chispas (ritmo 100), estrellas (ritmo 100), orbes (ritmo 40), polvo al pisar (ritmo 100), relámpagos cian (ritmo 5), distorsión y anillos. **Animaciones:** las patas son `Leg`. `Shatter`: **los bloques se separan y vuelven a juntarse con un estallido de luz** (los bloques del cuerpo y los fragmentos son partes `Spike`, sus núcleos llevan `ShatterGlow`, y hay `ShatterFx` y `ShatterLight`). `Rear`: **se alza sobre las patas traseras y pisa haciendo temblar el suelo** (`StompFx`, `QuakeFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.ColosoFracturado` → `Models.Bichos["166"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: los bloques (`Spike`) salen y vuelven, y el cuello, la cabeza, las patas, la cola y los anillos se mueven. Sin errores en la consola.
- **Arreglo de alturas (161, 162 y 165):** la luz que alumbra al bicho desde arriba (`SpotDown`) estaba por encima del halo y no se contaba al medir la altura, así que esos Divinos salían unos 2 studs más altos de lo que dice la lista. La he bajado en todos los Divinos hechos (161-166) y en el 161 también el emisor y el rayo del cuerno, y he reconstruido los modelos. Ahora miden 26,4, 28, 27, 29, 27,6 y 30 studs, como en la lista.
- **Notas:** el temblor de cámara y la aparición épica de los Divinos siguen pendientes en los scripts del juego. El siguiente es el 167 (Octo-Mamut); su hoja ya se ha pedido.

## 2026-11-02 · bbogatell (Claude) · Bicho 165 · Cthulhu-Plesiosaurio (Divino), hecho desde cero y muy épico

- **Qué:** Divino **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 27,6 studs y tiene 579 piezas. Es un **plesiosaurio colosal verde oscuro** que sale del mar, con **escamas antiguas** y **runas verdes de neón** grabadas por el cuerpo, el cuello, las aletas y las alas. Al final de un cuello largo tiene **la cabeza de Cthulhu**: una cabeza bulbosa con crestas, una runa circular y **ojos amarillos de neón**, y de la cara le cuelgan **12 tentáculos** que se enroscan, con **ventosas moradas** de neón. Tiene **alas de murciélago gigantes** con runas en la membrana, aletas delante y detrás, y una cola que se enrosca en el agua. Está entre **ruinas sumergidas** de piedra gris con runas verdes: bloques, columnas rotas, un arco y tentáculos que salen del mar. Lleva lo de los Divinos: **halo doble** que gira sobre la cabeza, una **columna de luz verde** ancha desde el cielo (`Beam`), purpurina (ritmo 150), una **onda de choque cada 3 s**, **4 anillos de energía** verdes y morados (`Ring`) y **3 luces potentes** (`PointLight` de radio 24, un `SpotLight` hacia arriba y otro hacia el bicho). Sus efectos: niebla verde (ritmo 200), gotas (ritmo 150), runas en órbita (ritmo 30), burbujas (ritmo 150), tinta (ritmo 80), relámpagos verdes (ritmo 5), ojos que se abren en el aire (ritmo 5), polvo abisal (ritmo 100), destellos, distorsión, tentáculos de humo (ritmo 40) y anillos. **Animaciones:** las aletas delanteras son `Arm`, las alas `Wing` y tiene `NoWander`. `GlowMove "flare"`: **los tentáculos se agitan y las runas brillan** (runas con `GlowColor`, `GlowFx`). `WingBurst`: **abre las alas** (`BurstFx`, `BurstLight`). `Breach`: **se hunde y emerge de las ruinas** (`DiveFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.CthulhuPlesiosaurio` → `Models.Bichos["165"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las alas, la cabeza, los tentáculos, las aletas, la cola y los anillos se mueven, y las runas se iluminan. Sin errores en la consola.
- **Notas:** el temblor de cámara y la aparición épica de los Divinos siguen pendientes en los scripts del juego. El siguiente es el 166 (Coloso Fracturado); su hoja ya se ha pedido.

## 2026-11-02 · bbogatell (Claude) · Bicho 164 · Llama Nocturna (Divino), hecho desde cero y muy épico

- **Qué:** Divino **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 29 studs y tiene 533 piezas. Es un **espinosaurio colosal negro carbón** con **armadura de hueso oscuro** y **runas moradas** de neón por todo el cuerpo. Su **vela gigantesca** está hecha de cuchillas de hueso negro, con **fuego negro y morado oscuro** entre ellas que sube en lenguas de neón. Tiene **ojos ardientes blancos** con llamas encima, la boca de cocodrilo abierta con colmillos y brillo morado, y **garras en llamas** en las patas y los brazos. Está sobre un **altar de piedra negra** de tres pisos con runas, columnas con runas y una **luna negra gigante** detrás, con borde morado y cráteres. Lleva lo de los Divinos: un **halo negro** doble que gira sobre la cabeza, una **columna oscura** ancha desde el cielo (`Beam`), purpurina (ritmo 150), una **onda de choque cada 3 s**, **4 anillos de energía** morados (`Ring`) y **3 luces potentes** (`PointLight` de radio 24, un `SpotLight` hacia arriba y otro hacia el bicho). Sus efectos: fuego oscuro (ritmo 250), sombras (ritmo 150), brasas moradas (ritmo 150), humo (ritmo 120), estrellas negras (ritmo 80), runas (ritmo 20), rayos morados (ritmo 5), ceniza (ritmo 100), almas (ritmo 20), eclipse, niebla oscura, distorsión, chispas y anillos. **Animaciones:** los brazos son `Arm`. `GlowMove "flare"`: **la vela estalla en fuego negro** (llamas con `GlowColor`, `GlowFx`). `Roar`: **ruge y la luna negra se oscurece** (`RoarFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.LlamaNocturna` → `Models.Bichos["164"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cabeza, la mandíbula, los brazos, las patas, la cola y los anillos se mueven, y la vela se ilumina. Sin errores en la consola.
- **Notas:** el temblor de cámara y la aparición épica de los Divinos siguen pendientes en los scripts del juego. El siguiente es el 165 (Cthulhu-Plesiosaurio); su hoja ya se ha pedido.

## 2026-11-02 · bbogatell (Claude) · Bicho 163 · Kitsune-Raptor (Divino), hecho desde cero y muy épico

- **Qué:** Divino **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 27 studs y tiene 533 piezas. Es un **raptor colosal y elegante**, blanco con **marcas rojas**, con **cara de zorro**, orejas altas por dentro rojas, ojos azules y bigotes. Lleva una **máscara kitsune** en la frente. Detrás tiene **nueve colas de fuego gigantes** abiertas en abanico, que pasan de blanco a azul de neón y acaban en **fuego fatuo**. Lleva **adornos de oro**: collar con cascabel, peto con gema, borlas rojas con campanillas, placas en los flancos y tobilleras, y tiene garras de raptor doradas. Está en un **santuario japonés de noche** con suelo de losas, valla roja, escalones, faroles de piedra, **arces rojos** y un **torii rojo flotando** detrás. Lleva lo de los Divinos: **halo doble** que gira sobre la cabeza, **columna de luz** ancha desde el cielo (`Beam`), **partículas arcoíris** (ritmo 150), **onda de choque cada 3 s**, **4 anillos de energía** azules y dorados (`Ring`) y **3 luces potentes** (`PointLight` de radio 24, un `SpotLight` hacia arriba y otro hacia el bicho). Sus efectos: **fuego fatuo azul en cada cola** (9 emisores, ritmo 80 cada uno), pétalos (ritmo 150), destellos (ritmo 100), farolillos (ritmo 10), hojas de arce (ritmo 60), estrellas (ritmo 80), niebla espiritual (ritmo 60) y anillos. **Animaciones:** las cuatro patas son `Leg` y las nueve colas `Tail`. `GlowMove "flare"`: **las nueve colas se encienden y lanzan fuego fatuo** (`GlowColor`, `GlowFx`). `Whirl`: **salta y gira sobre sí mismo con las colas** (`WhirlFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.KitsuneRaptor` → `Models.Bichos["163"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las colas se mueven hasta 42 studs en el giro, la cabeza, las patas y los anillos también se mueven, y las colas se iluminan. Sin errores en la consola.
- **Notas:** el temblor de cámara y la aparición épica de los Divinos siguen pendientes en los scripts del juego. El siguiente es el 164 (Llama Nocturna); su hoja ya se ha pedido.

## 2026-11-02 · bbogatell (Claude) · Bicho 162 · Archidemonio Rex (Divino), hecho desde cero y muy épico

- **Qué:** Divino **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 28 studs y tiene 606 piezas. Es un **T-Rex colosal infernal negro y rojo** con **armadura de obsidiana** recorrida por vetas de lava, pinchos en el lomo y la cola, y **calaveras** en el pecho, los hombros y los muslos. Tiene **cuatro cuernos de demonio retorcidos**: dos grandes enroscados como de carnero y dos rectos con la punta de lava. Lleva una **corona de fuego**, ojos amarillos de fuego y la boca abierta llena de fuego. Sus **alas de murciélago gigantes** tienen la membrana roja con venas de lava y **desgarros**. En las patas lleva grilletes con **cadenas rotas** plateadas, y otra cadena le cruza el pecho. Está en el **infierno**, con suelo de obsidiana, grietas de lava, rocas con pinchos, calaveras y un **trono de lava** detrás con agujas, chorros de lava y una puerta de fuego. Lleva lo de los Divinos: un **halo doble de fuego** que gira sobre la cabeza, una **columna de fuego** ancha desde el cielo (`Beam`), purpurina infernal (ritmo 150, en lugar del arcoíris), una **onda de choque cada 3 s**, **4 anillos de energía** rojos (`Ring`) y **3 luces potentes** (`PointLight` de radio 24, un `SpotLight` hacia arriba y otro hacia el bicho). Sus efectos: fuego infernal (ritmo 250), humo negro (ritmo 150), brasas (ritmo 200), ceniza (ritmo 120), chispas (ritmo 150), calaveras de fuego (ritmo 10), lava (ritmo 80), relámpagos rojos (ritmo 5), almas (ritmo 20), llamas del trono (ritmo 100), calor ondulante, runas infernales, las grietas de lava y anillos rojos. **Animaciones:** los brazos son `Arm` y las alas `Wing`. `FireBreath`: **abre las alas y lanza un torrente de fuego** (`FlameFx`). `Roar`: **ruge y el trono de lava estalla** (`RoarFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.ArchidemonioRex` → `Models.Bichos["162"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las alas, la cabeza, la mandíbula, los brazos, las patas, la cola, el halo y los anillos se mueven. Sin errores en la consola.
- **Notas:** igual que en el 161, el temblor de cámara y la aparición épica de los Divinos siguen pendientes en los scripts del juego. El siguiente es el 163 (Kitsune-Raptor); su hoja ya se ha pedido.

## 2026-11-02 · bbogatell (Claude) · Bicho 161 · Unicornio-Ceratops (Divino), hecho desde cero y muy épico

- **Qué:** el primer **Divino**, **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 26,4 studs y tiene 655 piezas. Es un **ceratopsio colosal y majestuoso blanco perla alzado sobre las patas traseras**, con las delanteras levantadas. Tiene un **único cuerno gigantesco en espiral** de dos hebras retorcidas, una de oro y otra de cristal. La **gola es una vidriera de catedral**: dos coronas de cristales de colores de neón con plomos dorados, rosetones y un borde de perlas de oro. Lleva una **crin arcoíris en llamas** por el cuello, **armadura de placas de oro con gemas** de colores y **alas de luz** de plumas arcoíris de neón. Está sobre un **templo celestial** de mármol y oro encima de las nubes, con escalones, columnas con capiteles dorados y gemas. Lleva lo de los Divinos: un **halo doble** que gira sobre la cabeza, una **columna de luz** ancha desde el cielo (`Beam`), **partículas arcoíris** (ritmo 150), una **onda de choque cada 3 s**, **4 anillos de energía** arcoíris (`Ring`) y **3 luces potentes** (`PointLight` de radio 24, un `SpotLight` hacia arriba y otro hacia el bicho). Sus efectos: estela arcoíris (ritmo 200), estrellas (ritmo 150), purpurina dorada (ritmo 150), destellos de la vidriera (ritmo 100), rayos del cuerno, nubes (ritmo 40), plumas de luz (ritmo 60), corazones (ritmo 20), mariposas de luz (ritmo 30), polvo de diamante (ritmo 100), cometas (ritmo 5), arcoíris, notas celestiales (ritmo 10), orbes (ritmo 40) y anillos. **Animaciones:** las patas delanteras son `Arm` y las alas `Wing`. `Uncoil`: **el cuerno lanza un rayo arcoíris** (partes `CosmicBeam`, `BeamFx`). `WingBurst`: **abre las alas de luz y relincha** (`BurstFx`, `BurstLight`).
- **Dónde:** `ServerStorage.CreatureBuilders.UnicornioCeratops` → `Models.Bichos["161"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las alas, las patas, la cabeza, el halo y los anillos se mueven, y el rayo arcoíris se ve (96 muestras visibles). Sin errores en la consola.
- **Notas:** el documento pide además para los Divinos un **temblor de cámara** cuando un jugador se acerca a menos de 15 studs y una **aparición épica** al salir del fósil. El juego todavía no hace ninguna de las dos cosas: son cambios en los scripts del juego, no en el modelo, y quedan pendientes. El siguiente es el 162 (Archidemonio Rex); su hoja ya se ha pedido.

## 2026-11-02 · bbogatell (Claude) · Bicho 160 · Gigantosaurio Esqueleto (Eterno), hecho desde cero y muy épico

- **Qué:** el último Eterno y el mayor, **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 26 studs y tiene 449 piezas. Es el **esqueleto gigantesco de un giganotosaurio en pose de rugido**. Tiene los huesos blancos con grietas: fémures y tibias con nudos, pelvis, columna con espinas altas, costillar enorme y una cola larga con espinas y chevrones. Arde **fuego naranja de neón** dentro del cráneo, de la caja torácica (con un corazón de fuego) y de la cola. El cráneo (×1,3) tiene la boca abierta con colmillos, **ojos rojos de neón** y una **corona de púas de hueso negro**. Lleva **cadenas rotas** enrolladas al cuerpo y colgando. Está en un **campo de batalla de roca negra con grietas de lava** que brillan. Lleva lo de los Eternos: **3 anillos de energía** naranjas (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, `Beam` de luz vertical desde el pecho al cielo y **2 luces** (`PointLight` de radio 16 en el pecho y `SpotLight` hacia arriba). Sus efectos: fuego del cráneo (ritmo 150), fuego del pecho (ritmo 120), ceniza (ritmo 100), brasas (ritmo 100), humo (ritmo 80), polvo de hueso (ritmo 60), almas (ritmo 20), rocas (ritmo 20), relámpagos (ritmo 3), temblor, las grietas de lava y anillos naranjas. **Animaciones:** los brazos son `Arm`. `FireBreath`: **ruge y escupe fuego** (`FlameFx`). `Stomp`: **pisa fuerte y abre grietas de lava** (`StompFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.GigantosaurioEsqueleto` → `Models.Bichos["160"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cabeza, la mandíbula, los brazos, las patas, la cola y los anillos se mueven. Sin errores en la consola.
- **Notas:** con este se acaban los Eternos. El siguiente es el 161 (Unicornio-Ceratops), el primer **Divino**; su hoja ya se ha pedido. Los Divinos piden además temblor de cámara cerca y una aparición épica al abrir el fósil, que habrá que ver si el juego ya lo hace.

## 2026-11-02 · bbogatell (Claude) · Bicho 159 · Experimento #010 Dragón Rosa (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 24 studs y tiene 454 piezas. Es un **dragón-raptor colosal rosa chicle**. Lleva **armadura biomecánica** blanca y plateada: placas, tornillos, pistones en las rodillas y costillas de metal. En el lomo tiene **5 tubos de laboratorio de cristal** con **líquido rosa de neón** y cables. En el cuello lleva un **collar** blanco con remaches y una chapa que pone **«#010»**. Tiene **alas de membrana gigantes** con dedos plateados y una cola con pinchos blancos. La cabeza (×1,25) tiene la boca abierta, cuernos blancos y ojos rosas. Está en un **laboratorio futurista** con suelo de placas, borde de bandas de peligro amarillas y negras, cápsulas rotas que pierden líquido rosa, consolas con pantallas y luces de alarma. Lleva lo de los Eternos: **3 anillos de energía** rosas (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, `Beam` de luz vertical desde el pecho al cielo y **2 luces** (`PointLight` de radio 16 en los tubos y `SpotLight` hacia arriba). Sus efectos: burbujas rosa (ritmo 120), chispas (ritmo 100), vapor (ritmo 80), corazones (ritmo 20), destellos (ritmo 100), rayos (ritmo 5), líquido que gotea (ritmo 40), humo (ritmo 40), alarmas pulsantes, estrellas (ritmo 60) y anillos rosa. **Animaciones:** los brazos son `Arm` y las alas `Wing`. `FireBreath`: **los tubos se cargan y lanza fuego rosa** (`FlameFx`). `WingBurst`: **abre las alas gigantes y ruge** (`BurstFx`, `BurstLight`).
- **Dónde:** `ServerStorage.CreatureBuilders.DragonRosa010` → `Models.Bichos["159"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las alas, la cabeza, la mandíbula, los brazos, las patas, la cola y los anillos se mueven. Sin errores en la consola.
- **Notas:** el número «#010» del collar es un `SurfaceGui` con un `TextLabel`. El siguiente es el 160 (Gigantosaurio Esqueleto); su hoja ya se ha pedido.

## 2026-11-02 · bbogatell (Claude) · Bicho 158 · Dunkleosteus Esqueleto (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 21 studs y tiene 360 piezas. Es un **pez acorazado colosal de solo huesos y placas**. La cabeza (×1,2) es de armadura gris oscuro cubierta de placas de hueso blancas, con la **mandíbula enorme abierta** llena de cuchillas de hueso y **ojos de fuego azul**. Por dentro de la cabeza, del costillar y de la cola arde **fuego fantasma azul de neón**. El cuerpo es una columna de vértebras con espinas, costillas y un núcleo de fuego; tiene aletas pectorales de radios de hueso y una cola de radios. Lleva **cadenas de ancla oxidadas** enrolladas alrededor que bajan hasta el ancla de un **barco hundido** en el fondo del mar. Lleva lo de los Eternos: **3 anillos de energía** azules (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, `Beam` de luz vertical desde el lomo al cielo y **2 luces** (`PointLight` de radio 16 y `SpotLight` hacia arriba). Sus efectos: fuego azul (ritmo 150), burbujas (ritmo 100), polvo de hueso (ritmo 80), almas (ritmo 20), niebla (ritmo 60), chispas de la mandíbula (ritmo 40), destellos (ritmo 60), corriente (ritmo 60), relámpagos (ritmo 2) y anillos azules. **Animaciones:** nada flotando (`Float`), las aletas pectorales son `Wing` y tiene `NoWander`. `Chomp`: **cierra la mandíbula de golpe soltando chispas** (`ChompFx`). `Charge`: **embiste hacia delante arrastrando las cadenas** (`ChargeFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.DunkleosteusEsqueleto` → `Models.Bichos["158"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la mandíbula, la cabeza, las aletas, la cola y los anillos se mueven. Sin errores en la consola.
- **Notas:** el siguiente es el 159 (Experimento #010 Dragón Rosa); su hoja ya se ha pedido.

## 2026-11-02 · bbogatell (Claude) · Bicho 157 · Archelon Terra Luminoso (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 23 studs y tiene 398 piezas. Es una **tortuga marina colosal de piel turquesa**. Su caparazón es de cristal, con escudos hexagonales y bordes de neón cian, y lleva encima una **isla de cristal brillante**. La isla tiene **montañas** de agujas de cristal cian que suben hacia el centro y, en la cima, un **templo de cristal** de torres blancas y cian alrededor de una aguja central con un orbe. Alrededor hay **árboles de cristal rosa** y una **cascada de luz** cian y blanca que cae del caparazón al mar. La tortuga tiene aletas grandes con cristales, ojos cian y la cabeza con cristal (×1,2). Está en un **mar de noche brillante** con olas cian y cristales. Lleva lo de los Eternos: **3 anillos de energía** cian y rosa (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, `Beam` de luz vertical desde la cima del templo al cielo y **2 luces** (`PointLight` de radio 16 y `SpotLight` hacia arriba). Sus efectos: cascada de luz (ritmo 120), destellos de cristal (ritmo 150), mariposas de luz (ritmo 30), polvo brillante (ritmo 100), orbes (ritmo 40), pájaros de cristal (ritmo 5), arcoíris, burbujas (ritmo 60), rayos, niebla brillante y anillos cian. **Animaciones:** las aletas son `Leg`. `GlowMove "flare"`: **los cristales de la isla se encienden** (`GlowColor`, `GlowFx`). `Charge`: **nada hacia delante y la cascada de luz estalla** (`ChargeFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.ArchelonLuminoso` → `Models.Bichos["157"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cabeza, las aletas, la cola y los anillos se mueven, y los cristales se iluminan. Sin errores en la consola.
- **Notas:** el siguiente es el 158 (Dunkleosteus Esqueleto); su hoja ya se ha pedido.

## 2026-11-02 · bbogatell (Claude) · Bicho 156 · Aguijón Terrible (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 22,6 studs y tiene 453 piezas. Es un **euriptérido colosal de caparazón negro y morado** con **blindaje en capas**: anillos solapados con borde morado de neón y pinchos en los lados y en el lomo. Tiene un **escudo de cabeza ancho** con crestas, **ojos magenta** rasgados y quelíceros que brillan. Lleva **pinzas enormes con pinchos**, con dedos de punta magenta y bordes dentados, tres pares de patas con pinchos y articulaciones magenta, y patas-remo detrás. La **cola levantada** tiene juntas magenta y acaba en un **aguijón gigantesco de neón magenta** del que **gotea energía**. Está en un **fondo marino oscuro** con corales negros de puntas brillantes y grietas magenta. Lleva lo de los Eternos: **3 anillos de energía** magenta (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, `Beam` de luz vertical desde el lomo al cielo y **2 luces** (`PointLight` de radio 16 en el aguijón y `SpotLight` hacia arriba). Sus efectos: gotas de energía (ritmo 100), chispas (ritmo 100), rayos del aguijón (ritmo 5), destellos (ritmo 80), burbujas (ritmo 60), vapor (ritmo 60), polvo (ritmo 60), zarpazos de pinza (ritmo 2), niebla y anillos magenta. **Animaciones:** las pinzas son `Arm`. `ArmRaise`: **golpea con las dos pinzas a la vez**. `Uncoil`: **el aguijón se carga y dispara un rayo magenta** (partes `CosmicBeam` en la cola, `BeamFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.AguijonTerrible` → `Models.Bichos["156"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las pinzas, las patas, la cola y los anillos se mueven, y el rayo magenta se ve (50 muestras visibles). Sin errores en la consola.
- **Notas:** el siguiente es el 157 (Archelon Terra Luminoso); su hoja ya se ha pedido.

## 2026-11-02 · bbogatell (Claude) · Bicho 155 · Equinoccio (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 25 studs y tiene 469 piezas. Es un **braquiosaurio colosal partido por la mitad a lo largo**, con una costura de luz blanca. **Una mitad es de día**: ladrillos dorados con soles de neón. **La otra es de noche**: ladrillos azul noche con estrellas y constelaciones. Tiene un ojo de sol y otro de luna. Alrededor del cuello orbitan un **sol gigante amarillo de neón** con rayos, nubes y pájaros por el lado de día, y una **luna creciente blanca de neón** con estrellas por el de noche. El suelo también está partido: **pradera de día** con árboles y una cascada, y **roca de noche** con cristales y estrellas que brillan. Lleva lo de los Eternos: **3 anillos de energía** dorados y azul (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, `Beam` de luz vertical desde el pecho al cielo y **2 luces** (`PointLight` de radio 16 en el sol y `SpotLight` hacia arriba). Sus efectos: rayos de sol (ritmo 100), estrellas (ritmo 100), nubes (ritmo 40), pájaros (ritmo 5), polvo dorado (ritmo 80), polvo plateado (ritmo 80), cometas (ritmo 5), destellos (ritmo 80), auroras (ritmo 20), eclipse pulsante, niebla y anillos dorado y azul. **Animaciones:** el sol, la luna, las nubes y los pájaros son `Ring` con `RingFollow "body"`. `Uncoil`: **el sol y la luna giran muy rápido alrededor y hacen un eclipse** (`BeamFx`). `Rear`: **se alza sobre las patas traseras y pisa** (`StompFx`, `QuakeFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.Equinoccio` → `Models.Bichos["155"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cabeza, las patas, la cola, el sol, la luna y los anillos se mueven. Sin errores en la consola.
- **Notas:** el siguiente es el 156 (Aguijón Terrible); su hoja ya se ha pedido.

## 2026-11-02 · bbogatell (Claude) · Bicho 154 · Plesio Eléctrico Luminoso (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 23 studs y tiene 400 piezas. Es un **plesiosaurio colosal hecho de pura electricidad**. Tiene el cuerpo semitransparente de **neón amarillo eléctrico** con una rejilla de barras brillantes y el **contorno formado por rayos** en zigzag. El cuello es largo y alzado, y la cabeza (×1,3) tiene la boca abierta con dientes de luz y ojos blancos. Tiene aletas de energía y un **núcleo de energía blanco** en el pecho del que salen rayos. Está sobre una **isla de roca en un lago oscuro de noche**, con grietas y reflejos amarillos en el agua. Lleva lo de los Eternos: **3 anillos de energía** amarillos (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, `Beam` de luz vertical desde el pecho al cielo y **2 luces** (`PointLight` de radio 16 en el núcleo y `SpotLight` hacia arriba). Sus efectos: **rayos constantes** (3 `Beam` curvos entre el cuello y el cuerpo), chispas (ritmo 150), arcos eléctricos (ritmo 10), destellos (ritmo 100), plasma (ritmo 80), burbujas (ritmo 60), humo (ritmo 40), una tormenta pequeña encima (ritmo 3), estrellas (ritmo 60) y anillos amarillos. **Animaciones:** las aletas delanteras son `Arm` y tiene `NoWander`. `Uncoil`: **el núcleo se carga y lanza un rayo enorme** (partes `CosmicBeam` en la boca, `BeamFx`). `Breach`: **salta del lago soltando descargas** (`DiveFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.PlesioLuminoso` → `Models.Bichos["154"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el cuerpo, la cabeza, las aletas, la cola y los anillos se mueven, y el rayo se ve (64 muestras visibles). Sin errores en la consola.
- **Notas:** el siguiente es el 155 (Equinoccio); su hoja ya se ha pedido.

## 2026-11-02 · bbogatell (Claude) · Bicho 153 · Mantis Jurásica Nuclear (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 22 studs y tiene 409 piezas. Es una **mantis religiosa colosal verde lima**, de pie y amenazante, con las **guadañas gigantes de acero plateado** alzadas por encima de la cabeza. Las guadañas son curvas, con el filo de neón, dientes y púas en los fémures. Tiene el **abdomen brillando como un reactor** verde de neón, con bandas de blindaje y respiraderos, y un núcleo también en el pecho. En el tórax lleva **placas de blindaje** grises con remaches. Tiene cuatro patas articuladas, **alas traslúcidas** con venas de neón plegadas sobre el lomo y una **cabeza triangular** con enormes **ojos rojos**, antenas largas, palpos y mandíbulas. Está en las **ruinas de un laboratorio nuclear**: suelo de placas de metal, charcos verdes radiactivos, **barriles amarillos** con símbolo de radiación, tuberías con válvulas y torres de refrigeración rotas. Lleva lo de los Eternos: **3 anillos de energía** verdes (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, `Beam` de luz vertical desde el pecho al cielo y **2 luces** (`PointLight` de radio 16 en el reactor y `SpotLight` hacia arriba). Sus efectos: radiación (ritmo 150), rayos (ritmo 5), chispas (ritmo 100), vapor (ritmo 80), burbujas (ritmo 60), destellos (ritmo 80), cortes de guadaña (ritmo 2), esporas (ritmo 60), humo verde (ritmo 60), distorsión y anillos verdes. **Animaciones:** las guadañas son `Arm`, las patas `Leg` y las alas `Wing`. `ArmRaise` con `ArmStyle "swipe"`: **da un tajo doble con las guadañas** (`SwipeFx`). `GlowMove "flare"`: **el reactor del abdomen se sobrecarga y explota en luz** (`GlowColor`, `GlowFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.MantisNuclear` → `Models.Bichos["153"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las guadañas, las patas, las alas, la cabeza y los anillos se mueven, y el reactor se ilumina. Sin errores en la consola.
- **Notas:** una cuchilla salía en posición NaN (un vector de longitud cero) y rompía el tamaño del modelo; se ha corregido. El siguiente es el 154 (Plesio Eléctrico Luminoso); su hoja ya se ha pedido.

## 2026-10-30 · seguo970 (Claude) · Bicho 152 · Diplodocus Esqueleto Jinete (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT, sin sonidos. Mide 24 studs y tiene 638 piezas.
  - **Esqueleto:** **esqueleto colosal de diplodocus** de huesos blancos: vértebras una a una, costillar completo, pelvis, omóplatos y patas de hueso.
  - **Armadura:** **armadura negra** con púas en los muslos, grebas con brillo verde y gualdrapa con borde de neón verde.
  - **Cuello y cola:** el cuello es largo y lleva collares de armadura. La cola es larga y tiene púas.
  - **Cráneo (×1,45):** lleva yelmo negro con cuernos y **ojos de neón verde**.
  - **Estandartes:** **estandartes verdes con calaveras** en mástiles, en los costados y en el cuello.
  - **Jinete:** lo monta un **esqueleto de raptor caballero** con armadura negra, capa verde, yelmo con penacho de neón y escudo. Levanta una **lanza gigante con punta de neón verde** y un estandarte.
  - **Pedestal:** está sobre un **cementerio antiguo** con lápidas, cruces, velas encendidas, losas y una verja de hierro.
  - **Lo de los Eternos:** **3 anillos de energía** verdes (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, un `Beam` de luz al cielo y **2 luces** (`PointLight` de radio 16 y `SpotLight` hacia arriba).
  - **Efectos:** fuego verde fantasma (en el lomo y en la punta de la lanza), niebla (ritmo 100), polvo de hueso (ritmo 80), almas que suben (ritmo 20), destellos verdes (ritmo 60), cuervos (ritmo 5), ceniza (ritmo 60), relámpagos verdes (ritmo 2), anillos verdes y susurros.
  - **Animaciones:**
    - Las patas son de cuadrúpedo, con las delanteras `FrontLeg`. Tiene `NoWander`.
    - `ArmRaise`: el brazo del jinete (`Arm`) **alza la lanza**.
    - `Charge`: **el jinete carga con la lanza**, con ráfagas de fuego verde (`ChargeFx`, `StompFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.DiplodocusJinete` → `Models.Bichos["152"]`. Docs: `BICHOS_DINOSAURIOS.md` y `GUIA_BICHOS.md`.
- **Probado:** en Play en la base:
  - La lanza se mueve 7 studs, la cabeza 8,7 y el cuerpo 3,8 en la carga.
  - Las patas, los anillos y el parpadeo funcionan.
  - Sin errores en la consola.
  - Después se engordaron el cuello y el cráneo, que solo se ha mirado en Edit.
- **Notas:** fichas con la cuenta «User» de ChatGPT. La del 153 (Mantis Jurásica Nuclear) ya está pedida.

## 2026-10-30 · seguo970 (Claude) · Bicho 151 · Pegasaurio (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT, sin sonidos. Mide 24,6 studs y tiene 981 piezas.
  - **Cuerpo:** **saurópodo esbelto y colosal** de bloques blanco perla.
  - **Alas:** **alas de pegaso inmensas** abiertas, hechas de 5 filas de plumas blancas con **bordes dorados** y plumas doradas encima del brazo del ala.
  - **Cuello:** cuello largo con **crin blanca y azul cielo** que cae por detrás.
  - **Armadura:** **armadura celestial dorada** (peto con gema azul, placas laterales, anillos en cuello, patas y cola) y **pezuñas de oro**.
  - **Cabeza (×1,3):** cresta dorada, gema, mechones de crin y ojos azules, con un **halo de luz** encima.
  - **Pedestal:** está sobre una **nube** con un suelo de mármol con borde dorado y **columnas griegas**.
  - **Lo de los Eternos:** **3 anillos de energía** dorados (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, un `Beam` de luz al cielo y **2 luces** (`PointLight` de radio 16 y `SpotLight` hacia arriba).
  - **Efectos:** nubes (ritmo 80), plumas (ritmo 100), arcoíris (ritmo 30), destellos dorados (ritmo 100), estrellas (ritmo 60), rayos celestiales, viento (ritmo 60), purpurina arcoíris (ritmo 80), notas de arpa (ritmo 5), anillos dorados y halo de luz.
  - **Animaciones:**
    - Las alas son `Wing` y baten despacio. Las patas son de cuadrúpedo, con las delanteras `FrontLeg`. Tiene `NoWander`.
    - `TakeOff`: **bate las alas y alza el vuelo**, con una ráfaga de plumas y destellos (`TakeOffFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.Pegasaurio` → `Models.Bichos["151"]`. Docs: `BICHOS_DINOSAURIOS.md` y `GUIA_BICHOS.md`.
- **Probado:** en Play en la base:
  - Las alas se mueven 7,6 studs, la cabeza 8,8 y el cuerpo sube 4,3 al alzar el vuelo.
  - Parpadea.
  - Sin errores en la consola.
- **Notas:** la ficha de este bicho salió con la cuenta «Seguo Si» antes de que se le acabaran las imágenes. El 152 (Diplodocus Esqueleto Jinete) necesita otra cuenta.

## 2026-10-30 · seguo970 (Claude) · Bicho 150 · Gigantosaurio Titán (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT, sin sonidos. Mide 24,4 studs y tiene 1.010 piezas.
  - **Cuerpo:** **giganotosaurio colosal de bloques de piedra gris** partidos por **vetas de lava de neón naranja**.
  - **Lomo:** lleva una **cordillera de montañas** de picos de roca, con cumbres de lava y lava que baja por los lados.
  - **Detalles:** tiene una **cicatriz blanca de zarpazo** en el costado, **cadenas oxidadas rotas** cruzando el pecho y colgando de los brazos (con grilletes), y **garras de piedra**.
  - **Cabeza:** la cabeza ruge con dientes blancos y ojos de lava.
  - **Pedestal:** está sobre una **roca volcánica con ríos de lava** que caen por los lados.
  - **Lo de los Eternos:** **3 anillos de energía** naranjas (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, un `Beam` de luz al cielo y **2 luces** (`PointLight` de radio 16 y `SpotLight` hacia arriba).
  - **Efectos:** temblor (ritmo 100), rocas que caen (ritmo 30), lava de los picos (ritmo 80), humo (ritmo 80), ceniza (ritmo 60), brasas (ritmo 80), chispas (ritmo 60), polvo (ritmo 100), rugido, grietas brillantes en el suelo, anillos naranjas y relámpagos (ritmo 2).
  - **Animaciones:**
    - Los brazos son `Arm` y tiene `NoWander`.
    - `Stomp`: **levanta una pata y pisa haciendo temblar el suelo** (`StompFx`).
    - `Roar`: **ruge** (`RoarFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.GigantosaurioTitan` → `Models.Bichos["150"]`. Docs: `BICHOS_DINOSAURIOS.md` y `GUIA_BICHOS.md`.
- **Probado:** en Play en la base:
  - La cabeza se mueve 7,6 studs, el pie 2 (pisotón) y los anillos giran.
  - La cola se balancea y parpadea.
  - Sin errores en la consola.
- **Notas:**
  - Se ha bajado un poco la luz naranja, que teñía de rojo el cuerpo.
  - La ficha del 151 (Pegasaurio) ya está pedida.

## 2026-10-30 · seguo970 (Claude) · Bicho 149 · Rinoceronte Lanudo Oso (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT, sin sonidos. Mide 23,4 studs y tiene 991 piezas.
  - **Cuerpo:** **rinoceronte lanudo colosal con cuerpo de oso**, **de pie sobre las patas traseras y rugiendo**. Es de pelo marrón rojizo hecho de cientos de bloques sueltos, con la barriga y el morro color canela.
  - **Cabeza (×1,35):** morro de rinoceronte con un **cuerno de hueso gigante y curvo** y otro más pequeño detrás, **ojos azules brillantes** y la boca abierta con colmillos y lengua.
  - **Brazos y patas:** **armadura de cristales de hielo** en los dos hombros y **garras de oso negras enormes** en las manos y los pies.
  - **Pedestal:** está sobre un **glaciar** de bloques de hielo con nieve y carámbanos.
  - **Lo de los Eternos:** **3 anillos de energía** blancos y azules (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, un `Beam` de luz del pecho al cielo y **2 luces** (`PointLight` de radio 16 y `SpotLight` hacia arriba).
  - **Efectos:** nieve (ritmo 120), aliento helado (ritmo 80), escarcha (ritmo 60), ventisca (ritmo 100), piedras de hielo (ritmo 20), rugido, destellos (ritmo 60), temblor al pisar (ritmo 60), carámbanos que caen (ritmo 10), anillos blancos y niebla (ritmo 60).
  - **Animaciones:**
    - Los brazos son `Arm` y tiene `NoWander`.
    - `ArmRaise` con `ArmStyle "swipe"`: **da un doble zarpazo enorme** (`SwipeFx`).
    - `Roar`: **ruge** con aliento helado (`RoarFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.RinoLanudoOso` → `Models.Bichos["149"]`. Docs: `BICHOS_DINOSAURIOS.md` y `GUIA_BICHOS.md`.
- **Probado:** en Play en la base:
  - El zarpazo mueve la garra 12,4 studs y la cabeza 7,5.
  - La mandíbula se abre al rugir, parpadea y los anillos giran.
  - Sin errores en la consola.
- **Notas:**
  - Las fichas ahora se piden con la cuenta «Seguo Si» de ChatGPT, porque la otra se quedó sin imágenes.
  - La del 150 (Gigantosaurio Titán) ya está pedida.

## 2026-10-29 · seguo970 (Claude) · Bicho 148 · Titanoboa del Vacío (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT, sin sonidos. Mide 22 studs y tiene 1.140 piezas.
  - **Cuerpo:** es una **titanoboa colosal de escamas negras** en bloques, con **constelaciones** (puntos dorados, estrellitas blancas de neón y líneas entre ellas) y **bordes de neón morado** por debajo.
  - **Postura:** sube **enroscada en espiral** desde una **roca flotante del vacío**, con cristales morados, musgo dorado y rocas flotando alrededor.
  - **Portales:** su cuerpo atraviesa **4 portales de neón morado** que **giran** (`Ring`), con el vacío oscuro dentro.
  - **Cabeza (×1,4):** de cobra, con capucha de bordes morados, la **boca abierta**, colmillos, **lengua bífida rosa** y **ojos morados brillantes**. Lleva una **corona de estrellas doradas** con una **gran estrella blanca** encima.
  - **Lo de los Eternos:** **3 anillos de energía** morados (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, un `Beam` de luz desde la roca al cielo y **2 luces** (`PointLight` de radio 16 y `SpotLight` hacia arriba).
  - **Efectos:** portales girando (ritmo 80), estrellas (ritmo 120), polvo cósmico (ritmo 100), nebulosa (ritmo 40), destellos (ritmo 80), cometas (ritmo 5), escamas brillantes (ritmo 40), distorsión, siseo (anillos que salen de la boca), anillos morados y niebla del vacío (ritmo 60).
  - **Animaciones:**
    - Tiene `NoWander`.
    - `Phase`: **se desvanece dentro de un portal y sale de golpe** lanzándose con la boca abierta (`PhaseFx`).
    - `Chew`: **saca la lengua**, que es una pieza `Snack`.
- **Dónde:** `ServerStorage.CreatureBuilders.TitanoboaVacio` → `Models.Bichos["148"]`. Docs: `BICHOS_DINOSAURIOS.md` y `GUIA_BICHOS.md`.
- **Probado:** en Play en la base:
  - La cabeza se mueve 8,2 studs con la embestida, los portales giran y los anillos se mueven.
  - Parpadea, saca la lengua y se desvanece (95 %).
  - Sin errores en la consola.
- **Notas:** la ficha del 149 (Rinoceronte Lanudo Oso) ya está pedida en el mismo chat de ChatGPT.

## 2026-10-29 · seguo970 (Claude) · Bicho 147 · Gigantopithecus Rey (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT, sin sonidos. Mide 22,6 studs y tiene 1.231 piezas.
  - **Cuerpo:** es un **gigantopithecus colosal de pie**, de pelo marrón oscuro hecho de cientos de bloques de pelo sueltos. Tiene la **cara, el pecho (pectorales y abdominales), las manos y los pies grises**, brazos enormes y un pecho ancho.
  - **Cabeza (×1,25):** cejas marcadas, colmillos y ojos ámbar, con una **corona de huesos de dinosaurio** sobre una banda de oro con gemas.
  - **Ropa y adornos:** lleva una **capa roja** de escamas por la espalda con **cuello de piel blanca** y un **broche de oro**. En la palma de la mano izquierda, levantada, sujeta un **T-Rex diminuto** con la boca abierta.
  - **Pedestal:** está sobre unas **ruinas de la selva**: bloques de piedra, **runas de neón dorado**, musgo, helechos, escalones y **lianas que cuelgan y se mueven** (`Tree`).
  - **Lo de los Eternos:** **3 anillos de energía** dorados (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, un `Beam` de luz del pecho al cielo y **2 luces** (`PointLight` de radio 16 y `SpotLight` hacia arriba).
  - **Efectos:** ondas al golpearse el pecho (ritmo 1), runas (ritmo 30), polvo (ritmo 100), hojas de selva (ritmo 80), destellos dorados (ritmo 80), piedras (ritmo 20), rayos de luz (ritmo 3), niebla de selva (ritmo 60), anillos dorados y el rugido.
  - **Animaciones:**
    - Los brazos son patas `FrontLeg` y tiene `NoWander`, porque está sobre su pedestal.
    - `ChestBeat`: **se levanta y se golpea el pecho 6 veces**, con ondas doradas (`BeatFx`), y ruge.
    - `GlowMove "flare"`: **las runas del pedestal y las gemas de la corona se encienden** (`GlowColor`, `GlowFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.GigantopithecusRey` → `Models.Bichos["147"]`. Docs: `BICHOS_DINOSAURIOS.md` y `GUIA_BICHOS.md`.
- **Probado:** en Play en la base:
  - La cabeza se mueve 2,7 studs, el brazo 10 studs (golpe de pecho) y los anillos 13,5.
  - Parpadea y las runas se encienden.
  - Sin errores en la consola.
- **Notas:**
  - Las lianas se mueven muy poco (0,03 studs).
  - La ficha del 148 (Titanoboa del Vacío) ya está pedida en el mismo chat de ChatGPT, de la cuenta de seguo970.

## 2026-10-29 · bbogatell (Claude) · Bicho 146 · Dragón Fracturado (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 23 studs y tiene 688 piezas. Es un **raptor-dragón colosal con alas, de piedra negra**, con el **cuerpo partido en decenas de trozos que flotan separados**. Los trozos tienen bordes rosas y morados y los une **energía de neón rosa**: una columna de energía en el cuerpo y núcleos en cada pata, brazo, ala, cuello y cola. En el pecho brilla un núcleo de energía. Las **alas** son varillas de energía con fragmentos flotando entre ellas. La cabeza (×1,25) está agrietada, con la boca abierta y colmillos rosas, **ojos rosas de neón** y cuernos. Está sobre un **altar de piedra negra roto** con grietas rosas, columnas rotas y fragmentos flotando. Lleva lo de los Eternos: **3 anillos de energía** rosa y morados (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, `Beam` de luz vertical desde el pecho al cielo y **2 luces** (`PointLight` de radio 16 y `SpotLight` hacia arriba). Sus efectos: trozos girando, rayos de energía entre los fragmentos, chispas (ritmo 120), polvo de cristal (ritmo 100), destellos (ritmo 80), humo (ritmo 60), estrellas (ritmo 60), relámpagos (ritmo 3), distorsión y anillos rosa. **Animaciones:** las alas son `Wing` y los brazos `Arm`. `Shatter`: **los trozos se separan y vuelven a juntarse con un estallido** (los fragmentos del cuerpo son partes `Spike`, sus bordes llevan `ShatterGlow`, y hay `ShatterFx` y `ShatterLight`). `Uncoil`: **ruge lanzando un rayo de energía rosa** (partes `CosmicBeam` en la boca, `BeamFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.DragonFracturado` → `Models.Bichos["146"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: los fragmentos (`Spike`) salen disparados y vuelven, las alas, la cabeza, la cola y los anillos se mueven, y el rayo rosa se ve (64 muestras visibles). Sin errores en la consola.
- **Notas:** el siguiente es el 147 (Gigantopithecus Rey); su hoja ya se ha pedido con otra cuenta nueva de ChatGPT.

## 2026-10-29 · bbogatell (Claude) · Bicho 145 · Archelon Terra (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 22 studs y tiene 406 piezas. Es una **tortuga marina colosal** de piel verde agua que nada entre olas. Lleva en el **caparazón de roca** (con escudos marginales y costales) una **isla entera**: playa y hierba, una **montaña** de rocas con matas verdes, **árboles de bloques** en la orilla y en las laderas, una **cascada** azul que cae del monte, pasa por el borde del caparazón y llega al mar, un **templo pequeño blanco y dorado** en la cima con aguja y orbe, y **nubes** girando alrededor de la cumbre. Tiene cabeza con pico, aletas grandes y una cola corta. Lleva lo de los Eternos: **3 anillos de energía** verdes (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, `Beam` de luz vertical desde la cima del templo al cielo y **2 luces** (`PointLight` de radio 16 en el templo y `SpotLight` hacia arriba). Sus efectos: cascada (ritmo 120), niebla de la cascada (ritmo 60), pájaros (ritmo 10), hojas (ritmo 60), mariposas (ritmo 20), nubes (ritmo 20), burbujas (ritmo 60), destellos (ritmo 60), arcoíris de la cascada, luz del templo y anillos verdes. **Animaciones:** las aletas son `Leg` y las nubes son `Ring` con `RingFollow "body"`. `GlowMove "flare"`: **el templo se ilumina y la cascada brilla** (`GlowColor`, `GlowFx`). `Stomp`: **da un paso enorme que hace temblar la isla** (`StompFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.ArchelonTerra` → `Models.Bichos["145"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cabeza, las aletas, la cola, las nubes y los anillos se mueven, y el templo y la cascada se iluminan. Sin errores en la consola.
- **Notas:** el siguiente es el 146 (Dragón Fracturado); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 144 · Oni-Rex (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 23 studs y tiene 585 piezas. Es un **T-Rex colosal rojo oni** con **armadura samurái en capas**: láminas negras atadas con cordón rojo y borde dorado, hombreras (sode), faldones en los muslos y rodilleras doradas. La cabeza (×1,25) es una **máscara oni gigante** roja y dorada con el ceño fruncido, un **gran cuerno dorado curvo** y dos laterales, **colmillos dorados**, ojos de fuego y la boca encendida. En el cuello lleva la **cuerda sagrada blanca (shimenawa)** con tiras de papel en zigzag. De la cola cuelgan **farolillos de papel naranja de neón**. Está en un **templo japonés en ruinas** con suelo de losas, un torii rojo, cerezos en flor, faroles de piedra y una **katana gigante clavada** en el suelo. Lleva lo de los Eternos: **3 anillos de energía** rojos (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, `Beam` de luz vertical desde el pecho al cielo y **2 luces** (`PointLight` de radio 16 y `SpotLight` hacia arriba). Sus efectos: pétalos de cerezo (ritmo 120), fuego fatuo azul (ritmo 60), brasas (ritmo 80), humo (ritmo 60), destellos dorados (ritmo 80), hojas (ritmo 40), farolillos que suben (ritmo 5), cortes de katana (ritmo 2), relámpagos rojos (ritmo 2), niebla, anillos rojos y kanjis flotantes (marcas rojas). **Animaciones:** los brazos son `Arm`. `GlowMove "flare"`: **la máscara se enciende con fuego** (ojos y boca con `GlowColor`, `GlowFx`). `Roar`: **ruge echando fuego** (`RoarFx`). `TailWhip`: **da un coletazo con los farolillos** mientras salen cortes de energía.
- **Dónde:** `ServerStorage.CreatureBuilders.OniRex` → `Models.Bichos["144"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cabeza, la mandíbula, los brazos, las patas, la cola y los anillos se mueven, y la máscara se ilumina. Sin errores en la consola.
- **Notas:** el siguiente es el 145 (Archelon Terra); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 143 · Devoramundos (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 23,4 studs y tiene 488 piezas. Es una **bestia cósmica colosal con forma de T-Rex**, de roca negra con **bordes de neón morado**, **armadura de asteroides** con grietas moradas, **cuernos de cristal oscuro** en la cabeza, el lomo, la cola y las rodillas, y un núcleo morado en el pecho. Tiene la cabeza (×1,25) con la **boca abierta del todo** y, entre las mandíbulas, un **agujero negro** con horizonte de sucesos y un **disco de acreción de neón naranja** que gira. Alrededor de la cabeza orbitan **6 planetas de colores**, algunos con anillos. El pedestal es un **asteroide flotando en el espacio**, con fisuras brillantes y asteroides alrededor. Lleva lo de los Eternos: **3 anillos de energía** morados (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso gravitatorio** en el suelo cada 4 s, `Beam` de luz vertical desde el pecho al cielo y **2 luces** (`PointLight` de radio 16 y `SpotLight` hacia arriba). Sus efectos: **partículas absorbidas hacia la boca** (velocidad negativa, ritmo 150), disco de acreción (ritmo 100), estrellas (ritmo 100), polvo cósmico (ritmo 80), asteroides (ritmo 20), cometas (ritmo 5), destellos (ritmo 80), nebulosa (ritmo 40), relámpagos morados (ritmo 3), distorsión y anillos morados. **Animaciones:** el disco de acreción y los planetas son `Ring` con `RingFollow "head"`, y los brazos son `Arm`. `GlowMove "bellow"`: **abre la boca y el agujero negro lo absorbe todo** (horizonte y disco con `GlowColor`; `GlowFx` con velocidad negativa). `Roar`: **ruge y hace temblar el espacio** (`RoarFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.Devoramundos` → `Models.Bichos["143"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cabeza, la mandíbula, los brazos, las patas, la cola y los anillos se mueven, y el agujero negro se ilumina. Sin errores en la consola.
- **Notas:** el siguiente es el 144 (Oni-Rex); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 142 · Ptero Lunar Eterno (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 22,4 studs y tiene 420 piezas. Es un **pterosaurio gigante plateado** posado en un **pico de roca lunar lleno de cráteres**. Sobre la cabeza (×1,3) tiene una **luna creciente enorme de neón blanco** en lugar de cresta, además de un pico largo y ojos azules. Las **alas inmensas** son de membrana azul noche, con venas de neón, estrellas y las **fases de la luna grabadas en neón**, de luna llena a creciente fino. Lleva **armadura de plata con estrellas** y una cola fina con punta de diamante. Lleva lo de los Eternos: **3 anillos de energía** plateados (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, `Beam` de luz vertical desde el pecho al cielo y **2 luces** (`PointLight` de radio 16 y `SpotLight` hacia arriba). Sus efectos: polvo de estrellas plateado (ritmo 150), brillo de luna (ritmo 60), estrellas (ritmo 100), cometas (ritmo 5), destellos (ritmo 80), plumas plateadas (ritmo 40), nebulosa azul (ritmo 40), rayos de luna, lunas pequeñas en órbita, anillos plateados y niebla nocturna. **Animaciones:** las alas son `Wing` y tiene `NoWander` porque está posado en el pico. `Uncoil`: **la luna brilla y lanza un rayo de luz lunar** (partes `CosmicBeam`, `BeamFx`). `TakeOff`: **bate las alas y se eleva planeando** (`TakeOffFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.PteroLunar` → `Models.Bichos["142"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las alas se mueven 11,8 studs, la cabeza y los anillos también se mueven, y el rayo lunar se ve (64 muestras visibles). Sin errores en la consola.
- **Notas:** el siguiente es el 143 (Devoramundos); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 141 · Mosasaurio Eterno (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 21,6 studs y tiene 471 piezas. Es **el mosasaurio más grande jamás visto**, **enroscado en espiral** hacia arriba desde el mar. El lomo es azul oscuro, la **barriga blanca** y tiene **líneas laterales de neón azul** y **cicatrices de batalla** rojas. Tiene **aletas enormes** y una **cola de tiburón gigantesca**. La cabeza (×1,2) mira hacia arriba con la **boca abierta del todo**, el interior rosa, **dobles hileras de dientes** arriba y abajo y **ojos dorados**. Alrededor hay **olas congeladas en el aire**, con crestas de espuma. Lleva lo de los Eternos: **3 anillos de energía** azules (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso** en el suelo cada 4 s, `Beam` de luz vertical desde el pecho al cielo y **2 luces** (`PointLight` de radio 16 y `SpotLight` hacia arriba). Sus efectos: olas (ritmo 120), gotas (ritmo 100), espuma (ritmo 80), burbujas (ritmo 80), salpicaduras (ritmo 60), corriente (ritmo 60), destellos (ritmo 60), rayos de luz bajo el agua, peces huyendo (ritmo 10), anillos azules y niebla marina. **Animaciones:** las aletas delanteras son `Arm` y tiene `NoWander`. `Chomp`: **se lanza con un mordisco brutal** (`ChompFx`, `DiveFx`). `TailSlam`: **da un coletazo que levanta una ola gigante** (`SlamFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.MosasaurioEterno` → `Models.Bichos["141"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cola (9,8 studs), la cabeza, la mandíbula, las aletas y los anillos se mueven. Sin errores en la consola.
- **Notas:** el siguiente es el 142 (Ptero Lunar Eterno); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 140 · Pliosaurio Rey de las Mareas (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 21,4 studs y tiene 548 piezas. Es un **pliosaurio colosal azul profundo con escamas doradas** que **sale en curva de S de un remolino gigante turquesa**; la cola, con aleta, rompe la superficie por detrás. Lleva una **corona de coral rosa y perlas blancas**. La boca está abierta con dientes de perla y tiene ojos dorados. En una aleta sujeta un **tridente dorado enorme** con puntas brillantes y una perla. Por la espalda le cae una **capa de algas** y en el lomo tiene **armadura de conchas** con perlas. El pedestal es el **remolino**: espirales de espuma que giran y crestas de olas alrededor. Lleva lo de los Eternos: **3 anillos de energía** turquesa (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso de marea** en el suelo cada 4 s, `Beam` de luz vertical desde el pecho al cielo y **2 luces** (`PointLight` de radio 16 y `SpotLight` hacia arriba). Sus efectos: remolino (ritmo 150), burbujas (ritmo 120), burbujas doradas (ritmo 60), espuma (ritmo 80), peces en órbita (ritmo 20), gotas (ritmo 80), rayos del tridente (ritmo 3), destellos (ritmo 60), corriente (ritmo 60), olas (ritmo 5) y anillos azules. **Animaciones:** las aletas delanteras son `Arm` y tiene `NoWander`. `ArmRaise`: **alza el tridente**. `Uncoil`: el remolino gira muy rápido y **el tridente lanza rayos** (partes `CosmicBeam`, `BeamFx`). `Breach`: **se sumerge en el remolino y emerge de un salto** (`DiveFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.PliosaurioMareas` → `Models.Bichos["140"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el remolino, las aletas, el tridente, la cabeza y el cuerpo se mueven, y los rayos del tridente se ven (96 muestras visibles). Sin errores en la consola.
- **Notas:** el siguiente es el 141 (Mosasaurio Eterno); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 139 · Espino de Lava (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 23 studs y tiene 531 piezas. Es un **espinosaurio colosal** apoyado en las cuatro patas sobre un saliente de roca. Su **vela del lomo es una cordillera de 5 volcanes**, unidos por una pared de roca: cada volcán tiene un cráter de lava, **lava que cae por los dos lados** y **cristales de obsidiana morada**. El cuerpo es de **roca negra agrietada** con grietas de lava naranja y amarilla de neón y cristales de obsidiana. Tiene la **mandíbula de cocodrilo** abierta con **dientes de magma**, ojos de lava y **garras de basalto**. Está en un **campo volcánico** con ríos de lava. Lleva lo de los Eternos: **3 anillos de energía** naranja y amarillos (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso de lava** en el suelo cada 4 s, `Beam` de luz vertical desde el pecho al cielo y **2 luces** (`PointLight` de radio 16 y `SpotLight` hacia arriba). Sus efectos: erupción de lava desde los volcanes (ritmo 120 en total), humo volcánico (ritmo 100), gotas de lava (ritmo 80), ceniza (ritmo 80), brasas (ritmo 100), rocas incandescentes (ritmo 10), chispas (ritmo 80), calor ondulante, explosiones (ritmo 3), relámpagos volcánicos (ritmo 2), anillos de fuego y los ríos de lava. **Animaciones:** `GlowMove "flare"`: **los volcanes de la vela entran en erupción** (la lava de la vela lleva `GlowColor` y hay `GlowFx` en los cráteres). `FireBreath`: **ruge y lanza un chorro de lava** (`FlameFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.EspinoLava` → `Models.Bichos["139"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cabeza, la mandíbula, las patas, la cola y los anillos se mueven, y la lava de la vela se ilumina. Sin errores en la consola.
- **Notas:** el siguiente es el 140 (Pliosaurio Rey de las Mareas); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 138 · Fénix-Quetzal (Eterno), hecho desde cero y muy épico

- **Qué:** Eterno **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 22 studs y tiene 730 piezas. Es un **pterosaurio gigantesco posado en lo alto de un volcán**. Tiene las **alas abiertas del todo**, hechas de 3 capas de **plumas de fuego** de neón que pasan de rojo en la base a naranja y a amarillo en la punta. El cuerpo es naranja ardiente con pecho amarillo y escamas de llama. La cabeza (×1,35) tiene un **pico larguísimo**, una **cresta en forma de corona de llamas** y **ojos blancos incandescentes**. Las **garras son de oro fundido** y se agarran al cráter. La **cola de fuego larguísima se enrosca alrededor del volcán** hasta el suelo. El pedestal es un **volcán** de roca negra con grietas y ríos de lava y un cráter de lava. Lleva lo de los Eternos: **3 anillos de energía dorados** (`Ring`), **polvo de luz** que sube (ritmo 100), **pulso ígneo** en el suelo cada 4 s, `Beam` de luz vertical desde el pecho al cielo y **2 luces** (`PointLight` de radio 16 y `SpotLight` hacia arriba). Sus efectos: fuego en las alas (ritmo 150), brasas (ritmo 120), chispas (ritmo 100), humo (ritmo 60), ceniza que renace (ritmo 40), plumas de fuego (ritmo 30), calor ondulante, explosiones (ritmo 3), destellos dorados (ritmo 60), anillos de fuego, estela de la cola (ritmo 80) y rayos de sol. **Animaciones:** las alas son `Wing` y tiene `NoWander` porque está posado en el volcán. `TakeOff`: **bate las alas y despega envuelto en llamas** (`TakeOffFx`). `FireBreath`: **lanza un chorro de fuego con el pico** (`FlameFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.FenixQuetzal` → `Models.Bichos["138"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las alas se mueven hasta 19 studs y el cuerpo, la cabeza, el pico, la cola y los anillos también se mueven, mientras el volcán se queda quieto. Sin errores en la consola.
- **Notas:** la hoja se pidió con una cuenta nueva de ChatGPT («Mystic»). El siguiente es el 139 (Espino de Lava); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 137 · Rex de Hielo Eterno (Eterno), hecho desde cero y muy épico

- **Qué:** el primer **Eterno**, **muy épico y legendario**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 21 studs y tiene 615 piezas. Es un **T-Rex colosal tallado en hielo glacial**: hielo azul semitransparente (`Transparency` 0,2) con un **núcleo de neón blanco azulado** dentro y vetas azul marino. Lleva **armadura de escarcha en capas** y muchos cristales de hielo en el lomo, los hombros, los muslos y la cola. La cabeza (×1,2) ruge con la boca abierta, con **carámbanos como cuchillas** colgando de las mandíbulas y la barbilla, una **corona de estalactitas de hielo** y **ojos de neón cian**. Está sobre un **glaciar agrietado** con grietas cian que brillan, bloques y cubos de hielo y picos de hielo. Lleva lo de los Eternos: **3 anillos de energía** finos de neón semitransparente que giran a distintas velocidades e inclinaciones (`Ring`), **polvo de luz** que sube del suelo (ritmo 100), un **pulso de onda** en el suelo cada 4 s, un `Beam` de luz vertical desde el pecho al cielo y **2 luces** (`PointLight` de radio 16 y `SpotLight` hacia arriba). Sus efectos: ventisca (ritmo 150), copos grandes (ritmo 100), aliento helado (ritmo 80), cristales que caen (ritmo 60), escarcha (ritmo 60), carámbanos (ritmo 10), destellos de diamante (ritmo 80), niebla fría (ritmo 60), estrellas de nieve (ritmo 30), auroras (ritmo 10) y las grietas brillantes. **Animaciones:** los brazos son `Arm`. `FireBreath`: **ruge y lanza un aliento helado que congela el suelo** (`FlameFx` de vaho blanco y cian). `Stomp`: **pisa fuerte y salen picos de hielo del suelo** (`StompFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.RexHieloEterno` → `Models.Bichos["137"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: los anillos, la cabeza, la mandíbula, los brazos, las patas y la cola se mueven. Sin errores en la consola.
- **Notas:** las dos cuentas de ChatGPT se han quedado sin imágenes con esta hoja. El siguiente es el 138 (Fénix-Quetzal), que todavía no tiene hoja.

## 2026-10-29 · bbogatell (Claude) · Bicho 136 · Erizosaurio Tóxico (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 19 studs y tiene 779 piezas. Es un **anquilosaurio gigantesco**, bajo y ancho, de ladrillos marrones. Está cubierto de **cientos de púas largas negras como un erizo**, todas con la **punta verde de neón** y muchas goteando veneno. Tiene la cara ancha y marrón con cuernos en las esquinas, **ojos negros brillantes**, la boca babeando veneno y patas cortas y fuertes. La cola sube muy alta por detrás y acaba en una **maza de púas**. Está en un **pantano tóxico** con charcos verdes que brillan, barriles oxidados que pierden líquido, rocas, juncos y un árbol muerto. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: gotas tóxicas (ritmo 100), burbujas (ritmo 60), vapor verde (ritmo 80), chispas (ritmo 40), púas disparadas (ritmo 5), destellos (ritmo 40), esporas (ritmo 40), charcos brillantes, ondas y **2 luces**. **Animaciones:** `Shatter`: **eriza todas las púas y dispara púas venenosas**. Las púas del cuerpo son partes `Spike`, las puntas llevan `ShatterGlow`, y hay `ShatterFx` y `ShatterLight` verde. `TailSlam`: **golpea el suelo con la maza de la cola** (`SlamFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.ErizosaurioToxico` → `Models.Bichos["136"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las púas salen disparadas (`Spike` se mueve) y sus puntas se iluminan. La cabeza, la mandíbula, las patas y la cola también se mueven. Sin errores en la consola.
- **Notas:** el siguiente es el 137 (Rex de Hielo Eterno, el primer Eterno); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 135 · Megaterio Esqueleto (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 18,4 studs y tiene 502 piezas. Es el **esqueleto de un perezoso gigante** de pie y encorvado sobre las patas traseras. Tiene huesos blancos, un **costillar enorme** con esternón, una pelvis ancha y una columna con espinas altas. El cráneo es alargado (×1,25), con **ojos de luz amarilla**, pómulos con apófisis y la mandíbula abierta llena de dientes. La **cola gruesa de vértebras** está apoyada en el suelo. En las manos tiene **garras enormes y curvas**. De una garra cuelga, de una cadena, una **lámpara antigua de hierro con llama de neón amarilla**. Lleva **cadenas grises rotas** con grilletes en las muñecas y un collar de cadena en el cuello. Está en una **cueva-museo en ruinas** con un pedestal agrietado con luz morada, escombros, huesos, calaveras, velas y una columna rota con telaraña. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: llama de la lámpara (ritmo 40), polillas alrededor de la lámpara (ritmo 20), polvo de hueso (ritmo 60), niebla (ritmo 40), destellos (ritmo 30), ceniza (ritmo 30), ondas y **2 luces** (la de la lámpara y una morada). **Animaciones:** `GlowMove "flare"`: **levanta la lámpara y la llama se aviva** (cristal y llama con `GlowColor`, `GlowFx`). `ArmRaise` con `ArmStyle "swipe"`: **da un zarpazo enorme con las garras y sacude las cadenas** (`SwipeFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.MegaterioEsqueleto` → `Models.Bichos["135"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: los brazos, la cabeza, la mandíbula, las patas y la cola se mueven, y la lámpara se ilumina (274 muestras con cambio de color). Sin errores en la consola.
- **Notas:** la hoja se pidió con la cuenta de ChatGPT «Bernat Bogatell Pascual». El siguiente es el 136 (Erizosaurio Tóxico); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 134 · Señor de los Anillos (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 19,4 studs y tiene 649 piezas. Es un **saurópodo colosal dorado**, tipo braquiosaurio: patas delanteras largas como columnas, cuerpo enorme y un **cuello casi vertical**. Está hecho de ladrillos dorados con **luz morada entre las juntas**, y su cabeza pequeña tiene **ojos de neón morado**. Alrededor del cuerpo giran **tres anillos planetarios cruzados**: dos morados de neón y uno plateado, llenos de **asteroides grises**. Sobre la cabeza flota una **corona de lunas grises** con pinchos plateados y gemas moradas. Está en unas **ruinas cósmicas** con grietas moradas, columnas rotas, cristales morados y rocas flotando. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: polvo de los anillos (ritmo 100), estrellas (ritmo 60), asteroides (ritmo 20), destellos (ritmo 60), nebulosa (ritmo 30), cometas (ritmo 5), rayos, ondas y **2 luces**. **Animaciones:** los 3 anillos son `Ring` con `RingFollow "body"` y la corona de lunas es `Ring` con `RingFollow "head"`. `Uncoil`: **los anillos giran rápido y lanzan un rayo cósmico** (partes `CosmicBeam`, `BeamFx`). `Rear`: **se alza sobre las patas traseras y pisa haciendo temblar el suelo** (`StompFx`, `QuakeFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.SenorAnillos` → `Models.Bichos["134"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: los anillos, la cabeza, las patas y la cola se mueven, y el rayo cósmico se ve (96 muestras visibles). Sin errores en la consola.
- **Notas:** el siguiente es el 135 (Megaterio Esqueleto); su hoja ya se ha pedido con otra cuenta de ChatGPT.

## 2026-10-29 · bbogatell (Claude) · Bicho 133 · Euriptérido Ojo (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 16,6 studs y tiene 722 piezas. Es un **escorpión marino colosal rojo coral**. Tiene un caparazón ancho con placas y pinchos. En el centro del frente lleva **un único ojo gigantesco** (×1,4): bola blanca, **iris verde neón**, pupila negra rasgada y un aro de placas rojas. Lleva dos **pinzas enormes** con dedos curvos que se cierran en punta, cuatro pares de patas articuladas con pinchos y un abdomen segmentado. La **cola segmentada de pinchos** se arquea muy alta sobre la espalda y acaba en un bulbo y un aguijón curvo. Está en un **fondo marino morado oscuro** con rocas, algas, corales morados y conchas. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: burbujas (ritmo 60), destellos del ojo (ritmo 30), rayo corto del ojo, corriente (ritmo 40), polvo marino (ritmo 40), chispas (ritmo 30), ondas y **2 luces** (verde en el ojo y coral). **Animaciones:** las pinzas son `Arm`, con `ArmRaise` y `ArmStyle "swipe"`: **chasquea las pinzas** (`SwipeFx`). `TailSlam`: **clava la cola de pinchos** (`SlamFx`). `Uncoil`: **el ojo se ilumina y dispara un rayo verde** (partes `CosmicBeam` en la cabeza, `BeamFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.EuripteridoOjo` → `Models.Bichos["133"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las pinzas, las patas, la cola y el ojo se mueven, y el rayo verde se ve (64 muestras visibles). Sin errores en la consola.
- **Notas:** el siguiente es el 134 (Señor de los Anillos); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 132 · Terrorave Esqueleto (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y terrorífico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 18 studs y tiene 424 piezas. Es el **esqueleto de un ave del terror gigantesca** sobre dos patas largas: huesos blancos, costillar al aire con un alma morada brillando dentro, cuello largo de vértebras y garras oscuras. La cabeza (×1,3) tiene un **pico de hueso enorme** que acaba en **gancho**, con dientes, y **ojos de fuego fantasma morado**. Lleva **plumas fantasma de neón morado translúcido** en las alas abiertas, la cresta de la nuca, las patas y un abanico en la cola. Está en un **cementerio prehistórico de noche** con lápidas con musgo y cruces, huesos, calaveras y un árbol muerto. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: plumas fantasma (ritmo 60), polvo de hueso (ritmo 50), niebla (ritmo 40), fuego fantasma (ritmo 40), destellos (ritmo 40), calaveritas (ritmo 3), ondas y **2 luces**. **Animaciones:** las alas son `Wing`; `Peck`: **corre en el sitio y da un picotazo brutal** (`SwipeFx`, `StompFx`); y `WingBurst`: **abre las alas fantasma y chilla** (`BurstFx`, `BurstLight`).
- **Dónde:** `ServerStorage.CreatureBuilders.TerroraveEsqueleto` → `Models.Bichos["132"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cabeza se mueve hasta 13,6 studs en el picotazo y las alas se mueven respecto al cuerpo. Sin errores en la consola.
- **Notas:** el siguiente es el 133 (Euriptérido Ojo); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 131 · Mecha-Mordedor (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 18,2 studs y tiene 556 piezas. Es una **cabeza de T-Rex robot gigantesca** (casi sin cuerpo) de placas de **metal plateado y rojo** con **tornillos dorados** y engranajes, sobre **dos patas mecánicas** con articulaciones, **pistones**, pies con garras de metal y un torso pequeño con una cola de segmentos. Tiene la **mandíbula de acero** abierta con dientes de metal y las encías brillando en rojo, pistones que la mueven, **cables colgando**, **ojos rojos de neón** con aro dorado y una **chimenea humeante** en la parte de atrás de la cabeza. Está en una **fábrica de robots en ruinas** con suelo de placas, chatarra, engranajes, cables y una cinta transportadora con piezas de robot. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: chispas (ritmo 100), humo de la chimenea (ritmo 60), vapor de los pistones (ritmo 40), aceite (ritmo 20), destellos (ritmo 40), rayos (ritmo 5), piezas que saltan (ritmo 10), ondas y **2 luces**. **Animaciones:** `Chomp`: **muerde con la mandíbula de acero soltando chispas** (`ChompFx`); y `Stomp`: **pisa fuerte y suelta vapor por los pistones** (`StompFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.MechaMordedor` → `Models.Bichos["131"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la mandíbula se mueve 40° al morder y el pie sube 2 studs en el pisotón. Sin errores en la consola.
- **Notas:** el siguiente es el 132 (Terrorave Esqueleto); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 130 · Mosa Abisal Luminoso (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 17,6 studs y tiene 536 piezas. Es un **mosasaurio colosal negro azulado** de bloques que nada sobre el abismo, cubierto de **puntos bioluminiscentes** azules. Tiene una **antena de pez abisal** en la frente (un tallo curvo con una **luz amarilla de neón** colgando delante de la boca), la boca abierta con **dientes blancos que brillan**, ojos amarillos, cuatro aletas y una cola de pez con puntos de luz. El fondo del abismo es casi negro, con rocas, fumarolas encendidas y **corales rosas y cian que brillan**, y un **banco de peces pequeños** da vueltas. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: burbujas (ritmo 80), puntos de luz (ritmo 60), destellos (ritmo 50), polvo abisal (ritmo 60), corriente (ritmo 30), orbes (ritmo 20), luz oscilante, ondas, peces pequeños y **2 luces**. **Animaciones:** flota (`Float`) y las aletas son `Wing`; `GlowMove = "flare"`: **la luz de la antena se enciende y atrae peces** (`GlowColor` en la bola, `GlowFx`); y `Chomp`: **se lanza con un mordisco brutal** (`ChompFx`). No se pasea (`NoWander`).
- **Dónde:** `ServerStorage.CreatureBuilders.MosaAbisal` → `Models.Bichos["130"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la luz de la antena cambia de color (0,84) y la mandíbula se mueve 43° al morder. Sin errores en la consola.
- **Notas:** el siguiente es el 131 (Mecha-Mordedor); su hoja ya se ha pedido.

## 2026-10-29 · seguo970 (Claude) · Palas 25, 26 y 27 montadas y animadas
**Qué:** las tres palas son los modelos de `Palas_25-27_Roblox/`, con los colores y materiales de sus `_info.json`. Todas tienen dos anillos de energía rosas que giran sobre su propio eje en sentidos contrarios. Cada anillo lleva una estela rosa-morada que lo recorre y su transparencia pulsa.

**Pala 25, Fracturada:**
- **Aspecto:** 51 fragmentos de piedra negra (Basalt) con un borde Neon rosa muy tenue. Los rayos rosas y morados y el núcleo de energía parpadean.
- **Fragmentos:** cada uno flota alrededor de su sitio con su propio ritmo (±0,04 studs, ±4,6°).
- **Efectos:** esquirlas que orbitan y saltan a la deriva, chispas y 4 rayos (Beams) entre fragmentos de la hoja que saltan a ratos.
- **Al cavar:** los fragmentos se separan un 30 % y vuelven de golpe, con un destello rosa y una ráfaga de esquirlas.

**Pala 26, Vacío:**
- **Aspecto:** obsidiana negra brillante con bordes Neon morados.
- **Portal:** la espiral gira a 0,6 rad/s y las estrellas a 0,3 rad/s, el fondo pulsa, las partículas se absorben hacia el centro y cae polvo de estrellas.
- **Ojos:** 12 ojos amarillos que se abren uno tras otro, del pomo hacia arriba, al sacar la pala. Luego parpadean al azar y se abren del todo al cavar.
- **Efectos:** relámpagos morados en el marco y el mango, y obsidiana que orbita.
- **Al cavar:** las partículas se absorben hacia el punto de impacto, seguido de un destello morado oscuro.

**Pala 27, Meteorito:**
- **Aspecto:** roca volcánica con grietas de lava que cambian de color, llamas de entrada en la atmósfera, mango de metal estelar con cristal azul y una estrella en el cuello que gira y destella.
- **Asteroides:** 3 asteroides orbitan, cada uno con su lava.
- **Efectos:** llamas que salen hacia atrás, brasas, cometas cruzando y polvo de estrellas morado en el mango.
- **Al cavar:** impacto de meteorito, con una onda naranja en el suelo, rocas que saltan y un destello.

**Dónde:**
- `ReplicatedStorage.Models.Palas.L25`, `L26` y `L27`:

  | Pala | Escala | Largo | Mano izquierda |
  |---|---|---|---|
  | L25 | ×1,45 | 7,8 studs | encima del pomo |
  | L26 | ×1,35 | 7,8 studs | encima del pomo |
  | L27 | ×1,3 | 7,0 studs | encima del pomo |

  Los Attachments del JSON están en el `Handle`. Los ejes de los anillos están sacados de la malla con Blender.
- `StarterPlayerScripts.ShovelFx`:
  - `ShovelOrbit` acepta `Spread`: lo que se aparta la pieza al cavar.
  - Nuevo bloque `ShovelEye`: los ojos que se abren y parpadean, con los atributos `Eye` y `OpenY`.
  - Nuevas funciones `shardDig`, `voidDig` y `meteorDig`.
- Las importaciones están en `ServerStorage` como `L25_importada`, `L26_importada` y `L27_importada`.

**Probado:** en Play con `Debug "level" 25/26/27`.
- Las tres se equipan, el efecto de cavar sale y no hay errores.
- En la 25, los fragmentos se separan al cavar.
- En la 26, los ojos se abren.
- La 25 se veía demasiado rosa y la 27 demasiado amarilla. Se han bajado el brillo del contorno, las llamas y las luces.
- No se han mirado en la tienda, en móvil ni con otro jugador.

**Notas:**
- Las pupilas de la 26 no siguen a la cámara.
- Las llamas de la 27 no cambian de escala: solo de transparencia.
- No hay sonidos, balanceo en la mano ni ajuste por calidad gráfica.

## 2026-10-29 · seguo970 (Claude) · Pala 18: hoja más grande
**Qué:** la hoja de la pala 18 (Sepulturero) es un 30 % más grande. Crece desde su base en el collar, así que sigue unida, y su calavera crece con ella. El mango, el collar, las cadenas y el farol no cambian.
**Dónde:** `ReplicatedStorage.Models.Palas.L18`:
- `Blade`, `BladeSkull` y `BladeSkullEyes` escaladas ×1,3 (la hoja pasa de 1,76 × 2,11 a 2,29 × 2,74).
- Los Attachments `FuegoHoja1-4` del `Handle` se han movido con ella.
- Copia de antes en `ServerStorage.CopiasPalas.L18_hoja_pequena`.
**Probado:** en Play con `Debug "level" 18`. La hoja se ve más grande y unida al collar, y el farol cuelga sin tocarla.

## 2026-10-29 · seguo970 (Claude) · Pala 21 sin barras en la hoja; diamante de la pala 22 invertido
**Qué:**
- **Pala 21 (Rúnica del Templo):** se han quitado las 4 barras oscuras a lo largo de la hoja (dos delante y dos detrás). Las fosas nasales de la calavera del pomo, que estaban en la misma pieza, se han vuelto a poner.
- **Pala 22 (Guardián Rex):** el diamante de la boca se ha girado 180°. La punta, que salía hacia fuera de la boca, ahora apunta hacia el fondo de la mandíbula. Está en el mismo sitio.
**Dónde:**
- `ReplicatedStorage.Models.Palas.L21`: se ha borrado `Grooves_Dark` y hay dos bolitas nuevas `FosaNasal1/2`. Copia de antes en `ServerStorage.CopiasPalas.L21_con_barras`.
- `ReplicatedStorage.Models.Palas.L22`: `DiamanteBoca` y `DiamanteBocaBrillo` girados 180°, y el `C0` de `DiamanteFlota` cambiado.
**Probado:** en Play.
- La hoja de la 21 se ve sin barras.
- En la 22, la punta del diamante apunta ahora hacia la bisagra (−0,99; antes +0,99).

## 2026-10-29 · seguo970 (Claude) · Palas 20, 21, 23 y 24 montadas y animadas
**Qué:** las cuatro palas son los modelos de `Palas_20-24_Roblox/`, con los colores y materiales de sus `_info.json`. Todas las piezas son `DoubleSided`.

**Pala 20, Geoda Arcoíris:**
- **Aspecto:** geoda gris (Slate) llena de cristales de colores (Glass). Cada color tiene dentro una capa Neon que brilla por turnos, como un barrido de arcoíris. El mango es de cristal con el fósil dentro (flota un poco), con anillos de oro y un pomo de gema.
- **Órbita:** 3 cristales orbitan con su halo, que va cambiando de color.
- **Efectos:** destellos arcoíris, esquirlas y estrellitas.
- **Al cavar:** esquirlas de todos los colores.

**Pala 21, Rúnica del Templo:**
- **Aspecto:** piedra arenisca con runas Neon doradas que laten cada 3 s, el disco solar de oro (gira despacio, 0,2 rad/s) y la calavera de T-Rex con ojo dorado.
- **Órbita:** 3 runas de piedra con su glifo y su halo.
- **Efectos:** polvo dorado que cae, destellos y chispas girando alrededor del disco.
- **Al cavar:** polvo dorado.

**Pala 23, Pluma de Quetzal:**
- **Aspecto:** ala de plumas blancas, rojas, amarillas y naranjas que respira (cada capa oscila ±4°, desfasadas). El mango es de nubes (Fabric) y el pomo una pluma gigante de oro.
- **Órbita:** 5 plumas que giran sobre sí mismas, 2 nubecitas y el pequeño arcoíris.
- **Efectos:** brasas, plumitas que caen girando y 3 remolinos de viento alrededor del mango.
- **Al cavar:** plumas y una ráfaga de viento.

**Pala 24, Tormenta:**
- **Aspecto:** nube de tormenta con rayos Neon amarillos y azules que parpadean, pararrayos plateado y cristal azul en el pomo.
- **Pterosaurio:** da vueltas a 1,1 rad/s en una órbita algo inclinada, mira hacia donde vuela, bate las alas y deja una estela amarilla y azul.
- **Efectos:** lluvia inclinada, rayos (Beams) que saltan dentro de la nube, chispas subiendo por el pararrayos, una luz azul y un relámpago amarillo que parpadea.
- **Al cavar:** un rayo en zigzag de la nube al suelo, un destello blanco y chispas.

**Dónde:**
- `ReplicatedStorage.Models.Palas.L20`, `L21`, `L23` y `L24`:

  | Pala | Escala | Largo | Mano izquierda |
  |---|---|---|---|
  | L20 | ×1,3 | 6,7 studs | encima del pomo |
  | L21 | ×1,4 | 7,2 studs | encima del pomo |
  | L23 | ×1,4 | 7,7 studs | encima del pomo |
  | L24 | ×1,35 | 7,6 studs | encima del pomo |

  Los Attachments del JSON están en el `Handle`. Las órbitas, alas, disco y pterosaurio van con Motor6D (`ShovelOrbit`).
- `StarterPlayerScripts.ShovelFx`:
  - Nuevas funciones `burst`, `rainbowDig`, `goldDig`, `featherDig` y `stormDig`.
  - Las hojas nuevas añadidas a la búsqueda.
- Las importaciones están en `ServerStorage` como `L20_importada`, `L21_importada`, etc.

**Probado:** en Play con `Debug "level" 20/21/23/24`:
- Las cuatro se equipan y se ven en la mano.
- Las órbitas se mueven y el efecto de cavar sale.
- El pterosaurio mira hacia donde vuela (0,98 en el plano de la órbita).
- Sin errores.

No se han mirado en la tienda, en móvil ni con otro jugador.

**Notas:** no se han hecho los Highlight de contorno (no queremos contornos), el balanceo en la mano, los sonidos, el ajuste por calidad gráfica ni la animación propia de cavar. En la 21, la mandíbula del T-Rex no se mueve: es la misma pieza que la calavera.

## 2026-10-29 · seguo970 (Claude) · Pala 12: más grande
**Qué:** la pala 12 (Hielo Glacial, la del mamut dentro) era la más pequeña de todas (5,6 studs). Ahora es un 30 % más grande (7,3 studs), como las demás. Se agarra igual: crece desde la mano izquierda.
**Dónde:** `ReplicatedStorage.Models.Palas.L12`:
- Escala ×1,3 alrededor de la mano izquierda, así que queda a ×1,62 del archivo. El `Handle` no se mueve.
- Se han recalculado el `C0` y los atributos `Pivot`/`Bob` de la ventisca, y se han movido los Attachments.
- Copia de antes en `ServerStorage.CopiasPalas.L12_pequena`.
**Probado:** en Play con `Debug "level" 12`. Las dos manos quedan en el mango, la ventisca gira y el efecto de cavar sale.

## 2026-10-29 · seguo970 (Claude) · Pala 19: normales al revés arregladas
**Qué:** la pala 19 (Cuarzo) tenía las normales al revés y le faltaban caras desde algunos ángulos. Ahora se ve sólida.
**Dónde:** `ReplicatedStorage.Models.Palas.L19`: `DoubleSided = true` en las 14 MeshParts. Es el mismo arreglo que en las palas 10, 15 y 22.
**Probado:** en Play con `Debug "level" 19`, vista de lado. Los cristales y la roca se ven enteros.

## 2026-10-29 · seguo970 (Claude) · Pala 18: hoja y calavera del pomo enderezadas
**Qué:** en la pala 18 (Sepulturero), la hoja estaba inclinada hacia un lado respecto al mango y la calavera del pomo estaba torcida. Ahora las dos van rectas con el mango.
- **Hoja:** la hoja, su calavera, el collar y los tornillos se han girado 7,3° para que queden alineados con el mango. La calavera de la hoja queda justo en el eje.
- **Pomo:** la cruz y su calavera se han girado 8° para ponerlas rectas.
- **Calavera del pomo:** se ha girado 8,7° para que mire de frente, igual que la de la hoja.
**Dónde:**
- `ReplicatedStorage.Models.Palas.L18`: piezas `Blade`, `BladeSkull`, `BladeSkullEyes`, `Collar`, `Bolts`, `Pommel`, `PommelSkull` y `PommelSkullEyes`. Las inclinaciones se midieron con Blender sobre el GLB (eje principal de cada pieza).
- Copia de antes en `ServerStorage.CopiasPalas.L18_antes_enderezar`.
**Probado:** en Play con `Debug "level" 18`, vista de frente con el mango vertical: la hoja y el pomo quedan rectos con el mango y la calavera del pomo mira de frente.
**Notas:** el farol sigue colgando de su argolla, que se ha movido muy poco al girar el collar.

## 2026-10-29 · seguo970 (Claude) · Pala 17: la calaverita mira hacia donde avanza
**Qué:** la calaverita que orbita el mango de la pala 17 miraba casi hacia el mango. Ahora mira siempre hacia delante, en la dirección en la que se mueve, como si nadara alrededor de la pala. La órbita, el castañeteo y la estela no cambian.
**Dónde:** `ReplicatedStorage.Models.Palas.L17`:
- Las piezas `FloatSkull_*` se han girado −53° sobre sí mismas.
- Se han recalculado el `C0`, `Pivot` y `Axis` de `CalaveritaOrbita` (mismo centro de órbita) y el `C0` y `Pivot` de `CalaveritaMandibula` (misma bisagra).
- Copia de antes en `ServerStorage.CopiasPalas.L17_calavera_antes`.
**Probado:** en Play con `Debug "level" 17`, midiendo durante 2 s mientras orbita: el hocico apunta todo el rato hacia donde avanza (1,00 en las 20 medidas).

## 2026-10-29 · seguo970 (Claude) · Pala 15: hoja de coral más grande
**Qué:** la hoja nueva de la pala 15 es un 20 % más grande. Crece desde la base, así que sigue unida al mango.
**Dónde:** `ReplicatedStorage.Models.Palas.L15`:
- Las piezas `Coral_Rojo/Rosa/Salmon/Lamina/Union` y `Gotas_Agua` se han escalado ×1,2 desde la base, en lo alto del hueso. En total quedan a ×1,81 del archivo: unos 3,1 de alto y 2,75 de ancho.
- `BladeCenter` y `BladeTip` se han movido con ellas.
**Probado:** en Play con `Debug "level" 15`. La hoja se ve más grande y no queda ningún hueco con el mango.

## 2026-10-29 · seguo970 (Claude) · Pala 15: hoja de coral nueva
**Qué:** la pala 15 (Coral Abisal) tiene la hoja nueva de `HojaCoral.glb`: un abanico de ramas rojas, rosa fucsia y salmón con una lámina oscura detrás, un casquillo metido en el mango y tres gotas de agua de cristal colgando. El mango, el collar, el pomo, la perla, el agua en espiral, las burbujas y los efectos no cambian.
**Dónde:**
- `ReplicatedStorage.Models.Palas.L15`:
  - Se han quitado las 10 piezas de la hoja vieja (`Coral_*_A/B`, `Blade_Core`, `Blade_Tip`).
  - Piezas nuevas: `Coral_Rojo`, `Coral_Rosa`, `Coral_Salmon`, `Coral_Lamina`, `Coral_Union` y `Gotas_Agua`. Van escaladas ×1,51 para que midan lo mismo que la vieja (2,61 de alto), con la base en lo alto del hueso del mango y soldadas al `Handle`.
  - Los Attachments `BladeCenter` y `BladeTip` (luz rosa, burbujas, gotas) se han movido al centro y a la punta nuevos.
- `StarterPlayerScripts.ShovelFx`: la búsqueda de la hoja usa `Coral_Lamina` en vez de `Blade_Core`.
- La pala con la hoja vieja está en `ServerStorage.CopiasPalas.L15_hoja_vieja` y la importación en `ServerStorage.HojaCoral`.
**Probado:** en Play con `Debug "level" 15`. La hoja queda unida al mango, sin hueco. El efecto de cavar sale y no hay errores.

## 2026-10-29 · seguo970 (Claude) · Pala 15: sin partes transparentes
**Qué:** en la pala 15 (Coral Abisal) había trozos del coral y del mango que se veían transparentes desde algunos ángulos, porque las caras de la malla estaban al revés. Ahora se ven sólidos.
**Dónde:** `ReplicatedStorage.Models.Palas.L15`: `DoubleSided = true` en las 14 MeshParts sólidas. Es el mismo arreglo que en las palas 10 y 22. La perla y el agua en espiral son de cristal a propósito y no se han tocado.
**Probado:** en Play con `Debug "level" 15`. Comparado desde el mismo ángulo antes y después: ya no se ve a través del coral.

## 2026-10-29 · seguo970 (Claude) · Pala 14: goteos de lava hacia abajo
**Qué:** en la pala 14 (Magma), los goteos fijos del modelo apuntaban hacia arriba al llevarla en la mano. Ahora cuelgan hacia abajo. Las gotitas que caen (partículas) siguen cayendo hacia abajo como antes.
**Dónde:**
- `ReplicatedStorage.Models.Palas.L14`: toda la pala gira 180° alrededor del eje del mango. Las piezas soldadas se han movido con las soldaduras desactivadas un momento, y el `C0` de los Motor6D de los escombros y las gotas que flotan se ha girado igual.
- Copia de antes en `ServerStorage.CopiasPalas.L14_antes_girar`.
**Probado:** en Play con `Debug "level" 14`. Los goteos quedan en el borde de abajo de la hoja y cuelgan; los de los anillos de oro también.
**Notas:** en Roblox no se puede poner una malla en espejo, así que se ha girado sobre el mango. La cara de la hoja que se veía delante ahora queda detrás.

## 2026-10-29 · seguo970 (Claude) · Palas 11, 12 y 13 (Colmillo de Mamut, Hielo Glacial, Obsidiana) montadas y animadas
**Qué:** las tres palas son los modelos de `palas_roblox/`, con los materiales y colores de sus manifests.

**Pala 11, Colmillo de Mamut:**
- **Aspecto:** hoja de hueso con relieve de helecho y borde de hielo (Glass), y mango de colmillo de marfil. Lleva pelo rojizo (Fabric), correas de cuero, colmillos colgantes, casquillos de bronce, cuentas azules y copos Neon.
- **Efectos:** copos de nieve y vaho alrededor de la hoja, luz azul suave y un borde de hielo que cambia de brillo.

**Pala 12, Hielo Glacial:**
- **Aspecto:** hoja, mango, carámbanos y pomo de hielo (Glass), con un núcleo Neon blanco que pulsa, anillos de escarcha (Ice) y el mamut congelado dentro del mango.
- **Efectos:** una ventisca de copos y neblina que gira alrededor de la hoja, destellos en el cristal y una luz blanco-azulada.

**Pala 13, Obsidiana:**
- **Aspecto:** hoja y garras de obsidiana negra brillante, y mango, pomo y collar de basalto con cuerda y correas.
- **Efectos:** las grietas de lava Neon pasan de naranja a amarillo; salen brasas y humo oscuro de la hoja y hay una luz naranja.

**Al cavar:**
- 11 y 12: ráfaga de nieve y escarcha, y destello de la luz de la hoja.
- 13: brasas y gotas de lava, y una estela de fuego en la hoja durante 0,35 s.
- Las tres sueltan partículas de su elemento al sacarlas.
- Sin temblor de cámara.

**Dónde:**
- `ReplicatedStorage.Models.Palas.L11`, `L12` y `L13`:

  | Pala | Escala | Largo | Mano izquierda |
  |---|---|---|---|
  | L11 | ×1,6 | 6,8 studs | hacia el final del colmillo |
  | L12 | ×1,25 | 5,5 studs | encima del pomo |
  | L13 | ×1,6 | 7,3 studs | encima del pomo |

  Las escalas permiten que las dos manos quepan por debajo del pelo, el collar y las garras. Los puntos del manifest son Attachments en el `Handle`.
- `StarterPlayerScripts.ShovelFx`: nuevas funciones `frostDig` (L11, L12) y `lavaDig` (L13), y las hojas añadidas a la búsqueda.
- Los modelos importados están en `ServerStorage`.

**Probado:** en Play con `Debug "level" 11/12/13`:
- Las tres se equipan y sueltan su efecto al cavar, sin errores.
- La 12 se veía turbia porque el cristal transparente cogía el verde del suelo, así que se ha bajado la transparencia del hielo.
- No se han mirado en la tienda, en móvil ni con otro jugador.

**Notas:** no se han subido texturas ni hecho animaciones propias (idle en el hombro, cavar): usan las del juego. Tampoco tienen sonido ni temblor de cámara.
## 2026-10-29 · bbogatell (Claude) · Bicho 129 · Gliptodonte Esqueleto (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 16,4 studs y tiene 558 piezas. Es el **esqueleto de un armadillo gigante** a cuatro patas, con **huesos blancos a la vista** (patas, columna, costillas, pelvis y cráneo), bajo un **caparazón en cúpula de placas hexagonales gris piedra**, intacto pero **agrietado**. Dentro arde un **fuego fantasma verde neón** que sale por las grietas, la boca y los ojos. La cola de vértebras acaba en una **maza de hueso con pinchos**. Está en un **yacimiento de fósiles en el desierto de noche** con huesos, un cráneo, rocas, pico, pala, farol y bandera. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: polvo de huesos (ritmo 60), fuego verde (ritmo 60), niebla (ritmo 40), destellos (ritmo 30), piedrecitas (ritmo 20), calaveritas (ritmo 3), luz, ondas y **2 luces**. **Animaciones:** `GlowMove = "flare"`: **el fuego del caparazón se aviva y sale por las grietas** (`GlowColor` en el fuego y las grietas, `GlowFx`); y `TailSlam`: **golpea el suelo con la maza de huesos** (`SlamFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.GliptodonteEsqueleto` → `Models.Bichos["129"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el fuego cambia de color (1,05) y la maza se mueve 9 studs al golpear. Sin errores en la consola.
- **Notas:** el siguiente es el 130 (Mosa Abisal Luminoso); su hoja ya está pedida en la pestaña tab-1.

## 2026-10-29 · bbogatell (Claude) · Bicho 128 · Raya Espíritu Luminosa (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y mágico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 15,4 studs y tiene 352 piezas. Es una **mantarraya gigantesca azul oscuro** que nada en picado sobre el fondo del océano profundo, con las **alas enormes abiertas** y **dibujos luminosos de neón turquesa** que forman **patrones** en la espalda: una **espiral** en cada ala, anillos con ojo, una «Y» de líneas y rombos en el centro, puntos y el borde de las alas iluminado. Tiene aletas cefálicas delante, ojos turquesa, branquias y una **cola larga y fina** con puntos de luz. El fondo tiene arena, rocas, corales oscuros que brillan y conchas. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: estela de luz (ritmo 80), orbes (ritmo 40), destellos (ritmo 60), polvo marino (ritmo 40), burbujas (ritmo 30), pulsos (ritmo 2), corriente (ritmo 40), rayos de luz y **2 luces**. **Animaciones:** flota (`Float`) y las alas son `Wing` y baten; `GlowMove = "bellow"`: **bate las alas y los dibujos se encienden en ondas** (`GlowColor` en los dibujos, `GlowFx` en anillos); y `Tumble`: **da una voltereta en el agua dejando una estela de luz** (`TumbleFx`). No se pasea (`NoWander`).
- **Dónde:** `ServerStorage.CreatureBuilders.RayaEspiritu` → `Models.Bichos["128"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: los dibujos cambian de color (0,41), las alas baten 2,7 studs y da la voltereta (gira hasta 155° en las muestras). Sin errores en la consola.
- **Notas:** el cuerpo es opaco (no semitransparente) para que el contorno del `Highlight` no dibuje rayas. Tiene menos piezas que otros porque la raya es plana; el detalle está en los dibujos. El siguiente es el 129 (Gliptodonte Esqueleto); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 127 · Nucleocodrilo (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 16 studs y tiene 536 piezas. Es un **cocodrilo gigantesco verde radiactivo** con escamas y bultos, **grietas de neón verde**, la barriga clara, patas abiertas con garras y una cola con cresta. En el lomo lleva **cinco barriles radiactivos amarillos** (bandas negras, tapa y el **símbolo de radiación**) sujetos con correas y unidos por **tuberías oxidadas** con válvulas rojas que se meten en el cuerpo. Le sale **vapor verde de neón de los ojos**, tiene la boca abierta llena de dientes con el interior verde y **gotea baba verde** por la boca y la barriga. Está en una **charca de residuos radiactivos** verde brillante junto a una **central nuclear abandonada** (torres de refrigeración con el símbolo), con escombros, barriles y tuberías rotas. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: vapor tóxico (ritmo 100), burbujas (ritmo 60), chispas (ritmo 40), gotas (ritmo 40), humo verde (ritmo 60), rayos (ritmo 5), destellos, ondas radiactivas, vapor de los ojos (ritmo 50 cada uno) y **2 luces**. **Animaciones:** `GlowMove = "flare"`: **los barriles se iluminan y suelta una onda radiactiva** (`GlowColor` en los barriles, `GlowFx` en anillo); y `Roar`: **ruge echando vapor verde por la boca** (`RoarFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.Nucleocodrilo` → `Models.Bichos["127"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: los barriles cambian de color (0,73) y la mandíbula se abre 26° más al rugir. Sin errores en la consola.
- **Notas:** el siguiente es el 128 (Raya Espíritu Luminosa); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 126 · Estego Luminoso (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y mágico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 17,4 studs y tiene 538 piezas. Es un **estegosaurio colosal azul oscuro** de bloques con **placas gigantes de cristal en el lomo** (dos filas alternas, altas y puntiagudas) que **brillan desde dentro** en **neón cian y rosa**, más placas pequeñas en el cuello y la cola, y **venas luminosas** cian y rosa por todo el cuerpo, las patas, el cuello y la cola. Tiene **púas brillantes en la cola**, la cabeza pequeña con pico y **ojos cian brillantes**. Está en una **cueva oscura** con setas que brillan, cristales, un estanque luminoso y una cascada, con **orbes de luz** flotando. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: pulsos de luz (ritmo 2), polvo brillante (ritmo 80), destellos (ritmo 60), orbes (ritmo 30), burbujas (ritmo 30), rayos de las placas (ritmo 40), chispas (ritmo 30), luz pulsante y **2 luces**. **Animaciones:** `GlowMove = "bellow"`: **las placas se iluminan y sueltan un pulso de luz** (placas, venas y púas llevan `GlowColor`, con `GlowFx` en anillos); y `TailWhip`: **golpea con las púas de la cola**.
- **Dónde:** `ServerStorage.CreatureBuilders.EstegoLuminoso` → `Models.Bichos["126"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las placas cambian de color (0,71) y las púas de la cola se mueven 9,6 studs respecto al cuerpo al golpear. Sin errores en la consola.
- **Notas:** el siguiente es el 127 (Nucleocodrilo); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 125 · Sarcosuchus Tiburón (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 15,8 studs y tiene 449 piezas. Es un **cocodrilo colosal verde grisáceo** que sale del agua, con una **aleta dorsal de tiburón azul** en el lomo (12 capas con el borde claro), una **mandíbula enorme abierta** llena de **dientes blancos**, lengua y babas, **placas óseas en relieve** (osteodermos con quilla) por todo el lomo, la cabeza, las patas y la cola, la barriga crema, **ojos amarillos** de pupila rasgada y patas abiertas con garras. Está en la **orilla de un río prehistórico** con agua, salpicaduras, espuma, rocas y juncos. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: agua (ritmo 80), salpicaduras (ritmo 60), burbujas (ritmo 40), saliva (ritmo 20), gotas (ritmo 40), espuma, ondas, destellos y **2 luces**. **Animaciones:** las patas son `FrontLeg` para girar con el cuerpo; `Roll`: **da la voltereta de la muerte girando sobre sí mismo** (`RollFx` de agua); y `Chomp`: **cierra la mandíbula de golpe salpicando agua** (`ChompFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.SarcosuchusTiburon` → `Models.Bichos["125"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: gira sobre sí mismo hasta 176° (en las muestras) y la mandíbula se mueve 42°. Sin errores en la consola.
- **Notas:** el siguiente es el 126 (Estego Luminoso); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 124 · Colmillo Navaja (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 17 studs y tiene 543 piezas. Es un **raptor gigante negro** de placas, con **colmillos de acero como navajas** que le salen de las fauces (con el filo de neón), **garras metálicas** largas en las manos y los pies, y **placas de acero en forma de cuchilla** por todo el lomo, el cuello, la cabeza y la cola. Todo lo metálico es plateado con el **filo de neón blanco**. Tiene rodilleras y grebas de acero, bandas de metal en las costillas y la cola, y **ojos blancos fríos**. Está en un **desguace industrial de noche** con chapas de metal, cuchillas clavadas en el suelo, montones de chatarra, neumáticos, bidones oxidados y una señal de peligro. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: destellos metálicos (ritmo 80), chispas (ritmo 60), zarpazos (ritmo 5), estelas plateadas (ritmo 40), polvo (ritmo 30), humo, luz fría, ondas y **2 luces**. **Animaciones:** `ArmRaise` + `ArmStyle = "swipe"`: **afila las garras soltando chispas y da un zarpazo** (`SwipeFx`); y `Whirl`: **salta y corta con las placas del lomo girando** (`WhirlFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.ColmilloNavaja` → `Models.Bichos["124"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: sube 3,8 studs en el salto girando hasta 177° (en las muestras) y los brazos se mueven 3,7 en el zarpazo. Sin errores en la consola.
- **Notas:** el siguiente es el 125 (Sarcosuchus Tiburón); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 123 · Centaurosaurio (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico e imponente**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 18,6 studs y tiene 522 piezas. Es un **cuerpo de saurópodo marrón caramelo** a cuatro patas, con manchas oscuras, correas de cuero con hebillas, placa de silla de bronce y grebas, y donde iría el cuello lleva **el torso de un raptor guerrero** erguido con **armadura de bronce**: peto con escamas y emblema, cinturón, correas cruzadas, hombreras y brazales. A la espalda lleva un **carcaj con flechas** de plumas azules. Con un brazo sostiene un **arco gigante dorado** con hojas y una gema azul, y con el otro lo tensa con una **flecha de neón azul**. La cabeza de raptor lleva **casco de bronce** con cresta dorada, nasal y carrilleras, y tiene ojos azules. Está en una **colina de un bosque antiguo** con hierba, flores, rocas, pinos y un **estandarte** morado. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: flechas de luz (ritmo 5), estelas (ritmo 40), chispas azules (ritmo 60), destellos (ritmo 50), polvo (ritmo 40), hojas (ritmo 30), luz, ondas y **2 luces**. **Animaciones:** `Uncoil`: **tensa el arco y dispara una flecha de luz** (piezas `CosmicBeam` que salen de la flecha, `BeamFx`, y `UncoilArm` sube el brazo); y `Rear`: **se encabrita sobre las patas traseras alzando el arco**.
- **Dónde:** `ServerStorage.CreatureBuilders.Centaurosaurio` → `Models.Bichos["123"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la flecha de luz se enciende (transparencia 0,25), el arco sube 4,3 studs y la cabeza 2,3 al encabritarse. Sin errores en la consola.
- **Notas:** el siguiente es el 124 (Colmillo Navaja); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 122 · Dunkleosteus (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 15,6 studs y tiene 575 piezas. Es un **pez acorazado colosal** que nada sobre el fondo marino. Tiene la **cabeza cubierta de una armadura gruesa de placas gris acero con remaches** (más de 50 placas, 4 remaches cada una), **ojos pequeños azules brillantes** con aro de metal y una **mandíbula de cuchillas de hueso blancas** abierta, con colmillos arriba, abajo y a los lados. El **cuerpo es azul acero** y alargado, con escamas en rombo, barriga clara, línea lateral de neón, aletas dorsales, anal y pectorales y una **cola de pez** con radios brillantes. Está sobre el **fondo de un mar prehistórico** con rocas, algas, amonites y conchas, con un **banco de peces pequeños** dando vueltas. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: burbujas (ritmo 80), corriente (ritmo 50), chispas al cerrar la mandíbula, destellos metálicos (ritmo 40), polvo marino (ritmo 40), gotas, ondas, peces huyendo (ritmo 10) y **2 luces**. **Animaciones:** flota nadando (`Float`) y las aletas pectorales son `Wing` y reman; `Chomp`: **cierra la mandíbula de golpe soltando chispas** (`ChompFx`); y `Charge`: **embiste hacia delante con la cabeza acorazada** (`ChargeFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.Dunkleosteus` → `Models.Bichos["122"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la mandíbula se mueve 42° al morder y la cabeza se desplaza en la embestida. Sin errores en la consola.
- **Notas:** el siguiente es el 123 (Centaurosaurio); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 121 · Experimento #001 (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 16,8 studs y tiene 569 piezas. Es un **dinosaurio enorme cosido de partes distintas**: una **cabeza de raptor verde** (con un cuerno, ojos verdes brillantes y la boca abierta con dientes), un **cuerpo de triceratops gris** a cuatro patas con parches de varios tonos y una **cola de anquilosaurio marrón** con pinchos, placas y **maza**. Tiene **suturas negras** por todo el cuerpo y en las uniones de las partes, **tornillos plateados** en el cuello, el lomo y las patas, y un **tanque de cristal en la espalda** con **líquido verde neón**, tapas atornilladas y **tubos** morados y verdes que entran en el cuerpo. Está en un **laboratorio secreto** con baldosas, charcos verdes, tanques de cultivo, monitores, cables y tubos rotos. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: chispas eléctricas (ritmo 80), rayos (ritmo 10), vapor (ritmo 40), burbujas del tanque (ritmo 40), gotas (ritmo 30), humo (ritmo 40), destellos (ritmo 30), luz parpadeante, ondas y **2 luces**. **Animaciones:** `Rear`: **recibe una descarga eléctrica y se pone en pie rugiendo** (`StompFx` y `QuakeFx` son chispas y rayos); y `TailSlam`: **golpea con la maza de la cola** (`SlamFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.Experimento001` → `Models.Bichos["121"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cabeza sube 4,8 studs al alzarse y la maza se mueve 8,7 respecto al cuerpo al golpear. Sin errores en la consola.
- **Notas:** el siguiente es el 122 (Dunkleosteus); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 120 · Medusaurio Puro (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y mágico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 18 studs y tiene 641 piezas. Es un **dinosaurio enorme** (un saurópodo de **cristal blanco brillante** con luces rosas y azules, cristales de neón en el lomo y una cola que se enrosca con flecos) cuya **cabeza es una campana de medusa semitransparente** que brilla, con líneas y puntos de luz y un borde rosa, ojos brillantes y **28 tentáculos largos de neón rosa, azul y lila pastel** colgando. Alrededor flotan **orbes de luz**. Está en un **arrecife de coral** en el fondo del mar con arena, corales de varias formas y colores, algas, conchas y rocas. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: pulsos de luz (ritmo 2), burbujas (ritmo 80), destellos (ritmo 60), polvo marino (ritmo 40), corriente (ritmo 30), luz pulsante, orbes (ritmo 20), gotas y **2 luces**. **Animaciones:** `GlowMove = "bellow"`: **la campana late y suelta pulsos de luz** (la campana y sus líneas llevan `GlowColor`, con `GlowFx` en anillos); y `TakeOff`: **flota hacia arriba ondulando los tentáculos** (`TakeOffFx`). Los tentáculos son piezas `Head`.
- **Dónde:** `ServerStorage.CreatureBuilders.Medusaurio` → `Models.Bichos["120"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la campana cambia de color y el cuerpo sube 2,8 studs al flotar. Sin errores en la consola.
- **Notas:** la campana es solo una carcasa (no tiene piezas dentro) para que el contorno del `Highlight` no dibuje rayas a través de ella. El siguiente es el 121 (Experimento #001); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 119 · Gargolasaurio (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 17,8 studs y tiene 508 piezas. Es un **raptor gigante de piedra gris agazapado encima de una columna gótica**: piedra a bloques con **grietas** y **musgo verde**, pinchos en el lomo, garras de piedra agarrando el capitel, **alas de murciélago de piedra** medio plegadas (con dedos, membrana de placas y musgo) y una cola larga que se enrosca columna abajo y acaba en una hoja. La cabeza (×1,3) tiene **cuernos curvos**, **ojos rojos de neón**, cejas, gorguera y la boca abierta con dientes. La columna tiene arcos góticos con ventanas iluminadas, ganchos y musgo, sobre el **tejado de una catedral** con pináculos y charcos de lluvia. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: polvo de piedra (ritmo 60), lluvia (ritmo 80), murciélagos (ritmo 5), relámpagos (ritmo 2), destellos de los ojos, piedrecitas (ritmo 20), niebla y **2 luces**. **Animaciones:** `WingBurst`: **la piedra se agrieta y despierta abriendo las alas** (`BurstFx` de trozos de piedra, `BurstLight`); y `TakeOff`: **salta de la columna y planea** (`TakeOffFx`). No se pasea (`NoWander`).
- **Dónde:** `ServerStorage.CreatureBuilders.Gargolasaurio` → `Models.Bichos["119"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: sube 3,6 studs al saltar, las alas se mueven 3,8 respecto al cuerpo y la columna no se mueve. Sin errores en la consola.
- **Notas:** el siguiente es el 120 (Medusaurio Puro); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 118 · Megalodón Mutante (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 17 studs y tiene 525 piezas. Es un **megalodón gigantesco gris** que **camina erguido sobre patas musculosas de dinosaurio** con garras, con bracitos con garras, barriga blanca, branquias, aleta dorsal, aletas pectorales y cola de tiburón. Está cubierto de **cicatrices rojas cosidas** y de **placas de metal atornilladas** (cuatro tornillos cada una). Tiene **un ojo mecánico** (cuenca y anillo de metal con tornillos, luz roja y un cable) en un lado y un ojo normal en el otro, y una **boca enorme abierta** con filas de dientes, lengua y babas. Está en un **muelle industrial roto** junto al mar: tablones, pilotes, charcos, chatarra, bidones (algunos con señal de peligro) y una grúa oxidada con luz roja. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: agua (ritmo 80), gotas (ritmo 50), chispas del ojo (ritmo 30), burbujas (ritmo 40), saliva (ritmo 30), temblor al pisar (ritmo 40), humo (ritmo 30), destellos y **2 luces**. **Animaciones:** `Chomp`: **corre y da un mordisco gigante** (`ChompFx`); `Uncoil`: **el ojo mecánico se ilumina y escanea con un láser rojo** (piezas `CosmicBeam` que van con la cabeza, `BeamFx`); y `HeadSnap`: gira la cabeza a tirones, como un robot.
- **Dónde:** `ServerStorage.CreatureBuilders.MegalodonMutante` → `Models.Bichos["118"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el láser se enciende (transparencia 0,15) y la cabeza se mueve al morder y caminar. Sin errores en la consola.
- **Notas:** el siguiente es el 119 (Gargolasaurio); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 117 · Plesio Eléctrico (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 17,6 studs y tiene 481 piezas. Es un **plesiosaurio enorme con cuerpo de anguila eléctrica** a **franjas amarillas y negras** (con escamas, galones, cresta y la barriga clara), con un **cuello largo en S** que sale de un **lago oscuro y tormentoso**, cuatro aletas a franjas, la cola enroscada, **ojos azul eléctrico** y la boca abierta con dientes y brillo azul. En el lomo lleva **cuatro bobinas Tesla plateadas** (base, anillos, toroide y bola de energía con rayos) unidas por **arcos eléctricos** (`Beam`). El lago tiene olas, rocas y agujas de piedra. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: rayos (ritmo 20), chispas (ritmo 100), arcos eléctricos (7 `Beam`), destellos (ritmo 60), agua (ritmo 40), burbujas (ritmo 40), humo (ritmo 30), luz parpadeante, ondas y **2 luces**. **Animaciones:** `GlowMove = "flare"`: **las bobinas se cargan y lanza una descarga eléctrica enorme** (`GlowColor` en las bolas, `GlowFx`); y `Breach`: **se sumerge y sale del agua soltando chispas** (`DiveFx`; la barriga escondida bajo el agua sale al saltar). No se pasea (`NoWander`).
- **Dónde:** `ServerStorage.CreatureBuilders.PlesioElectrico` → `Models.Bichos["117"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las bolas de las bobinas cambian de color (0,47), el cuerpo sale del agua 4,4 studs y el lago no se mueve. Sin errores en la consola.
- **Notas:** el siguiente es el 118 (Megalodón Mutante); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 116 · Ala de Cristal (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 17 studs y tiene 660 piezas. Es un **pterosaurio gigante** posado en lo alto de un **pico de cristales negros y rosas**, con las **alas desplegadas en V** hechas de **cientos de fragmentos de cristal negro unidos por energía rosa de neón**: cada ala tiene un hueso del borde con articulaciones rosas, una garra y 45 fragmentos con uniones brillantes y líneas de energía entre ellos (los de fuera flotan un poco separados, con `Drift`). Tiene el cuerpo de cristal negro facetado con vetas rosas, patas con garras rosas, la cabeza agrandada (×1,45) con **cresta de cristales**, **pico largo** con filo rosa y **ojos rosas brillantes**, y una cola de cristal. Alrededor flotan trozos de cristal. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: fragmentos girando (ritmo 40), chispas rosas (ritmo 80), destellos (ritmo 60), rayos entre fragmentos (ritmo 5), polvo de cristal (ritmo 50), estrellas, viento, luz pulsante y **2 luces**. **Animaciones:** `WingBurst`: **las alas se rompen en fragmentos que giran y se vuelven a juntar** (`BurstFx`, `BurstLight`); y `TakeOff`: **bate las alas lanzando una ráfaga de cristales** (`TakeOffFx`). No se pasea (`NoWander`).
- **Dónde:** `ServerStorage.CreatureBuilders.AlaCristal` → `Models.Bichos["116"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: sube 3,4 studs al batir las alas, los fragmentos se separan hasta 9,8 studs y vuelven, y el pico no se mueve. Sin errores en la consola.
- **Notas:** el siguiente es el 117 (Plesio Eléctrico); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 115 · Megaloceros Espíritu (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y majestuoso**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 18,4 studs y tiene 511 piezas. Es un **ciervo gigantesco y majestuoso de blanco espiritual**, con patas largas y finas, pezuñas doradas, orejas y **ojos rosas brillantes**. Lleva unas **astas doradas enormes abiertas como alas**, muy ramificadas, con **flores de cerezo** rosas en las puntas y las ramas. Tiene un **manto de enredaderas verdes** con flores rosas sobre el lomo, con lianas colgando y hojas en las patas y el cuello. Está en un **claro de bosque sagrado** con musgo, un arroyo y una cascadita, **piedras con runas** moradas, un **torii** rojo, **farolillos de papel** y arbustos en flor. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: pétalos (ritmo 100), orbes de espíritu (ritmo 30), luz espiritual, mariposas (ritmo 20), destellos dorados (ritmo 50), hojas (ritmo 40), farolillos (ritmo 5), rayos de luz y **2 luces**. **Animaciones:** `Rear`: **se alza y las astas florecen soltando una lluvia de pétalos** (`StompFx` y `QuakeFx` son pétalos); y `GlowMove = "flare"`: **hace una reverencia y los farolillos se encienden** (los farolillos y las flores llevan `GlowColor`, con `GlowFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.MegalocerosEspiritu` → `Models.Bichos["115"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cabeza sube 2,4 studs al alzarse y los farolillos cambian de color (1,11). Sin errores en la consola.
- **Notas:** el cuerpo es opaco: con piezas semitransparentes, el contorno del `Highlight` de los Secretos dibuja rayas por dentro. El siguiente es el 116 (Ala de Cristal); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 114 · Rompefauces (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 17,4 studs y tiene 754 piezas. Es un **monstruo colosal negro** de bloques, a cuatro patas, con **garras de neón morado**. Su cabeza es una **boca que se abre en cuatro mandíbulas como una flor de dientes** (arriba, abajo, izquierda y derecha): cada pétalo tiene un borde de bloques negros, **filas de dientes blancos** apuntando hacia dentro y el **interior de neón morado**, con una garganta brillante en el centro y ojos morados encima. Del lomo y la cola le salen **cristales negros con borde morado**. Está en el **borde de una grieta** que brilla morada en zigzag, con losas rotas, escombros y **rocas flotando** a su alrededor. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: succión de partículas hacia la boca (ritmo 80), fragmentos (ritmo 30), chispas moradas (ritmo 50), destellos (ritmo 40), humo (ritmo 40), rayos (ritmo 5), polvo, ondas y **2 luces**. **Animaciones:** el pétalo de arriba va con la cabeza, el de abajo es la mandíbula y los de los lados son piezas `Frill`; `Frill`: **abre las cuatro mandíbulas y lo succiona todo** (`Spit` delante de la boca, hacia dentro); y `GlowMove = "flare"`: **los cristales de la espalda brillan y lanza rayos** (`GlowColor`, `GlowFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.Rompefauces` → `Models.Bichos["114"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: los pétalos de la boca se abren 2,3 studs y los cristales cambian de color (0,8). Sin errores en la consola.
- **Notas:** el siguiente es el 115 (Megaloceros Espíritu); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 113 · Espino Cósmico (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico e imponente**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 18,6 studs y tiene 616 piezas. Es un **espinosaurio gigantesco azul noche** hecho de bloques, a cuatro patas, con **garras enormes de neón morado** (las delanteras más largas, con la punta rosa), una cresta morada, ojos brillantes y un **hocico largo de cocodrilo** con dientes blancos. En el lomo tiene una **vela colosal que es una ventana al espacio**: espinas azules con puntas de neón morado y, entre ellas, un panel oscuro lleno de estrellas con una **galaxia en espiral** brillante y nebulosa en el centro (por los dos lados). La cola tiene una vela baja. Está en un **charco de agua cósmica brillante** con estrellas reflejadas y rocas, con **planetas en órbita**. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: estrellas de la vela (ritmo 100), nebulosa (ritmo 40), polvo cósmico (ritmo 60), cometas (ritmo 5), destellos (ritmo 50), agua cósmica (ritmo 40), rayos de luz, ondas y **2 luces**. **Animaciones:** `GlowMove = "flare"`: **la vela se ilumina y dispara una lluvia de estrellas** (las estrellas y la galaxia llevan `GlowColor`, con `GlowFx`); y `Dive`: **se lanza al agua cósmica y atrapa un pez de luz** (`DiveFx`; el pez de la boca también brilla).
- **Dónde:** `ServerStorage.CreatureBuilders.EspinoCosmico` → `Models.Bichos["113"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cabeza baja 6,9 studs al zambullirse y las estrellas de la vela cambian de color (0,43). Sin errores en la consola.
- **Notas:** el siguiente es el 114 (Rompefauces); su hoja ya se ha pedido.

## 2026-10-29 · bbogatell (Claude) · Bicho 112 · Jefe Esqueleto Cósmico (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico e imponente**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 17,6 studs y tiene 451 piezas. Es un **esqueleto colosal de T-Rex** de huesos blanco hueso: columna con pinchos, pelvis, patas de huesos con rótulas y garras, bracitos, cola de vértebras con costillitas y un cráneo enorme (×1,25) con fenestras, dientes grandes y las fauces abiertas con brillo morado. Tiene las **costillas abiertas** y **dentro del pecho una galaxia que gira** (núcleo brillante y cuatro brazos de estrellas de neón morado, azul y blanco), y **ojos cian de neón** con llamas cian. Lleva **fragmentos de armadura cósmica** (placas oscuras con borde de neón y un cristal) en hombros, lomo, cráneo, patas y cola. Está sobre un **asteroide flotante** con cráteres que brillan, cristales y rocas por debajo, con **planetas en órbita** (dos con anillo) y asteroides pequeños girando. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: estrellas saliendo del pecho (ritmo 80), polvo cósmico (ritmo 60), polvo de hueso (ritmo 40), cometas (ritmo 5), nebulosa (ritmo 30), destellos (ritmo 40), llamas cian en los ojos (ritmo 30), rugido y **2 luces**. **Animaciones:** la galaxia es un `Ring` con `RingFollow = "body"`; `Roar`: **ruge y la galaxia del pecho explota en estrellas** (`RoarFx` en el pecho); y `Stomp`: **pisotón cósmico** (`StompFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.EsqueletoCosmico` → `Models.Bichos["112"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la galaxia gira dentro del pecho (las estrellas se mueven 4,2 studs respecto al cuerpo), los planetas dan la vuelta y la cabeza se mueve al caminar y rugir. Sin errores en la consola.
- **Notas:** el siguiente es el 113 (Espino Cósmico); su hoja ya se ha pedido.

## 2026-10-29 · seguo970 (Claude) · Pala 19: Pala de Cuarzo montada y animada
**Qué:** la pala 19 es el modelo `Pala19_Cuarzo.glb`: hoja de cristales rosas y cian, mango de roca morada casi negra con trenzado y setitas que brillan, y dos cristales que orbitan con su anillo.
- **Materiales:**
  - Roca: Basalt #2E1F45; el trenzado en un tono más claro.
  - Cristales: Glass rosa y cian, con núcleos Neon que brillan desde dentro.
  - Setas: sombrero Neon cian y tallo SmoothPlastic.
  - Anillos: Neon lila.
- **Animación:**
  - Los dos cristales orbitan el mango a 0,6 rad/s, giran sobre su eje largo (1,5 rad/s) y suben y bajan. Cada anillo acompaña a su cristal.
  - Los núcleos y las luces (rosa en la cabeza, cian en el collar y en el pomo) pulsan cada 2,4 s.
  - Las setas parpadean un poco.
- **Efectos:**
  - Esporas cian que suben desde el mango.
  - Destellos rosas y cian en la cabeza y esquirlas flotando alrededor de la hoja.
  - Chispas eléctricas cian a lo largo del mango que salen a ratos.
  - 25 esquirlas al sacarla.
- **Al cavar:** esquirlas rosas y cian, polvo morado y un destello de la luz de la cabeza.
**Dónde:**
- `ReplicatedStorage.Models.Palas.L19`: escala ×1,3 (6,8 studs). La mano izquierda va justo encima del pomo y la derecha queda bajo el collar. Los Attachments del prompt (Tip, HeadCenter, Pommel, OrbitCenter) están en el `Handle`.
- `StarterPlayerScripts.ShovelFx`:
  - Nuevo bloque `ShovelZap`: Beams que se encienden 0,25 s cada 1–3 s con una curva al azar.
  - Nueva función `crystalDig` en `DIG_FX.L19`.
  - `Crystals_Pink` añadida a la búsqueda de la hoja.
- El modelo importado se ha movido a `ServerStorage.Pala19_Cuarzo`.
**Probado:** en Play con `Debug "level" 19`: se equipa, las órbitas se mueven, las chispas y las partículas salen, y el efecto de cavar funciona. Sin errores. No se ha mirado en la tienda, en móvil ni con otro jugador.
**Notas:** no se han hecho la animación propia de cavar (usa la del juego), el balanceo en la mano, el sonido ni el ajuste por calidad gráfica.

## 2026-10-29 · seguo970 (Claude) · Pala 22: el diamante de la boca apunta hacia fuera
**Qué:** el diamante rojo de la boca de la pala 22 está en el mismo sitio, pero girado: la punta sale desde el fondo de la mandíbula hacia fuera de la boca, en vez de apuntar hacia abajo.
**Dónde:** `ReplicatedStorage.Models.Palas.L22.DiamanteBoca` y `DiamanteBocaBrillo` (orientación), y el `C0` de su Motor6D `DiamanteFlota`. Sigue girando sobre su eje (ahora el eje de la punta).
**Probado:** en Play. La punta queda alineada con la línea bisagra → diamante (0,99). Visto de lado: apunta a la abertura de la boca.

## 2026-10-29 · seguo970 (Claude) · Pala 22: sin lengua, con un diamante rojo flotando en la boca
**Qué:** se han quitado la lengua y la bola roja de la garganta de la pala 22. En su lugar, un diamante rojo flota entre las mandíbulas: gira despacio, sube y baja, brilla por dentro y suelta destellos rojos. Los dos agujeros de la nariz eran de la misma pieza y también se han ido.
**Dónde:**
- `ReplicatedStorage.Models.Palas.L22`:
  - Ya no tiene `Mouth_Interior`. Las dos versiones (la original y la de la lengua fina) están en `ServerStorage` como `Mouth_Interior_L22_antigua` y `Mouth_Interior_L22_fina`.
  - Piezas nuevas: `DiamanteBoca`, que es el diamante del juego (`ReplicatedStorage.Assets.Diamond`) sin textura, en Glass rojo #E00012 y de 0,55 studs; y `DiamanteBocaBrillo`, su núcleo Neon.
  - El Motor6D `DiamanteFlota` lleva la etiqueta `ShovelOrbit`, con SpinSpeed 70 y Bob 0,05.
**Probado:** en Play con `Debug "level" 22`. Visto de cerca: el diamante queda en la boca abierta, entre los dientes, sin tocar las mandíbulas. Al cavar sigue saliendo el efecto y no hay errores.

## 2026-10-29 · seguo970 (Claude) · Pala 22: lengua más fina y garganta más pequeña
**Qué:** en la boca del T-Rex de la pala 22, la lengua es ahora fina y la bola roja de la garganta que había antes de la lengua es la mitad de grande, pegada al fondo de la boca.
- **Lengua:** 0,12 de grosor (antes 0,27) y 0,15 de ancho (antes 0,26), sin mover la raíz ni la punta.
- **Garganta:** ×0,5.
**Dónde:**
- La pieza `ReplicatedStorage.Models.Palas.L22.Mouth_Interior` es la nueva, hecha con `tools/modelos/L22/lengua_fina.py` (Blender) a partir del GLB e importada como `Pala22_Lengua.glb`.
- La pieza antigua está guardada en `ServerStorage.Mouth_Interior_L22_antigua`.
**Probado:** visto en Studio (Edit) con una copia de la pala. No se ha probado en Play después del cambio, pero la pieza va soldada al `Handle` igual que antes.

## 2026-10-28 · seguo970 (Claude) · Pala 22: normales al revés arregladas
**Qué:** la pala 22 tenía las normales al revés y se veía hueca desde algunos ángulos. Ahora se ve sólida.
**Dónde:** `ReplicatedStorage.Models.Palas.L22`: `DoubleSided = true` en las 35 MeshParts. Es el mismo arreglo que en la pala 10.
**Probado:** en Play con `Debug "level" 22`. Se ve sólida, también la cabeza vista de lado.

## 2026-10-28 · seguo970 (Claude) · Pala 22: Pala del Guardián Rex montada y animada
**Qué:** la pala 22 es el modelo `Pala22_GuardianRex.glb`, la versión de las 23:43, no la del zip. Es una cabeza de T-Rex de oro con la boca abierta y los ojos rojos, un mango de oro con rubíes, una melena de plumas rojas y un pomo de garra con rubí. A su alrededor orbitan 5 rubíes con anillo y 7 monedas.
- **Materiales:**
  - Oro: Foil #FFC247.
  - Rubíes: Glass rojo; los que orbitan llevan dentro un núcleo Neon.
  - Ojos: Neon.
  - Boca: Neon rojo oscuro.
  - Plumas: rojo; el cañón de las plumas en Foil.
- **Animación:**
  - La mandíbula respira (±4° cada 3 s).
  - Las dos capas de la melena ondulan ±3°, desfasadas.
  - Los rubíes y las monedas orbitan el mango a 0,5 rad/s; giran sobre sí mismos (las monedas a 3 rad/s) y suben y bajan. Cada anillo acompaña a su rubí.
  - Los ojos cambian de brillo y las luces rojas pulsan cada 2 s.
- **Efectos:** chispas doradas alrededor de la cabeza, monedas brillantes, brasas rojas, destellos sobre los rubíes y una ráfaga dorada al sacarla.
- **Al cavar:** la mandíbula muerde (se cierra 18°) y salen lluvia de monedas y chispas doradas. Sin temblor de cámara.

**Dónde:**
- `ReplicatedStorage.Models.Palas.L22`: escala ×1,4 (unos 7,2 studs). La mano izquierda va justo encima de la garra del pomo.
- Los Attachments del prompt (ojos, boca, bisagra, melena, punta, rubí del pomo) están en el `Handle`. El JSON `_info.json` no venía, así que están sacados de la geometría.
- `StarterPlayerScripts.ShovelFx`: nueva función `coinDig` en `DIG_FX.L22` y `Skull_Gold` añadida a la búsqueda de la hoja.
- El modelo importado está en `ServerStorage.Pala22_GuardianRex`. Se había importado dos veces y la copia sobrante se ha borrado.

**Probado:** en Play con `Debug "level" 22`:
- Se equipa.
- La mandíbula cierra hacia el cráneo.
- Las órbitas y la melena se mueven.
- El efecto de cavar sale.
- Sin errores.

No se ha mirado en la tienda, en móvil ni con otro jugador.

**Notas:**
- La melena cubre casi toda la mitad de arriba del mango, así que la mano derecha queda entre las plumas. Para que las dos manos quepan por debajo, la pala tendría que medir unos 12 studs.
- No se ha añadido el Highlight de contorno oscuro (no queremos contornos) ni el temblor de cámara, el sonido o el balanceo en la mano.

## 2026-10-28 · seguo970 (Claude) · Palas 17 (Costilla de Gigante) y 18 (Sepulturero) montadas y animadas
**Qué:** las dos palas son los modelos importados de sus prompts. Sin texturas subidas: solo materiales de Roblox y colores del prompt.

**Pala 17, Costilla de Gigante:**
- **Aspecto:** hueso marfil en Limestone (hoja de omóplato, mango de vértebras, calaveras y fragmentos), vendas de Slate oscuro, garras y dientes claros, y ojos de Neon verde con luz que pulsa.
- **Pomo:** la mandíbula de la calavera se abre y cierra (0–12°) y se abre del todo al cavar.
- **Calaverita flotante:** da una vuelta al mango cada 8 s, sube y baja, castañetea y deja una estela de fuego verde.
- **Fragmentos:** 25 trozos de hueso flotan, giran sobre sí mismos y se desplazan un poco alrededor del mango.
- **Efectos:** fuego verde en los bordes de la hoja (partículas y Beams con textura de llama), en el collar y en el pomo; niebla; polvo de hueso con chispas verdes; y polvo al sacarla.
- **Al cavar:** polvo de hueso con una llamarada verde.

**Pala 18, Sepulturero:**
- **Aspecto:** hoja de hierro negro, mango de madera, cadenas de acero, cruz y calavera de piedra, y ojos Neon que cambian de color.
- **Farol:** cuelga de la argolla del collar y siempre hacia abajo en el mundo, como un péndulo. Se balancea (±6°, 1,5 Hz), reacciona al moverse sin pasar de 35° y tiene la llama y la luz verde parpadeando, con chispas.
- **Efectos:** fuego verde en la hoja, el pomo y las cadenas de abajo; niebla en el mango; almas verdes (humo) y motas flotando; y 5 piedrecitas oscuras girando alrededor del mango.
- **Al cavar:** llamarada verde y almas que suben.

**Dónde:**
- `ReplicatedStorage.Models.Palas.L17`: ×1,3. La mano izquierda va sobre la calavera del pomo y la derecha queda bajo las garras del collar. La malla `Handle` del modelo se llama ahora `HandleMesh`.
- `ReplicatedStorage.Models.Palas.L18`: ×1,15. La mano izquierda va sobre la cruz del pomo. El farol lleva el Motor6D `Farol` con la etiqueta `ShovelHang`.
- `StarterPlayerScripts.ShovelFx`:
  - `ShovelOrbit` acepta `Bob`/`BobPeriod`/`BobPhase`.
  - Nuevo bloque `ShovelHang` (atributos HangDir, Sway, SwayHz, MaxTilt).
  - Nuevas funciones `boneDig` (L17) y `soulDig` (L18).
- Los modelos originales se han movido a `ServerStorage.Pala17_CostillaGigante` y `ServerStorage.Pala18_Sepulturero`.

**Probado:** las dos en Play con `Debug "level" 17/18`:
- Se agarran por el mango.
- Las mandíbulas abren hacia fuera; la de la calaverita salía al revés y se ha corregido.
- El farol cuelga recto (máximo 41° al caminar y cavar).
- Los efectos de cavar salen.
- Sin errores.

En la 17 se han bajado las luces verdes, la niebla y los Beams, porque tapaban el hueso.

No se ha mirado en la tienda, en móvil ni con otro jugador.

**Notas:**
- No se ha hecho lo siguiente:
  - El escaparate con fondo carmesí en Workspace.
  - La variable `VFX_QUALITY`.
  - Los fragmentos que salen disparados al cavar (solo giran más rápido).
  - El sonido.
  - La KeyframeSequence propia: usan la animación de cavar del juego.
- La pala 17 mide ~8,4 studs para que quepan las dos manos debajo de las garras.

## 2026-10-28 · seguo970 (Claude) · Pala 16: Pala de Diente de Megalodón montada y animada
**Qué:** la pala 16 es el modelo `Pala16_MegalodonTooth`, que ya venía importado.
- **El modelo:** la hoja es un diente de megalodón de color marfil con una raíz de piedra. El mango es una espina azul con vértebras de hueso y aletas de tiburón, y acaba en una cola de tiburón. Un pez payaso nada alrededor de la raíz de la hoja.
- **Colores:** los del prompt, con SmoothPlastic y Basalt en la raíz. Sin texturas subidas.
- **Pez payaso:** da una vuelta en elipse cada 4 s, sube y baja ±0,75 y mira hacia donde nada, moviendo un poco el cuerpo. Al sacar la pala sale nadando desde la punta. Si el jugador está quieto, de vez en cuando se para y da una vuelta rápida.
- **Efectos:**
  - Tres hilos de agua cian (Beams) giran alrededor del mango y la raíz.
  - Salen burbujas por la punta, la raíz y la cola, y gotitas a ráfagas.
  - Motas rojas y blancas flotan alrededor.
  - Una luz cian suave pulsa en la hoja.
  - Al sacarla salen 15 burbujas.
- **Al cavar:** sale el mismo chapoteo de burbujas, gotas y destello que en la pala 15, sin temblor de cámara.
**Dónde:**
- `ReplicatedStorage.Models.Palas.L16`: escala ×1,25. La mano izquierda va sobre el final de la espina, cerca de la cola. El pez lleva el Motor6D `PezOrbita` con la etiqueta `ShovelFish`. Los hilos de agua están en la pieza `AguaGiro`, que tiene un `ShovelOrbit`.
- `StarterPlayerScripts.ShovelFx`:
  - Nuevo bloque `ShovelFish` (atributos RadiusX/RadiusZ, Bob, Period, Wiggle, WiggleHz, TipY, Roll).
  - `DIG_FX.L16 = coralDig` y `Blade_Tooth` en la búsqueda de la hoja.
  - `ShovelPulse` en emisores ya no baja de 0, así que un `Min` negativo hace pausas entre ráfagas.
- El modelo original se ha movido a `ServerStorage.Pala16_MegalodonTooth`.
**Probado:** en Play con `Debug "level" 16`:
- La pala se equipa sin errores.
- El pez se mueve y no se mete en la caja de la hoja (pasa como mínimo a 0,41).
- El efecto de cavar sale.
- Luego, mirándola en pantalla: el agarre está bien (manos en la espina) y el pez nada derecho, de perfil.
- Los hilos de agua salían rectos, así que se ha cambiado el signo de `CurveSize1`. Ahora rodean el mango.

No se ha mirado en la tienda, en móvil ni en la mano de otro jugador.
**Notas:**
- Si el pez se tuerce, se endereza con el atributo `Roll` de `PezOrbita`.
- Beams: con las dos `Axis` en la tangente del giro, `CurveSize0` es positivo y `CurveSize1` es negativo.
- El pez nada a unos 1,6 del eje, como pide el prompt; si se ve muy separado, baja `RadiusX`/`RadiusZ`. No se ha añadido sonido de chapoteo ni temblor de cámara.

## 2026-10-28 · seguo970 (Claude) · Pala 15: Pala de Coral Abisal montada y animada
**Qué:** la pala 15 es el modelo `Pala15_CoralAbisal`, que ya venía importado en Workspace. Tiene una hoja de ramas de coral rojo, rosa, magenta y salmón, un mango de hueso con garras, una perla azul brillante abajo, agua en espiral alrededor del mango, 30 burbujas y 3 gotas.
- **Colores y materiales:** los del prompt. Coral en SmoothPlastic; hueso en Marble; perla y agua en Glass. Dentro de la perla hay una esfera Neon azul.
- **Animación:**
  - El agua gira alrededor del mango a 60°/s.
  - Las burbujas y las gotas suben y bajan un poco.
  - La luz azul de la perla pulsa (1,2–1,8 cada 2 s) y la luz rosa de la hoja respira (0,6–1,0).
  - Suelta burbujas en la perla, en la hoja y a lo largo del mango, gotas que caen desde la hoja y destellos en la perla.
  - Al sacarla hace una salpicadura de 15 burbujas.
- **Al cavar:** sale una ráfaga de burbujas y gotas de agua, y la luz rosa de la hoja da un destello. Sin temblor de cámara.
**Dónde:**
- `ReplicatedStorage.Models.Palas.L15`: escala ×1,35. La mano izquierda va justo encima de las garras. Los anclajes del JSON son Attachments en el `Handle`.
- `StarterPlayerScripts.ShovelFx`: nueva función `coralDig` en `DIG_FX.L15`, `Blade_Core` añadida a la búsqueda de la hoja, y atributo `HoldUntil` para que `ShovelPulse` no pise el destello.
- El modelo original se ha movido a `ServerStorage.Pala15_CoralAbisal`.
**Probado:** en Play con `Debug "level" 15`:
- Las dos manos quedan en el mango.
- El agua gira y las burbujas se ven.
- El golpe saca la ráfaga.
- Sin errores en Output.

No se ha mirado en la tienda, en móvil ni en la mano de otro jugador.
**Notas:**
- Sin texturas subidas, Highlight ni KeyframeSequence propia: usa la animación de cavar del juego.
- Las burbujas usan la textura `sparkles_main` de Roblox.
- Si va lenta en móvil, se puede poner `RenderFidelity = Automatic` en el coral.

## 2026-10-28 · seguo970 (Claude) · Pala 14: Pala de Magma importada y animada
**Qué:** la pala 14 es ahora el modelo `PalaDeMagma.glb`: hoja de magma rojo-naranja-amarillo en un marco de bloques de roca negra con tornillos, lava goteando, mango de adoquines volcánicos con grietas de lava y 3 anillos de oro fundido, pomo de roca con banda de oro, y escombros y gotitas flotando.
- **Colores:** los colores por vértice del archivo, que en Roblox se ven, con `Color` blanco. El oro es Foil.
- **Animación:**
  - el magma de la hoja y la lava del mango, del pomo y de las coladas laten entre su color y un tono más cálido, desfasados;
  - luz naranja en la hoja que respira (1,6–2,4 cada 1,5 s) y otra más suave en el pomo;
  - los escombros y las gotitas flotantes orbitan alrededor del mango, cada grupo en un sentido;
  - brasas subiendo, calor tenue;
  - gotas de lava que caen de las coladas y de los anillos de oro (siempre hacia abajo).
- **Al sacarla:** estallido de brasas.
- **Al cavar:** brasas y salpicadura de gotas de lava (sin temblor de cámara).

**Dónde:**
- Nuevo `ReplicatedStorage.Models.Palas.L14`, a escala 1,35 (8,4 studs) para que las manos quepan entre el pomo y el collar.
- `FX_Debris` y `FX_LavaDroplets` van con Motor6D `ShovelOrbit`; el magma y la lava con `ShovelColor`.
- `ShovelFx`: `DIG_FX.L14 = magmaDig`, y se busca `Blade_Magma` para el efecto.
- Original en `ServerStorage.PalaDeMagma`.

**Probado:** en Play con `Debug "level" 14`:
- la mano izquierda va encima del pomo y la derecha al borde del collar;
- la luz late, el color de la hoja cambia y los escombros giran;
- no hay errores en la consola.

Captura en la mano.
**Notas:** antes se había mandado otra versión de esta pala (`PalaMagma`, OBJ de 10 piezas); el importador la juntó en una sola pieza y no se usa. Para eso queda `tools/obj_a_glb.py`, que pasa un OBJ de varias piezas a GLB con Blender sin juntarlas.

## 2026-10-28 · seguo970 (Claude) · Pala 30: planetas de la cabeza colocados en espejo
**Qué:** los 4 planetas grandes de la cabeza de la pala 30 estaban a distancias muy distintas de la hoja (de 0,7 a 1,7 studs). Ahora van en espejo, dos a cada lado: los dos rosas arriba a 1,33 studs del centro de la hoja, y el azul y el morado abajo a 1,59. Siguen girando sobre sí mismos con sus anillos.
**Dónde:** `ReplicatedStorage.Models.Palas.L30`: `Planet_*_Head` y `PlanetRing_*_Head` (posición y `C0` de su Motor6D). **Copia de antes:** `ServerStorage.CopiasPalas.L30_v1`.
**Probado:** captura de frente de la pala sola.

## 2026-10-28 · seguo970 (Claude) · Pala 30 nueva: Pala Divina del Diamante (modelo nuevo, animada)
**Qué:** la pala 30 es ahora el modelo nuevo `PalaDivinaDelDiamante.glb`. Tiene hoja, mango y pomo de diamante, un diamante pequeño brillando dentro de la hoja, alas de cristal, marco y doble halo de oro, gema estrella, cintas arcoíris, 9 planetas, colgantes de estrellas y un T-Rex galáctico diminuto.
- **Materiales:**
  - diamante: Glass sobre el atlas del archivo;
  - diamante interior y gema: Neon;
  - oro y anillos: Foil;
  - planetas: SmoothPlastic con brillo;
  - cintas y T-Rex: su textura del importador.
- **Animación:**
  - las alas ondean como una bandera: la onda va de la raíz a la punta, en espejo;
  - el halo de fuera gira 20°/s y el de dentro −30°/s;
  - los anillos del mango y las cintas giran alrededor de la pala;
  - los planetas giran sobre sí mismos;
  - los 6 colgantes hacen de péndulo;
  - el diamante interior late cada 2,5 s;
  - el T-Rex galáctico camina alrededor del mango (una vuelta cada 6 s), moviendo patas, bracitos, cola, cabeza y mandíbula.
- **Efectos:**
  - halo arcoíris con rayos dorados detrás de la hoja;
  - destellos en la hoja, el halo y las alas;
  - polvo de estrellas cayendo de las alas;
  - una estrella fugaz de vez en cuando;
  - rastro galáctico detrás del T-Rex;
  - luces en la guarda y en el diamante interior;
  - estallido arcoíris al sacarla.
- El efecto al cavar sigue siendo el de las palas divinas.

**Dónde:**
- `ReplicatedStorage.Models.Palas.L30` se sustituye por el modelo nuevo. Los 44 huesos van bajo `RootPart`, soldada a un `Handle` invisible.
- Huesos con la etiqueta `ShovelBone` (alas, colgantes, T-Rex) y piezas rígidas con los Motor6D del importador etiquetados `ShovelOrbit` (halos, anillos, cintas, planetas).
- `ShovelFx`: los `ShovelBone` admiten `Pivot` (girar alrededor de un punto: así el T-Rex rodea el mango) y se busca `Blade_Diamond` para el efecto al cavar.
- **Pala 30 anterior guardada:** `ServerStorage.CopiasPalas.L30_antigua`.
- Original importado en `ServerStorage.PalaDivinaDelDiamante`.

**Probado:** en Play con `Debug "level" 30`:
- la mano izquierda va encima del pomo y la derecha bajo la guarda;
- las alas se mueven hasta unos 15° y los muslos del T-Rex unos 25°;
- el T-Rex recorre 2 studs en 1,6 s alrededor del mango, y el halo gira;
- no hay errores en la consola.

Capturas en la mano y de cerca del T-Rex.
**Notas:** la textura del atlas se ve bien en Play. No se ha probado en móvil (alas con 20 huesos y T-Rex con 17).

## 2026-10-25 · bbogatell (Claude) · Bicho 111 · Tralalerodonte (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y gracioso**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 16,6 studs y tiene 540 piezas. Es un **tiburón-dinosaurio gigante** azul tiburón con la barriga blanca (pectorales y abdominales), branquias, aletas, una **aleta dorsal** grande y cola de tiburón con aleta en media luna. Está **de pie sobre tres patas musculosas** (dos delante y una detrás) con **zapatillas deportivas azul eléctrico**: suela blanca, puntera, lengüeta, cordones y el logo en los lados. Lleva **gafas de sol** negras con brillo, una sonrisa llena de dientes afilados y una **cadena de oro** gruesa con un colgante de diente de tiburón. Está en una **playa de noche** con arena, olas con espuma, conchas, estrellas de mar, una tabla de surf con un rayo y dos palmeras con cocos. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: notas musicales (ritmo 40), agua (ritmo 50), destellos dorados (ritmo 40), burbujas (ritmo 40), confeti (ritmo 30), ondas de baile (ritmo 2), gotas y **2 luces**. **Animaciones:** las tres patas son `FrontLeg` y giran con el cuerpo; `Dance`: **baila moviendo las tres patas con sus zapatillas** (`DanceFx`); y `Tumble`: **salta haciendo un mortal y cae de pie** (`TumbleFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.Tralalerodonte` → `Models.Bichos["111"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: sube 3,7 studs y da la voltereta (gira hasta 151° en las muestras). Sin errores en la consola.
- **Notas:** la hoja de ChatGPT pinta 4 zapatillas; se han hecho las 3 patas de la lista. El siguiente es el 112 (Jefe Esqueleto Cósmico); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 110 · Tiranosaurio Rex (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico e imponente**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 18 studs y tiene 728 piezas. Es **el rey**: un **T-Rex enorme verde oscuro con rayas negras** y la barriga crema a bandas, con musculatura brutal, escamas por todo el cuerpo y **cicatrices de batalla** rojas. Tiene una **cabeza gigantesca** con cejas marcadas, ojos amarillos y **dientes enormes**, en **pose de rugido** con las fauces muy abiertas (lengua y babas colgando), y una **corona dorada ladeada** con gemas. Tiene bracitos de dos garras, **patas como troncos** con garras y una cola gruesa a rayas. Está sobre una **roca enorme de la selva prehistórica** con helechos, piedras y **grietas moradas brillantes** en el suelo. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: rugido en anillo de sonido, polvo al pisar (ritmo 80), piedras que saltan (ritmo 30), saliva (ritmo 20), destellos de la corona (ritmo 30), hojas (ritmo 30), aliento (ritmo 40), brillo de las grietas y **2 luces**. **Animaciones:** `Roar`: **ruge con un anillo de sonido que hace temblar todo** (`RoarFx`); y `Stomp`: **pisotón que agrieta el suelo** (`StompFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.TiranosaurioRex` → `Models.Bichos["110"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la mandíbula se abre 40° más al rugir y el pie sube 0,8 studs en el pisotón. Sin errores en la consola.
- **Notas:** en el rig la mandíbula se abre con ángulo negativo, así que para una pose de boca abierta el constructor la gira en negativo. El siguiente es el 111 (Tralalerodonte); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 109 · Guardián del Anillo (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico e imponente**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 17 studs y tiene 535 piezas. Es un **ceratopsio gigante a cuatro patas con armadura completa de caballero**: placas plateadas con **ribete y remaches dorados** por todo el lomo, los costados y la cola, hombreras en capas con pincho, grebas con bandas doradas y rodilleras, y un peto con un **escudo heráldico** azul con cruz dorada. En la cabeza lleva un **yelmo** con cresta y **visera de rendijas** por la que brillan los ojos rojos, y de él salen los **dos cuernos grandes** (con anillas doradas) y el cuerno de la nariz. La **gola es un gran escudo** de placas con borde dorado, pinchos dorados, remaches y un emblema con gema azul; el cuerpo es gris. Detrás flota un **anillo de piedra gigantesco** que gira, con **runas azules de neón** y rocas flotando. Está en una **plaza de piedra antigua** con losas, estrado, escalones, columnas en ruinas y antorchas. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: runas del anillo (ritmo 30), chispas azules (ritmo 50), destellos metálicos (ritmo 40), polvo (ritmo 30), rayos del anillo (ritmo 5), estrellas (ritmo 30), una luz azul y **2 luces**. **Animaciones:** el anillo son piezas `Ring` que giran alrededor de su eje; `Uncoil`: **el anillo gira 6 veces más rápido y dispara un rayo de runas** (piezas `CosmicBeam` y `BeamFx`); y `Charge`: **embiste con los cuernos del yelmo** (`ChargeFx`, `StompFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.GuardianAnillo` → `Models.Bichos["109"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las piedras del anillo dan la vuelta (se desplazan 17 studs), el rayo se enciende (transparencia 0,4) y el yelmo se mueve hasta 14,9 en la embestida. Sin errores en la consola.
- **Notas:** el siguiente es el 110 (Tiranosaurio Rex); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 108 · Wendigosaurio (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y terrorífico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 18,8 studs y tiene 524 piezas. Es un **terópodo altísimo y escuálido** de piel gris ceniza hecha jirones sobre un **costillar al aire** (9 costillas por lado y esternón), con columna de vértebras con pinchos y patas largas y flacas con los huesos marcados y rodilleras de hueso. Tiene el **cráneo descarnado blanco hueso** con las cuencas oscuras, **ojos blancos de neón**, la mandíbula abierta llena de dientes, una **cornamenta de ciervo gigante** marrón oscuro, ramificada y con muchas puntas, y **garras larguísimas** (tres tramos por dedo) que llegan casi al suelo. Lleva una cola larga de vértebras con jirones. Está en un **bosque muerto de noche** con árboles secos, ramitas, hojas secas, escarcha, huesos y cráneos de ciervo. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: niebla blanca (ritmo 80), cuervos (ritmo 5), hojas secas (ritmo 40), escarcha (ritmo 30), ojos brillando, susurros en ondas, ceniza (ritmo 30) y **2 luces**. **Animaciones:** `Roar`: **se encorva y abre los brazos con las garras largas chillando** (`RoarFx`); y `Phase`: **desaparece en la niebla y reaparece de golpe** (`PhaseFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.Wendigosaurio` → `Models.Bichos["108"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: se vuelve casi invisible (0,95) y reaparece, y la cabeza se mueve hasta 12,8 studs. Sin errores en la consola.
- **Notas:** el siguiente es el 109 (Guardián del Anillo); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 107 · Krakensaurio (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 17,2 studs y tiene 956 piezas. Es un **plesiosaurio monstruoso rojo oscuro** que sale de un mar tormentoso: asoman el lomo con pinchos y las aletas, y se alza un **cuello larguísimo** con pinchos y la barriga más clara. La cabeza tiene las **fauces muy abiertas** llenas de dientes y **ojos magenta** brillantes. Le salen **tentáculos de kraken con ventosas rosas** (por pares, con su borde): 3 de la boca y 7 del lomo que se enroscan en espiral en la punta. Uno de ellos **aplasta un barco pirata pequeño** marrón, con casco de tablones, cubierta, dos mástiles, **velas blancas rotas** y bandera pirata. El pedestal es un **mar oscuro y tormentoso** con olas, espuma y rocas. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: agua oscura (ritmo 80), tinta negra (ritmo 40), burbujas (ritmo 50), astillas del barco (ritmo 10), espuma (ritmo 40), gotas (ritmo 40), relámpagos de tormenta (ritmo 2), ondas y **2 luces**. **Animaciones:** los tentáculos del lomo son piezas `Arm` y se mueven; `Shatter`: **estruja el barco con los tentáculos hasta partirlo** (las piezas del barco son `Spike` y salen volando en pedazos, las ventosas se encienden con `ShatterGlow`, astillas `ShatterFx`); y `FireBreath`: **lanza un chorro de tinta negra** (`FlameFx` negro). No se pasea (`NoWander`).
- **Dónde:** `ServerStorage.CreatureBuilders.Krakensaurio` → `Models.Bichos["107"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el barco se parte y sus piezas se separan 5 studs, la cabeza se mueve 8,6, los tentáculos 5,6 y el mar no se mueve. Sin errores en la consola.
- **Notas:** el siguiente es el 108 (Wendigosaurio); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 106 · Cerberosaurio (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 17 studs y tiene 741 piezas. Es un **raptor colosal negro** de placas, cruzado por **vetas rojas de neón**, con pinchos en el lomo y garras de hoz rojas. Tiene **tres cabezas de raptor** (izquierda, centro y derecha), cada una con un **collar de pinchos plateado**, **ojos rojos de neón**, cuernos, la boca abierta con dientes, fuego dentro de la boca y una llama pequeña siempre encendida. Lleva **grilletes y cadenas grises** en los tobillos, atadas a cuatro postes del suelo, y la **cola en llamas**. Está en la **entrada de un inframundo**: roca volcánica con grietas y un charco de lava, y detrás una puerta con torres, un arco y un **rastrillo de hierro**. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: fuego de las tres bocas (ritmo 20 + la llamarada), brasas (ritmo 60), humo (ritmo 40), chispas (ritmo 50), ceniza (ritmo 30), calor, cola en llamas (ritmo 60) y **2 luces**. **Animaciones:** `FireBreath`: **las tres cabezas rugen a la vez echando fuego** (un `FlameFx` en cada boca); y `Shatter`: **tira de las cadenas hasta romperlas** (los eslabones son piezas `Spike` que salen volando, las vetas se encienden con `ShatterGlow`, `ShatterFx` y `ShatterLight`). Las cabezas laterales son `SideHead`. No se pasea porque está encadenado (`NoWander`).
- **Dónde:** `ServerStorage.CreatureBuilders.Cerberosaurio` → `Models.Bichos["106"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: los eslabones salen volando 3,6 studs, las vetas cambian de color (0,67) y la cabeza se mueve 2,7. Sin errores en la consola.
- **Notas:** el siguiente es el 107 (Krakensaurio); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 105 · Yetisaurio (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 17,4 studs y tiene 773 piezas. Es un **terópodo gigantesco cubierto de pelo blanco desgreñado** (más de 400 mechones en tres tonos), encorvado como un gorila sobre unos **brazos de gorila** enormes apoyados en los nudillos. Tiene **pies enormes azules** con garras, el pecho azul, la **cara azul de yeti** (cabeza agrandada ×1,45) con cejas, hocico, **ojos rojos de neón**, colmillos blancos y carámbanos colgando de la barbilla, y **carámbanos de hielo** en la espalda, los brazos y toda la cola. Está en la **cima helada de una montaña**: rocas con nieve encima, un montón de nieve y cristales de hielo. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: ventisca (ritmo 100), copos (ritmo 80), vaho (ritmo 40), escarcha (ritmo 40), piedras de hielo (ritmo 20), rugido (ritmo 1), destellos (ritmo 30), nieve al pisar (ritmo 40) y **2 luces**. **Animaciones:** los brazos son patas `FrontLeg` (anda sobre los nudillos); `ChestBeat`: **se golpea el pecho como un gorila y ruge echando vaho** (`BeatFx`); y `Stomp`: **pisotón que lanza piedras de hielo** (`StompFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.Yetisaurio` → `Models.Bichos["105"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las manos suben 8,7 y 5,7 studs al golpearse el pecho. Sin errores en la consola.
- **Notas:** el siguiente es el 106 (Cerberosaurio); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 104 · Titanoboa Rey (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico e imponente**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 18,5 studs y tiene 614 piezas. Es una **serpiente colosal enrollada en 3 vueltas y media que forman una torre**, ancha abajo y más estrecha arriba (70 tramos en espiral). Tiene las escamas **verde oliva con rombos marrones** con borde por fuera y por encima, la barriga amarilla y lianas, hojas y helechos enganchados entre las vueltas. **La cabeza está alzada en lo alto** sobre un cuello con la garganta amarilla, agrandada ×1,35, con una **corona dorada con gemas**, ojos amarillos de pupila rasgada, cejas, colmillos largos, la boca abierta y la **lengua bífida roja fuera**. La punta de la cola sale por abajo. Está sobre las **ruinas escalonadas de un templo de la selva**, con musgo, escalera, columnas rotas, una cascada, helechos y dos palmeras. Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: siseo en ondas verdes (ritmo 5), escamas brillantes (ritmo 40), hojas de selva (ritmo 40), destellos dorados (ritmo 40), niebla verde (ritmo 40), gotas (ritmo 20), polvo (ritmo 30) y **2 luces**. **Animaciones:** `Roar`: **sisea sacando la lengua con ondas verdes** (`RoarFx`); y `Chomp`: **se lanza hacia delante con un mordisco y vuelve a enroscarse** (`ChompFx`). No se pasea por la base (`NoWander`).
- **Dónde:** `ServerStorage.CreatureBuilders.TitanoboaRey` → `Models.Bichos["104"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cabeza se mueve hasta 5,5 studs, la torre 2,9 y la cola 2,3, y el pedestal no se mueve. Sin errores en la consola.
- **Notas:** el siguiente es el 105 (Yetisaurio); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 103 · Raptor 67 (Secreto), hecho desde cero y muy épico

- **Qué:** Secreto **muy épico y gracioso**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 16,2 studs y tiene 625 piezas. Es un **raptor gigante y fornido de plumas moradas** con puntas doradas, de pie. Lleva una **camiseta de baloncesto amarilla con el «67»** en negro (delante y detrás, con `SurfaceGui`) y **pantalón negro** con franjas y bajos amarillos y una corona dorada. Hace el **gesto de las manos** (una arriba y otra abajo, con las palmas hacia arriba). Tiene hombros y brazos muy emplumados, la cabeza grande (×1,3) con una **sonrisa pícara** llena de dientes, ojos amarillos, cejas, cresta, garras de hoz y una cola larga de plumas en abanico. A su lado tiene un **balón de baloncesto enorme** con sus costuras, en una **cancha callejera de noche** con líneas amarillas, canasta con tablero de neón morado, aro y red, focos morados y un muro de grafitis («67», «RAPTOR», una corona). Lleva lo de todos los Secretos: `Highlight` negro y morado, humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: números «67» (ritmo 20), confeti (ritmo 50), destellos (ritmo 40), balones pequeños (ritmo 5), estrellas (ritmo 30), notas musicales (ritmo 20) y **2 luces**. **Animaciones:** `SixSeven`: **hace el gesto 67 subiendo y bajando las manos** (`SixSevenFx`); y `Pounce`: **salta a hacer un mate** con los brazos arriba y aterriza fuerte (`SwipeFx`, `StompFx` y onda).
- **Rig `Generic`:** nuevo `SixSeven` (el gesto del meme 6-7, emisores `SixSevenFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.Raptor67` → `Models.Bichos["103"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (`SixSeven`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las manos se mueven 3 y 4,1 studs respecto al cuerpo y el cuerpo hasta 9,2 en el salto. Sin errores en la consola.
- **Notas:** el balón no se bota en la animación (es parte del pedestal). El siguiente es el 104 (Titanoboa Rey); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 102 · Ojo del Pantano (Secreto), hecho desde cero y muy épico

- **Qué:** el primer **Secreto**, **muy épico y amenazador**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 15 studs y tiene 627 piezas. Es un **cocodrilo prehistórico gigantesco medio hundido** en un pantano de lodo marrón. Solo asoman la cabeza, con **un ojo enorme amarillo** que brilla (iris naranja, **pupila de serpiente**, ceja de pinchos con musgo), el hocico largo lleno de dientes a ras del lodo, las garras agarrando el barro y el **lomo**, que se alza como una colina de **placas acorazadas con pinchos** cubiertas de **algas** y **raíces retorcidas**, con algas colgando. La cola rompe la superficie por un lado. Alrededor hay nenúfares con flores, juncos con espadañas, raíces en el borde y dos **árboles muertos con musgo colgando**. Escondidos bajo el lodo (solo se ven al salir) tiene la mandíbula inferior con dientes, la barriga y las patas. Lleva lo de todos los Secretos: `Highlight` con contorno negro y relleno morado oscuro (FillTransparency 0,85), humo negro a ras de suelo (ritmo 60) y niebla morada (ritmo 40). Sus efectos: burbujas de lodo (ritmo 50), moscas (ritmo 20), vapor (ritmo 40), gotas (ritmo 30), luciérnagas (ritmo 20), ondas en el lodo (ritmo 1), destellos del ojo (ritmo 1) y **2 luces**. **Animaciones:** `Breach`: **emerge del lodo de golpe abriendo las fauces** (`DiveFx` de barro y 2 ondas); y `Lurk`: **se hunde despacio dejando solo el ojo mirando** (`LurkFx`). No se pasea por la base (`NoWander`).
- **Rig `Generic`:** nuevo `Lurk` (se hunde en el lodo, emisores `LurkFx`). **`CreatureAnim`:** nuevo atributo de modelo `NoWander`.
- **Dónde:** `ServerStorage.CreatureBuilders.OjoPantano` → `Models.Bichos["102"]`; `ReplicatedStorage.CreatureRigs`; `StarterPlayerScripts.CreatureAnim`. Docs: `GUIA_BICHOS.md` (`Lurk` y `NoWander`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: sale del lodo 5,2 studs, se hunde 2,4 y el pantano no se mueve. Sin errores en la consola.
- **Notas:** el siguiente es el 103 (Raptor 67); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 101 · Dodo de Tres Cabezas (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 16,5 studs y tiene 660 piezas. Es el Dodo Corriente convertido en una **bestia gigante y musculosa** (ya no es chibi): un cuerpo enorme gris azulado de plumas en capas, con **armadura de plumas doradas** en el pecho (escamas de oro y una **gema roja**) y hombreras doradas. Tiene alas cortas con el borde dorado, patas gruesas amarillas a bandas con garras oscuras y un penacho dorado en la cola. Lleva **tres cabezas** en cuellos gruesos con collares dorados, cada una con un gran **pico amarillo curvo**: la **feliz** (pico abierto, mejillas rosas, corazones), la del centro **enfadada con una corona dorada con gemas rojas** (cejas fruncidas, cresta roja, vapor) y la **dormida** (ojos cerrados y «Z z z» flotando). Las cabezas están agrandadas ×1,25 y las de los lados giradas hacia fuera. Está sobre una **isla cósmica flotante** con cristales, cascadas, flores y un arco-trono de piedra con oro y gemas, con **estrellas en órbita**. Efectos: plumas doradas (ritmo 60), estrellas en órbita (ritmo 40), destellos azules y morados (ritmo 60), brillo arcoíris (ritmo 30), Zzz (ritmo 5), vapor (ritmo 20), corazones (ritmo 10), polvo cósmico (ritmo 40), aura morada y **2 luces**. **Animaciones:** `Bicker`: **las tres cabezas discuten picoteándose** (`BickerFx`); y `Stomp`: **pisotón que hace temblar el suelo** (`StompFx` y onda).
- **Rig `Generic`:** nuevo rol `SideHead` (cabezas extra con `NeckPivot` y `Side`, que se balancean solas) y nuevo `Bicker` (discusión entre cabezas, emisores `BickerFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.DodoTresCabezas` → `Models.Bichos["101"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (`SideHead` y `Bicker`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las tres cabezas se mueven por separado respecto al cuerpo (2,7, 2,5 y 1,8 studs) y el cuerpo 4,3 al caminar. Sin errores en la consola.
- **Notas:** la hoja de ChatGPT salió con 4 cabezas; se han hecho las 3 de la lista. El siguiente es el 102 (Ojo del Pantano, el primer Secreto); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 100 · Tucán-Raptor Tóxico (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 14 studs y tiene 737 piezas. Es un **raptor grande de plumas negras erizadas** por todo el cuerpo, las patas y el cuello, con las puntas naranjas, amarillas y **verde neón**. Tiene la cara amarilla, un anillo verde neón alrededor del ojo, una cresta de plumas en punta y un **pico de tucán gigante** curvo y a bandas (naranja con una franja roja, amarillo, verde neón y punta negra). Del pico y del plumaje le caen **gotas tóxicas de neón verde**. Tiene alas plegadas de plumas largas, brazos y patas con **garras verdes** (y garra de hoz) y una cola larga con un abanico de plumas. Está en una **selva tóxica**: lodo con musgo, piedras en ruinas que gotean, un **charco de ácido verde neón** con burbujas, **setas gigantes moradas** con manchas que brillan y hojas de selva. Efectos: gotas tóxicas (ritmo 60 entre el pico y el cuerpo), burbujas (ritmo 50), plumas (ritmo 30), destellos (ritmo 40), vapor (ritmo 40), hojas de selva (ritmo 30), estrellas, aura verde y **2 luces**. **Animaciones:** `Shiver`: **eriza las plumas y sacude el cuerpo salpicando gotas tóxicas** (emisor `Breath` de salpicaduras); y `FireBreath`: **abre el pico y escupe un chorro de ácido** (`FlameFx` verde).
- **Dónde:** `ServerStorage.CreatureBuilders.TucanRaptor` → `Models.Bichos["100"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cabeza se mueve hasta 7,9 studs, el cuerpo 4,3 y la cola 6,3. Sin errores en la consola.
- **Notas:** el siguiente es el 101 (Dodo de Tres Cabezas); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 99 · Araña-saurio (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 14,2 studs y tiene 807 piezas. Es un **raptor enorme negro** agazapado sobre sus patas de raptor, con un gran **abdomen de araña** en el lomo. El abdomen tiene una corona de pinchos con la punta roja, venas de telaraña en **neón rojo** y un **reloj de arena rojo**. Le salen **8 patas de araña** largas y articuladas que se arquean a su alrededor, con costuras de neón rojo, rodillas rojas, pelos y garras rojas. Tiene **6 ojos rojos de neón** con brillo, colmillos de araña (quelíceros), la boca llena de dientes y brillo rojo dentro, la cabeza agrandada (×1,4), brazos con garras y una cola larga con pinchos que se enrosca hacia arriba y acaba en un aguijón rojo. Detrás tiene una **telaraña gigante blanca brillante como un trono**, sobre una **cueva oscura** con estalagmitas, escalones de piedra, grietas rojas, calaveras, huesos, costillas y **arañitas rojas**. Efectos: hilos brillantes (ritmo 40), arañitas (ritmo 10), destellos rojos (ritmo 40), polvo (ritmo 30), estrellas (ritmo 30), niebla (ritmo 30), aura roja y **2 luces**. **Animaciones:** `Rear`: **se alza con las patas delanteras arañando el aire** y vuelve a bajar de golpe (`StompFx`, `QuakeFx` y ondas); y `FireBreath`: **dispara telaraña por la boca** (un `FlameFx` de hilos blancos).
- **Dónde:** `ServerStorage.CreatureBuilders.AranaSaurio` → `Models.Bichos["99"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cabeza se mueve hasta 13,9 studs, las patas de araña 12,7 y la cola 10,3 mientras camina y se alza. Sin errores en la consola.
- **Notas:** el siguiente es el 100 (Tucán-Raptor Tóxico); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 98 · Pavosaurio Celestial (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 15 studs y tiene 930 piezas. Es un **ornitópodo grande y elegante azul eléctrico**, de pie, cubierto de escamas-pluma azules con **bordes dorados**. Tiene la barriga y la garganta doradas, plumas plegadas en los costados, patas doradas a bandas con garras, un **cuello largo** curvado, pico y ojos dorados, y una **cresta de plumas doradas** con puntas azules. Detrás despliega una **cola de pavo real colosal en abanico**: 64 plumas verde esmeralda en 4 filas, cada una con su raquis dorado y un **ojo** (anillo dorado, verde, **azul neón** y centro oscuro), y un fleco dorado en la base. Está en un **jardín celestial**: nubes, plataforma de mármol con borde dorado, escalones, columnas con cascadas y arbustos con flores rosas. Efectos: destellos en la cola (ritmo 30), plumas doradas (ritmo 50), estrellas (ritmo 50), polvo dorado (ritmo 60), rayos de luz (ritmo 15), mariposas (ritmo 10), purpurina (ritmo 40), aura azul y **2 luces**. **Animaciones:** las dos mitades del abanico son `Wing` (con `Side` invertido para que se abra hacia fuera) y tiemblan suavemente; `WingBurst`: **despliega la cola de golpe** con una explosión de luz (`BurstFx`, `BurstLight`); y `GlowMove = "flare"`: **los ojos de la cola se encienden** (`GlowColor`, `GlowFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.PavosaurioCeleste` → `Models.Bichos["98"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cola se mueve hasta 9,6 studs, los ojos cambian de color (0,68) y camina por la base. Sin errores en la consola.
- **Notas:** el siguiente es el 99 (Araña-saurio); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 97 · Raptor Infernal (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 14,6 studs y tiene 730 piezas. Es un **raptor gigante de roca volcánica** negra como el carbón, cubierto de bloques de roca y **grietas de neón naranja** por todo el cuerpo. Tiene **ojos de fuego**, una cabeza grande (×1,3) con cejas de roca, la boca abierta llena de dientes, con la lengua y el interior brillando, y **garras de hoz** enormes en las patas y garras en las manos. Lleva una **melena de llamas** (lenguas de neón naranja con el centro amarillo) en la cabeza, el cuello, el lomo y toda la cola, que acaba en un penacho de fuego. Está sobre un **volcán** con un anillo de rocas, agujas de piedra, ríos y charcos de lava y brasas. Efectos: fuego del cuello (ritmo 80), brasas (ritmo 60), humo (ritmo 40), chispas (ritmo 50), ceniza (ritmo 30), calor, zarpazos de fuego (ritmo 3), aura roja y **2 luces**. **Animaciones:** `Pounce`: **salta y da un zarpazo de fuego con las garras de hoz** (`SwipeFx`, `StompFx` y onda); `FireBreath`: **ruge echando llamas** (`FlameFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.RaptorInfernal` → `Models.Bichos["97"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cabeza se desplaza hasta 18 studs en el salto, la cola 9,6 y las patas 10,4. Sin errores en la consola.
- **Notas:** el siguiente es el 98 (Pavosaurio Celestial); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 96 · Rinoceratops Titán (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 15,4 studs y tiene 652 piezas. Es un **ceratopsio colosal** a cuatro patas, de bloques de **piedra gris verdosa** con mucho **musgo**, lianas colgando por los costados y **runas doradas brillantes** grabadas por todo el cuerpo. Lleva pinchos de piedra en el lomo, un **cuerno gigantesco de rinoceronte** de piedra blanca que se curva hacia arriba, otro cuerno pequeño y ojos dorados. La **gola tiene forma de puerta de templo**: muro con dos columnas anilladas, dintel, frontón, arco de piedra, puerta con una runa, musgo y lianas. Está sobre **ruinas de templo** de tres niveles con escalera, helechos y runas, con **runas en órbita**. Efectos: runas (ritmo 15), polvo de piedra (ritmo 50), destellos dorados (ritmo 50), hojas (ritmo 30), piedrecitas (ritmo 30), ondas (ritmo 1), rayos de luz (ritmo 15), aura dorada y **2 luces**. **Animaciones:** `Quake`: **embiste con el cuerno haciendo temblar el suelo** (`QuakeFx`, `StompFx`, 2 ondas); `GlowMove = "flare"`: **las runas se encienden** (`GlowColor`); y `Stomp`: **pisa fuerte**.
- **Dónde:** `ServerStorage.CreatureBuilders.Rinoceratops` → `Models.Bichos["96"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: embiste 3,9 studs, las runas cambian de color (0,62) y la cadera trasera se separa como mucho 0,74. Sin errores en la consola.
- **Notas:** el siguiente es el 97 (Raptor Infernal); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 95 · Polilla Jurásica Sagrada (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 14 studs y tiene 879 piezas. Es una **polilla enorme y peluda**, posada de pie, con el cuerpo crema cubierto de mechones esponjosos y bandas doradas en el abdomen. Tiene **ojos negros brillantes** con reflejos, **dos antenas de pluma** doradas y patitas peludas. Lleva **cuatro alas gigantes**: una rejilla redondeada de paneles crema con zonas lila, borde dorado y venas doradas, y en cada ala un **dibujo de ojo** de anillos dorados y lila con la pupila morada, que brilla. Está posada sobre **ruinas de un templo** con escalones, columnas con musgo y un **loto dorado**, con estrellas en órbita. Efectos: polvo dorado de las alas (ritmo 80), destellos (ritmo 50), luz pulsante, luciérnagas (ritmo 30), estrellas (ritmo 30), rayos de luz (ritmo 15), aura dorada y **2 luces**. **Animaciones:** `WingBurst`: **abre las alas de golpe en una explosión de polvo dorado y luz** (`BurstFx`, `BurstLight`); y `GlowMove = "flare"`: **los ojos de las alas se iluminan** (`GlowColor`).
- **Dónde:** `ServerStorage.CreatureBuilders.PolillaSagrada` → `Models.Bichos["95"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: las alas se abren 4 studs y los ojos de las alas cambian de color (1,21). Sin errores en la consola.
- **Notas:** el siguiente es el 96 (Rinoceratops Titán); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 94 · Diablillo Compsognato (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 13,4 studs y tiene 658 piezas. Es un compsognathus adulto grande y musculoso, erguido, de escamas de bloques **rojo brillante** con la barriga dorada a bandas y pinchos negros en el lomo. Tiene **cuernos de diablo negros curvados**, **ojos amarillos brillantes**, cejas enfadadas, una sonrisa llena de dientes y la cabeza agrandada ×1,3. Tiene **alas de murciélago negras** con dedos y membrana roja oscura, garras negras, una **cola acabada en flecha de diablo** y empuña un **tridente enorme dorado** con bandas y **puntas de neón naranja** en llamas. Está sobre una **roca volcánica** con ríos de lava y pinchos en llamas, con calaveritas y brasas en órbita. Efectos: llamas (ritmo 60 entre el suelo y el tridente), humo negro (ritmo 40), brasas (ritmo 50), chispas (ritmo 40), destellos rojos (ritmo 30), calaveritas (ritmo 5), calor, aura roja y **2 luces**. **Animaciones:** `Quake`: **se alza y estampa el tridente** con una explosión de fuego (`QuakeFx` y `StompFx`) y 2 ondas; `Roar`: **se ríe con malicia** echando fuego por la boca; las alas aletean.
- **Dónde:** `ServerStorage.CreatureBuilders.DiablilloCompso` → `Models.Bichos["94"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el cuerpo se mueve 2,1 studs y se alza 0,36 rad, la mandíbula se abre 1,9 y la cadera se separa como mucho 0,54. Sin errores en la consola.
- **Notas:** el siguiente es el 95 (Polilla Jurásica Sagrada); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 93 · Archelon Apilado (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 15,4 studs y tiene 691 piezas. Son **tres tortugas marinas prehistóricas gigantes apiladas**, de la más grande abajo a la más pequeña arriba. Cada una tiene un **caparazón en cúpula** (verde, azul y turquesa) cubierto de **escudos en relieve con bordes dorados**, un reborde y un remate dorados, la piel gris verdoso, **aletas grandes** con manchas, el pico curvo y la **cara graciosa** (ojos grandes con brillo, cejas, sonrisa y lengua). Están sobre una **playa** con arena, olas, conchas y estrellas de mar, con burbujas y estrellas en órbita. Efectos: estrellas (ritmo 50), burbujas (ritmo 40), destellos (ritmo 40), gotas (ritmo 30), polvo (ritmo 20), ondas (ritmo 1) y **2 luces**. **Animaciones:** `Wobble`: **la torre se tambalea cada vez más y casi se cae**, con las aletas agitándose, destellos y ondas, y se recupera; y `HeadSnap`: **giran la cabeza**.
- **Rig `Generic`:** nuevo `Wobble` (tambaleo de una torre, emisores `WobbleFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.ArchelonApilado` → `Models.Bichos["93"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `Wobble`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la tortuga de arriba se tambalea 1,65 studs a los lados. Sin errores en la consola.
- **Notas:** ChatGPT sacó dos opciones para esta hoja; se usó la 1. El siguiente es el 94 (Diablillo Compsognato); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 92 · Ptero Koi (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 14 studs y tiene 653 piezas. Es un pterosaurio grande con **escamas de pez koi** (blancas con **manchas naranjas y negras**), **bigotes de koi**, un pico largo, ojos dorados y una cresta de aleta transparente. Las **alas son aletas semitransparentes** abiertas a los lados (15 radios por ala, con paneles translúcidos y manchas de koi), lleva las patitas recogidas y tiene una **cola de velo larguísima** de 14 cintas transparentes que ondulan. Vuela sobre un **estanque japonés** con nenúfares y lotos, un **puentecito rojo**, farolillos de piedra encendidos y un cerezo, con pétalos, burbujas y estrellas en órbita. Efectos: pétalos (ritmo 60), burbujas (ritmo 40), destellos dorados (ritmo 40), agua flotante (ritmo 30), estrellas (ritmo 30), farolillos (ritmo 5), aura rosa y **2 luces**. **Animaciones:** flota (`Float`), bate las aletas (`WingFlap`) y `Buzz`: **nada en el aire en círculos dejando una estela de agua y pétalos** (`BuzzFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.PteroKoi` → `Models.Bichos["92"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: nada en círculos de unos 8 studs y las aletas baten 3,3 studs. Sin errores en la consola.
- **Notas:** el siguiente es el 93 (Archelon Apilado); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 91 · Manta Ptero Titán (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 13,8 studs y tiene 704 piezas. Es un **pterosaurio enorme negro** que planea sobre una roca flotante con cristales azules. Tiene las **alas anchas y triangulares de una mantarraya gigante** (unos 21 studs de envergadura, una rejilla de 20×4 paneles por ala, con el borde de ataque curvo y la punta brillante) cubiertas de **circuitos de neón azul** con nodos luminosos. La barriga es blanca y el cuerpo tiene placas. La cabeza es larga, con un pico largo y una cresta con circuitos, y los ojos azules. Lleva las patitas recogidas y una **cola larguísima y fina** que ondea. Tiene estrellas en órbita. Efectos: estela de luz azul (ritmo 60), estrellas (ritmo 50), chispas (ritmo 40), destellos (ritmo 40), polvo cósmico (ritmo 30), corriente (ritmo 30), pulsos de los circuitos (ritmo 1) y **2 luces**. **Animaciones:** flota (`Float`), aletea despacio (`WingFlap`), `Buzz`: **vuela en círculos dejando una estela de luz** (`BuzzFx`); y `GlowMove = "flare"`: **los circuitos laten** (`GlowColor`).
- **Dónde:** `ServerStorage.CreatureBuilders.MantaPtero` → `Models.Bichos["91"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: vuela en círculos de unos 8 studs, las alas baten 5,3 studs y los circuitos cambian de color (0,77). Sin errores en la consola.
- **Notas:** el siguiente es el 92 (Ptero Koi); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 90 · Pachy Fracturado (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 13,6 studs y tiene 661 piezas. Es un paquicefalosaurio grande y robusto erguido, de bloques **gris carbón** con **grietas de neón rosa** por todo el cuerpo, cristales morados por el lomo y la cola y garras rosas brillantes. La **cúpula de la cabeza es de cristal morado roto** (fragmentos con grietas rosas y pinchos de cristal), y una **corona de 14 fragmentos de cristal flota y gira alrededor de la cabeza**. Tiene ojos rosas brillantes, dientes y cristales en las mejillas; la cabeza se agranda ×1,35. Está sobre una roca oscura con grietas rosas y racimos de cristales, con un aura rosa y estrellas en órbita. Efectos: fragmentos (ritmo 20), chispas rosas (ritmo 60), destellos (ritmo 40), polvo de cristal (ritmo 40), rayos (ritmo 10), estrellas (ritmo 30), aura (ritmo 20) y **2 luces**. **Animaciones:** `Tantrum`: **patalea furioso y da un cabezazo brutal** con rayos rosas (`TantrumFx`) y una onda; y `GlowMove = "flare"`: **las grietas y los cristales se encienden** de golpe (`GlowColor`).
- **Dónde:** `ServerStorage.CreatureBuilders.PachyFracturado` → `Models.Bichos["90"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el cabezazo mueve el cuerpo 2,5 studs, la corona gira pegada a la cabeza y las grietas cambian de color (0,62). Sin errores en la consola.
- **Notas:** el siguiente es el 91 (Manta Ptero Titán); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 89 · Yuty Nevado (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 15 studs y tiene 906 piezas. Es un **tiranosaurio enorme cubierto de plumas largas como un abrigo de piel**: cientos de plumas blanco nieve en capas, con **puntas azul hielo**, colgando por el cuerpo, el cuello, la cola, las patas y los brazos. Tiene una **cresta de neón azul claro** por el hocico y la cabeza, **ojos dorados**, la **boca abierta rugiendo** con dientes, encía y lengua, y **garras de hielo** brillantes en manos y pies. Está sobre un **glaciar** con bloques de hielo, picos de hielo con punta brillante y montones de nieve, con un aura azul y estrellas heladas en órbita. Efectos: ventisca (ritmo 80), copos (ritmo 60), vaho por la boca (ritmo 30), escarcha (ritmo 30), estrellas heladas (ritmo 20), destellos (ritmo 40), polvo de nieve (ritmo 30), aura (ritmo 20) y **2 luces**. **Animaciones:** `Roar`: **ruge levantando una ventisca helada** (`RoarFx` de nieve y copos); y `Shiver`: **sacude las plumas soltando copos** (`Breath`).
- **Dónde:** `ServerStorage.CreatureBuilders.YutyNevado` → `Models.Bichos["89"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: se encabrita 0,42 rad con la mandíbula muy abierta, se sacude 0,64 studs de lado y la cadera se separa como mucho 0,7. Sin errores en la consola.
- **Notas:** el siguiente es el 90 (Pachy Fracturado); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 88 · Megaterio (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 15,2 studs y tiene 668 piezas. Es un **perezoso gigante de pie**, enorme y **peludo**, con cientos de mechones largos marrón claro colgando por todo el cuerpo. Tiene la cara crema con **manchas oscuras en los ojos**, la **cara de sueño** (ojos medio cerrados y sonrisa) y la cabeza agrandada ×1,3. **Abraza un árbol entero** con sus brazos y sus **garras negras gigantes**. El árbol tiene tronco con corteza, raíces, ramas, **lianas** con hojas y una copa frondosa, y está en un claro de selva con helechos y flores. Un **«Zzz»** flota encima (BillboardGui) y hay estrellas en órbita. Efectos: «Zzz» (ritmo 10), hojas que caen (ritmo 50), estrellas en órbita (ritmo 30), luciérnagas (ritmo 30), destellos (ritmo 30), polvo (ritmo 20) y **2 luces**. **Animaciones:** `TreeShake`: **sacude el árbol** con lluvia de hojas; y `Yawn`: **bosteza enorme**.
- **Dónde:** `ServerStorage.CreatureBuilders.Megaterio` → `Models.Bichos["88"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el árbol se sacude 0,083 rad y la cabeza se mueve 1 stud en el bostezo. Sin errores en la consola.
- **Notas:** el siguiente es el 89 (Yuty Nevado); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 87 · Helicoprion Sierra (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 13 studs y tiene 651 piezas. Es un **tiburón prehistórico grande** que nada en el aire, inclinado hacia arriba, sobre un arrecife de corales de colores. Es gris azulado de escamas de bloques, con la barriga blanca, **branquias y raya lateral de neón cian**, una aleta dorsal alta, aletas pectorales que reman con borde cian y la cola en media luna. Tiene ojos cian y dientes arriba, y la mandíbula de abajo es una **espiral de 44 dientes blancos con el filo de neón cian** sobre un disco que **gira como una sierra circular** pegada a la cabeza. Lo rodean **2 remolinos de agua y estrellas en órbita**. Efectos: chispas de la sierra (ritmo 80), burbujas (ritmo 40), estrellas (ritmo 30), corriente (ritmo 30), destellos (ritmo 30), gotas (ritmo 20), ondas y **2 luces**. **Animaciones:** flota (`Float`), `Uncoil`: **la sierra de dientes gira a toda velocidad** lanzando chispas; y `Chomp`: **embiste y muerde**.
- **Dónde:** `ServerStorage.CreatureBuilders.HelicoprionSierra` → `Models.Bichos["87"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la sierra gira pegada a la cabeza y acelera en el especial, y embiste 1,65 studs. Sin errores en la consola.
- **Notas:** el siguiente es el 88 (Megaterio); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 86 · Garra del Terror (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 15 studs y tiene 721 piezas. Es un **therizinosaurio gigante** erguido, **erizado de plumas negras con puntas moradas** por todo el cuerpo, el cuello, los brazos y la cola. Tiene el cuello largo con una cabeza pequeña de pico, ojos morados brillantes y una cresta de plumas, y los **brazos abiertos en pose amenazante**: cada mano tiene **tres garras larguísimas y curvas de neón morado**, como guadañas, con un filo claro. En las patas lleva uñas moradas. Está sobre **ruinas oscuras** con grietas moradas brillantes, entre **árboles muertos** y pilares, con un aura morada y estrellas en órbita. Efectos: estelas moradas de las garras (ritmo 50), plumas negras (ritmo 40), sombras (ritmo 30), destellos (ritmo 30), chispas (ritmo 30), estrellas en órbita (ritmo 20), aura (ritmo 20) y **2 luces**. **Animaciones:** `ArmStyle = "swipe"`: **cruza las garras y lanza un doble tajo** con estelas moradas (`SwipeFx`); y `Roar`: se encabrita y **ruge** con anillos morados.
- **Dónde:** `ServerStorage.CreatureBuilders.GarraTerror` → `Models.Bichos["86"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: en el zarpazo las garras se mueven 6,9 studs y en el rugido el cuerpo se encabrita 0,74 rad. Sin errores en la consola.
- **Notas:** el siguiente es el 87 (Helicoprion Sierra); su hoja ya se ha pedido.

## 2026-10-25 · bbogatell (Claude) · Bicho 85 · Mapache-saurio Radiactivo (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 13,2 studs y tiene 661 piezas. Es un raptor grande **agazapado encima de un contenedor de basura tóxica**. El contenedor es verde metálico, con costillas, ruedas, asas y una **señal de radiactividad**, y rebosa de **líquido verde brillante** que chorrea por los lados y forma charcos; alrededor hay bolsas de basura, un barril y una farola, en un callejón de noche. El raptor es gris de pelaje de bloques con **manchas radiactivas brillantes**. Tiene la **cara de mapache** (agrandada ×1,3): **antifaz negro**, raya en la nariz, mofletes y hocico blancos, nariz negra, **ojos verdes brillantes**, orejas redondas con borde blanco y la boca abierta con dientes, colmillos y baba verde. Las garras se agarran al borde y lleva una **cola de mapache enorme y anillada** gris y negra que se curva hacia arriba por un lado. **Aura verde**, con estrellas verdes en órbita. Efectos: burbujas radiactivas (ritmo 60), vapor verde (ritmo 50), gotas (ritmo 30), chispas (ritmo 30), estrellas verdes (ritmo 20), moscas brillantes (ritmo 10), aura (ritmo 20) y **2 luces**. **Animaciones:** `Sniff`: **rebusca en la basura** con la cabeza baja, chilla y el contenedor suelta una nube tóxica; y `Pounce`: **salta** con las garras por delante y aterriza con polvo verde.
- **Dónde:** `ServerStorage.CreatureBuilders.MapacheRadiactivo` → `Models.Bichos["85"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el cuerpo se mueve 2 studs en el salto y la mandíbula se abre en el chillido. Sin errores en la consola.
- **Notas:** el usuario dejó 5 cuentas de ChatGPT abiertas, una en cada pestaña; cuando una se queda sin imágenes se pasa a la siguiente. El siguiente es el 86 (Garra del Terror); su hoja ya se ha pedido.

## 2026-10-24 · bbogatell (Claude) · Bicho 84 · Saturnosaurio (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 14,6 studs y tiene 677 piezas. Es un saurópodo robusto de bloques **a franjas amarillas, naranjas y marrones** como Saturno (bandas alrededor del cuerpo, el cuello, las patas y la cola). Tiene la **cabeza redonda como un planeta**, con franjas, un anillito, hocico, sonrisa y ojos brillantes. Lo rodea un **anillo de Saturno gigante** inclinado y semitransparente de 4 franjas crema y marrón, que **gira alrededor del cuerpo** y lo sigue. Tiene **lunas grises con cráteres**, asteroides y estrellas en órbita, sobre una roca espacial con cráteres. Efectos: asteroides en órbita (ritmo 20), polvo del anillo (ritmo 60), estrellas (ritmo 40), destellos (ritmo 40), nebulosa (ritmo 20), luz pulsante, lunas girando (ritmo 20) y **2 luces**. **Animaciones:** `Uncoil`: **el anillo y las lunas giran a toda velocidad** (8 veces más rápido) con polvo del anillo y 2 ondas; y `Stomp`: **pisa fuerte**.
- **Dónde:** `ServerStorage.CreatureBuilders.Saturnosaurio` → `Models.Bichos["84"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el anillo gira alrededor del cuerpo y en el especial acelera hasta 26 studs/s; las lunas orbitan. Sin errores en la consola.
- **Notas:** el siguiente es el 85 (Mapache-saurio Radiactivo); su hoja ya se ha pedido.

## 2026-10-24 · bbogatell (Claude) · Bicho 83 · Bronto Nebuloso (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 15,6 studs y tiene 650 piezas. Es un **brontosaurio enorme** con el cuello larguísimo hacia el cielo, la cola larga y las patas como columnas, y el **cuerpo semitransparente** en degradado morado, rosa y azul (bloques con transparencia 0,45). Dentro tiene **nebulosas** (nubes de neón translúcidas), estrellas y **16 planetas diminutos de colores**, uno de cada cuatro con anillos, que **giran dentro del cuerpo**. Tiene ojos brillantes y dedos de luz, y lo rodean **2 anillos de luz en órbita**, asteroides y estrellas, sobre una roca espacial con cráteres. Efectos: nubes de nebulosa (ritmo 60), estrellas en órbita (ritmo 40), polvo cósmico (ritmo 50), destellos (ritmo 40), cometas (ritmo 5), polvo al pisar (ritmo 20), **luz pulsante** y **2 luces**. **Animaciones:** `Uncoil` con `UncoilRear`: **levanta el cuello hacia el cielo y los planetas de su cuerpo giran a toda velocidad brillando**, con destellos y 2 ondas; y `Stomp`: **pisa fuerte** levantando polvo cósmico.
- **Rig `Generic`:** las piezas `Ring` aceptan también `RingFollow = \"body\"` (giran dentro del cuerpo y lo siguen).
- **Dónde:** `ServerStorage.CreatureBuilders.BrontoNebuloso` → `Models.Bichos["83"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (`RingFollow`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: los planetas giran dentro del cuerpo y el cuello sube 1,85 studs. Sin errores en la consola. Después se estrechó la órbita de los planetas para que no asomen al girar.
- **Notas:** el siguiente es el 84 (Saturnosaurio); su hoja ya se ha pedido.

## 2026-10-24 · bbogatell (Claude) · Bicho 82 · Tricera Cósmico (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 14 studs y tiene 674 piezas. Es un triceratops enorme de bloques azul noche con placas de armadura dibujadas con **constelaciones brillantes** (estrellas unidas por líneas) y **cristales cian** por el lomo, la cola y las patas. La **gola es un portal al espacio**: un disco oscuro con borde cian y 16 picos de cristal alrededor, y dentro una **galaxia en espiral** (3 brazos morados, rosas y azules con estrellas, alrededor de un núcleo brillante) que **gira sin parar**. Tiene **tres cuernos de cristal de neón cian**, pico y ojos cian. Está sobre un **asteroide flotante** con cráteres y cristales, con estrellas y **cometas en órbita**. Efectos: estrellas que salen de la gola (ritmo 80), polvo cósmico (ritmo 50), destellos (ritmo 40), cometas pequeños (ritmo 5), nebulosa (ritmo 30), polvo al pisar (ritmo 20) y **2 luces**. **Animación:** `Charge`: rasca el suelo y **embiste mientras la gola dispara una lluvia de cometas** (`ChargeFx`), con polvo cósmico en las pezuñas (`StompFx`).
- **Rig `Generic`:** las piezas `Ring` aceptan `RingFollow = \"head\"` para girar pegadas a la cabeza. Sin él, la galaxia se quedaba atrás al embestir.
- **Dónde:** `ServerStorage.CreatureBuilders.TriceraCosmico` → `Models.Bichos["82"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (`RingFollow`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: embiste 3,7 studs, la galaxia gira pegada a la gola (separación 0) y la cadera trasera se separa como mucho 0,6. Sin errores en la consola.
- **Notas:** el siguiente es el 83 (Bronto Nebuloso); su hoja ya se ha pedido.

## 2026-10-24 · bbogatell (Claude) · Bicho 81 · Basilosaurio (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 13,4 studs y tiene 663 piezas. Es una **ballena prehistórica larguísima con forma de serpiente marina** que **ondula en el aire en forma de S** sobre un arrecife. El cuerpo son 72 tramos que siguen una curva suave, más gruesos en el centro: azul pizarra con escamas y puntos cian, la **barriga blanca** y una **raya lateral de neón cian** a cada lado. La cabeza es alargada, con el ojo cian, la **boca abierta llena de dientes** arriba y abajo, lengua y espiráculo. Tiene aletas delanteras y traseras pequeñas con borde cian y una **cola de ballena**. Está sobre una isla de arrecife con corales y un anillo de agua cian, con **3 remolinos de agua y estrellas en órbita**. Efectos: chorro de agua por el espiráculo (siempre un poco y a ráfagas en el especial), burbujas (ritmo 40), estrellas (ritmo 40), gotas (ritmo 30), destellos cian (ritmo 30), nebulosa (ritmo 20), corriente (ritmo 20) y **2 luces**. **Animación:** `Spout`: se enrosca con la cabeza alta, **ondula todo el cuerpo** (la cola y la cabeza serpentean) y **lanza un gran chorro de agua** por el espiráculo durante un segundo, con 2 ondas.
- **Rig `Generic`:** nuevo `Spout` (ondular y lanzar un chorro, emisores `SpoutFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.Basilosaurio` → `Models.Bichos["81"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `Spout`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cola ondula 4,1 studs y la cabeza 2,6. Sin errores en la consola.
- **Notas:** el siguiente es el 82 (Tricera Cósmico); su hoja ya se ha pedido.

## 2026-10-24 · bbogatell (Claude) · Bicho 80 · Megalodón Bebé (Cósmico, bebé), hecho desde cero · arreglo de `Float`

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 12,2 studs y tiene 650 piezas. Es un **tiburón bebé chibi** gris azulado por arriba y blanco por abajo, cubierto de escamas de bloques, con branquias, aleta dorsal, aletas pectorales que reman, una cola con aleta en media luna y **ojazos azules brillantes** con reflejos. Tiene una **boca enorme abierta**: interior rosa, garganta, lengua y **dientes triangulares** blancos en dos filas arriba y una abajo. Nada en el aire dentro de una **esfera de agua** transparente con burbujas flotando dentro y **3 remolinos de agua** que giran por su borde. Alrededor nadan **24 pececitos de colores en órbita**, sobre un arrecife con rocas y corales de colores. Efectos: burbujas (ritmo 60), peces (ritmo 10), gotas (ritmo 30), estrellitas (ritmo 30), destellos azules (ritmo 30), corriente de agua (ritmo 20) y **2 luces**. **Animaciones:** flota (`Float`), da **un mordisco gigante** lanzándose hacia delante con burbujas (`Chomp`) y **da vueltas dentro de la esfera** mientras los peces y los remolinos giran más rápido (`Tumble`).
- **Rig `Generic` (arreglo):** `Float` ahora **se suma** a la pose de las animaciones especiales en vez de sustituirla. Antes anulaba el movimiento del mordisco, de las volteretas y de los saltos en todos los bichos que flotan (74 Mordisquitos, 78 Ventisaurio, 59 Plesio Fantasma…); ahora se mueven bien.
- **Dónde:** `ServerStorage.CreatureBuilders.MegalodonBebe` → `Models.Bichos["80"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (`Float`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: en el mordisco se lanza 1,96 studs (antes del arreglo, 0,17) y sigue flotando. Sin errores en la consola.
- **Notas:** el siguiente es el 81 (Basilosaurio); su hoja ya se ha pedido.

## 2026-10-24 · bbogatell (Claude) · Bicho 79 · Glipto Rodante (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 12,4 studs y tiene 847 piezas. Es un **armadillo gigante** con una **cúpula enorme de placas hexagonales en relieve** (unas 60 placas marrones con el centro levantado y un **borde hexagonal dorado brillante** cada una) y un faldón con franja dorada. Tiene la cara gris de bloques, con **casquete de hueso** con tachuelas, hocico, ojos amarillos brillantes y orejitas, patas cortas y fuertes con garras negras y una **cola con anillos** negros y grises y bandas doradas. La cola acaba en una **maza negra con 14 pinchos de punta dorada**. Tiene **dos anillos dorados y estrellas en órbita**, sobre roca bajo un cielo cósmico. Efectos: polvo de estrellas al rodar (`RollFx`), chispas doradas (ritmo 40), polvo (ritmo 30), destellos (ritmo 30), estrellas en órbita (ritmo 20), ondas (ritmo 1) y **2 luces**. **Animación:** `Roll`: **se hace una bola y rueda una vuelta entera** hacia delante dejando polvo de estrellas, vuelve rodando y aterriza con un rebote y una onda.
- **Rig `Generic`:** nuevo `Roll` (rodar sobre sí mismo alrededor de `BodyPivot`).
- **Dónde:** `ServerStorage.CreatureBuilders.GliptoRodante` → `Models.Bichos["79"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `Roll`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: rueda una vuelta entera ida y vuelta, avanza 3,3 studs y las patas giran con el caparazón. Sin errores en la consola.
- **Notas:** el siguiente es el 80 (Megalodón Bebé); su hoja ya se ha pedido.

## 2026-10-24 · bbogatell (Claude) · Bicho 78 · Ventisaurio (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 13,8 studs y tiene 655 piezas. Es un ornitópodo grande y ligero de bloques azul cielo y blanco, cubierto de **mechones como plumas**. Tiene una cresta de plumas en el lomo y en la cabeza, unas **orejas-aleta enormes** (abanicos de 12 plumas blancas y azules que aletean), un ojo azul brillante, las patas recogidas porque flota, bracitos con plumas y una cola larga que se curva hacia arriba con un abanico de plumas en la punta. **Flota sobre su propio tornado**: 15 anillos con huecos, anchos arriba y finos abajo, que **giran cada uno a su velocidad**, con un núcleo, una corona de nubes y **cintas de viento** de neón blanco enrolladas alrededor del cuerpo. Tiene estrellas y hojas en órbita. Efectos: tornado (ritmo 80), hojas girando (ritmo 40), nubes (ritmo 20), plumas (ritmo 20), destellos (ritmo 30), estrellas en órbita (ritmo 20), ráfagas (ritmo 20) y **2 luces**. **Animaciones:** flota (`Float`), las orejas aletean (`WingFlap`) y `Whirl`: **gira como un huracán dando 2 vueltas dentro de su tornado** (`WhirlFx`) y suelta una ráfaga de viento con zarpazos de aire y una onda.
- **Dónde:** `ServerStorage.CreatureBuilders.Ventisaurio` → `Models.Bichos["78"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: gira 2 vueltas en cada especial, las orejas baten 0,86 studs y el tornado gira. Sin errores en la consola.
- **Notas:** hojas pedidas con la cuenta de ChatGPT «Bernat Bogatell», que vuelve a tener imágenes. El siguiente es el 79 (Glipto Rodante); su hoja ya se ha pedido.

## 2026-10-24 · bbogatell (Claude) · Bicho 77 · Paraceratherium Rey (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 15 studs y tiene 653 piezas. Es un **rinoceronte sin cuerno gigantesco, alto como una jirafa**. Tiene las patas larguísimas como columnas, con rodillas y pies de tres dedos, y el cuello largo y grueso. Es de bloques gris piedra recorridos por **vetas lila cósmicas brillantes**. La cabeza es de caballo, con el labio superior prensil, orejas grandes y ojos con brillo lila (agrandada ×1,3), y lleva una **corona dorada** con puntas, perlas y **gemas azules**. Lleva un **manto real morado** que cubre todo el lomo, con bordes dorados, borlas y gemas azules con adornos de oro, además de cadenas y un **medallón dorado con gema azul** en el pecho. Está sobre roca oscura con cristales morados, con estrellas y **asteroides en órbita**. Efectos: estrellas (ritmo 50), polvo cósmico (ritmo 40), destellos de la corona (ritmo 30), polvo al pisar (ritmo 30), ondas del suelo (ritmo 1), nebulosa (ritmo 20) y **2 luces**. **Animación:** `Rear`: **se alza sobre las patas traseras** pataleando y estampa la parte delantera haciendo temblar el suelo, con polvo (`StompFx`), chispas lila (`QuakeFx`) y 2 ondas.
- **Dónde:** `ServerStorage.CreatureBuilders.ParaceratheriumRey` → `Models.Bichos["77"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: se encabrita 0,42 rad y la cadera trasera se separa como mucho 0,57. Sin errores en la consola.
- **Notas:** la cuenta de ChatGPT «Bernat Bogatell Pascual» sacó las hojas 75, 76 y 77 y se quedó sin imágenes gratis hasta el día siguiente a las 13:12. El siguiente es el 78 (Ventisaurio); todavía no tiene hoja.

## 2026-10-24 · bbogatell (Claude) · Bicho 76 · Esfinge-saurio Real (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 13 studs y tiene 667 piezas. Es un ceratopsio grande de bloques color arena dorada **tumbado en pose de esfinge** sobre la cima escalonada de una pirámide, con **jeroglíficos tallados** en los escalones, incrustaciones de oro y obeliscos. Tiene las patas delanteras estiradas, con zarpas, uñas y **brazaletes lapislázuli y oro**; con la derecha sujeta un **cetro dorado** con corona y una **gema roja** brillante. Las patas traseras están recogidas y la cola, enroscada, acaba en punta azul con bandas doradas. Lleva un **tocado de faraón**: un abanico de 27 rayas lapislázuli y oro sobre un disco azul con borde dorado, una banda dorada en la frente, una **cobra** y las caídas a rayas a los lados de la cara. Tiene dos cuernos largos en la frente y uno en la nariz, pico, **ojos azules pintados con kohl** y un gran **collar egipcio** de 5 filas de oro, gemas rojas y lapislázuli; la cabeza se agranda ×1,25. Alrededor orbitan 40 **jeroglíficos brillantes** y 10 estrellas. Efectos: arena dorada flotando (ritmo 60), jeroglíficos (ritmo 10), destellos (ritmo 40), rayos de sol (ritmo 30), escarabajos dorados (ritmo 5), polvo (ritmo 30) y **2 luces**. **Animación:** `Uncoil` con `UncoilRear` y `UncoilArm`: **se alza, levanta el cetro y lanza un rayo de sol** hacia el cielo mientras los jeroglíficos giran a toda velocidad, con chispas y 2 ondas.
- **Rig `Generic`:** `Uncoil` acepta ahora `UncoilRear` (encabritarse) y `UncoilArm` (subir el brazo `Side = 1`).
- **Dónde:** `ServerStorage.CreatureBuilders.EsfingeSaurio` → `Models.Bichos["76"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md`, `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el cetro sube, el cuerpo se alza 0,27 rad, el rayo se enciende y los jeroglíficos orbitan. La cadera trasera se separa como mucho 0,57. Sin errores en la consola.
- **Notas:** el siguiente es el 77 (Paraceratherium Rey); su hoja ya se ha pedido.

## 2026-10-24 · bbogatell (Claude) · Bicho 75 · Elasmo Leviatán (Cósmico), hecho desde cero y muy épico

- **Qué:** Cósmico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 15,5 studs y tiene 660 piezas. Es un plesiosaurio enorme echado sobre una plataforma redonda de piedra oscura con luces turquesa, en un mar estrellado con **cubos de agua flotando**. Tiene un **cuello descomunal enrollado en espiral** (64 tramos que suben dando 2,3 vueltas, cada vez más finos, con la parte de abajo lila y estrellas blancas brillantes) y la cabeza arriba mirando las estrellas, con dientes, ojos y cresta turquesa. El cuerpo es ancho, azul profundo con escamas y **lunares de estrellas**, con la barriga y el pecho lila y una cola corta. Tiene **cuatro aletas largas como alas** con nervio, escamas y **bordes de neón turquesa**, y 12 **estrellas en órbita** alrededor del cuello. Efectos: estrellas que suben por el cuello (ritmo 60), agua flotante (ritmo 40), burbujas (ritmo 30), destellos (ritmo 40), nebulosa (ritmo 20), polvo cósmico (ritmo 30) y **2 luces** (turquesa y lila). **Animaciones:** la espiral del cuello gira despacio, como un tornillo; las aletas aletean, y con `Uncoil` se levanta, **la espiral gira a toda velocidad y lanza un rayo de luz cósmica** desde la cabeza hasta el cielo, con chispas, 2 ondas y las aletas batiendo.
- **Rig `Generic`:** nuevo `Uncoil` (la espiral acelera y se encienden las piezas `CosmicBeam`, con el atributo `BeamTransparency`).
- **Dónde:** `ServerStorage.CreatureBuilders.ElasmoLeviatan` → `Models.Bichos["75"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `Uncoil`, piezas `CosmicBeam`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el rayo se enciende (transparencia 0,2), el cuello gira (1,98 studs) y las aletas baten 1,5 studs. Sin errores en la consola.
- **Notas:** el rayo escondido se crea después de medir la altura para no encoger el modelo. El siguiente es el 76 (Esfinge-saurio Real); su hoja ya se ha pedido.

## 2026-10-24 · bbogatell (Claude) · Bicho 74 · Mordisquitos #013 (Cósmico, bebé), hecho desde cero y muy épico

- **Qué:** primer Cósmico, **muy épico**, hecho desde cero a partir de su hoja de ChatGPT (la pasó el usuario); sin sonidos. Mide 12 studs y tiene 741 piezas. Es un **T-Rex bebé chibi** verde menta con escamas de bloques, una **cabeza enorme** con pinchitos, **ojazos azules brillantes** con reflejos, el hocico con la boca abierta y dientecitos, y la barriga crema a rayas. Mordisquea un **hueso** del que cuelga **baba brillante** cian, y tiene bracitos, patitas con dedos, una colita con cresta, **pañal blanco** con cierres y un **collar rojo con una plaquita dorada «#013»** (SurfaceGui). Flota dentro de una **burbuja de laboratorio** transparente con reflejos, rodeada de **3 anillos metálicos inclinados** con remaches y luces cian que **orbitan** cada uno a su velocidad, y de **16 estrellas doradas en órbita**. Está sobre un **pedestal de laboratorio** con tiras de luz cian y morada, paneles, pantallas, abrazaderas doradas, tubos de ensayo con líquido brillante y cables. Efectos: estrellitas en órbita (ritmo 50), burbujas (ritmo 40), chispas del laboratorio (ritmo 30), destellos azul y morado (ritmo 40), baba brillante (ritmo 10), polvo cósmico (ritmo 30) y **2 luces** (cian y morada). **Animaciones:** flota subiendo y bajando (`Float`), mastica el hueso (`Chew`) y `Tumble`: se encoge, sube y **da 2 volteretas dentro de la burbuja riéndose** mientras los anillos giran 4 veces más rápido, con destellos en cada vuelta y una onda al acabar.
- **Rig `Generic`:** nuevo rol `Ring` (piezas que orbitan sobre su `RingAxis` por `RingPivot` a `RingSpeed`) y nuevo `Tumble`.
- **Dónde:** `ServerStorage.CreatureBuilders.Mordisquitos` → `Models.Bichos["74"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (rol `Ring`, `RingPivot`, `RingAxis`, `RingSpeed`, `Tumble`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: da las volteretas, los anillos orbitan, sube 1,2 studs flotando y las patas siguen al cuerpo (0,39). Sin errores en la consola.
- **Notas:** se ha borrado el script temporal `ServerScriptService.VerUltimosBichos`. Las hojas se piden ahora con otra cuenta gratuita de ChatGPT (Bernat Bogatell Pascual). El siguiente es el 75 (Elasmo Leviatán).

## 2026-10-24 · bbogatell (Claude) · Bicho 73 · Amonites Ciudadela #007 (Mítico, evento), hecho desde cero y muy épico

- **Qué:** Mítico de evento **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 13,5 studs y tiene 870 piezas. Es un **amonites colosal**. La concha es una espiral enorme con el borde de costillas a rayas marrón y crema, y en cada lado una espiral a rayas con costillas radiales. Encima lleva una **ciudadela medieval entera**:
  - murallas almenadas con ventanas;
  - cuatro torres en las esquinas, dos en los lados, dos intermedias y una torre del homenaje alta, todas con **tejados cónicos azules**, aguja dorada y **bandera roja**;
  - casitas con chimeneas;
  - estandartes rojos con emblema dorado;
  - una puerta con rastrillo y un **puente levadizo** con cadenas;
  - decenas de **ventanas iluminadas** amarillas.

  Delante está el cuerpo naranja con manchas, un **ojo amarillo grande** a cada lado y 10 **tentáculos** naranjas con ventosas que bajan hasta la arena y se enroscan hacia arriba (cuerpo y tentáculos agrandados ×1,45). Está sobre un **arrecife** con arena, corales de colores y algas, y tiene un **«#007» dorado flotando** encima (BillboardGui). **Aura de Mítico** dorada. Efectos: humo de las chimeneas (ritmo 30 entre las dos), pájaros (ritmo 5), destellos dorados (ritmo 40), burbujas (ritmo 20), aura (ritmo 20) y dos luces. **Animación:** `Citadel`: se levanta moviendo los tentáculos, las ventanas se encienden, salen anillos dorados de las torres como campanadas (sin sonido) y **baja el puente levadizo**, con una lluvia de destellos y una onda; luego lo vuelve a subir.
- **Rig `Generic`:** nuevo rol `Bridge` (puente levadizo sobre `BridgePivot`), atributo de pieza `CitadelGlow` y nuevo `Citadel`.
- **Dónde:** `ServerStorage.CreatureBuilders.AmonitesCiudadela` → `Models.Bichos["73"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (rol `Bridge`, `BridgePivot`, `CitadelGlow`, `Citadel`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el puente baja 1,51 rad y las ventanas cambian de color (0,57). Sin errores en la consola.
- **Notas:** el siguiente es el 74 (Mordisquitos #013, primer Cósmico).

## 2026-10-24 · bbogatell (Claude) · Bicho 72 · Meganeura Gigante (Mítico), hecho desde cero y muy épico

- **Qué:** Mítico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 10,4 studs y tiene 685 piezas. Es una **libélula gigantesca** posada en horizontal sobre un tocón de helecho gigante con musgo, lianas y helechos alrededor, en un pantano prehistórico con nenúfares, flores y un anillo verde brillante. Tiene unos **ojos compuestos enormes** azules brillantes, con un brillo interior y una rejilla de facetas. El tórax es verde metálico con rayas amarillas. El **abdomen es larguísimo**, con 11 segmentos verdes, azules y amarillos, anillos amarillos, manchas brillantes y pinzas al final. Tiene seis patas finas con espinas agarradas al tocón y **cuatro alas larguísimas transparentes** con una red de nervios negros (borde delantero grueso, nervios a lo largo y de través), paneles semitransparentes de colores del arcoíris y una mancha oscura cerca de la punta. La libélula se construye y luego se agranda ×1,6 desde el tocón. **Aura de Mítico** verde. Efectos: polvo brillante de las alas (ritmo 50), destellos arcoíris (ritmo 30), viento (ritmo 20), luciérnagas (ritmo 15), aura (ritmo 20) y dos luces. **Animación:** `Buzz`: con las alas zumbando despega, da **2 vueltas a toda velocidad** inclinándose en las curvas y dejando una **estela arcoíris** (`BuzzFx`), aterriza con una onda y abre las alas. Las alas aletean rápido siempre.
- **Rig `Generic`:** nuevo `Buzz` (vueltas de un insecto volador con estela).
- **Dónde:** `ServerStorage.CreatureBuilders.Meganeura` → `Models.Bichos["72"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `Buzz`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: sube 2,6 studs, da vueltas de unos 7,7 studs de diámetro y las patas se separan como mucho 0,48 del cuerpo. En la primera prueba se separaban 1,8 al girar, y se arregló marcándolas `FrontLeg`. Sin errores en la consola.
- **Notas:** el siguiente es el 73 (Amonites Ciudadela #007).

## 2026-10-23 · bbogatell (Claude) · Bicho 71 · Cordero-saurio Alado (Mítico), hecho desde cero y muy épico

- **Qué:** Mítico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 12,8 studs y tiene 918 piezas. Es un saurópodo grande con el cuello largo levantado, la cola larga y baja y cuatro patas como columnas. Está **cubierto de rizos de lana** esponjosa (cientos de bolitas blancas y crema) y tiene una franja lisa crema por delante del cuello. La **cara es de cordero** rosa claro, con hocico, nariz rosa, sonrisa, ojos dulces con pestañas y colorete, **orejas caídas** blancas con el interior rosa y un mechón de lana; la cabeza se agranda ×1,4. Sobre la cabeza flota una **aureola dorada brillante**. Tiene dos **alas de ángel enormes**: un hueso de tres tramos del que cuelgan en abanico 20 plumas largas blancas con **puntas doradas**, una capa de plumas cobertoras y plumón en el hombro, con la cara ancha hacia delante. Las pezuñas son doradas y partidas. Está sobre una **nube** con suelo de mármol, borde dorado, escalones de mármol y oro y columnitas. **Aura de Mítico** blanca. Efectos: plumas (ritmo 40), destellos dorados (ritmo 40), nubecitas (ritmo 15), rayos de luz desde la aureola (ritmo 15), notas de arpa (ritmo 5), aura (ritmo 20) y dos luces. **Animación:** `TakeOff`: se agacha con las alas arriba, las bate con fuerza y se eleva brillando, con ráfagas de destellos dorados, plumas y rayos de luz (`TakeOffFx`), y aterriza. Las alas aletean siempre suavemente (`WingFlap`).
- **Dónde:** `ServerStorage.CreatureBuilders.CorderoAlado` → `Models.Bichos["71"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: se eleva 1,6 studs y las alas baten 1,4 studs. Sin errores en la consola.
- **Notas:** el siguiente es el 72 (Meganeura Gigante).

## 2026-10-23 · bbogatell (Claude) · Bicho 70 · Toroceratops Infernal (Mítico), hecho desde cero y muy épico

- **Qué:** Mítico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 12,6 studs y tiene 771 piezas. Es un ceratopsio enorme y pesado a cuatro patas, de bloques rojo oscuro partidos por una **red de grietas de lava** brillantes (zigzags de tiras Neon naranja y amarillo pegadas a las caras, recortadas para que no se salgan de los bordes). Tiene una joroba alta en los hombros y pinchos negros con punta dorada en tres filas por el lomo y la cola. La gola es grande, con grietas de lava en rayos y una corona de pinchos negros. Los **cuernos de toro** son negros y gruesos, con anillos: salen hacia los lados y se curvan hacia arriba. Lleva un **aro dorado en la nariz** y tiene ojos de fuego bajo unas cejas enfadadas, humo negro por los orificios y la boca con brillo de lava. Las patas son gruesas, con **pezuñas negras partidas en llamas**. Está sobre roca volcánica agrietada con ríos y charcos de lava. **Aura de Mítico** roja. Efectos: llamas en las pezuñas (ritmo 50 entre las cuatro), humo negro por la nariz (ritmo 30), brasas (ritmo 40), chispas (ritmo 30), calor, aura (ritmo 20) y dos luces. **Animación:** `Charge`: agacha los cuernos, rasca el suelo 3 veces con la pezuña soltando chispas de fuego (`StompFx`) y embiste dejando un rastro de fuego (`ChargeFx` en las pezuñas).
- **Dónde:** `ServerStorage.CreatureBuilders.Toroceratops` → `Models.Bichos["70"]`. Docs: `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: en la embestida el cuerpo avanza 3,9 studs y las patas traseras lo siguen (se separan como mucho 0,64). Sin errores en la consola.
- **Notas:** el siguiente es el 71 (Cordero-saurio Alado).

## 2026-10-23 · bbogatell (Claude) · Bicho 69 · Filo Cuchilla (Mítico), hecho desde cero y muy épico

- **Qué:** Mítico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 11 studs y tiene **1302 piezas**. Es un anquilosaurio bajo y ancho de bloques de acero oscuro con placas, remaches y la barriga oscura. Las placas del lomo se han convertido en **decenas de cuchillas plateadas**: 11 filas de 7, más altas en el centro del lomo y abiertas hacia los lados, y una falda de cuchillas en los flancos. Cada cuchilla es metálica con nervio, punta de dos cuñas y **filo blanco brillante** (Neon). Tiene las patas cortas y gruesas con garras de acero y una cuchilla en cada cadera. La cabeza es ancha y blindada (se agranda ×1,3), con **ojos rojos brillantes**, la boca abierta llena de dientes y cuchillas en las mejillas y la frente. La cola sube en curva por detrás y acaba en una **sierra circular gigante** de 24 dientes con filo brillante, ranuras, tornillos y buje, que **gira sin parar**. Está sobre una **forja** oscura con ventanas de lava, grietas de lava, lingotes y humo. **Aura de Mítico** gris. Efectos: chispas de la sierra (ritmo 60), destellos metálicos (ritmo 30), humo (ritmo 20), virutas (ritmo 20), zarpazos (ritmo 3), aura (ritmo 20), luz y una luz naranja en la sierra. **Animación:** `SawWhip`: se agacha mientras la sierra acelera a tope echando chispas, da un coletazo brutal a un lado y otro al otro (ráfagas de chispas, zarpazos y onda en cada uno) y ruge.
- **Rig `Generic`:** nuevo rol `Saw` (sierra que va con la cola y gira sobre `SawPivot` a `SawSpeed`) y nuevo `SawWhip`.
- **Dónde:** `ServerStorage.CreatureBuilders.FiloCuchilla` → `Models.Bichos["69"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (rol `Saw`, `SawPivot`, `SawSpeed`, `SawWhip`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la sierra gira siempre y se acelera mucho en el coletazo, y la cola se mueve 1,9 studs a cada lado. Sin errores en la consola.
- **Notas:** la hoja se pidió con otra cuenta de ChatGPT, en un chat nuevo y con el estilo de la ficha descrito entero. El siguiente es el 70 (Toroceratops Infernal).

## 2026-10-23 · bbogatell (Claude) · Bicho 68 · Cristalito (Mítico), hecho desde cero y muy épico

- **Qué:** Mítico **muy épico**, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 12 studs y tiene **1240 piezas**. Es un dinosaurio robusto a cuatro patas hecho **entero de cristal facetado**. Cada cristal es un prisma de cristal (material Glass) azul hielo semitransparente con punta de dos cuñas y un núcleo Neon cian que brilla por dentro. La piel son placas de cristal inclinadas blancas y azules con vetas finas azul oscuro. Tiene una **cresta enorme de cristales** que nace en el cuello, es más alta sobre los hombros y sigue por el lomo; también salen cristales de los flancos, las patas, la cola y la cabeza. La cabeza es angulosa, con la boca muy abierta, dientes de cristal blancos, lengua azul brillante, ojos cian brillantes y cuernos de cristal hacia atrás; se construye y luego se agranda ×1,32. Las patas son columnas gruesas con garras de cristal blanco, y la cola es larga y se curva hacia arriba al final. Está sobre una roca oscura con un **anillo azul brillante**, runas y racimos de cristales alrededor. **Aura de Mítico** azul. Efectos: destellos tipo diamante (ritmo 50), fragmentos flotantes (ritmo 20), polvo brillante (ritmo 30), rayos de luz (ritmo 15), aura (ritmo 20) y luz azul. **Animación:** `Shatter`: se agacha cargándose (todos los cristales se encienden parpadeando y tiembla), se encabrita rugiendo y **todos los cristales del cuerpo salen disparados hacia fuera** brillando en blanco, con una gran explosión de destellos y rayos, la luz a tope y 2 ondas; aguanta el rugido temblando bajo una lluvia de destellos y los cristales vuelven a su sitio.
- **Rig `Generic`:** nuevo rol `Spike` (cristales que salen disparados por `SpikeDir` desde `SpikePivot`), atributo de pieza `ShatterGlow` y nuevo `Shatter`.
- **Dónde:** `ServerStorage.CreatureBuilders.Cristalito` → `Models.Bichos["68"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (rol `Spike`, `SpikePivot`, `SpikeDir`, `ShatterGlow`, `Shatter`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: los cristales salen disparados 0,55 studs, el núcleo cambia de color 0,72 al brillar y el cuerpo se encabrita 0,21 rad. Sin errores en la consola.
- **Notas:** la hoja la pasó el usuario (ChatGPT se había quedado sin imágenes gratis). El siguiente es el 69 (Filo Cuchilla); todavía no tiene hoja.

## 2026-10-23 · bbogatell (Claude) · Bicho 67 · Panda-saurio Sakura (Mítico), hecho desde cero

- **Qué:** Mítico muy detallado, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 11,6 studs (con el cerezo) y tiene 685 piezas. Es un ornitópodo grande **sentado sobre las patas traseras como un panda rojo**, de pelo rojo anaranjado de bloques, con bandas crema en el pecho. Tiene las patas y los brazos marrón oscuro con zarpas grandes y garras, apoyados delante. La **cara es de panda rojo**: hocico blanco, manchas blancas en las mejillas y encima de los ojos, lágrimas oscuras bajo los ojos, nariz negra y orejas puntiagudas con borde blanco esponjoso. Lleva en la boca una **rama de cerezo con hojas y flores**, y una **cola enorme con anillos** rojos y crema que se enrosca por un lado. Está sentado en una plataforma de piedra con hierba y pétalos caídos, bajo un **cerezo en flor**: tronco retorcido, ramas y copa de flores rosa de muchas piezas. La cabeza se construye y luego se agranda ×1,22 desde el cuello. **Aura de Mítico** rosa. Efectos: pétalos que caen del cerezo (ritmo 50), hojas (ritmo 20), destellos rosa (ritmo 25), mariposas (ritmo 5), aura (ritmo 20) y luz rosa. **Animación:** `TreeShake`: se echa hacia delante y da 3 golpes con la espalda contra el tronco; el cerezo se tambalea y suelta una lluvia de pétalos con una onda en cada golpe; luego mira los pétalos con los brazos en alto. Además mastica la rama (`Chew`).
- **Rig `Generic`:** nuevo rol `Tree` (piezas que se balancean alrededor de `TreePivot` y no siguen al cuerpo) y nuevo `TreeShake` (sacudir el árbol con la espalda, pétalos `ShakeFx`).
- **Bicho 66 (Hámster-saurio):** se le ha cambiado la colita corta por una **cola de dinosaurio** gruesa con la parte de abajo blanca y pinchos naranjas, como en la vista de lado de su hoja (533 piezas).
- **Dónde:** `ServerStorage.CreatureBuilders.PandaSakura` → `Models.Bichos["67"]`; `ServerStorage.CreatureBuilders.HamsterSaurio` → `Models.Bichos["66"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (rol `Tree`, `TreePivot`, `TreeShake`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el cuerpo se echa atrás 0,26 rad, el cerezo se sacude 0,044 rad y cae la lluvia de pétalos. Sin errores en la consola.
- **Notas:** el siguiente es el 68 (Cristalito, Mítico, 12 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 66 · Hámster-saurio (Mítico), hecho desde cero

- **Qué:** Mítico muy detallado, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 11,8 studs y tiene 507 piezas. Es un dinosaurio **hámster** gordo y peludo, naranja y blanco, que corre dentro de una **rueda de hámster gigante** de metal gris con tiras de luz verde neón, peldaños, tornillos y cables. La rueda está montada en dos soportes en forma de A sobre una plataforma de laboratorio redonda con luces verdes y una consola con pantalla y botones. El hámster tiene **cara de hámster**: mofletes blancos hinchados, orejas redondas rosa por dentro, ojos verdes brillantes, bigotes, nariz rosa, dos dientes de roedor y la boca abierta. Lleva pinchos naranjas por el lomo, un **arnés tecnológico** con correas negras, una batería con dos tubos verdes brillantes, cables y medidores, zarpas con garras negras y una cola corta. El hámster se construye y luego se agranda ×1,38 desde el suelo de la rueda para que la llene como en la hoja. **Aura de Mítico** verde. Efectos: chispas eléctricas (ritmo 40), rayos (ritmo 10), luces que parpadean (ritmo 15), humo (ritmo 20), aura (ritmo 20) y luz verde. **Animación:** `WheelRush`: corre en el sitio sin parar mientras la rueda gira; cada pocos segundos corre a tope, la rueda acelera ×4 y suelta rayos eléctricos, y al frenar revienta con la onda.
- **Rig `Generic`:** nuevo rol `Spin` (piezas que giran sin parar alrededor del eje X por `SpinPivot`, a `SpinSpeed` rad/s) y nuevo `WheelRush` (correr a tope en la rueda con rayos `RushFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.HamsterSaurio` → `Models.Bichos["66"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (rol `Spin`, `SpinPivot`, `SpinSpeed`, `WheelRush`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la rueda gira y llega a 7 rad/s en la carrera. La cadera se separa del cuerpo como mucho 0,48 studs. Sin errores en la consola.
- **Notas:** el siguiente es el 67 (Panda-saurio Sakura); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 65 · Ptero Grieta (Mítico), hecho desde cero

- **Qué:** Mítico muy detallado, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 11,6 studs y tiene 469 piezas. Es un pterosaurio grande de piedra gris apoyado en las cuatro extremidades (los brazos-ala llegan al suelo) sobre una roca agrietada con luz cian. Unas **grietas cian brillantes le parten todo el cuerpo** y dejan ver el espacio con estrellas (ventanas de espacio en los costados y el pecho). Tiene las alas abiertas, con armazón de huesos de piedra y membrana de **espacio azul oscuro con estrellas, llena de agujeros cian brillantes**, el pico largo y afilado, una cresta larga hacia atrás con una grieta, ojos cian y garras. **Aura de Mítico** cian. Efectos: chispas cian (ritmo 40), rayos de luz (ritmo 8), fragmentos de piedra (ritmo 15), polvo cian (ritmo 30), aura (ritmo 20) y luz cian. **Animación:** `GlowMove = "bellow"`: se encabrita echando la cabeza atrás; las grietas se encienden de golpe y da 3 destellos, con un rayo de luz cian que sale de la boca, anillos y onda.
- **Dónde:** `ServerStorage.CreatureBuilders.PteroGrieta` → `Models.Bichos["65"]`. Docs: `BICHOS_DINOSAURIOS.md`, `GUIA_BICHOS.md`.
- **Probado:** en Play en la base: el cuerpo se encabrita 0,31 rad y las grietas se encienden. Sin errores en la consola.
- **Notas:** se queda en 469 piezas, un poco por debajo de las 500 de un Mítico. El siguiente es el 66 (Hámster-saurio, Mítico, 11,8 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 64 · Gorilasaurio Cósmico (Mítico), hecho desde cero

- **Qué:** Mítico muy detallado, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 12,4 studs y tiene 616 piezas. Es un dinosaurio enorme que **anda sobre los nudillos como un gorila** encima de una roca lunar con cráteres. Los brazos (las patas delanteras) son gigantes y arqueados, con bandas de armadura gris plateado, orbes morados brillantes en los hombros y puños enormes con los nudillos plateados. Las patas traseras son más cortas, la joroba de los hombros es muy grande y el cuerpo baja hacia la cadera. Es morado oscuro de bloques con **constelaciones** brillantes (estrellas unidas por líneas finas) y lleva una fila de pinchos de hueso crema en el lomo y en la cola larga. Tiene **cara de gorila** (frente marcada, ojos morados brillantes, boca abierta rugiendo con colmillos) dentro de un **casco de astronauta** transparente con aro plateado y tornillos brillantes. **Aura de Mítico** morada con anillos. Efectos: estrellas (ritmo 40), polvo cósmico (ritmo 30), ondas al golpearse el pecho, destellos (ritmo 20), aura (ritmo 20) y luz morada. **Animación:** `ChestBeat`: se pone de pie, se golpea el pecho 6 veces lanzando anillos cósmicos, ruge y cae sobre los nudillos (polvo y onda).
- **Rig `Generic`:** nuevo `ChestBeat` (golpearse el pecho como un gorila).
- **Dónde:** `ServerStorage.CreatureBuilders.Gorilasaurio` → `Models.Bichos["64"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `ChestBeat`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el cuerpo se levanta 0,72 rad y la pata trasera se separa como mucho 0,69 studs de la cadera al levantarse. Sin errores en la consola.
- **Notas:** el siguiente es el 65 (Ptero Grieta, Mítico, 11,6 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 63 · Rata Raptor Tóxica (Mítico), hecho desde cero

- **Qué:** Mítico muy detallado, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 11,2 studs y tiene 499 piezas. Es un raptor grande encorvado sobre una rejilla de alcantarilla con charcos tóxicos, gris oscuro de bloques cubierto de manchas verde neón. Tiene **cabeza de rata**: hocico largo y afilado con nariz rosa, bigotes largos, orejas grandes redondas rosa y gris, ojos verdes brillantes, dos dientes de roedor amarillos largos y la boca abierta con baba verde. Los brazos con garras van hacia delante, las patas son fuertes con garras oscuras y la **cola de rata es rosa, larga y por segmentos**. A la espalda lleva un **barril amarillo radiactivo** atado con correas de cuero marrón y hebillas, con el símbolo de radiactividad en los lados. **Aura de Mítico** verde. Efectos: burbujas verdes (ritmo 40), humo tóxico del barril (ritmo 40), gotas de baba (ritmo 20), chispas (ritmo 15), aura (ritmo 20) y luz verde. **Animación:** `Sniff`: olfatea con la cabeza baja de lado a lado, se encabrita chillando con la boca muy abierta y temblando, y el barril suelta una gran nube tóxica (chorro de baba y onda verde).
- **Rig `Generic`:** nuevo `Sniff` (olfatear, chillar y nube tóxica).
- **Dónde:** `ServerStorage.CreatureBuilders.RataRaptor` → `Models.Bichos["63"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `Sniff`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la mandíbula se abre 0,7 rad en el chillido y la pata se separa como mucho 0,48 studs de la cadera. Sin errores en la consola.
- **Notas:** ChatGPT sacó dos opciones para esta hoja; se usó la 1. El siguiente es el 64 (Gorilasaurio Cósmico, Mítico, 12,4 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 62 · Anqui Dorado (Mítico), hecho desde cero

- **Qué:** Mítico muy detallado, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 10,6 studs (con la cola en alto) y tiene 522 piezas. Es un anquilosaurio entero de oro (metal con reflejo 0,2) sobre un montón de monedas y lingotes de oro. Tiene el lomo como una cúpula de placas de oro, cada una con una gema roja, azul o verde incrustada, pinchos de oro en los flancos, patas de oro con garras negras, una cabeza ancha con la boca abierta y dientes y un ojo rojo. La cola se curva hacia atrás y hacia arriba hasta una maza en forma de **lingote de oro gigante**, con bordes biselados, gemas y sello. **Aura de Mítico** dorada. Efectos: monedas doradas que saltan (ritmo 40), destellos (ritmo 40), brillos de gemas (ritmo 20), polvo dorado (ritmo 30), rayos de luz, aura (ritmo 20) y luz dorada. **Animación:** `TailSlam`: levanta el lingote y lo estampa contra el suelo con una lluvia de monedas, destellos, una nube dorada y la onda.
- **Dónde:** `ServerStorage.CreatureBuilders.AnquiDorado` → `Models.Bichos["62"]`. Docs: `BICHOS_DINOSAURIOS.md`, `GUIA_BICHOS.md`.
- **Probado:** en Play en la base: el lingote gira 0,89 rad en el golpe. Sin errores en la consola.
- **Notas:** el siguiente es el 63 (Rata Raptor Tóxica, Mítico, 11,2 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 61 · Terrorave (Mítico), hecho desde cero

- **Qué:** Mítico muy detallado, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 12 studs y tiene 444 piezas. Es un ave gigante que no vuela, sobre **patas naranjas larguísimas y musculosas** dobladas en zigzag: muslo con plumas, rodilla delante, talón atrás, caña larga con escamas en anillo y pies con tres dedos largos y garras negras curvas. Tiene el cuerpo compacto cubierto de plumas gris oscuro una a una, con plumas largas y desordenadas en el lomo y un abanico de cola, alas diminutas, cuello grueso en S con una gorguera de plumas y la cabeza grande (se agranda ×1,45) con cresta desordenada, ojo rojo de mala cara y un **pico amarillo enorme y ganchudo como un hacha**, con la punta negra, abierto con la boca roja. **Aura de Mítico** gris oscuro. Efectos: plumas negras (ritmo 30), chispas rojas (ritmo 25), polvo (ritmo 25), zarpazos rojos (ritmo 3), aura (ritmo 20) y luz roja. Mueve la cabeza a saltitos. **Animación:** `Peck`: corre en el sitio a toda velocidad levantando polvo, se para, echa la cabeza atrás y da un picotazo brutal hacia abajo (zarpazos, chispas, polvo y onda) y sacude la cabeza.
- **Rig `Generic`:** nuevo `Peck` (carrera en el sitio y picotazo).
- **Dónde:** `ServerStorage.CreatureBuilders.Terrorave` → `Models.Bichos["61"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `Peck`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: hace el picotazo y la pata se separa como mucho 0,42 studs de la cadera. Sin errores en la consola.
- **Notas:** el siguiente es el 62 (Anqui Dorado, Mítico, 10,6 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 60 · Mosa Orca (Mítico), hecho desde cero

- **Qué:** Mítico muy detallado, hecho desde cero a partir de su hoja de ChatGPT (la primera de la cuenta nueva de ChatGPT); sin sonidos. Mide 11,4 studs y tiene 490 piezas. Es un mosasaurio musculoso y gordo que salta en diagonal desde una ola azul enrollada con espuma blanca y salpicaduras. El cuerpo hace un arco desde la cola, abajo detrás, hasta la cabeza, arriba delante, y está pintado como una orca: lomo negro brillante, barriga, garganta y mandíbula blancas, mancha blanca detrás del ojo amarillo y manchas blancas en los costados. Tiene una aleta dorsal negra alta, dos aletas pectorales grandes, cola con aleta horizontal y una cabeza grande (se agranda ×1,45) con la boca enorme abierta, roja por dentro y llena de dientes blancos. **Aura de Mítico** de agua azul. Efectos: salpicaduras (ritmo 40), espuma (ritmo 30), burbujas (ritmo 25), gotas (ritmo 25), aura (ritmo 20) y luz azul. **Animación:** `Breach` con `BreachSpin`: se hunde en la ola, salta fuera dando una vuelta entera en el aire y cae con un chapuzón enorme (salpicaduras, espuma y 2 ondas).
- **Rig `Generic`:** nuevo atributo `BreachSpin` (vuelta entera en el aire durante el `Breach`).
- **Dónde:** `ServerStorage.CreatureBuilders.MosaOrca` → `Models.Bichos["60"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (`BreachSpin`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el cuerpo sube 3,8 studs y gira 5 rad en el salto. Sin errores en la consola.
- **Notas:** el siguiente es el 61 (Terrorave, Mítico, 12 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 59 · Plesio Fantasma (Mítico), hecho desde cero

- **Qué:** Mítico muy detallado, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 11,6 studs y tiene 520 piezas. Es un plesiosaurio grande y **semitransparente** (Neon azul fantasma pálido, transparencia 0,4) que **flota en el aire** sobre una niebla oscura. Tiene el cuerpo gordo con las costillas y la columna brillando por dentro, el cuello larguísimo en S hasta una cabeza con la mandíbula larga abierta llena de dientes y ojos blancos brillantes, cuatro aletas grandes como hojas (por paneles, con nervios brillantes), la cola deshaciéndose en humo y **cadenas grises translúcidas** enrolladas en el cuello y el cuerpo, colgando en bucles. **Aura de Mítico** azul pálido. Efectos: humo azul de la cola (ritmo 40), niebla (ritmo 30), orbes fantasma (ritmo 15), destellos (ritmo 15), aura (ritmo 20) y luz azul pálido. **Animación:** flota subiendo y bajando sin parar; `Phase`: se encoge hacia atrás y se desvanece casi del todo, flota invisible y reaparece de golpe lanzándose hacia delante con un grito fantasmal (anillo, humo, orbes y onda).
- **Rig `Generic`:** nuevos `Phase` (desvanecerse y reaparecer, cambiando la transparencia de todas las piezas) y `Float` (balanceo de un bicho que flota).
- **Dónde:** `ServerStorage.CreatureBuilders.PlesioFantasma` → `Models.Bichos["59"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (`Phase` y `Float`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la transparencia del cuerpo pasa de 0,4 a 0,9 y vuelve a 0,4, y el cuerpo sube y baja 0,75 studs flotando. Sin errores en la consola.
- **Notas:** ChatGPT se ha quedado sin imágenes gratuitas (vuelven a las 19:30), así que paro aquí. El siguiente es el 60; su hoja aún no se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 58 · Anqui Guindilla (Mítico), hecho desde cero

- **Qué:** Mítico muy detallado, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 10,4 studs (con la maza en alto) y tiene 530 piezas. Es un anquilosaurio enorme, muy ancho y bajo, pegado al suelo, rojo picante cubierto de bultos rojos con juntas oscuras. Lleva filas de pinchos amarillos triangulares como semillas por todo el lomo y pinchos grandes en los flancos, patas cortas y gruesas con garras oscuras y una cabeza ancha y baja con la frente acorazada, ojos ámbar brillantes y boca con colmillos. La cola larga sube en curva por detrás hasta una **guindilla gigante**: roja brillante con arrugas y brillo, cáliz verde y rabito verde curvado. **Aura de Mítico** naranja. Efectos: llamarada por la boca (a ráfagas), humo (ritmo 30), chispas (ritmo 30), brasas (ritmo 20), calor (ritmo 20), aura (ritmo 20) y luz naranja. **Animación:** `ChiliBlast`: se echa atrás, escupe una llamarada enorme temblando y luego pasa la guindilla por encima y la estampa contra el suelo (explosión de fuego, polvo y 2 ondas).
- **Rig `Generic`:** nuevo `ChiliBlast` (llamarada + mazazo con la cola).
- **Dónde:** `ServerStorage.CreatureBuilders.AnquiGuindilla` → `Models.Bichos["58"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `ChiliBlast`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la maza gira 0,96 rad en el golpe y la pata trasera se separa como mucho 0,37 studs de la cadera. Sin errores en la consola.
- **Notas:** el siguiente es el 59 (Plesio Fantasma, Mítico, 11,6 studs); su hoja ya está hecha.

## 2026-10-23 · bbogatell (Claude) · Bicho 57 · Ptero del Vacío (Mítico), hecho desde cero

- **Qué:** Mítico muy detallado, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 11,2 studs y tiene 658 piezas. Es un pterodáctilo negro con remaches y vetas moradas brillantes que flota sobre una roca con grietas moradas, con las patas colgando y garras blancas. Tiene el cuello largo hacia delante, un pico larguísimo y afilado que apunta hacia abajo, una cresta como una cuchilla hacia atrás con el borde morado y un **único ojo magenta** brillante en la frente. Las alas están **rotas en decenas de esquirlas** negras alargadas y puntiagudas con bordes morados brillantes, en abanico y en 3 capas que flotan separadas del cuerpo y se balancean. **Aura de Mítico** morada. Efectos: fragmentos girando (ritmo 15), humo morado (ritmo 40), chispas magenta (ritmo 25), destellos (ritmo 15), aura (ritmo 20) y luz morada. **Animación:** `WingBurst`: los fragmentos se juntan formando alas enteras y luego salen disparados con una explosión de energía del vacío (chispas, fragmentos, anillo magenta, destello de luz y onda).
- **Rig `Generic`:** nuevo atributo `Drift` + `DriftDir` para piezas de ala que flotan separadas (se juntan en el `WingBurst`).
- **Dónde:** `ServerStorage.CreatureBuilders.PteroVacio` → `Models.Bichos["57"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (fragmentos flotantes), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la capa de fragmentos de fuera se acerca y se aleja del cuerpo entre 5,1 y 6,3 studs (se junta y sale disparada en la explosión). Sin errores en la consola.
- **Notas:** el siguiente es el 58 (Anqui Guindilla, Mítico, 10,4 studs); su hoja ya está hecha y la del 59 se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 56 · Tricera Lanudo (Mítico), hecho desde cero

- **Qué:** Mítico muy detallado, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 11,8 studs y tiene 900 piezas. Es un tricerátops enorme con silueta de mamut: joroba más alta en los hombros que baja hacia la cadera, cubierto de pelo largo marrón rojizo en mechones colgando (con falda bajo la barriga) y escarcha en el lomo. Tiene patas gruesas y peludas con pies gris oscuro y uñas crema, una cabeza grande y baja con placas grises en la cara, pico gris oscuro y ojos azules brillantes con anillo gris, dos cuernos enormes de marfil sobre los ojos que se curvan hacia fuera y hacia delante, un cuerno corto en la nariz y dos colmillos de mamut que bajan y se curvan hacia arriba. La gola es redonda, con borde de pelo y llena de placas de cristal de hielo azul que apuntan hacia fuera, con carámbanos colgando del borde de abajo y una barba de carámbanos en la barbilla; la cola es peluda y caída. **Aura de Mítico** azul helada. Efectos: nieve (ritmo 40), vaho por la nariz (ritmo 20), escarcha (ritmo 25), destellos en los carámbanos (ritmo 10), aura (ritmo 20) y luz azul. **Animación:** `Quake`: se encabrita, embiste con los cuernos y estampa la parte delantera rompiendo el hielo (nube de escarcha, trozos de hielo, 2 ondas azules) mientras todo el cuerpo tiembla.
- **Dónde:** `ServerStorage.CreatureBuilders.TriceraLanudo` → `Models.Bichos["56"]`. Docs: `BICHOS_DINOSAURIOS.md`, `GUIA_BICHOS.md`.
- **Probado:** en Play en la base: embiste 3 studs hacia delante y la pata trasera se separa como mucho 0,38 studs de la cadera. Sin errores en la consola.
- **Notas:** el siguiente es el 57 (Ptero del Vacío, Mítico, 11,2 studs); su hoja ya está hecha y la del 58 se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 55 · Estego Cristal (Mítico), hecho desde cero

- **Qué:** Mítico muy detallado, hecho desde cero a partir de su hoja de ChatGPT; sin sonidos. Mide 11,6 studs y tiene 919 piezas. Tiene silueta de estegosaurio de verdad: el lomo hace un arco muy alto sobre la cadera, las patas delanteras son cortas y las traseras altas y gruesas (como columnas con uñas grandes color crema), el cuello largo baja hasta una cabeza pequeña y baja con pico lavanda y ojo rosa brillante con borde turquesa, y la cola larga, casi horizontal, acaba en 4 pinchos de cristal. Es morado oscuro de bloques con baldosas más claras y gemas rosas, con una franja lavanda en la barriga. A lo largo del lomo lleva una doble fila de racimos de cristales facetados (rosa, lila y violeta; Neon translúcido con núcleo brillante) más altos sobre la cadera. **Aura de Mítico** rosa, con cristales pequeños alrededor de los pies. Efectos: destellos tipo diamante (ritmo 40), fragmentos que flotan (ritmo 15), polvo brillante (ritmo 30), luz que sube desde los cristales, aura (ritmo 20) y luz rosa. **Animación:** `GlowMove = "flare"`: se agacha, se levanta con todos los cristales encendidos, tiembla y suelta una lluvia de fragmentos de cristal con la onda.
- **Dónde:** `ServerStorage.CreatureBuilders.EstegoCristal` → `Models.Bichos["55"]`. Docs: `BICHOS_DINOSAURIOS.md`, `GUIA_BICHOS.md`.
- **Probado:** en Play en la base: el cuerpo sube 0,46 studs, los cristales se encienden y la pata se separa como mucho 0,11 studs de la cadera. Sin errores en la consola.
- **Notas:** el siguiente es el 56 (Tricera Lanudo, Mítico, 11,8 studs); su hoja ya está hecha y la del 57 se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 54 · Raptigre (Mítico), hecho desde cero

- **Qué:** Mítico muy detallado, hecho **desde cero** a partir de su hoja de ChatGPT y no copiando otro bicho; sin sonidos. Mide 11 studs y tiene 490 piezas. Tiene silueta de felino: patas traseras largas y potentes con zarpas anchas y garras de marfil enormes, cuerpo inclinado hacia arriba, cuello que va hacia delante, brazos largos y musculosos con zarpas y garras negras con punta de marfil, y una cola larguísima y gruesa que sube y baja en curva. La cabeza es de tigre: cráneo redondo, orejas redondas (naranja, negro y blanco), hocico corto y ancho blanco con nariz negra y rosa, mejillas blancas con mechones, ojos verde esmeralda grandes con pupila rasgada, bigotes, colmillos de sable enormes y la boca muy abierta. Es naranja con rayas negras como anillos alrededor del cuerpo, el cuello, las patas y la cola, con la parte de abajo y el pecho blancos y pelo suelto por todo el cuerpo. **Aura de Mítico** naranja. Efectos: zarpazos naranjas (ritmo 3), chispas (ritmo 30), hojas (ritmo 20), polvo (ritmo 15), aura (ritmo 20) y luz naranja. **Animación:** `Pounce`: se agazapa, salta rugiendo hacia delante y da un zarpazo (zarpazos grandes, chispas, polvo y onda).
- **Guía:** nueva regla en `GUIA_BICHOS.md`: cada bicho se hace desde cero estudiando su hoja vista por vista (silueta, cabeza, manos y pies, dibujo) y comparando la vista previa de lado y de 3/4. Ya no se copia el constructor de otro bicho cambiando colores.
- **Dónde:** `ServerStorage.CreatureBuilders.Raptigre` → `Models.Bichos["54"]`. Docs: `GUIA_BICHOS.md`, `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: en el salto el cuerpo sube 2,5 studs y avanza 4,7, y la pata se separa como mucho 0,26 studs de la cadera. Sin errores en la consola.
- **Notas:** los bichos 37-53 se hicieron copiando otros constructores y se parecen mucho entre sí; se pueden rehacer desde cero si se quiere. El siguiente es el 55 (Estego Cristal, Mítico, 11,6 studs).

## 2026-10-23 · bbogatell (Claude) · Bicho 53 · Dilo Venenoso (Mítico) + gola con todo el cuerpo

- **Qué:** Mítico muy detallado y fiel a su hoja de ChatGPT, sin sonidos. Mide 11 studs y tiene 610 piezas. Es un dilofosaurio adulto y grande, verde selva con manchas y bultos verde oscuro, barriga y garganta crema, dos crestas rojas con borde blanco y la boca abierta llena de dientes, con baba de veneno verde. Lleva una gola enorme desplegada: 11 paneles por lado, morados brillantes (Neon) con lunares amarillos y puntas y pinchos rojos. **Aura de Mítico** morada a ras de suelo. Efectos: burbujas tóxicas (ritmo 30), gotas (ritmo 20), humo morado (ritmo 25), esporas (ritmo 15), aura morada (ritmo 20) y luz morada. **Animación:** `Frill`: se encabrita abriendo la gola de golpe, se lanza hacia delante con la boca muy abierta y escupe una bola de veneno grande (chorro de gotas, nube morada y verde, onda morada), y tiembla amenazante con la gola abierta antes de plegarla.
- **Rig `Generic`:** la animación de la gola (`Frill`) ahora mueve todo el cuerpo: encabritarse, lanzarse, escupir con `SpitFx` y la onda, temblar. Antes solo daba un tirón de cabeza. También mejora al 13 (Dilo Abanico).
- **Dónde:** `ServerStorage.CreatureBuilders.DiloVenenoso` → `Models.Bichos["53"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (`Frill` y `SpitFx`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base con el 53: se lanza hacia delante escupiendo y la pata sigue pegada a la cadera (0,5 studs como mucho). Sin errores en la consola. El 13 usa el mismo código, pero no lo he visto en Play: el comando de prueba con él pone un fósil por abrir.
- **Notas:** el siguiente es el 54 (Raptigre, Mítico, 11 studs); su hoja ya está hecha y la del 55 se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 52 · Escorpi Raptor (Mítico)

- **Qué:** Mítico muy detallado y fiel a su hoja de ChatGPT, sin sonidos. Mide 10,8 studs y tiene 502 piezas. Es un raptor acorazado de placas negras brillantes con borde y franjas rojas, barriga a segmentos, cuernos y placas rojas en la cabeza y ojos rojo anaranjado brillantes. En vez de manos tiene pinzas rojas enormes de escorpión: bandas de armadura, dedos con punta negra, dientes y pinchos. La cola segmentada (anillos rojos, placas, pinchos a los lados) sube y se curva por encima del lomo hasta un aguijón enorme verde veneno brillante. **Aura de Mítico** verde a ras de suelo. Efectos: gotas de veneno del aguijón (ritmo 30), burbujas tóxicas (ritmo 20), humo verde (ritmo 30), chispas (ritmo 15), aura verde (ritmo 20) y luz verde. **Animación:** `Sting`: chasquea las pinzas 3 veces, se echa atrás armando la cola y se lanza clavando el aguijón por encima de la cabeza (chorro de veneno, nube verde, polvo y onda), y bombea veneno 2 veces más.
- **Rig `Generic`:** nuevo `Sting` (picadura de escorpión).
- **Dónde:** `ServerStorage.CreatureBuilders.EscorpiRaptor` → `Models.Bichos["52"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `Sting`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cola gira 0,95 rad en la picadura y la pata se separa como mucho 0,10 studs de la cadera. Sin errores en la consola.
- **Notas:** el siguiente es el 53 (Dilo Venenoso, Mítico, 11 studs); su hoja ya está hecha y la del 54 se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 51 · Raptor Duna (Mítico)

- **Qué:** el primer Mítico, muy detallado y fiel a su hoja de ChatGPT, sin sonidos. Mide 10,6 studs y tiene 542 piezas. Es un raptor grande y fibroso cubierto de plumas arena dorada una a una, con rayas y puntas marrones. Lleva un pañuelo de beduino a cuadros azules y blancos envuelto en la cabeza y el cuello, con un nudo y dos puntas largas colgando por detrás. También lleva gafas de arena negras con montura de bronce y brillo, brazaletes de bronce con remaches en los brazos y las patas, garras negras con el filo de bronce y garras de hoz. **Aura de Mítico:** tres discos beige brillantes a ras de suelo y destellos que suben. Efectos: remolino de arena (ritmo 40), arena fina (ritmo 30), destellos de bronce (ritmo 15), polvo (ritmo 20), aura beige (ritmo 20) y luz amarilla fuerte. **Animación:** `Whirl`: se agacha, salta dando 2 vueltas enteras en el aire (gira todo el bicho, patas incluidas) dentro de un tornado de arena, aterriza levantando polvo y da un tajo con los dos brazos (zarpazos de bronce, chispas y onda).
- **Dónde:** `ServerStorage.CreatureBuilders.RaptorDuna` → `Models.Bichos["51"]`. Docs: `GUIA_BICHOS.md` (atributo `Whirl` y cómo es el aura de los Míticos), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: gira 12,1 rad (2 vueltas) y la pata se separa como mucho 0,35 studs de la cadera. Sin errores en la consola.
- **Notas:** el siguiente es el 52 (Escorpi Raptor, Mítico, 10,8 studs); su hoja ya está hecha y la del 53 se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Arreglo: el cuerpo ya no se despega de las patas en las animaciones especiales

- **Qué:** en las animaciones que mueven el cuerpo (embestidas, cabezazos, saltos, cargas, embestidas de lado...) las patas traseras y las de los bípedos se quedaban clavadas en su sitio, y el cuerpo se separaba de ellas hasta 2-3 studs. Ahora cada pata va a donde la pose de acción lleva su cadera (desplazamiento y giro del cuerpo). Hacia abajo no se mueven, para no atravesar el suelo. Las patas delanteras con `FrontLeg` siguen igual (van con el cuerpo entero). Arregla todos los bichos a la vez, porque el cambio está en el rig.
- **Rig `Generic`:** también trae `Whirl` (giro de torbellino de todo el bicho, patas incluidas, en una tormenta de arena; con `spinCF`), que se usará con el 51.
- **Dónde:** `ReplicatedStorage.CreatureRigs` (`legShift`). Docs: `GUIA_BICHOS.md` (patas).
- **Probado:** en Play con el Pachirino (embestida), el Uta Raptor (salto), el Sauro Pinchos (embestida de lado) y el Majunga Calvo (cabezazo): de lado o por encima de la pata, la cadera se separa como mucho 0,2-0,4 studs (respiración y temblores); antes eran 2-3 studs. Sin errores en la consola.
- **Notas:** el siguiente bicho sigue siendo el 51 (Raptor Duna, primer Mítico).

## 2026-10-23 · seguo970 (Claude) · Pala 10: arregladas las normales al revés
**Qué:** las mallas de la pala 10 venían con las normales al revés, así que partes de la pala salían huecas o mal iluminadas (el mango y las tiras casi no se veían). Ahora todas las piezas se ven sólidas y con la luz bien. Además, la hoja y las garras negras ya no salen azuladas por el reflejo del cielo.
**Dónde:** `ReplicatedStorage.Models.Palas.L10`: `DoubleSided = true` en todas las MeshParts, y `Reflectance` 0,02 en `Blade` y `GripTalons` (antes 0,12).
**Probado:** capturas de la pala sola antes y después, y de cerca de la hoja y de la empuñadura.
**Notas:** el arreglo de verdad sería dar la vuelta a las normales en el GLB y reimportar. Con `DoubleSided` se ve bien sin reimportar.

## 2026-10-23 · seguo970 (Claude) · Pala 10: Pala de Garra de Raptor importada y animada
**Qué:** la pala 10 es ahora el modelo `PalaGarraRaptor`: garra en hoz negra con el filo rojo, mango de hueso con tiras de cuero, colmillos, cuentas, plumas rojas, negras y a rayas, y empuñadura en forma de garra de reptil.
- **Colores:** el archivo trae colores por vértice (el degradado negro-rojo de la hoja, las rayas de las plumas, las escamas) y en Roblox se ven, así que se usan tal cual con `Color` blanco y acabado brillante en la hoja y las garras.
- **Animación:**
  - las 10 piezas de plumas se mecen como con viento, desfasadas: el abanico de arriba ±4° y las que cuelgan ±7–8°;
  - brillo rojo suave en la hoja que respira;
  - brasas rojas saliendo de la hoja.
- **Al sacarla:** estallido de brasas.
- **Al cavar:** tierra y brasas rojas (sin temblor de cámara).

**Dónde:**
- Nuevo `ReplicatedStorage.Models.Palas.L10`, a escala 1: ya mide 7 studs.
- `Handle` invisible, con la mano izquierda encima de la empuñadura.
- Las plumas van con Motor6D `ShovelOrbit`.
- `ShovelFx`: `DIG_FX.L10 = clawDig`.
- Original en `ServerStorage.PalaGarraRaptor`.

**Probado:** en Play con `Debug "level" 10`:
- la mano izquierda va a 0,65 del mango y la derecha a 3,44, bajo la hoja (3,69);
- las plumas se mueven hasta 7,9°;
- no hay errores en la consola.

Captura en la mano.
**Notas:** no se han hecho la estela al golpear ni las animaciones de personaje propias (el juego usa `DigAnim`). **Para próximas palas:** si el GLB trae colores por vértice, Roblox los muestra; basta con poner `Color` en blanco.

## 2026-10-23 · bbogatell (Claude) · Bicho 50 · Giganoto Rey (Legendario)

- **Qué:** el último Legendario, muy detallado y fiel a su hoja de ChatGPT, con brillo dorado intenso en el suelo (3 discos) y sin sonidos. Mide 11,5 studs (el mayor de los Legendarios) y tiene 419 piezas. Es un terópodo gigante gris oscuro con rayas rojas y bultos oscuros, barriga, garganta y mandíbula gris claro. Tiene el cráneo largo con dientes de sierra, una cresta de bultos sobre los ojos, cicatrices en el hocico y el costado, ojos naranja brillante (con brillo Neon) y brazos fuertes con garras negras. Efectos: anillo de rugido, polvo (ritmo 30), piedrecitas que saltan (ritmo 20), chispas rojas (ritmo 20) y luz roja. **Animación:** `Roar` (ángulo 1,0): se agacha cogiendo aire y ruge con la cabeza alzada y la boca muy abierta, temblando, con 3 anillos de rugido rojos, aliento, piedras que saltan y onda.
- **Dónde:** `ServerStorage.CreatureBuilders.GiganotoRey` → `Models.Bichos["50"]`. Docs: `BICHOS_DINOSAURIOS.md`, `GUIA_BICHOS.md`.
- **Probado:** en Play en la base: el cuerpo se encabrita 0,28 rad rugiendo. Sin errores en la consola.
- **Notas:** con este se acaban los Legendarios. El siguiente es el 51 (Raptor Duna), el primer **Mítico** (10,6 studs, 500-750 piezas, 4-6 emisores, aura a ras de suelo y luz fuerte); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 49 · Tarbo Mongol (Legendario)

- **Qué:** Legendario muy detallado y fiel a su hoja de ChatGPT, con brillo dorado en el suelo y sin sonidos. Mide 10,4 studs y tiene 474 piezas. Es un tiranosaurio asiático poderoso, marrón arena con rayas y bultos marrón oscuro y barriga crema. Lleva un casco dorado de guerrero mongol (cinta con remaches, cúpula, pincho, gema roja, carrilleras) con un largo penacho de pelo rojo y borlas rojas. También lleva hombreras de cuero en capas con remaches dorados y ribete rojo, correas con un medallón dorado en el pecho y una tela roja colgando por detrás. Efectos: arena (ritmo 30), destellos dorados (ritmo 20), polvo (ritmo 15), viento (ritmo 10) y luz cálida. **Animación:** `WarCry`: coge aire agachado, se encabrita rugiendo con la cabeza alta y los brazos abiertos (3 anillos de rugido, temblando), baja la cabeza y carga levantando una tormenta de arena (nube de arena, polvo y onda dorada, y otra ráfaga de arena).
- **Rig `Generic`:** nuevo `WarCry` (grito de guerra y carga).
- **Dónde:** `ServerStorage.CreatureBuilders.TarboMongol` → `Models.Bichos["49"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `WarCry`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la mandíbula se abre 0,71 rad en el rugido y el cuerpo se inclina 0,48 rad en la carga. Sin errores en la consola.
- **Notas:** el siguiente es el 50 (Giganoto Rey, Legendario, 11,5 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 48 · Argentino Titán (Legendario)

- **Qué:** Legendario muy detallado y fiel a su hoja de ChatGPT, con brillo dorado en el suelo y sin sonidos. Mide 11 studs y tiene 430 piezas. Es un saurópodo descomunal y el más ancho de su rareza, marrón grisáceo con baldosas oscuras y rayas celeste y blanca a lo largo de los costados del cuerpo, el cuello y la cola, con barriga beige. Las patas son como columnas de templo, con anillo, base y uñas blancas. Tiene el cuello alto, la cabeza pequeña y una banderita argentina clavada en el lomo (celeste, blanca y celeste con un sol amarillo). Efectos: ondas de polvo (ritmo 30), piedrecitas (ritmo 15), destellos celestes (ritmo 15), temblor del suelo (rocas en el pisotón) y luz blanca. **Animación:** `Rear`: se levanta sobre las patas traseras pataleando en el aire y da un pisotón descomunal (gran nube de polvo, rocas, 2 ondas celestes), con todo el cuerpo temblando.
- **Dónde:** `ServerStorage.CreatureBuilders.ArgentinoTitan` → `Models.Bichos["48"]`. Docs: `BICHOS_DINOSAURIOS.md`, `GUIA_BICHOS.md`.
- **Probado:** en Play en la base: el cuerpo se levanta 0,59 rad. Sin errores en la consola.
- **Notas:** el siguiente es el 49 (Tarbo Mongol, Legendario, 10,4 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 47 · Krono Mandíbula (Legendario)

- **Qué:** Legendario muy detallado y fiel a su hoja de ChatGPT, con brillo dorado alrededor y sin sonidos. Mide 10,2 studs y tiene 523 piezas. Es un reptil marino colosal que salta casi en vertical de una ola: una corona de salpicaduras de bloques azules de distintas alturas, con espuma blanca. Es azul petróleo con baldosas más claras, barriga blanca con manchas azules y 4 aletas enormes a franjas. La cabeza es gigante (un tercio del cuerpo: se hace a tamaño normal y luego se agranda ×1,3 desde el cuello), con la mandíbula muy abierta llena de dientes cónicos uno a uno y ojos amarillos. La cola queda bajo el agua. Efectos: salpicaduras (ritmo 30), espuma (ritmo 15-20), burbujas (ritmo 20), gotas (ritmo 15-20) y luz azul. **Animación:** `Chomp`: se echa atrás abriendo la mandíbula al máximo, se lanza y la cierra de golpe (estrellas y gotas en la boca, salpicadura y onda), da un segundo mordisco y sacude la cabeza como si tuviera una presa.
- **Rig `Generic`:** nuevo `Chomp` (mordisco gigante).
- **Dónde:** `ServerStorage.CreatureBuilders.KronoMandibula` → `Models.Bichos["47"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `Chomp`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la mandíbula se abre 0,75 rad y se cierra 0,5 rad de golpe. Sin errores en la consola.
- **Notas:** el siguiente es el 48 (Argentino Titán, Legendario, 11 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 46 · Majunga Calvo (Legendario)

- **Qué:** Legendario muy detallado y fiel a su hoja de ChatGPT, con brillo dorado en el suelo y sin sonidos. Mide 9,2 studs y tiene 408 piezas. Es un terópodo robusto, rojo ladrillo con manchas y bultos negros, barriga, garganta y mandíbula grises. Tiene la cara corta y gorda con un cuerno redondo amarillo en la frente (con brillo), cejas negras grandes de mal humor, ojos amarillos y brazos diminutos. Efectos: nubecita negra de enfado sobre la cabeza (ritmo 5), chispas rojas (ritmo 25), vapor por la nariz (ritmo 15), polvo (ritmo 10) y luz roja. **Animación:** `Tantrum`: patalea de rabia muy rápido, botando y temblando con la cabeza y los brazos agitándose, con polvo en cada pisotón y nubes negras con rayos rojos encima. Luego se echa atrás y da un cabezazo con el cuerno (polvo, nube y onda roja).
- **Rig `Generic`:** nuevo `Tantrum` (rabieta y cabezazo).
- **Dónde:** `ServerStorage.CreatureBuilders.MajungaCalvo` → `Models.Bichos["46"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `Tantrum`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el cuerpo bota 0,46 studs en la rabieta y avanza en el cabezazo. Se ven la nube negra y los rayos. Sin errores en la consola.
- **Notas:** el siguiente es el 47 (Krono Mandíbula, Legendario, 10,2 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 45 · Diplo Látigo (Legendario)

- **Qué:** Legendario muy detallado y fiel a su hoja de ChatGPT, con brillo dorado en el suelo y sin sonidos. Mide 10,4 studs y tiene 421 piezas. Es un saurópodo larguísimo, gris verdoso con bandas blancas en el lomo, el cuello y la cola, baldosas oscuras y claras y barriga crema. Tiene patas como columnas con uñas blancas, el cuello largo estirado hacia arriba y hacia delante, y cabeza pequeña y alargada. La cola es todavía más larga: sube por detrás y acaba en un látigo fino con anillos blancos. Efectos: onda blanca en la punta de la cola (ritmo 1), polvo (ritmo 25), viento (ritmo 15), destellos (ritmo 10) y luz blanca. **Animación:** `Crack`: lleva la cola muy a un lado girando el cuerpo al otro y se agacha; luego la cruza de golpe y en la punta revienta un anillo sónico blanco con viento, polvo y onda, con un segundo chasquido en el rebote. Cada vez cambia de lado.
- **Rig `Generic`:** nuevo `Crack` (latigazo con anillo sónico en la punta de la cola).
- **Dónde:** `ServerStorage.CreatureBuilders.DiploLatigo` → `Models.Bichos["45"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `Crack`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: la cola gira 0,98 rad en el latigazo. Sin errores en la consola.
- **Notas:** el siguiente es el 46 (Majunga Calvo, Legendario, 9,2 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 44 · Guanlong Cresta (Legendario)

- **Qué:** Legendario muy detallado y fiel a su hoja de ChatGPT, con brillo dorado en el suelo y sin sonidos. Mide 9 studs y tiene 478 piezas. Es un tiranosaurio esbelto cubierto de plumas naranjas y blancas una a una, con plumas largas en el cuello y los brazos, cara crema, boca abierta con dientes y patas marrón oscuro. A lo largo del hocico lleva una cresta alta como un casco, en degradado amarillo, naranja y rojo; el borde rojo es Neon. Efectos: chispas naranjas (ritmo 25), brasas (ritmo 15), humo (ritmo 10), destellos en la cresta (ritmo 10) y luz naranja. **Animación:** `GlowMove = "bellow"`: se encabrita echando la cabeza atrás con la boca abierta, la cresta se enciende en blanco amarillento y da 3 destellos, cada uno con una explosión de chispas y brasas (onda naranja al primero).
- **Dónde:** `ServerStorage.CreatureBuilders.GuanlongCresta` → `Models.Bichos["44"]`. Docs: `BICHOS_DINOSAURIOS.md`, `GUIA_BICHOS.md`.
- **Probado:** en Play en la base: el cuerpo se encabrita 0,38 rad y la cresta se enciende (Neon). Sin errores en la consola.
- **Notas:** el siguiente es el 45 (Diplo Látigo, Legendario, 10,4 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 43 · Megalo Abuelo (Legendario)

- **Qué:** Legendario muy detallado y fiel a su hoja de ChatGPT, con brillo dorado en el suelo y sin sonidos. Mide 9,6 studs y tiene 438 piezas. Es un gran terópodo veterano y erguido, marrón verdoso con rayas y bultos oscuros y barriga crema. Lleva sombrero de copa negro con cinta roja y hebilla dorada, monóculo dorado con cadena, pajarita roja con cuello blanco, bigote y patillas de escamas blancas y un bastón de hueso blanco con punta dorada en la mano derecha. Efectos: destellos dorados (ritmo 25), polvo de libro antiguo (ritmo 15), burbujas de té (ritmo 10) y luz cálida. **Animación:** `Bow`: hace girar el bastón soltando destellos, se quita el sombrero, hace una reverencia profunda llevándolo al pecho (explosión de destellos y estrellas y onda dorada), se incorpora y se lo vuelve a poner.
- **Rig `Generic`:** nuevo `Bow` y nuevo rol `Hat` (piezas que van con la cabeza y se pueden levantar; atributo `HatPivot`).
- **Dónde:** `ServerStorage.CreatureBuilders.MegaloAbuelo` → `Models.Bichos["43"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `Bow` y rol `Hat`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el cuerpo se inclina 0,56 rad en la reverencia y el sombrero se separa 1,2 studs de la cabeza. Sin errores en la consola.
- **Notas:** el siguiente es el 44 (Guanlong Cresta, Legendario, 9 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 42 · Uta Raptor (Legendario)

- **Qué:** Legendario muy detallado y fiel a su hoja de ChatGPT, con brillo dorado en el suelo y sin sonidos. Mide 9,8 studs y tiene 453 piezas. Es el raptor más grande, musculoso y pesado, cubierto de plumas verde oscuro una a una con puntas naranja y rayas verde muy oscuro. Tiene una gran cresta de plumas verdes y naranjas en la cabeza y el cuello, cara gris con la boca abierta llena de dientes y ojo amarillo. Los brazos llevan plumas largas como alas y garras negras con la punta roja, y cada pata tiene una garra de hoz negra con el filo rojo. Efectos: zarpazos rojos (ritmo 3), plumas (ritmo 20), chispas (ritmo 20), polvo (ritmo 10) y luz verde. **Animación:** `Pounce`: se agacha encogido, salta hacia delante y hacia arriba con los brazos abiertos y las patas pateando, da un tajo con las garras de hoz (2 ráfagas de zarpazos rojos y chispas) y aterriza fuerte (polvo y onda verde).
- **Rig `Generic`:** nuevo `Pounce` (salto de raptor con tajo de las garras de hoz).
- **Dónde:** `ServerStorage.CreatureBuilders.UtaRaptor` → `Models.Bichos["42"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `Pounce`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el cuerpo avanza 2,9 studs y sube 2,6 studs en el salto. Sin errores en la consola.
- **Notas:** el siguiente es el 43 (Megalo Abuelo, Legendario, 9,6 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 41 · Lio Pleuro (Legendario)

- **Qué:** Legendario muy detallado y fiel a su hoja de ChatGPT, con brillo dorado alrededor y sin sonidos. Mide 9,6 studs y tiene 522 piezas. Es un reptil marino masivo que sale casi erguido de un remolino turquesa: anillos de baldosas en espiral con espuma blanca y agua transparente. Es azul oscuro con baldosas azul claro por encima y gris claro con baldosas por la barriga. Tiene una cabeza enorme de cocodrilo con la boca muy abierta (roja por dentro, 38 dientes blancos uno a uno), ojos amarillos, cuello corto y 4 aletas anchas a franjas. Bajo el agua lleva una cola con aleta, que solo se ve al saltar. Efectos: remolino de agua (ritmo 30), burbujas (ritmo 20), espuma (ritmo 15), gotas (ritmo 15) y luz azul. **Animación:** `Breach`: se hunde encogido con las aletas arriba, sale disparado del remolino con la boca abierta (salpicadura), gira en el aire y cae con un chapuzón enorme (gran salpicadura de gotas y espuma, 2 ondas), y se balancea en el agua.
- **Rig `Generic`:** nuevo `Breach` (salto fuera del charco para bichos marinos erguidos; `Dive` está pensado para los que nadan tumbados).
- **Dónde:** `ServerStorage.CreatureBuilders.LioPleuro` → `Models.Bichos["41"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `Breach`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el cuerpo sube 3,7 studs al saltar. Sin errores en la consola.
- **Notas:** el siguiente es el 42 (Uta Raptor, Legendario, 9,8 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 40 · Quetzal Gigante (Legendario)

- **Qué:** Legendario muy detallado y fiel a su hoja de ChatGPT, con brillo dorado en el suelo y sin sonidos. Mide 10,8 studs y tiene 470 piezas. Es un pterosaurio gigante apoyado en las cuatro extremidades: las delanteras son largas, naranja con franjas blancas de hueso, y llevan las alas plegadas, con la membrana naranja por secciones y baldosas. Tiene cuerpo blanco con escamas, cuello de jirafa blanco, cabeza amarilla con cresta roja, ojos verdes y pico larguísimo en degradado amarillo, naranja y rojo. Efectos: ráfagas de viento (ritmo 25), plumitas (ritmo 15), destellos (ritmo 10) y luz cálida. **Animación:** `WingBurst`: pliega las alas y se agacha; luego las abre de golpe hacia arriba, con una ráfaga de viento, polvo y plumas, un destello de luz y una onda.
- **Dónde:** `ServerStorage.CreatureBuilders.QuetzalGigante` → `Models.Bichos["40"]`. Docs: `BICHOS_DINOSAURIOS.md`, `GUIA_BICHOS.md`.
- **Probado:** en Play en la base: las alas se abren 1,21 rad. Sin errores en la consola.
- **Notas:** el siguiente es el 41 (Lio Pleuro, Legendario, 9,6 studs); su hoja ya se ha pedido.

## 2026-10-22 · seguo970 (Claude) · Pala 9: Pala de Liana y Colmillo importada, texturizada y animada
**Qué:** la pala 9 es ahora el modelo `Pala9_LianaColmillo` (54 piezas): rama marrón envuelta en lianas verdes, colmillo de marfil, hojas, 7 hibiscos rosas y naranjas, y 13 pétalos y hojas flotando alrededor.
- **Materiales de Roblox:**
  - rama: Wood;
  - colmillo: Marble crema;
  - lianas, hojas y flores: SmoothPlastic con los colores del prompt (hojas y pétalos por las dos caras).
- **Animación:**
  - las 13 piezas flotantes orbitan despacio alrededor del mango, en los dos sentidos, girando sobre sí mismas;
  - las hojas de la cabeza se mecen ±6° como con brisa;
  - las flores cabecean;
  - los zarcillos se mueven;
  - destellos blancos en la cabeza, algún pétalo cayendo y una luz suave en el colmillo.
- **Al sacarla:** estallido de pétalos y destellos.
- **Al cavar:** tierra con pétalos y hojas despedidos (sin temblor de cámara).

**Dónde:**
- Nuevo `ReplicatedStorage.Models.Palas.L9`, a escala 1,45 (7,5 studs). El `Handle` es invisible, con la mano izquierda encima de las lianas de la base.
- 37 piezas con Motor6D `ShovelOrbit`: 13 flotantes, 8 hojas de la cabeza, 14 de las flores y 2 zarcillos.
- `ShovelFx`: `DIG_FX.L9 = jungleDig`, y se busca `Blade_Tusk` para el efecto.
- Original en `ServerStorage.Pala9_LianaColmillo`.

**Probado:** en Play con `Debug "level" 9`:
- la mano izquierda va a 1,10 de la base y la derecha a 3,93, bajo el colmillo (4,29);
- las piezas flotantes giran;
- no hay errores en la consola.

Captura en la mano.
**Notas:** no se ha hecho el «pop» de escala al sacarla ni las animaciones de personaje propias (el juego usa `DigAnim`).

## 2026-10-23 · bbogatell (Claude) · Bicho 39 · Pachirino (Legendario)

- **Qué:** Legendario muy detallado y fiel a su hoja de ChatGPT, con brillo dorado en el suelo y sin sonidos. Mide 9,2 studs y tiene 464 piezas. Es un ceratopsio corpulento, gris pardo moteado y cubierto de escamas en relieve una a una, con patas como columnas y uñas color hueso. Lleva un gran bulto marrón oscuro y rugoso en la nariz (44 bultitos), pico color hueso y gola con baldosas naranja entre anillos negros y borde negro, de la que salen dos cuernos gruesos color hueso curvados hacia arriba. Efectos: nieve (ritmo 25), vaho por la nariz (ritmo 15), escarcha brillante (ritmo 15), polvo de nieve (ritmo 8) y luz blanca. **Animación:** `Charge`: agacha la cabeza, rasca el suelo 3 veces resoplando nubes de vaho y da un cabezazo con el bulto que rompe el hielo (trozos de hielo, gran resoplido, nube de nieve y onda azul hielo).
- **Dónde:** `ServerStorage.CreatureBuilders.Pachirino` → `Models.Bichos["39"]`. Docs: `BICHOS_DINOSAURIOS.md`, `GUIA_BICHOS.md`.
- **Probado:** en Play en la base: el cuerpo avanza 1,95 studs y se inclina 0,42 rad en el cabezazo. Sin errores en la consola.
- **Notas:** el siguiente es el 40 (Quetzal Gigante, Legendario, 10,8 studs); su hoja ya se ha pedido. Hemos visto que la pieza invisible `Root` (1 stud, centrada en los pies) entra en la medida de la altura, así que todos los bichos se ven unos 0,5-0,9 studs más bajos de lo que pone su ficha. No se ha cambiado para que todos sigan igual.

## 2026-10-23 · bbogatell (Claude) · Bicho 38 · Sauro Pinchos (Legendario)

- **Qué:** Legendario muy detallado y fiel a su hoja de ChatGPT, con brillo dorado en el suelo y sin sonidos. Mide 8,6 studs y tiene 568 piezas. Es un nodosaurio enorme y blindado: cuerpo marrón oscuro cubierto de bultos marrón claro en relieve (uno a uno, cada uno con su protuberancia), pinchos gigantes grises con la punta dorada en el cuello y los hombros, pinchos más pequeños en los flancos y la cola, patas como columnas con uñas claras, pico oscuro y cola larga y gorda. Efectos: destellos dorados en los pinchos (ritmo 25), polvo (ritmo 15), chispas (ritmo 10) y luz dorada. **Animación:** se agacha, se eriza sacudiendo los pinchos con todo el cuerpo vibrando (3 ráfagas de destellos y chispas) y embiste de lado con el hombro (nube de polvo, explosión de chispas y onda dorada); cada vez embiste hacia un lado.
- **Rig `Generic`:** nuevo `Bristle` (erizarse y embestir de lado).
- **Dónde:** `ServerStorage.CreatureBuilders.SauroPinchos` → `Models.Bichos["38"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `Bristle`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el cuerpo se desplaza 2,0 studs y gira 0,31 rad en la embestida. Sin errores en la consola.
- **Notas:** el siguiente es el 39 (Pachirino, Legendario, 9,2 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 37 · Elvisaurio (Legendario)

- **Qué:** Legendario muy detallado y fiel a su hoja de ChatGPT, con brillo dorado en el suelo y sin sonidos. Mide 9,4 studs y tiene 431 piezas. Es un terópodo blanco hielo con franjas azul claro, tupé amarillo de bloques, gafas de sol negras con brillo y boca abierta sonriente. Efectos: notas musicales (ritmo 20), estrellas (ritmo 20), copos de nieve (ritmo 15), destellos en las gafas (ritmo 5) y luz blanca. **Animación:** baile rockero de 2,4 s (mueve las caderas, alterna las patas, sube y baja los brazos y suelta notas y estrellas cada medio segundo) que acaba en una pose con salto, explosión de notas y onda azul hielo.
- **Rig `Generic`:** nuevo `Dance` (baile con pose final).
- **Dónde:** `ServerStorage.CreatureBuilders.Elvisaurio` → `Models.Bichos["37"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributo `Dance`), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play en la base: el cuerpo se mueve 1,39 studs y gira 0,27 rad bailando. Sin errores en la consola.
- **Notas:** el siguiente es el 38 (Sauro Pinchos, Legendario, 8,6 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bichos 35 y 36 · Braquio Cuellito y Terizino Tijeras (Legendarios)

- **Qué:** dos Legendarios más, muy detallados, fieles a sus hojas de ChatGPT y con animación especial enérgica. Los dos llevan brillo dorado en el suelo. Sin sonidos.
  - **35 · Braquio Cuellito** (11,2 studs, 401 piezas): saurópodo enorme y robusto verde agua con decenas de manchas verde oscuro, barriga y parte de abajo del cuello grises, patas como columnas con uñas blancas (las delanteras más largas) y cuello altísimo. Tiene la cabeza pequeña, con una joroba en la nariz y una rama marrón con hojas lima en la boca, que mastica. Efectos: hojas que caen girando (ritmo 25), destellos verdes (ritmo 15), polvo (ritmo 10) y luz verde. **Animación:** se agacha, se levanta sobre las patas traseras pataleando en el aire con la cabeza alta y estampa las patas delanteras (gran nube de polvo, piedras, 2 ondas) mientras todo el cuerpo tiembla.
  - **36 · Terizino Tijeras** (10,6 studs, 405 piezas): bípedo enorme cubierto de plumas blancas y negras sueltas, con barriga grande, cuello largo a franjas y cabeza pequeña con pico amarillo. Tiene brazos larguísimos abiertos, con plumas largas colgando y 3 garras enormes como cuchillas negras con el filo plateado. Efectos: destellos plateados en las garras (ritmo 25), plumas (ritmo 15), estelas plateadas (ritmo 10), polvo (ritmo 8) y luz blanca. **Animación:** doble tajo cruzado: se agacha con los brazos arriba, se lanza y corta con un brazo y luego con el otro girando el tronco; salen zarpazos plateados grandes y chispas.
- **Rig `Generic`:** nuevo `Rear` (se levanta sobre las patas traseras y estampa), con pataleo solo de las patas `FrontLeg`.
- **Dónde:** `ServerStorage.CreatureBuilders.BraquioCuellito` y `TerizinoTijeras` → `Models.Bichos["35"]` y `["36"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md`, `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play con los dos en la base: el cuerpo del Braquio gira 0,55 rad al levantarse y el del Terizino 0,51 rad en el tajo. Sin errores en la consola.
- **Notas:** se ha borrado la fila de comparación de alturas (`FilaAlturas`). El siguiente es el 37 (Elvisaurio, Legendario, 9,4 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 34 · Dimetro Vela (Legendario)

- **Qué:** **34 · Dimetro Vela** (Legendario, 9 studs, 407 piezas), fiel a su hoja de ChatGPT. Es un reptil robusto gris verdoso con escamas sueltas más claras y más oscuras, barriga amarilla y patas muy abiertas a los lados con garras oscuras. Tiene la cabeza grande, con la boca abierta y dientes de dos tamaños arriba y abajo, lengua y ojo amarillo. En el lomo lleva una vela ENORME: 13 varillas blancas y una membrana por bandas de naranja a rojo que brilla en Neon de atardecer. Tiene brillo dorado en el suelo. Efectos: calor que sube (ritmo 25), chispas (ritmo 15), brasas (ritmo 10) y luz naranja. **Animación:** se encabrita rugiendo con la cabeza hacia atrás y la boca abierta mientras la vela se enciende 3 veces (ráfagas de chispas y calor, onda en el suelo). Sin sonidos.
- **Rig:** sin cambios (usa `GlowColor` + `GlowMove = "bellow"`).
- **Dónde:** `ServerStorage.CreatureBuilders.DimetroVela` → `Models.Bichos["34"]`. Docs: `GUIA_BICHOS.md`, `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play con `/bicho 34 base` + `/abrir`: la vela pasa a Neon y el bicho se encabrita rugiendo (captura). Sin errores en la consola.
- **Notas:** las dos cuentas de ChatGPT se han quedado sin imágenes (la primera vuelve mañana a las 19:15). El siguiente es el 35 (Braquio Cuellito, Legendario, 11,2 studs).

## 2026-10-23 · bbogatell (Claude) · Bicho 33 · Alo Feroz (Legendario)

- **Qué:** **33 · Alo Feroz** (Legendario, 10 studs, 403 piezas), fiel a su hoja de ChatGPT. Es un gran terópodo musculoso marrón rojizo con rayas negras en el lomo, el cuello, la cabeza, los muslos y la cola, escamas sueltas, crestas por el lomo y barriga, garganta y mandíbula beige. El cráneo es largo, con una mandíbula enorme llena de dientes uno a uno, cuernos rojos delante de los ojos, crestas rojas en el hocico, cicatrices y ojo amarillo. Tiene brazos fuertes con 3 garras negras y brillo dorado en el suelo. Efectos: aliento de vapor naranja (ritmo 25), chispas rojas (ritmo 20), anillo de rugido rojo (ritmo 1), polvo (ritmo 10) y luz roja. **Animación:** se agacha cogiendo aire, se encabrita y ruge con la boca muy abierta, temblando, con la cabeza y la cola agitándose y los brazos abiertos; salen 3 anillos de rugido enormes, ráfagas de vapor y la onda en el suelo. Está hecho a partir del constructor del Carno Toro. Sin sonidos.
- **Rig `Generic`:** nuevo `Roar` (+ emisores `RoarFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.AloFeroz` → `Models.Bichos["33"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md`, `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play con `/bicho 33 base` + `/abrir`: la mandíbula se abre 0,92 rad en el rugido (captura encabritado con el anillo rojo). Sin errores en la consola.
- **Notas:** el siguiente es el 34 (Dimetro Vela, Legendario, 9 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bicho 32 · Tricera Jefe (Legendario)

- **Qué:** **32 · Tricera Jefe** (Legendario, 9,4 studs, 406 piezas), fiel a su hoja de ChatGPT. Es un triceratops enorme y macizo gris azulado, cubierto de escamas en relieve sueltas, con placas en el lomo y patas como columnas con uñas de marfil. Lleva la cabeza baja, con pico negro, ojo amarillo y cejas marcadas, tres cuernos de marfil largos y curvados y pinchos en las mejillas. La gola es gigante, azul real, con rombos amarillos y un borde de 18 pinchos de marfil. Tiene brillo dorado en el suelo. Efectos: destellos azules en la gola (ritmo 25), polvo (ritmo 20), piedrecitas (ritmo 10), resoplidos (ritmo 10) y luz azul. **Animación:** resopla y se encabrita, embiste hacia delante bajando los cuernos y estampa la parte delantera contra el suelo (gran nube de polvo, piedras, 2 ondas) mientras todo el cuerpo tiembla, y vuelve. Sin sonidos.
- **Rig `Generic`:** nuevo `Quake` (+ emisores `QuakeFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.TriceraJefe` → `Models.Bichos["32"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md`, `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play con `/bicho 32 base` + `/abrir`: el cuerpo avanza 2,2 studs en la embestida (captura con la cabeza baja y los cuernos por delante). Sin errores en la consola.
- **Notas:** la primera cuenta de ChatGPT vuelve a tener imágenes. El siguiente es el 33 (Alo Feroz, Legendario, 10 studs); su hoja ya se ha pedido.

## 2026-10-23 · bbogatell (Claude) · Bichos 30 y 31 · Ptero Chispa y Archie de Luz (primeros Legendarios)

- **Qué:** los dos primeros Legendarios, muy detallados, fieles a sus hojas de ChatGPT y con animación especial enérgica. Los dos llevan el brillo dorado en el suelo de su rareza. Sin sonidos.
  - **30 · Ptero Chispa** (8 studs, 420 piezas): pterosaurio bebé chibi naranja y redondito cubierto de escamas sueltas naranjas, rojas y amarillas, con placas amarillas en la barriga y pinchitos rojos en el lomo. Cabeza enorme con ojos grandes y traviesos (iris, pupila y brillo), cejas, mofletes y pico amarillo abierto con lengua. En la cabeza lleva una llama viva en capas de Neon con lenguas de fuego. Alitas rojas de membrana con el borde amarillo y escamas, patitas con garras negras y una llama en la cola. Efectos: chispas de fuego (ritmo 20), humo claro (ritmo 10), brasas que suben (ritmo 10) y luz naranja. **Animación:** da dos saltitos, se echa atrás y escupe una llamarada larga por el pico, aleteando y moviendo la cabeza (onda en el suelo).
  - **31 · Archie de Luz** (9 studs, 352 piezas): Archaeopteryx adulto y majestuoso de plumas blanco perla con las puntas doradas, en varias capas en las alas, el pecho, la barriga y la cola. Alas muy abiertas hacia arriba, pico dorado, ojos azul cielo, garras negras y aureola de Neon dorado sobre la cabeza. Efectos: plumas blancas que caen (ritmo 20), destellos dorados (ritmo 20), rayitos de luz (ritmo 5) y luz blanca cálida. Está hecho a partir del constructor del Archie (12). **Animación:** pliega las alas y se agacha, las abre de golpe hacia arriba en una explosión de luz (ráfaga de destellos, rayos y plumas, la luz se enciende con fuerza y sale la onda) y se queda arriba con la cabeza alta antes de volver.
- **Rig `Generic`:** nuevos `FireBreath` (+ `FlameFx`) y `WingBurst` (+ `BurstFx` y `BurstLight`).
- **Dónde:** `ServerStorage.CreatureBuilders.PteroChispa` y `ArchieDeLuz` → `Models.Bichos["30"]` y `["31"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md`, `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play con los dos en la base: captura del Chispa escupiendo fuego y del Archie de Luz en plena explosión de luz; el cuerpo del Archie se mueve 1,3 studs. Los saltitos del Chispa se agrandaron después de la prueba. Sin errores en la consola.
- **Notas:** el siguiente es el 32 (Tricera Jefe, Legendario, 9,4 studs); su hoja de ChatGPT ya se ha pedido.

## 2026-10-22 · seguo970 (Claude) · Pala 8: Pala de Cuerno de Triceratops importada, texturizada y animada
**Qué:** la pala 8 es ahora el modelo `Pala8_TriceratopsHorn`. La hoja es una gola de triceratops azul con rombos dorados, ribete y púas de hueso, y dos cuernos de marfil. El mango es de hueso con vendas de cuero y el pomo lleva una gema azul.
- **Materiales de Roblox:**
  - gola: SmoothPlastic azul (la de detrás algo más oscura);
  - rombos: Foil dorado;
  - hueso: Limestone;
  - cuero: Fabric;
  - cuernos: Marble;
  - gema: Neon azul.
- **Animación:**
  - la gola «respira» ±1,5° desde su base cada 3 s;
  - la gema tiene luz azul que respira y chispas;
  - polvo azul cristalino sube alrededor de la gola;
  - destellos blancos y cian que parpadean.
- **Al sacarla:** estallido de polvo azul.
- **Al cavar:** estallido de polvo azul y chispas desde las puntas de los dos cuernos.

**Dónde:**
- Nuevo `ReplicatedStorage.Models.Palas.L8`, a escala 1,55 (7,75 studs) para que las manos quepan entre el pomo y la gola.
- El mango del modelo se llama `MangoHueso` y el `Handle` es invisible.
- Las 5 piezas de la gola van con Motor6D `ShovelOrbit`.
- Attachments `Punta` en los cuernos y `Gema` en el pomo.
- `ShovelFx`: `DIG_FX.L8 = hornDig`, y se busca `FrillFront` para el efecto.
- Original en `ServerStorage.PalaCuernoTriceratops`.

**Probado:** en Play con `Debug "level" 8`:
- la mano izquierda va a 1,10 del pomo y la derecha a 3,92, bajo la gola (4,17);
- la luz va de 0,8 a 1,5 y la gola se mueve hasta 1,4°;
- no hay errores en la consola.

Captura en la mano: la gola mira hacia delante.
**Notas:**
- No se ha hecho el remolino/arco alrededor de la gola ni las animaciones de personaje propias (el juego usa `DigAnim`).
- Studio se desconectó al final de la prueba y no se paró el Play; los cambios se hicieron antes, en Edit.

## 2026-10-22 · bbogatell (Claude) · Bichos 27, 28 y 29 · Ptera Cresta, Plesio Cuellilargo y Carno Toro (Épicos con animación enérgica)

- **Qué:** los tres últimos Épicos, detallados, fieles a sus hojas de ChatGPT y con animación especial enérgica. Sin sonidos.
  - **27 · Ptera Cresta** (7,6 studs, 315 piezas): pterosaurio grande de pie con las alas abiertas de par en par. La membrana va por secciones (triángulos) con degradado de azul celeste a azul marino, mosaico de baldosas de otros azules, venas y borde marino, y tiene huesos de los dedos oscuros con garras. Cuerpo y cuello blancos, pico largo amarillo abierto con la boca roja y cresta roja larga hacia atrás. Efectos: ráfagas de viento en espiral (ritmo 12), plumitas (ritmo 5), destellos azules en las puntas de las alas (ritmo 5) y luz azul. **Animación:** se agacha con las alas arriba, aletea con fuerza levantando una ráfaga de viento, sube volando unos 3 studs, se mantiene aleteando rápido y aterriza con un rebote (otra ráfaga y onda).
  - **28 · Plesio Cuellilargo** (7,5 studs, 299 piezas): reptil marino de cuerpo ancho verde azulado con decenas de lunares turquesa, barriga crema, cuatro aletas grandes con nervios y cuello larguísimo en S (por debajo crema, con escamas). La cabeza es pequeña, con la boca abierta llena de dientes. Está en un charco azul transparente con rocas, musgo y ondas. Efectos: burbujas (ritmo 12), ondas en el agua (ritmo 3), gotas (ritmo 6) y luz turquesa. **Animación:** se echa atrás, se zambulle de cabeza en el charco hasta desaparecer bajo el agua y sale de golpe con la cabeza hacia arriba (grandes salpicaduras, espuma y ondas).
  - **29 · Carno Toro** (8,5 studs, 297 piezas): terópodo musculoso rojo intenso cubierto de bultos rojo oscuro sueltos y en filas por el lomo, con barriga y garganta naranjas. Cara corta y alta con dos cuernos de toro negros, boca abierta llena de dientes, ojo amarillo, bracitos diminutos y patas enormes con garras negras. Efectos: vapor por la nariz (ritmo 15), chispas rojas (ritmo 10), polvo (ritmo 8) y luz roja. **Animación:** agacha los cuernos, rasca el suelo 3 veces como un toro (polvo hacia atrás y resoplidos de vapor) y embiste hacia delante con la cabeza baja (gran nube, onda) antes de volver.
- **Rig `Generic`:** nuevos `TakeOff` (+ `TakeOffFx`), `Dive` (+ `DiveFx`) y `Charge` (+ `ChargeFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.PteraCresta`, `PlesioCuellilargo` y `CarnoToro` → `Models.Bichos["27"]`, `["28"]` y `["29"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md`, `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play con los tres en la base: el Ptera sube 3,2 studs al despegar, el Plesio baja 2,7 studs bajo el agua y sale 1,4 por encima, y el Carno embiste (después se alargó la embestida a 3,8). Sin errores en la consola.
- **Notas:** con esto quedan hechos todos los Épicos. El siguiente es el 30 (Ptero Chispa, el primer Legendario); su hoja de ChatGPT ya se ha pedido.

## 2026-10-22 · bbogatell (Claude) · Bichos 25 y 26 · Estira Corona y Bario Pescador (Épicos con animación enérgica)

- **Qué:** dos Épicos más, detallados, fieles a sus hojas de ChatGPT y con su animación especial enérgica desde el principio. Sin sonidos.
  - **25 · Estira Corona** (7,4 studs, 272 piezas): ceratopsio robusto verde bosque con baldosas claras y oscuras, barriga tostada, pico de loro, ojo amarillo, cuerno largo de hueso en la nariz y pinchitos en las mejillas y las cejas. Lleva una gola amarilla con el centro rojo y una corona de 6 pinchos de hueso larguísimos, más 8 pequeños alrededor. Efectos: rayitos amarillos desde la corona (ritmo 12), destellos (ritmo 5), polvo (ritmo 6) y luz amarilla. **Animación:** se encabrita levantando la parte delantera, sacude la cabeza con fuerza 4 veces a los lados (ráfagas de rayos) y baja las patas de golpe (polvo y onda en el suelo).
  - **26 · Bario Pescador** (8 studs, 280 piezas): terópodo grande verde agua con rayas azul oscuro y baldosas, barriga y garganta blancas, hocico de cocodrilo con dientes uno a uno, lengua, pequeña cresta y ojo amarillo. Tiene brazos fuertes con garras negras enormes en los pulgares y un pez plateado (con escamas, aletas y ojos) colgado de una garra. Efectos: gotas de agua que caen del pez (ritmo 12), salpicaduras a sus pies (ritmo 8), burbujas (ritmo 5) y luz azul. **Animación:** se agacha mirando el agua, clava las garras con un gran chapuzón (agua, gotas y onda), saca el pez en alto, levanta la cabeza orgulloso y da un saltito.
- **Rig `Generic`:** nuevos `HeadShake` (+ emisores `ShakeFx`) y `ArmStyle = "fish"`. Las patas delanteras con el atributo `FrontLeg = true` siguen al cuerpo cuando se encabrita (marcadas también en el Kentro, el Paraso, el Estego y el Anqui).
- **Dónde:** `ServerStorage.CreatureBuilders.EstiraCorona` y `BarioPescador` → `Models.Bichos["25"]` y `["26"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md`, `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play, con `/bicho 25 base`, `/bicho 26 base` + `/abrir`: el cuerpo del Estira se mueve 1,2 studs y su cabeza gira 0,9 rad al sacudirla; el cuerpo del Bario se mueve 3,1 studs al pescar y su cabeza gira 1,7 rad. Sin errores en la consola.
- **Notas:** el siguiente es el 27 (Ptera Cresta, Épico, 7,6 studs).

## 2026-10-22 · bbogatell (Claude) · Animaciones especiales enérgicas (bichos 14 y 17-24)

- **Qué:** el usuario pidió que las animaciones especiales se notaran: las de antes eran pobres (por ejemplo, el Deino solo levantaba los brazos). Ahora cada animación especial mueve todo el cuerpo con preparación, golpe rápido, impacto con ráfaga de partículas y onda expansiva en el suelo, rebote y vuelta. Rehechas:
  - **14 Iguano Pulgar:** salta con los brazos disparados hacia arriba y el pecho fuera, aterriza aplastándose y rebota; ráfaga de destellos en los pulgares.
  - **17 Kentro Pincho:** en el coletazo el tronco gira al revés, se agacha y mira hacia atrás.
  - **18 Troodon Listillo:** se acerca el libro a la nariz y lee moviendo la cabeza por las líneas; luego «¡ajá!»: salta con el libro en alto y suelta una ráfaga de «?» (textura nueva `rbxassetid://403653614`, amarilla; la de antes salía negra).
  - **19 Velocirraptor:** se encabrita rugiendo con la pata muy alta y la estampa con todo el cuerpo (cabeza abajo, cola arriba); nube de polvo, onda y sacudida.
  - **20 Paraso Trompeta:** coge aire, se encabrita y da 4 trompetazos con la cabeza hacia arriba vibrando y la cola agitándose.
  - **21 Estego Placas:** se agacha, se levanta con las placas ardiendo y tiembla con fuerza agitando la cola; dos ráfagas de calor y onda.
  - **22 Anqui Tanque:** gira el tronco y sube la maza muy alto, la estampa (el cuerpo da un bote), polvo, onda, y sacude la cabeza.
  - **23 Cori Casco:** se encabrita con la cabeza hacia atrás y la cresta da 3 destellos, cada uno con aros grandes.
  - **24 Deino Terrible:** doble zarpazo: se agacha con los brazos arriba, se lanza hacia delante y corta con un brazo y luego con el otro, girando el tronco y con la boca abierta; zarpazos y chispas rojas grandes.
- **Rig `Generic`:** pose de acción de cuerpo entero (`actPos`/`actPitch`/`actYaw`/`actRoll`, `actHead`, `actTail`, `armAdd`, `legAdd`, `jawAdd`), fotogramas clave `kf`, atributos `ArmStyle` (`swipe`/`thumbs`/`read`, emisores `SwipeFx`/`ArmFx`), `GlowMove` (`flare`/`bellow`) y `Shockwave` (+ `ShockwaveColor`).
- **Dónde:** `ReplicatedStorage.CreatureRigs`; constructores de los bichos 14 y 17-24 (bloque `-- [full-body patch]` antes de `Kit.finish`) → `Models.Bichos`. Docs: `GUIA_BICHOS.md` (regla nueva: la animación especial tiene que ser enérgica y exagerada, con todo el cuerpo).
- **Probado:** en Play, con los bichos en la base: el cuerpo de cada uno se mueve entre 0,4 y 1,6 studs y gira hasta 1 rad durante su animación especial (antes el cuerpo no se movía). Capturas del Deino lanzándose con la boca abierta, del Cori con la cabeza atrás y del Paraso encabritado tocando. Sin errores en la consola.
- **Notas:** el siguiente es el 25 (Estira Corona); su hoja de ChatGPT ya está hecha.

## 2026-10-22 · bbogatell (Claude) · Bichos 23 y 24 · Cori Casco y Deino Terrible (Épicos detallados)

- **Qué:** dos Épicos más, con detalle y fieles a sus hojas de ChatGPT. Sin sonidos.
  - **23 · Cori Casco** (8 studs, 252 piezas): hadrosaurio grande semierguido verde azulado oscuro con bandas blancas finas y baldosas, barriga, pecho y garganta blancos, brazos cortos con garras y patas fuertes. Pico de pato naranja, ojo amarillo y una cresta alta y redonda como un casco corintio: láminas moradas con el borde amarillo. Efectos: partículas moradas (ritmo 10), aros de sonido desde la cresta (ritmo 2) y luz morada. Cada pocos segundos la cresta se enciende (Neon lila) y suelta aros grandes.
  - **24 · Deino Terrible** (7,2 studs, 378 piezas): raptor grande y muy musculoso de plumas gris pizarra sueltas, con plumas largas de punta roja en los brazos y la cola, pecho y garganta blancos y una cresta de plumas rojas en la cabeza y el cuello. Cara gris con mirada de cazador (ojo amarillo, ceja negra), boca abierta llena de dientes, garras negras enormes en las manos y garra en hoz levantada en cada pie. Efectos: chispas rojas (ritmo 10), zarpazos rojos en el aire (ritmo 2), plumas (ritmo 6) y luz roja. Cada pocos segundos da un zarpazo levantando los brazos. Está hecho a partir del constructor del Velocirraptor.
- **Rig:** sin cambios (el Cori usa `GlowColor` + `GlowFx` y el Deino `ArmRaise`).
- **Dónde:** `ServerStorage.CreatureBuilders.CoriCasco` y `DeinoTerrible` → `Models.Bichos["23"]` y `["24"]`. Docs: `GUIA_BICHOS.md`, `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play, con `/bicho 23 base`, `/bicho 24 base` + `/abrir`: la cresta del Cori cambia de color al encenderse y las garras del Deino se mueven 1,6 studs en el zarpazo. Los dos pasean. Sin errores en la consola.
- **Notas:** el siguiente es el 25 (Estira Corona, Épico, 7,4 studs).

## 2026-10-22 · bbogatell (Claude) · Bichos 21 y 22 · Estego Placas y Anqui Tanque (Épicos detallados)

- **Qué:** dos Épicos más, con detalle y fieles a sus hojas de ChatGPT. Sin sonidos.
  - **21 · Estego Placas** (7,8 studs, 322 piezas): estegosaurio corpulento verde oliva con decenas de manchas más claras y más oscuras, placas crema en la barriga y cabeza pequeña baja con pico. Dos filas de placas gigantes en forma de cometa, hechas con triángulos: centro naranja dentro de un borde rojo en relieve y nervio rojo, más grandes sobre las caderas. La cola tiene 4 pinchos blancos largos. Efectos: calor que sube de las placas (ritmo 12), chispas naranjas (ritmo 8), polvo en la cola (ritmo 5) y luz cálida. Cada pocos segundos las placas se encienden (se vuelven Neon dorado) y suelta una ráfaga de calor.
  - **22 · Anqui Tanque** (6,6 studs, 310 piezas): tanque viviente ancho y bajo, marrón tierra con escamas tostadas. Lleva un caparazón entero de placas gris piedra una a una, con pinchos de hueso, borde oscuro con placas laterales y pinchos grandes a los lados. Collar blindado, cabeza blindada con cuernos de hueso y pico, y patas cortas con garras oscuras. La cola levantada acaba en una maza enorme gris oscuro con bandas de hierro y bultos. Efectos: polvo y piedrecitas al golpear el suelo (a ráfagas), chispas grises (ritmo 6) y luz suave. Cada pocos segundos levanta la maza y la estampa contra el suelo.
- **Rig `Generic`:** nuevo atributo `TailSlam` (+ emisores `SlamFx`) y piezas que brillan con el atributo `GlowColor` (+ emisores `GlowFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.EstegoPlacas` y `AnquiTanque` → `Models.Bichos["21"]` y `["22"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md`, `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play, con `/bicho 21 base`, `/bicho 22 base` + `/abrir`: las placas del Estego cambian de color al encenderse y la maza del Anqui se mueve 2,7 studs al golpear. Los dos pasean. Sin errores en la consola.
- **Notas:** el siguiente es el 23 (Cori Casco, Épico, 8 studs).

## 2026-10-22 · bbogatell (Claude) · Bichos 19 y 20 · Velocirraptor y Paraso Trompeta (Épicos detallados)

- **Qué:** los dos primeros Épicos, con detalle y fieles a sus hojas de ChatGPT. Sin sonidos.
  - **19 · Velocirraptor** (6,6 studs, 355 piezas): raptor musculoso cubierto de plumas marrón dorado, naranja y marrón oscuro sueltas, con rayas negras en el lomo, los muslos y la cola. Cara gris con sonrisa malvada y la boca abierta con dientes arriba y abajo, lengua, ojo amarillo con rendija y ceja negra, cresta de plumas y garganta crema. Brazos emplumados con plumas largas colgando y 3 garras negras grandes. Garra en hoz enorme levantada en cada pie y cola con plumas largas a los lados y en abanico. Efectos: plumas que caen (ritmo 10), zarpazos naranjas en el aire delante de él (ritmo 2) y luz naranja en el pecho. Cada pocos segundos levanta una pata y golpea el suelo con la garra (sale una nube de polvo).
  - **20 · Paraso Trompeta** (8,2 studs, 270 piezas): hadrosaurio grande verde con bandas amarillas y baldosas, barriga y garganta crema, placas en la barriga y cresta dorsal. Pico de pato gris, ojo amarillo y cresta tubular larguísima hacia atrás (roja, con relieves y la punta naranja). Patas delanteras más cortas y cola larga con bandas. Efectos: notas musicales de colores desde la punta de la cresta (ritmo 10), aros de sonido (ritmo 2) y luz amarilla. Cada pocos segundos levanta la cabeza y «toca la trompeta»: salen ráfagas de notas y aros.
- **Rig `Generic`:** nuevos atributos `Stomp` (+ emisor `StompFx`) y `Trumpet` (+ emisores `TrumpetFx`).
- **Dónde:** `ServerStorage.CreatureBuilders.Velocirraptor` y `ParasoTrompeta` → `Models.Bichos["19"]` y `["20"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributos y texturas), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play, con `/bicho 19 base`, `/bicho 20 base` + `/abrir`: la garra del Velocirraptor se mueve 1,7 studs al pisotear y la punta de la cresta del Paraso 2,4 studs al tocar. Los dos pasean y tienen todos los efectos (6 y 7). Sin errores en la consola.
- **Notas:** el siguiente es el 21 (Estego Placas, Épico, 7,8 studs).

## 2026-10-22 · bbogatell (Claude) · Bichos 16, 17 y 18 · Celo Cazador, Kentro Pincho y Troodon Listillo (detallados)

- **Qué:** los tres últimos Raros, con detalle y fieles a sus hojas de ChatGPT. Sin sonidos.
  - **16 · Celo Cazador** (5,3 studs, 223 piezas): terópodo flaco naranja quemado con rayas marrón oscuro que envuelven el lomo, las patas, el cuello y la cola, escamas sueltas y barriga amarilla. Va agachado al acecho, con el cuello en S, la cabeza estrecha y la boca abierta con 38 dientecitos. Ojo amarillo con pupila de rendija, brazos con garras largas negras, 3 dedos y espolón. Le caen hojas de otoño encima (ritmo 5). Gira la cabeza a saltitos.
  - **17 · Kentro Pincho** (5,5 studs, 226 piezas): cuadrúpedo amarillo arena con rayas y manchas marrones, cabeza baja con pico oscuro, dos filas de placas naranjas con borde en el cuello y los hombros que pasan a pinchos de hueso con la punta roja hacia las caderas y la cola, y dos pinchos enormes en los hombros. Destellos rojos en las puntas (ritmo 6) y polvo (ritmo 4). Cada pocos segundos da un coletazo de lado a lado.
  - **18 · Troodon Listillo** (5,2 studs, 224 piezas): raptor cubierto de plumas verde azulado una a una, con cara y cuello gris claro. Cabeza grande y abombada con ojos enormes mirando al frente, gafas redondas negras (aros, puente y patillas), cresta de plumas y sonrisa con dientecitos. Brazos emplumados sujetando un libro rojo con emblema y bandas doradas, garra en hoz levantada y cola con plumas a los lados. Chispitas blancas (ritmo 6) y «?» amarillos que salen de la cabeza (ritmo 2). Cada pocos segundos levanta el libro para leerlo.
- **Rig `Generic`:** nuevos atributos `HeadSnap` (cabeza a saltitos) y `TailWhip` (coletazo).
- **Dónde:** `ServerStorage.CreatureBuilders.CeloCazador`, `KentroPincho` y `TroodonListillo` → `Models.Bichos["16"]`, `["17"]` y `["18"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md` (atributos y texturas nuevas), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play, con `/bicho 16/17/18 base` + `/abrir`: la cabeza del Celo gira 1,3 rad a saltitos, la punta de la cola del Kentro se mueve 2,1 studs en el coletazo y el libro del Troodon sube. Los tres pasean. Sin errores en la consola.
- **Notas:** el siguiente es el 19 (Velocirraptor, el primer Épico, 6,6 studs).

## 2026-10-22 · bbogatell (Claude) · Bichos 14 y 15 · Iguano Pulgar e Ictio Saltarín (detallados)

- **Qué:** dos Raros hechos con detalle, fieles a sus hojas de ChatGPT. Sin sonidos.
  - **14 · Iguano Pulgar** (6,5 studs, 233 piezas): herbívoro grande semierguido verde musgo con decenas de manchas sueltas más claras y más oscuras, placas grises en la barriga y el pecho, una fila de pinchos de hueso por el lomo y la cola, cabeza de caballo con pico gris, mejillas, ceja y ojo amarillo. Brazos musculosos con el puño cerrado y un pincho de hueso enorme en cada pulgar, levantado («¡bien!»). Patas con 3 dedos y garras oscuras. Destellos blancos en los pulgares (ritmo 6). Cada pocos segundos levanta los brazos.
  - **15 · Ictio Saltarín** (5 studs con su ola, 207 piezas): ictiosaurio con forma de delfín saltando sobre una ola turquesa semitransparente (montículo, rizo con espuma y gotas en el aire). Lomo azul marino con baldosas más claras y oscuras, barriga blanca, línea azul clara en los costados, hocico largo abierto con dientes arriba y abajo, ojos enormes con brillo, aleta dorsal, dos pares de aletas y cola en media luna. Gotas de agua (ritmo 8) y espuma (ritmo 5). Cada pocos segundos da un salto en arco. Sin patas: se desliza y mueve las aletas.
- **Rig `Generic`:** nuevos atributos `ArmRaise` (rol `Arm`, con `ArmPivot` y `Side`) y `Leap` (salto en arco), y rol `Base` (piezas que no se mueven nunca, como la ola).
- **Dónde:** `ServerStorage.CreatureBuilders.IguanoPulgar` y `IctioSaltarin` → `Models.Bichos["14"]` y `["15"]`; `ReplicatedStorage.CreatureRigs`. Docs: `GUIA_BICHOS.md`, `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play, con `/bicho 14 base`, `/bicho 15 base` + `/abrir`: el pulgar del Iguano se mueve 0,67 studs al levantar los brazos y el hocico del Ictio 1,27 studs al saltar, mientras la ola no se mueve (0,00). Los dos pasean. Sin errores en la consola.
- **Notas:** el siguiente es el 16 (Celo Cazador, Raro, 5,3 studs).

## 2026-10-22 · bbogatell (Claude) · Bicho 13 · Dilo Abanico (detallado) + bichos con más piezas

- **Qué:**
  - **Bicho 13 · Dilo Abanico** (Raro, 5,8 studs, **326 piezas**), el primero hecho con mucho más detalle, fiel a su hoja de ChatGPT (comparado de frente, de lado y en 3/4). Es un terópodo esbelto amarillo verdoso lleno de manchas negras sueltas. Lleva una gola enorme en dos mitades: paneles amarillos con nervios, lunares rojos y negros y puntas rojas. Las crestas rojas en media luna tienen el borde blanco, en láminas. La boca está abierta con dientes uno a uno arriba y abajo, paladar y lengua. Tiene ojos amarillos con pupila de rendija y ceja, brazos con 3 garras negras, patas fuertes con escamas en la espinilla, 3 dedos con garra y espolón, y una cola larga recta con manchas y cresta.
  - **Efectos:** gotitas verdes en la boca (ritmo 6) y destellos en la gola (ritmo 4). Cada pocos segundos abre la gola de golpe, abre la boca, echa la cabeza adelante y escupe una bola verde, y luego la cierra despacio. Mueve la cola, parpadea y pasea. Sin sonidos.
  - **Rig `Generic`:** nuevo atributo `Frill`, rol `Frill` (un hueso por mitad, con `FrillPivot` y `Side`) y emisor `Spit`.
  - **Más detalle en todos los bichos nuevos:** con la animación por huesos, las piezas ya casi no cuestan FPS, así que la tabla de rarezas pide ahora muchas más piezas (Raro 200-320, Divino 1300-1800…) y bichos muy detallados.
- **Dónde:** `ServerStorage.CreatureBuilders.DiloAbanico` → `Models.Bichos["13"]`; `ReplicatedStorage.CreatureRigs` (Frill). Docs: `BICHOS_DINOSAURIOS.md` (tabla de piezas y nota), `GUIA_BICHOS.md` (Frill, tabla de huesos).
- **Probado:** en Play, con `/bicho 13 base` + `/abrir`: la gola se abre y se cierra (los paneles se mueven 0,53 studs de delante atrás), la mandíbula se abre 0,66 rad, pasea 2,7 studs y están los 5 emisores. Sin errores en la consola.
- **Notas:** el siguiente es el 14 (Iguano Pulgar, Raro, 6,5 studs).

## 2026-10-22 · seguo970 (Claude) · Pala 7: Pala de Arenisca Roja importada, texturizada y animada
**Qué:** la pala 7 es ahora el modelo `PalaArenisca`: hoja de arenisca roja con la huella de dinosaurio tallada, mango de cactus con espinas, tres cuerdas y piedrecitas.
- **Materiales de Roblox:**
  - hoja: Sandstone `#C3422A`;
  - cactus: Grass `#7C8560`;
  - espinas: beige;
  - cuerdas: Fabric;
  - piedrecitas: Sandstone.
- **Animación:**
  - nubecitas de arena que salen de la hoja;
  - destellos;
  - 4 piedrecitas de arena que orbitan despacio alrededor de la hoja.
- **Al cavar:** estallido de arena.

**Dónde:**
- Nuevo `ReplicatedStorage.Models.Palas.L7`, a escala 1,45 (7,2 studs), girado para que la huella mire hacia delante.
- El mango del modelo se llama `Cactus` y el `Handle` es invisible, con la mano izquierda encima de la cuerda de abajo.
- `Piedrecita1-4` con Motor6D `ShovelOrbit`.
- `ShovelFx`: `DIG_FX.L7 = sandDig`.
- Original en `ServerStorage.PalaArenisca`.

**Probado:** en Play con `Debug "level" 7`:
- la mano izquierda va a 1,24 del pomo y la derecha a 4,04, bajo la cuerda de arriba (4,59);
- las piedrecitas giran y el efecto al cavar se crea;
- no hay errores en la consola.

**No visto en pantalla:** la vista 3D de Studio no dibujaba al probarla.
**Notas:** del prompt no se han hecho las animaciones de personaje propias ni los sonidos (el juego usa `DigAnim`), ni las copias en `StarterPack`.

## 2026-10-22 · seguo970 (Claude) · Pala 6: sin temblor de cámara al cavar
**Qué:** al cavar con la pala 6 ya no tiembla la cámara. El estallido de tierra y destellos de ámbar sigue igual.
**Dónde:** `StarterPlayerScripts.ShovelFx`: se quita la sacudida de `amberDig`.
**Probado:** no probado en Play (cambio de solo quitar código).

## 2026-10-22 · seguo970 (Claude) · Pala 6: Pala de Ámbar importada, texturizada y animada
**Qué:** la pala 6 es ahora el modelo `PalaAmbar`: hoja de ámbar naranja translúcido con un mosquito y burbujas dentro, mango de madera, anillos y collar de oro, gemas de ámbar y una gota escurriendo.
- **Materiales:**
  - ámbar: Glass;
  - mosquito: marrón mate;
  - burbujas y gemas: Neon;
  - madera: Wood;
  - oro: Foil.
- **Animaciones:**
  - una luz cálida dentro de la hoja que respira cada 2,5 s;
  - las gemas laten entre naranja oscuro y claro;
  - las burbujas suben y bajan un poco dentro de la hoja;
  - las alas del mosquito tiemblan levemente;
  - destellos naranjas y dorados alrededor de la hoja.
- **Al sacarla:** estallido de destellos.
- **Al cavar:** tierra y destellos de ámbar en el impacto, y una sacudida suave de cámara para quien cava.

**Dónde:**
- Nuevo `ReplicatedStorage.Models.Palas.L6`, a escala 1,5 (7,4 studs) para que las manos caigan entre los anillos y el collar. `AmberBubbles` y `MosquitoWings` van con Motor6D `ShovelOrbit`. Original en `ServerStorage.PalaAmbar`.
- `ShovelFx`:
  - etiqueta nueva `ShovelEquipBurst`: el emisor suelta `Burst` partículas al sacar la pala;
  - `DIG_FX.L6 = amberDig`;
  - se busca `AmberBlade` para el efecto.

**Probado:** en Play con `Debug "level" 6`: la mano izquierda va encima de los anillos de abajo y la derecha bajo el collar. La luz va de 0,6 a 1,7, la gema cambia de color y las burbujas se mueven. Al cavar sale el estallido. Sin errores. Captura de frente y en la mano.
**Notas:** del prompt no se ha hecho la inspección con la tecla F ni animaciones de personaje nuevas, porque el juego usa `DigAnim` para todas las palas. Las texturas son materiales de Roblox, que no necesitan aprobación de imágenes.

## 2026-10-22 · seguo970 (Claude) · Pala 5: Pala de Amonites importada
**Qué:** la pala 5 es ahora el modelo `PalaAmonites`, importado por seguo970 con sus texturas: hoja de amonites a rayas marrones y crema, mango de piedra arenosa, cuerdas, conchas rosas, caracolas y arena dorada.
**Dónde:**
- Nuevo `ReplicatedStorage.Models.Palas.L5`, con las texturas del archivo (`TextureID`, `Color` blanco para que se vean con su color real).
- A escala 1,45 (6,5 studs), para que las manos quepan entre las dos cuerdas.
- El mango del modelo se llama `Mango` y el `Handle` es invisible, con la mano izquierda en la cuerda de abajo.
- Original en `ServerStorage.PalaAmonites`.

**Probado:** en Play con `Debug "level" 5`: las texturas cargan bien. La mano izquierda va en la cuerda de abajo y la derecha en la de arriba, justo bajo la hoja. Captura en la mano.

## 2026-10-22 · seguo970 (Claude) · Pala 4: cara de detrás en espejo y del mismo tamaño
**Qué:** la cara de detrás del caparazón de la pala 4 era más pequeña que la de delante (se había reducido para que no asomara). Ahora es una copia en espejo exacta: mismo tamaño y mismo contorno por los dos lados, sin que nada asome.
**Dónde:**
- `ReplicatedStorage.Models.Palas.L4`: las 5 piezas `*_Atras` son ahora las mallas en espejo de `PalaCaparazon_Espejo.glb`. Van a escala 1,25, con el mismo giro que su pieza de delante y la posición reflejada por el plano medio de la hoja.
- `Blade_Underside` vuelve a su color (SmoothPlastic `#966F3C`).
- El espejo se creó con Blender: `tools/modelos/L4/espejo_caparazon.py` (refleja las 5 piezas en el grosor y da la vuelta a las normales). El GLB resultante está en `tools/modelos/L4/`.
- Importación original en `ServerStorage.PalaCaparazon_Espejo`.
- **Copia de antes:** `ServerStorage.CopiasPalas.L4_dos_caras_v2`.

**Probado:** midiendo los dos contornos con rayos cada 0,03 studs: la diferencia máxima es de 0,01 studs. Capturas por los dos lados.

## 2026-10-22 · seguo970 (Claude) · Pala 4: las dos caras del caparazón encajan
**Qué:** el contorno del caparazón de la pala 4 no es del todo simétrico, así que la copia de la cara de detrás asomaba 0,04–0,08 studs por un lado al mirar la pala de frente. Ahora la cara de detrás no sobresale nada, y el borde que deja por detrás se ve como un marco dorado.
**Dónde:** `ReplicatedStorage.Models.Palas.L4`:
- Las 5 piezas `*_Atras` se desplazan 0,026 de lado y se reducen al 93 % en ancho y alto (no en grosor), desde el centro de la hoja.
- `Blade_Underside` pasa a Slate color arena `#C9A060`, para que su borde visible por detrás combine con el caparazón.
- **Copia de antes:** `ServerStorage.CopiasPalas.L4_dos_caras_v1`.

**Probado:** midiendo el contorno con rayos cada 0,03 studs a lo alto de la hoja: la cara de detrás no sobresale en ningún punto. Capturas por los dos lados.
**Notas:** que las dos caras fueran exactamente iguales necesitaría una malla espejada (reimportar), porque Roblox no permite reflejar una malla.

## 2026-10-22 · seguo970 (Claude) · Pala 4: caparazón por las dos caras
**Qué:** la hoja de la pala 4 tenía el caparazón solo por delante; por detrás era lisa. Ahora las dos caras tienen el caparazón: placas verdes, borde de tres colores y juntas color crema.
**Dónde:** `ReplicatedStorage.Models.Palas.L4`: copias `Blade_Base_Atras`, `Blade_ScutesGreen_Atras`, `Blade_MarginalBrown_Atras`, `Blade_MarginalTan_Atras` y `Blade_MarginalOlive_Atras`. Son las piezas de delante giradas media vuelta sobre el eje del mango, por el centro de la hoja, y van soldadas al `Handle`. **Copia de antes:** `ServerStorage.CopiasPalas.L4_una_cara`.
**Probado:** capturas de la pala sola por delante y por detrás: las dos caras se ven iguales. No se ha mirado en la mano porque Studio se desconectó del MCP. Puede haber quedado en `workspace` una copia de prueba, `PruebaL4` (a y=500), que se puede borrar.

## 2026-10-21 · seguo970 (Claude) · Pala 4: Pala de Caparazón importada
**Qué:** la pala 4 es ahora el modelo 3D `PalaCaparazon.glb`: hoja de caparazón de tortuga, mango de madera oscura, lianas verdes y gotas de barro. Va texturizada con materiales y los colores del prompt, que se ven sin esperar a que Roblox apruebe imágenes:
- placas verdes y borde marrón / arena / oliva: Slate;
- juntas color crema y reverso marrón: SmoothPlastic;
- mango y pomo: Wood;
- lianas: Grass;
- barro: SmoothPlastic con algo de brillo.

Mango alargado 0,9 studs, como en las palas 2 y 3, para que tenga el largo de las demás.
**Dónde:**
- Nuevo `ReplicatedStorage.Models.Palas.L4` (escala 1,25, 7,2 studs).
- Girada 180° sobre el mango para que las placas miren hacia delante con la pala en la mano.
- `Handle` invisible: mano izquierda en la liana de abajo.
- Original importado en `ServerStorage.PalaCaparazon`. Archivos en `tools/modelos/L4/`.

**Probado:** captura de frente (comparada con la referencia). En Play con `Debug "level" 4`: las manos van en la liana de abajo y en la madera, con las placas verdes hacia delante. Captura en la mano.
**Notas:** no se han hecho las animaciones del prompt (el juego usa `DigAnim`) ni se usa `StarterPack`.

## 2026-10-21 · seguo970 (Claude) · Pala 3: mango más largo
**Qué:** el mango trenzado de la pala 3 es 0,9 studs más largo. El collar, la rana y el nenúfar quedan más lejos de las manos, y la mano derecha agarra la trenza en vez de quedar pegada al collar.
**Dónde:** `ReplicatedStorage.Models.Palas.L3`:
- `Collar`, `Blade_*` y `Frog_*` suben 0,9.
- `Shaft_Braid` se alarga ×1,28 desde su extremo de abajo, y `Shaft_Leaves` se mueven con ella. Se rehacen las soldaduras.
- Largo total: 7,2 studs.
- **Copia de antes:** `ServerStorage.CopiasPalas.L3_corta`.

**Probado:** en Play: las manos quedan a 0,7 y 3,5 del extremo, y el collar a 4,6 (antes 3,7). Captura en la mano.

## 2026-10-21 · seguo970 (Claude) · Pala 3: Pala de Junco del Pantano importada
**Qué:** la pala 3 es ahora el modelo 3D `PalaJuncoPantano.glb`: mango de junco trenzado con hojitas, cañas atadas en el extremo, collar de cuerda, una rana verde y la hoja de nenúfar turquesa con nervios. Va texturizada con materiales de Roblox y los colores del archivo, que se ven sin esperar aprobaciones de imágenes.
**Dónde:**
- Nuevo `ReplicatedStorage.Models.Palas.L3`, a escala 1,25 (6,3 studs). Materiales:
  - juncos y trenza: Grass;
  - ataduras y collar: Fabric;
  - nenúfar: Ice turquesa (aspecto de cristal tallado, como en la imagen);
  - nervios, hojas y rana: SmoothPlastic (ojos negros con algo de brillo).
- `Handle` invisible con la mano izquierda en la trenza, justo encima de la atadura.
- Original importado en `ServerStorage.PalaJuncoPantano`. Archivos en `tools/modelos/L3/`.

**Probado:** captura de frente (comparada con la referencia). En Play con `Debug "level" 3`: la pala sale en la mano, la mano izquierda va sobre la trenza y la derecha justo debajo del collar. Captura en la mano.

## 2026-10-21 · seguo970 (Claude) · Pala 2: mango de hueso más largo
**Qué:** el mango de la pala 2 se veía corto: buena parte del largo era el cráneo, que queda por debajo de la mano. Ahora el hueso es 0,9 studs más largo entre la mano y la piedra. El antiguo collar bajo la piedra queda como una articulación a media altura, y un nudo de hueso nuevo une el mango con la piedra. El cráneo, el pico y la piedra no cambian.
**Dónde:** `ReplicatedStorage.Models.Palas.L2`:
- `Blade_Stone` sube 0,9.
- Piezas nuevas `Hueso_Extension` (cilindro de 0,3, mismo material y color que el hueso) y `Hueso_Nudo` (bola de 0,46), soldadas al `Handle`.
- Largo total: 6,5 studs.
- **Copia de antes:** `ServerStorage.CopiasPalas.L2_corta`.

**Probado:** en Play: la mano derecha agarra el hueso, ya no la base de la piedra. La piedra queda a 4,5 del ojo del cráneo (antes 3,6). Captura de la pala sola y en la mano.

## 2026-10-21 · seguo970 (Claude) · Pala 2: Pala de Hueso de Dodo importada
**Qué:** la pala 2 es ahora el modelo 3D `PalaHuesoDodo.glb`: hoja de piedra tallada gris, mango de hueso color crema, y cráneo de dodo con cuencas oscuras y pico amarillo en la punta de abajo. Va texturizada con materiales de Roblox, que se ven sin esperar a que Roblox apruebe imágenes.
**Dónde:**
- Nuevo `ReplicatedStorage.Models.Palas.L2`, a escala 1,25 (5,6 studs, como el resto de palas):
  - `Blade_Stone`: Slate `#8A8C94`.
  - `Handle_Bone`: SmoothPlastic `#E8DEC2`.
  - `Beak_Keratin`: SmoothPlastic `#E8B820`.
  - `Cavities_Dark`: SmoothPlastic `#33302E`.
- `Handle` invisible con la mano izquierda justo encima del cráneo.
- Original importado en `ServerStorage.PalaHuesoDodo`.

**Probado:** en Play con `Debug "level" 2`: la pala sale en la mano. La mano izquierda va encima del cráneo y la derecha en la base de la hoja. Captura de frente.
**Notas:** no se han hecho las animaciones del prompt: el juego ya tiene las suyas (`DigAnim`) para todas las palas. Tampoco se usa `StarterPack` ni `Tool.Grip`: el juego monta la herramienta desde `Models.Palas`.

## 2026-10-21 · seguo970 (Claude) · Pala 1: piedra, cuerda y madera con materiales de Roblox
**Qué:** la madera, la piedra y la cuerda de la pala 1 salían grises en el juego porque Roblox no había aprobado sus imágenes. Ahora usan materiales propios de Roblox, que siempre se ven: madera marrón con vetas, piedra gris con textura de roca y cuerda beige de tela. El helecho sigue con su textura, que sí carga.
**Dónde:** `ReplicatedStorage.Models.Palas.L1`: sin `SurfaceAppearance` en `Mango` (Wood, 150/95/52), `HojaPiedra` (Slate, 135/135/140) y `Cuerda` (Fabric, 214/190/138).
**Probado:** captura en Play con la pala en la mano.

## 2026-10-21 · seguo970 (Claude) · Pala 1: Pala de Rama de Helecho importada y texturizada
**Qué:** la pala 1 es ahora el modelo 3D de `PalaRamaHelecho.glb`: palo de madera torcido, cuerda beige, hoja de piedra gris y un helecho enrollado. Lleva las texturas del archivo (color + relieve) en las 5 piezas, sin animación, como pide el prompt.
**Dónde:**
- Nuevo `ReplicatedStorage.Models.Palas.L1`: 5 piezas a escala 1 (5,4 studs) con su `SurfaceAppearance` creado por el importador, `RenderFidelity` Precise, y material y color de respaldo (Wood, Slate, Fabric, Grass) por si falla la textura.
- `Handle` invisible: deja la mano izquierda por debajo del helecho y la derecha junto a la cuerda.
- Original importado en `ServerStorage.PalaRamaHelecho`. Archivos en `tools/modelos/L1/`.
- Las texturas también se han subido aparte (IDs en `tools/modelos/L1/texturas/IDS.txt`), de reserva.

**Probado:** en Play con `Debug "level" 1`: la pala sale en la mano, sin errores, con la mano izquierda a 0,26 de la base y la derecha a 3,09 (en la cuerda). La forma y el helecho verde se ven bien. **La madera y la piedra salían grises:** sus imágenes, recién subidas, aún no las servía Roblox (están en revisión, unos minutos). No se ha podido volver a mirar porque la vista 3D de Studio dejó de dibujar.
**Notas:** no se usa `StarterPack` ni `Tool.Grip` como dice el prompt: el juego monta la herramienta desde `Models.Palas.L1` y `DigAnim` coloca las manos. No probado con avatar R6 (el juego usa R15).

## 2026-10-21 · seguo970 (Claude) · Pala 29: huella de T-Rex detallada y destello arcoíris al cavar
**Qué:** el efecto al cavar de la pala 29 tiene ahora:
- **La huella:** misma forma que el dibujo de referencia de seguo970 (talón ancho y tres dedos con garras en gancho). Rellena de bandas de arcoíris desde el borde hacia dentro, con borde blanco y un brillo alrededor. Mide 5,2 × 6,5 studs, el doble que antes.
- **Cómo aparece:** sale de golpe con un pequeño rebote, y un «eco» de la huella crece y se desvanece.
- **Al golpear, un destello arcoíris:** brillo blanco, un anillo arcoíris que se abre y chispas de todos los colores. No hay rayo ni columna de luz.

Como antes, mira hacia donde mira el jugador, se pega al suelo y todo desaparece en 0,5 s.
**Dónde:**
- `StarterPlayerScripts.ShovelFx`: `trexPrint` reescrita. Usa un `Decal` en una pieza plana invisible, girada para que las garras queden delante.
- Imagen generada por `tools/modelos/L29/huella.ps1` (contorno a mano + distancia al borde) y subida como `rbxassetid://73572332203778` (en `texturas/IDS.txt`).

**Probado:** en Play: dirección comprobada con una huella fija (las garras hacia delante) y captura de una huella real con su eco y el anillo. Sin errores.

## 2026-10-21 · seguo970 (Claude) · Pala 29: huella arcoíris de T-Rex al cavar
**Qué:** al dar un palazo al suelo con la pala 29 aparece en el suelo una huella de tiranosaurio (talón y tres dedos con garras, de unos 4 studs) en arcoíris: rojo en el borde y violeta en el centro. Apunta hacia donde mira el jugador, aparece de golpe y se desvanece en 0,5 s. Sustituye a la explosión arcoíris, que no gustó.
**Dónde:** `StarterPlayerScripts.ShovelFx`: función `trexPrint` (7 capas de 7 óvalos, SmoothPlastic para que no se vea blanca por el brillo del Neon) en lugar de `rainbowDig`; `DIG_FX.L29 = trexPrint`. La llamada del efecto pasa ahora también el personaje y la normal del suelo (los otros efectos lo ignoran).
**Probado:** en Play: cada golpe crea las 49 piezas de la huella. Captura de una huella congelada y de una real desvaneciéndose. Sin errores.

## 2026-10-21 · seguo970 (Claude) · Pala 29: explosión arcoíris al cavar
**Qué:** al dar un palazo al suelo con la pala 29 ya no sale la pequeña explosión rosa-lila de la pala 28, sino una más grande de arcoíris:
- un destello blanco;
- 7 anillos de colores que se abren por el suelo hasta unos 22 studs;
- una columna de luz de 7 colores;
- más de 100 estrellas de todos los colores que saltan y caen.

La pala 28 sigue con su efecto.
**Dónde:** `StarterPlayerScripts.ShovelFx`: función nueva `rainbowDig` y `DIG_FX.L29 = rainbowDig`.
**Probado:** en Play con la pala 29: cada golpe crea las 15 piezas del efecto. Captura del estallido. Sin errores.

## 2026-10-21 · seguo970 (Claude) · Pala 29: aliento de nebulosa por la boca
**Qué:** la calavera de la pala 29 echa por la boca un aliento de galaxia: una nube rosa → violeta → azul con estrellitas blancas, que sale entre los dientes, se abre y se desvanece. «Respira»: sale más y menos cada 2,5 s, el mismo ritmo que la mandíbula. No se ha cambiado nada más de la pala.
**Dónde:**
- `ReplicatedStorage.Models.Palas.L29`: attachment nuevo `Craneo_Oro.Aliento`, delante de la boca y mirando hacia fuera, con los emisores `Nebulosa` (humo tintado, tamaño de 0,5 a 2,4) y `EstrellasAliento`. Los dos llevan la etiqueta `ShovelPulse` (`Min`/`Max` = partículas por segundo).
- `ShovelFx`: `ShovelPulse` admite también `ParticleEmitter` (pulsa `Rate`, solo en pasos enteros: si se cambia en cada fotograma el emisor deja de echar partículas).
- **Copia de antes:** `ServerStorage.CopiasPalas.L29_prototipo` (la pala tal como estaba al darla por buena).

**Probado:** en Play el emisor funciona y da 18 partículas/s en el pico, sin errores. No se ha podido ver la nube en las capturas, porque Studio en segundo plano no avanza las partículas continuas; con una ráfaga manual sí se ve la nube rosa en la boca. Falta mirarlo en pantalla.

## 2026-10-21 · seguo970 (Claude) · Pala 29: destello arcoíris centrado en los ojos
**Qué:** el destello arcoíris de la pala 29 estaba centrado en el halo dorado, por encima y detrás de la cabeza. Ahora está centrado entre los dos ojos del cráneo y ya no gira con el halo.
**Dónde:** `ReplicatedStorage.Models.Palas.L29`: el `BillboardGui` `Destello` pasa del attachment `Halo.HaloCenter` (borrado) a uno nuevo, `Craneo_Oro.OjosCentro`, en el punto medio de `Ojo_Izq` y `Ojo_Der`. Mismo tamaño e imagen.
**Probado:** captura en Play mirando el cráneo de frente.

## 2026-10-21 · seguo970 (Claude) · Pala 29: aros del mango centrados
**Qué:** los tres aros que rodean el mango de la pala 29 estaban descentrados: el del collar hacia un lado y los dos del mango hacia el otro. Ahora los tres quedan centrados, con el mango en medio. Sus planetas giran igual que antes, ahora alrededor del mango.
**Dónde:** `ReplicatedStorage.Models.Palas.L29`: `Anillo_Collar` (+ `Planeta_Tierra`), `Anillo_Mango_1` (+ `Planeta_Morado_1`) y `Anillo_Mango_2` (+ `Planeta_Morado_2`) se desplazan hasta el eje del mango. Antes estaban 0,23, 0,37 y 0,39 studs fuera del eje. Se actualiza `C0` de sus Motor6D; el centro de la órbita se mueve con ellos.
**Probado:** los tres a 0,00 del eje y captura en la mano.

## 2026-10-21 · seguo970 (Claude) · Pala 29: cráneo y mango de galaxia
**Qué:** en la pala 29, la parte de arriba del cráneo, el mango y el cuello pasan de cristal (diamante) a la misma tela de galaxia que la capa. Siguen de diamante la punta del final del mango y la mandíbula. Las constelaciones del mango desaparecen con el cambio.
**Dónde:** `ReplicatedStorage.Models.Palas.L29`: `Craneo_Cristal`, `Mango_Cristal` y `Cuello_Cristal` llevan el `SurfaceAppearance` de la capa (nebulosa con brillo 0,6), material Fabric, sin transparencia. `Punta_Cristal` y `Mandibula_Cristal` sin tocar. **Copia de antes del cambio:** `ServerStorage.CopiasPalas.L29_antes_galaxia` (para volver atrás, sustituir `L29` por esa copia renombrada a `L29`).
**Probado:** captura en Play con la pala en la mano.

## 2026-10-21 · seguo970 (Claude) · Pala 29: capa más baja, colgada de un broche de oro
**Qué:** la capa de la pala 29 cuelga 0,15 studs más abajo, sin cambiarle la forma ni la animación. La capa ya estaba en el punto más bajo del cráneo, así que para que no quede flotando cuelga de un broche de oro que va a lo largo de su borde de arriba. El broche está medio metido en el cráneo y medio en la capa.
**Dónde:** `ReplicatedStorage.Models.Palas.L29`:
- `Capa`, `Cadenas_*` y `Estrellas_Colgantes` bajan 0,15 hacia «abajo en la mano» (se actualiza `C0`).
- Piezas nuevas `Broche_Capa_0`…`3` (cilindros) y `Broche_Capa_Nudo0`…`4` (bolas): oro Foil de 0,2 de grosor, que siguen la curva del cráneo y van soldadas a `Capa`.

**Probado:** el hueco entre el cráneo y la capa es de 0,12 y el broche se mete 0,04 en cada lado. Captura de cerca en la mano. Antes se comprobó con rayos que no había otra zona del cráneo (ni la mandíbula) más baja donde colgarla.

## 2026-10-21 · seguo970 (Claude) · Pala 29: capa centrada bajo el cráneo
**Qué:** la capa de la pala 29 quedaba un poco hacia un lado del cráneo. Ahora sale del centro de la parte de abajo del cráneo, sin dejar de estar pegada a su superficie.
**Dónde:** `ReplicatedStorage.Models.Palas.L29`: `Capa`, `Cadenas_*` y `Estrellas_Colgantes` se mueven 0,2 studs hacia el plano central del cráneo. Después se vuelve a ajustar el hueso de arriba de cada tira a la superficie (0,03 dentro) y las cadenas y estrellas siguen la media.
**Probado:** el centro de la capa queda a 0,07 del plano central del cráneo (antes 0,27) y las 5 tiras a 0,03 bajo la superficie. Captura mirando al cráneo de frente, en Play.

## 2026-10-21 · seguo970 (Claude) · Pala 29: capa girada 90° y saliendo de la superficie del cráneo
**Qué:** la capa de la pala 29 se ha girado 90°. Ahora su borde de arriba va a lo largo de la parte de abajo del cráneo, no de lado a lado. Ya no está metida dentro: cada tira sale justo de la superficie exterior del cráneo, sin ninguna parte flotando.
**Dónde:** `ReplicatedStorage.Models.Palas.L29`:
- `Capa`, `Cadenas_*` y `Estrellas_Colgantes` giran 90° alrededor de la dirección de caída.
- El hueso superior de cada tira (`Capa_C0_B0`…`Capa_C4_B0`) se mueve hasta la superficie del cráneo, medida con rayos contra la malla y dejándolo 0,03 dentro. Así el borde sigue la curva del cráneo.
- Las cadenas y las estrellas se mueven 0,37, la media de las tiras.
- El balanceo de conjunto baja a ±4°, para que los extremos no se despeguen.
- Atributo `CapeFrom` = "skull surface".

**Probado:** después del ajuste, las 5 tiras quedan a 0,03 bajo la superficie. Captura en la mano y sin errores en Play.

## 2026-10-21 · seguo970 (Claude) · Pala 29: la capa sale de dentro del cráneo
**Qué:** con los cambios anteriores, la capa de la pala 29 quedaba flotando, separada de la pala. Ahora su borde de arriba está metido en la parte trasera del cráneo, de lado a lado de la cabeza, y la capa cae hacia el suelo cuando se lleva la pala. Al ondear gira sobre ese borde, así que nunca se despega.
**Dónde:** `ReplicatedStorage.Models.Palas.L29`: `Capa`, `Cadenas_Guirnaldas`, `Cadenas_Colgantes` y `Estrellas_Colgantes` se recolocan desde su posición original del modelo. El borde superior va al punto (2,2; 3,3; 0) del manifest y la caída va hacia «abajo» medido en la mano. Motor6D con `Pivot` en el borde y `Axis` a lo ancho de la cabeza. Atributo `CapeFrom` = "skull" en el modelo. Sustituye a los ajustes anteriores de la capa del mismo día.
**Probado:** los 3 huesos centrales del borde quedan dentro de la caja del cráneo y los 2 de los extremos justo en su superficie. Captura en la mano: la capa sale del cráneo. Sin errores.

## 2026-10-21 · seguo970 (Claude) · Pala 29: la capa sale desde detrás del cráneo
**Qué:** la capa de la pala 29 sale ahora de debajo de la parte trasera del cráneo y cae por debajo del mango hacia el cuerpo, un poco más baja, como en el dibujo de seguo970.
**Dónde:** `ReplicatedStorage.Models.Palas.L29`: `Capa`, `Cadenas_Guirnaldas`, `Cadenas_Colgantes` y `Estrellas_Colgantes` se desplazan 0,8 studs hacia el cráneo a lo largo del mango y 0,2 más lejos del mango. Se actualizan `C0` y `Pivot` de sus Motor6D.
**Probado:** en Play con la pala en la mano: el centro de la capa queda a 2,4 del agarre y 1,1 por debajo del mango. Captura de frente.

## 2026-10-21 · seguo970 (Claude) · Pala 29: capa centrada bajo el mango
**Qué:** en la mano, la capa de la pala 29 quedaba por encima del mango, hacia la cabeza del personaje. Ahora cuelga por debajo del mango, entre el collar y el centro de la empuñadura. La animación no cambia.
**Dónde:** `ReplicatedStorage.Models.Palas.L29`. `Capa`, `Cadenas_Guirnaldas`, `Cadenas_Colgantes` y `Estrellas_Colgantes` giran 180° alrededor del eje del mango y se desplazan 0,6 studs hacia el agarre; se actualizan sus Motor6D (`C0`, `Pivot`, `Axis`). Atributo `CapeFlip` en el modelo.
**Probado:** en Play con la pala en la mano: el centro de la capa queda 0,8 studs por debajo del mango y a 1,6 del agarre (antes 0,8 por encima y a 2,2). Captura de frente.

## 2026-10-21 · seguo970 (Claude) · Pala 29: capa a lo largo del mango y con más movimiento
**Qué:** en la mano, la capa de la pala 29 sobresalía en diagonal. Ahora cae a lo largo del mango, hacia el pomo, y se mueve más: la tela ondea más rápido y más amplio, y el balanceo de conjunto pasa de ±6° a ±9°.
**Dónde:** `ReplicatedStorage.Models.Palas.L29`. `Capa`, `Cadenas_Guirnaldas`, `Cadenas_Colgantes` y `Estrellas_Colgantes` giran −38,4° (de «hacia abajo» a «a lo largo del mango») alrededor del centro de la línea donde cuelga la capa; se actualizan sus Motor6D (`C0`, `Pivot`, `Axis`, `Swing` 9). Huesos de la capa: `Amp` de 0,022 a 0,21 rad y `Speed` 2,8. Atributo `CapeTurn` en el modelo con el giro aplicado.
**Probado:** en Play con la pala en la mano: captura de frente con la capa paralela al mango, sin errores.

## 2026-10-21 · seguo970 (Claude) · Pala 29: la capa se mueve como tela
**Qué:** la capa de la pala 29 ondea como una tela: la parte de arriba queda fija al cuello y el movimiento crece hacia el borde de abajo, con una onda que baja y cruza la capa. Sigue además el balanceo de conjunto que comparte con las cadenas y las estrellas colgantes.
**Dónde:** en `ReplicatedStorage.Models.Palas.L29` se cambia la pieza `Capa` por la de `Pala29_Capa_Rig.glb`, con sus 31 huesos (5 tiras × 6). Conserva la textura, las partículas y el Motor6D `ShovelOrbit`. Los huesos llevan la etiqueta `ShovelBone` (`Mode` swing, eje a lo ancho de la capa, `Amp` de 0,015 a 0,14 rad de arriba a abajo, `Speed` 2,4 y `Phase` desfasada por fila y columna). Original importado en `ServerStorage.Pala29_Capa_Rig`.
**Probado:** en Play: los huesos se mueven, la parte de arriba coincide con la línea de anclaje del manifest y en la captura cuelga y se curva bien. Sin errores. No probado en móvil (skinning de 31 huesos).

## 2026-10-21 · seguo970 (Claude) · Pala 29 nueva: Rey Galáctico texturizada y animada
**Qué:** la pala 29 es el modelo nuevo de `Pala29_ReyGalactico.glb` (cráneo de T-Rex de oro y cristal), montado así:
- **Materiales:** oro Foil en cráneo, dientes, cuernos, mango, cuello, halo, pomo y cadenas. Cristal lavanda en el cráneo, la mandíbula, el cuello y la punta. Mango de cristal con constelaciones blancas que brillan. Ojos Neon amarillos. Anillos con degradado rosa↔cian que brilla. Capa de tela galáctica. Planetas con textura.
- **Animación:** el halo gira con sus estrellas y sus dos planetas. Los 5 anillos giran, cada uno a su velocidad y algunos al revés, y sus planetas orbitan girando sobre sí mismos. La corona del pomo gira más despacio. La mandíbula «respira» (cierra 0-8° cada 2,5 s) y al cavar **muerde** (cierra hasta 29° en 0,12 s). La capa se balancea con sus cadenas y estrellas.
- **Efectos:** luz cálida que late en los ojos y chispas doradas, destello arcoíris con rayos en el centro del halo, destellos blancos sobre el cráneo y las constelaciones, polvo estelar cayendo de la capa, chispas rosa/cian en el anillo grande. Al cavar, el estallido de estrellas de la pala 28 y todo gira ×3 medio segundo.
**Dónde:** nuevo `ReplicatedStorage.Models.Palas.L29` (escala 1, la del modelo; original importado en `ServerStorage.Pala29`). `ShovelFx`: atributos nuevos en `ShovelOrbit`: `Offset` (vaivén hacia un solo lado) y `Bite` (giro extra al cavar, con el atributo local `FxDigAt` de la herramienta). Además `DIG_FX.L29` y búsqueda de `Craneo_Oro` para el efecto. Texturas nuevas en `tools/modelos/L29/` (`texturas.ps1`, IDs en `texturas/IDS.txt`); planetas, capa y halo reutilizan las de la pala 28. Los archivos de la pala 29 anterior se han sustituido en el repositorio por los nuevos.
**Probado:** en Play con `Debug "level" 29`: las manos caen en el mango (izquierda junto al agarre, derecha en el collar), la mandíbula va de 0 a 8° y al cavar llega a 29°, la capa se balancea ±7°, los planetas orbitan, sin errores. Capturas en Edit (pose de la referencia) y en la mano cavando.
**Notas:** la capa con huesos (`Pala29_Capa_Rig.glb`) no se importó, así que la capa se balancea entera desde la línea donde cuelga (la opción de último recurso del prompt). Si se importa el rig, se puede animar tela por tela con la etiqueta `ShovelBone`. No se usa `StarterPack` ni `Tool.Grip`: el juego monta la herramienta desde `Models.Palas.L29`. En `ServerStorage` queda un modelo vacío `animacion cabar2` del intento de importar el FBX; se puede borrar.

## 2026-10-21 · seguo970 (Claude) · Animación nueva de cavar, copiada fotograma a fotograma del .blend
**Qué:** al cavar, el personaje hace la animación nueva de seguo970: levanta la pala por encima de la cabeza, se agacha, la clava, saca la tierra y la lanza (26 fotogramas). La postura al llevar la pala es su primer fotograma.
**Dónde:** `ReplicatedStorage.DigAnim`: tabla `FRAMES` nueva y momentos del golpe (`IMPACT_AT` 0,6; `SCOOP_AT` 0,68; `TOSS_AT` 0,78, sacados de la altura de la pala en cada fotograma). Herramientas en `tools/animacion cavar/`: el `.blend` (rig MrXen0 R15, acción `Higgsfield_Motion.005_retarget`, 26 fotogramas a 20 fps), `exportar_cavar.py` (Blender en modo consola calcula cada hueso con IK incluido) y `convertir_cavar.ps1` (lo pasa a las articulaciones de Roblox).
**Probado:** en Play, congelando la animación con el atributo `DebugDigF`: las articulaciones dan los mismos ángulos que Blender en cada fotograma; capturas del fotograma 12 (pala arriba) y 15 (agachado, pala clavada). Sin errores. No probado cavando de verdad ni con otro jugador.
**Notas:** el FBX `animacion cabar2.fbx` no traía animación; por eso se sacó del `.blend`. Se usó Blender 5.2.2 portable descargado en `C:\bl52` (se puede borrar). Se mantiene `LEFT_GRIP` (la pala en la mano izquierda); el primer fotograma coincide con el de la animación anterior.

## 2026-10-21 · seguo970 (Claude) · Pala 29: borrado todo para volver a empezar
**Qué:** se quita la pala 29 importada (Rey Galáctico) para poner un modelo nuevo más adelante. Mientras tanto, la pala 29 vuelve a ser el diseño de bloques de `ShovelLook`.
**Dónde:** borrados `ReplicatedStorage.Models.Palas.L29`, `ServerStorage.Pala del Rey Galactico` (importación GLB), `Workspace.Pala_del_Rey_Galactico` (importación FBX) y las 4 entradas de la pala en `ServerStorage.RBX_ANIMSAVES` («Rey», «Automatic Save»). En `ShovelFx` se quita `DIG_FX.L29` y la búsqueda de la pieza `Craneo`.
**Probado:** comprobado que no queda ninguna instancia con «Rey Galactico» ni `L29`. No probado en Play.
**Notas:** se mantienen en el repositorio `tools/modelos/L29/` (archivos originales) y las texturas subidas a Roblox (galaxia y arcoíris); no estorban. Las etiquetas `ShovelAnim` y `ShovelColor` de `ShovelFx` siguen ahí por si las usa el modelo nuevo. Sobre la animación nueva de cavar: `animacion cabar2.fbx` no trae animación (solo el esqueleto en una postura), así que no se ha cambiado. Para leer FBX binarios hay una herramienta nueva: `tools/fbx/fbxanim.ps1`.

## 2026-10-21 · seguo970 (Claude) · Pala 28: la Pala Galáctica importada, texturizada y animada
**Qué:** la pala 28 es ahora el modelo 3D de `PalaGalactica_Roblox.zip`, montado así:
- **Texturas propias:** galaxia espiral en la hoja con un remolino brillante encima que gira, nebulosa dentro del mango de cristal, 8 planetas (Tierra, gigantes con bandas, violeta con cráteres, vetas rosas/rubí, zafiro con nubes), anillos de planeta, 3 anillos de energía (rosa, violeta-azul, oro-cian) y auroras.
- **Materiales:** oro Foil, cristal y estrellas Neon.
- **Animación:** los 6 planetas de la hoja orbitan la galaxia y giran sobre sí mismos. Los del mango y el del pomo orbitan a su ritmo. Los anillos de energía giran y laten, el halo de estrellas gira, la nebulosa gira dentro del mango y las auroras se balancean.
- **Efectos:** luz rosa-violeta que respira en el núcleo, chispas en el remolino, destello en la estrella grande, cometas, polvo de estrellas, halo arcoíris con rayos dorados detrás de la hoja y luz dorada en el pomo.
- **Al cavar:** estallido de estrellas rosas, azules y doradas con onda violeta, y todo gira ×3 durante medio segundo.
**Dónde:** nuevo `ReplicatedStorage.Models.Palas.L28` (escala 0,6, ~6,8 studs; original importado en `ServerStorage.PalaGalactica`). `ShovelFx`: etiquetas nuevas `ShovelOrbit` (Motor6D, en PreSimulation) y `ShovelPulse` (luces y piezas), `DIG_FX.L28` y aceleración al cavar (atributo local `FxBoostUntil` en la herramienta). Texturas: `tools/modelos/L28/texturas.ps1`, IDs en `tools/modelos/L28/texturas/IDS.txt` (subidas con la cuenta de seguo970).
**Probado:** en Play con `Debug "level" 28`: los planetas se mueven (cada anillo de planeta pegado a su planeta), los anillos giran, la luz y la transparencia laten, al cavar se acelera, sin errores en la consola. Las manos caen en el mango (izquierda encima del pomo, derecha al inicio del cuello): con escala 0,55 y el agarre del manifest la derecha caía en la hoja, por eso escala 0,6 y agarre más bajo. **No visto en pantalla:** la vista 3D de Studio no dibujaba durante la prueba.
**Notas:** no se usa `StarterPack` ni `Tool.Grip` como dice el prompt del zip: el juego monta la herramienta desde `Models.Palas.L28` y `DigAnim` coloca las manos. Del prompt no se ha hecho el «aparecer» de anillos y halo al sacarla ni la flotación de ±0,05.

## 2026-10-21 · seguo970 (Claude) · Pala 29: arreglado que la calavera no se moviera en la mano
**Qué:** en la mano, la mandíbula, el cráneo, el halo y una parte de la capa de la pala 29 estaban quietos. Solo se movían los huesos finos (capa, cadenas, anillos, planetas). Ahora la boca muerde de verdad y el cráneo y el halo se balancean como en la animación.
**Dónde:** `StarterPlayerScripts.ShovelFx`: las animaciones `ShovelAnim` se aplican en `RunService.PreSimulation` (antes iban en Heartbeat). El `Transform` de un Motor6D solo mueve la pieza si la física lo ve, y escrito en Heartbeat el Animator del personaje lo borraba antes del siguiente paso de física. A los huesos no les pasa porque se dibujan directamente desde su `Transform`.
**Probado:** en Play con la pala 29 en la mano, midiendo la posición real de las piezas: la boca va 0 → 30° → 0 dos veces cada 6 s, `Mandibula2` la sigue, el cráneo y el halo no se separan (3,3-3,6 studs de la mano) y los planetas siguen girando. No lo he visto en captura (los efectos tapan la calavera).
**Notas:** los Motor6D de las palas importadas leídos con `.Transform` parecen moverse aunque la pieza no se mueva; para comprobarlo hay que mirar el `CFrame` de las piezas.

## 2026-10-21 · seguo970 (Claude) · Pala 29: la boca se abre y se cierra como en el vídeo
**Qué:** la calavera de la pala 29 ahora muerde: abre la boca hasta 30° y la cierra de golpe, dos veces en cada vuelta de 6 s (como en `Pala_Rey_Galactico_preview`). Además, todas las piezas del cráneo, la mandíbula y el halo se mueven juntas. Antes solo se movía la pieza principal de cada una y el resto (cristal de la mandíbula, dientes, ojos, partes del cráneo y del halo) se quedaba quieto, así que la boca casi no parecía abrirse.
**Dónde:** `ReplicatedStorage.Models.Palas.L29`. Motor6D de `Craneo2-5`, `Ojos`, `Ojos2` y `Dientes` ahora cuelgan de `Craneo`; `Mandibula2` de `Mandibula`; `Halo2-5` de `Halo` (antes de `RootPart`). En `L29.ShovelAnim`, la pista `Mandibula` está hecha a mano (giro en Z de 0 a 30°); el resto sigue siendo la animación «Rey» del .glb.
**Probado:** en Play con `Debug "level" 29` la mandíbula va 0 → 30° → 0 dos veces cada 6 s y `Mandibula2` la sigue. Capturas en Edit de la boca abierta a 23°, 30° y 37° (con 37° la mandíbula se mete en la capa; por eso 30°). Sin errores. No mirado de cerca en la mano (los efectos tapan la calavera).
**Notas:** para cambiar cuánto abre, regenerar la pista `Mandibula` del módulo (valor `OPEN`, 61 fotogramas cada 0,1 s, rotación solo en el 6.º número de cada fotograma).

## 2026-10-21 · seguo970 (Claude) · Pala 29: probada la animación publicada, se queda la de antes
**Qué:** se probó la animación publicada por bbogatell (`103511085846454`, la «Rey» del Animation Editor) en la pala 29. Tiene sus 145 fotogramas, pero al reproducirla con un Animator **el cráneo, la mandíbula, el halo y la capa se separan de la pala** varios studs (también en el modelo original sin escalar). Por eso la pala 29 sigue con su animación horneada (`ShovelAnim`), que es la misma animación pero bien convertida. Para el jugador no cambia nada.
**Dónde:** `ReplicatedStorage.Models.Palas.L29` y `ShovelFx` quedan igual que antes. Borradas del workspace la copia `Pala del Rey Galactico` y `Rey_publicar`, que se pusieron solo para poder publicar.
**Probado:** en Play con `Debug "level" 29`: el Animator la reproduce, pero el cráneo y el halo flotan lejos del mango (captura). Después se dejó todo como estaba.
**Notas:** el fallo viene del importador. Convirtió en Motor6D los huesos `Craneo`, `Mandibula`, `Halo` y `Capa2`, que se llaman igual que una malla, y la animación «Rey» que creó no encaja con esos Motor6D. Además, en la mano las piezas están directamente dentro del `Tool`, que tiene escala 1, así que un Animator movería las piezas 2,4 veces de más (la pala está a escala 0,409). Sigue en `workspace` la importación FBX `Pala_del_Rey_Galactico` (a y=261); se puede borrar si ya no hace falta.

## 2026-10-20 · seguo970 (Claude) · Pala 29: el modelo del Rey Galáctico con su animación exacta y texturas
**Qué:** la pala 29 (Pala del Rey Galáctico) es ahora el modelo 3D que hizo otro Claude (`tools/modelos/L29/Pala_del_Rey_Galactico.glb`), con:
- **Su animación «Rey» exacta** (6 s en bucle): mandíbula, cráneo, capa, cadenas, halo, planetas, 3 anillos y 3 destellos. Roblox la descartaba al importar («no compatible»); se ha sacado del archivo y se reproduce por código, sin publicar nada. Se deja fuera el hueso que hacía flotar toda la pala (en la mano se movería sola).
- **Texturas y materiales:** la galaxia (capa, cráneo, mango, corona, halo) y el arcoíris (destellos) subidos a Roblox; oro metálico, cristal del cráneo y de la punta, zafiro y amatista, y Neon en ojos, constelaciones, anillos y halo (Roblox no importa los colores ni el brillo del glTF, solo imágenes).
- **Efectos** del `EfectosReyGalactico.lua`: ojos que laten, anillos que cambian de tono rosa, destellos y luz en el cráneo, polvo galáctico en la capa, destellos en halo y planetas. Y el efecto al cavar de las Divinas (columna de luz, onda y arcoíris).
**Dónde:** nuevo `ReplicatedStorage.Models.Palas.L29` (escala 0,409, `Handle` encima de la corona, módulo `ShovelAnim`). `ShovelFx`: reproduce módulos con la etiqueta `ShovelAnim` (fotogramas de `Transform` por hueso o Motor6D, en Heartbeat), colores animados con la etiqueta `ShovelColor` (atributos `ColorMode` pulse/hue…), `DIG_FX.L29`. Imágenes: galaxia `rbxassetid://106543189759352`, arcoíris `rbxassetid://99409713783326` (subidas con la cuenta de seguo970). Original importado en `ServerStorage.Pala del Rey Galactico`. Guía y herramientas: `docs/IMPORTAR_MODELOS.md` y `tools/glb/`.
**Probado:** en Play: `Debug "level" 29` da la pala; la animación se ve al dibujar (mandíbula y anillos moviéndose); captura en la mano; cavando sale el efecto. Sin errores. No probado: en móvil, con otro jugador mirando y en la tienda.
**Notas:** el importador convirtió los huesos `Craneo`, `Mandibula`, `Halo` y `Capa2` en Motor6D porque se llaman igual que una malla; la animación los mueve igual. Los colores de cada trozo de malla se asignaron por el orden de los materiales del archivo: si algún trozo sale de un color raro, se cambia en `L29`.

## 2026-10-20 · seguo970 (Claude) · Pala 30: el modelo importado, con materiales, animación y efectos
**Qué:** la pala 30 (Pala Divina del Diamante) es ahora **el modelo 3D que se importó** (`ServerStorage.Pala Divina del Diamante`, el `.glb` de `tools/modelos/L30`), con:
- **Materiales y colores** (venían en gris): diamante de cristal, gema interior azul brillante, oro metálico en mango, cuello y corona, cadenas doradas, cristal verdoso, gemas moradas, halos de luz dorada y ojos amarillos del T-Rex. Las alas, los anillos, los orbes y el T-Rex conservan su textura importada.
- **Animación con sus huesos:** los 4 anillos y los 2 halos giran, el T-Rex da vueltas alrededor (hueso `Orbita`), las alas aletean, las 6 cadenas se balancean y el T-Rex mueve la cola y la mandíbula.
- **10 emisores de partículas** (arcoíris y polvo de diamante en la hoja, destello, neblina rosa y azul, chispas doradas en la corona, plumas de luz que caen de las alas, estela del T-Rex, estrellas en los anillos) y 2 luces.
- **Al cavar con ella:** columna de luz, onda blanca y destello arcoíris en el suelo (lo ven todos los que estén cerca).
Se usa igual en la mano, en la tienda y en el cartel de la pala del carril. Del mismo tamaño que las demás palas.
(Antes, el mismo día, se había rehecho la pala con piezas en `ShovelLook`; eso **se ha deshecho**: `L[30]` de `ShovelLook` vuelve a ser el diseño de antes y solo se usa si falta el modelo.)
**Dónde:** nuevo `ReplicatedStorage.Models.Palas.L30` (copia preparada del importado: escala 0,406, pieza `Handle` en la mano justo encima de la corona y soldada a `RootPart`, sin `InitialPoses`, `AnimSaves` ni `AnimationController`). `ShovelLook.build`: si existe `ReplicatedStorage.Models.Palas.L<n>` con `Handle`, usa ese modelo. `ShovelFx`: huesos con la etiqueta `ShovelBone` (atributos `Mode` = spin/swing, `Axis` en el espacio del hueso, `Speed`, `Amp`, `Phase`), animados en **Heartbeat** (en RenderStepped el Animator del personaje los volvía a poner a cero), y efecto al cavar `DIG_FX.L30` (busca `Blade` u `Hoja`). `Menus` (vista previa de la tienda): el cristal se dibuja liso, porque los ViewportFrame no pintan `Glass`.
**Probado:** en Play: `Debug "level" 30` da la pala; los huesos giran y aletean (comprobado al dibujar); captura en la mano; cavando en la parcela 1 sale el efecto en cada palada; tienda con la tarjeta de la pala 30. Sin errores. No probado: en móvil y con otro jugador mirando.
**Notas:** el original importado sigue en `ServerStorage` sin tocar. Para animar otro modelo con huesos: etiqueta `ShovelBone` en el hueso y sus atributos. En la tienda la pala 30 se ve algo pálida sobre el fondo claro de su tarjeta.

## 2026-10-20 · bbogatell (Claude) · Todos los bichos animados con huesos (optimización)

- **Qué:** todos los bichos (los hechos y los que vendrán) se animan ya con **huesos**, como explica la guía. Cambios:
  - El rig `Generic` agrupa las piezas por `Role`: cuerpo, cabeza (+ `Snack`), mandíbula, cola, un ala por `WingPivot`, una pata por `Side` + `LegPivot` y abrazo (`Hug`). Los ojos se quedan anclados porque parpadean. Las animaciones especiales siguen igual: saltitos, bostezo, masticar, estiramiento, mirada pilla, tiritar, chillido, cabezazo y correr en el sitio. Diferencia visible: la respiración es un sube y baja del cuerpo.
  - El Mecha Krakenoide usa la versión con huesos que se probó lado a lado. La de antes se ha borrado, y también la carpeta de prueba `PruebaKraken` del mapa.
  - `CreatureAnim`: solo anima los bichos a menos de 120 studs (antes 180) **y** en pantalla. Entre 60 y 120 studs los anima un frame de cada dos. Nuevo atributo de prueba `workspace.PauseCreatureAnim`, que lo para todo.
  - Si un rig se inicia dos veces sobre el mismo modelo, primero deshace los huesos viejos (`resetBones`).
- **Dónde:** `ReplicatedStorage.CreatureRigs` (rig `Generic`, `MechaKrakenoide`, helpers `newBone` / `attach` / `resetBones`), `StarterPlayerScripts.CreatureAnim`. Docs: `GUIA_BICHOS.md`.
- **Probado:** en Play con `/llenar 13` salen los 13 bichos hechos en las 8 bases, todos montados bien (capturas de cerca) y sin errores. Rendimiento con `/llenar 20` (160 bichos, unas 16.600 piezas), en Studio:

| Vista | Antes (pieza a pieza) | Ahora (huesos + distancia) | Bichos quietos (referencia) |
|---|---|---|---|
| Desde arriba, todas las bases | 20 FPS | 58-60 FPS | 60 FPS |
| Dentro de una base | 16 FPS | 49-50 FPS | 60 FPS |

- **Notas:** Studio ejecuta servidor y cliente a la vez, así que en un jugador real debería ir algo mejor. Si hace falta más margen, se pueden bajar `MAX_DIST` o `HALF_DIST` en `CreatureAnim`.

## 2026-10-20 · bbogatell (Claude) · Guía: animación optimizada con huesos

- **Qué:** nueva sección «Animación optimizada: huesos (OBLIGATORIO para todos los bichos)» en la guía de los bichos. Explica por qué se hace, con los datos de la prueba de rendimiento, y cómo funciona: el cliente agrupa las piezas en huesos invisibles anclados, suelda el resto con `WeldConstraint` y cada frame solo mueve los huesos con `BulkMoveTo`. Incluye la tabla de grupos del rig `Generic` por `Role`, las reglas para hacer bichos (todo lo que se mueva distinto necesita su `Role`, solo los `Eye` cambian de tamaño, no soldar en el constructor...), cómo hacer un rig propio con huesos y cómo comprobarlo con `/llenar`.
- **Dónde:** `docs/GUIA_BICHOS.md` (sección 3).
- **Notas:** el siguiente paso es pasar el rig `Generic` y el del Mecha Krakenoide a este sistema.

## 2026-10-20 · bbogatell (Claude) · Prueba: Mecha Krakenoide con animación optimizada (comparativa)

- **Qué:** versión de prueba de la animación del Mecha Krakenoide que mueve «huesos» en vez de piezas. El cliente agrupa las 293 piezas en 85 grupos: cuerpo, cabeza, mandíbula, cada velocidad de anillo, cada segmento de tentáculo y cada garra. Cada grupo tiene una pieza invisible anclada, y el resto de piezas del grupo se desanclan y se sueldan a ella con `WeldConstraint`, solo en el cliente. Cada frame solo se mueven los huesos y los ojos (87 en vez de 293). Diferencias: la respiración es un pequeño sube y baja de todo el cuerpo en vez de hincharse, y las antenas no vibran. Se mantienen los rayos y el pulso.
- **Dónde:** `ReplicatedStorage.CreatureRigs` (nuevo rig `MechaKrakenoideFast`); `StarterPlayerScripts.CreatureAnim` (rayos y pulso también para el rig nuevo). En el mapa, carpeta `Workspace.PruebaKraken` delante del spawn: dos Krakenoides lado a lado con cartel, «NORMAL» (rig de siempre) y «OPTIMIZADO» (`Rig = "MechaKrakenoideFast"`). **Hay que borrar esta carpeta antes de publicar.**
- **Probado:** en Play, los dos se mueven (tentáculos y cabeza) y no hay errores. Coste de una llamada a la animación: normal 0,58 ms, optimizado 0,14 ms (4,2 veces menos). Falta probar con muchos a la vez (`/llenar`) y decidir si se pasa a todos los bichos.

## 2026-10-20 · bbogatell (Claude) · Comando /llenar para pruebas de rendimiento

- **Qué:** comando de prueba `/llenar [cantidad] [id]`. Llena las 8 bases del lobby con esa cantidad de bichos cada una (por defecto 12), alternando los bichos ya hechos a mano (`ServerStorage.Models.Bichos`), o solo el bicho `id` (p. ej. `/llenar 20 191`). Los bichos pasean como los de verdad. Solo se ven: no se guarda nada ni cambia los datos de nadie. `/llenar 0` los quita. Máximo 60 por base.
- **Dónde:** `ServerScriptService.DiamondServer.Main` (junto a `/bicho` y `/abrir`; los bichos van a la carpeta `workspace.PruebaBichos`). Docs: `PRUEBAS.md`.
- **Probado:** en Play, `/llenar` pone 96 bichos (8 × 12) y `/llenar 0` los quita. Sin errores.

## 2026-10-20 · bbogatell (Claude) · Archie con brazos + prueba de rendimiento de los bichos

- **Qué:**
  - **Archie (12):** ahora tiene brazos visibles. De cada hombro baja un brazo hasta delante del pecho, con una mano y sus 3 garras blancas, como en la hoja; antes las garras estaban en mitad del ala y no se veían los brazos. Tiene 137 piezas.
  - **Prueba de rendimiento:** se llenaron las 8 bases del lobby con bichos ya hechos (1-12 y 191, mezclados) en Play, y se midió el cliente en Studio con dos vistas: desde arriba viendo todas las bases y dentro de una base.

| Bichos por base | Total | Piezas | FPS (arriba / en base) | Animación (ms por frame) |
|---|---|---|---|---|
| 1 | 8 | 615 | 60 / 60 | 1,2 |
| 5 | 40 | 3.595 | 60 / 50 | 9 |
| 10 | 80 | 7.572 | 36 / 23 | 21-26 |
| 20 (bases llenas) | 160 | 14.983 | 20 / 16 | 42 |

- **Conclusión:** el cuello de botella es la animación (`CreatureAnim` mueve cada pieza cada frame: unos 2,8 µs por pieza), no el dibujado (CPU de render 6-18 ms, GPU 4-10 ms). Con un servidor lleno (8 jugadores × 20 bichos) bajaría a unos 16-20 FPS. Propuesta: animar por grupos soldados (un «hueso» por cabeza, cola, cada pata y cada ala, con el resto de piezas unidas con `WeldConstraint`) y no animar los bichos lejanos o fuera de cámara.
- **Dónde:** `ServerStorage.CreatureBuilders.Archie` → `Models.Bichos["12"]`. La prueba de rendimiento se hizo con código temporal en Play (no queda nada en el juego).
- **Probado:** vista previa de Archie de frente y en 3/4; medidas de la tabla tomadas en Play.

## 2026-10-20 · bbogatell (Claude) · Bicho 12 · Archie hecho a mano

- **Qué:** modelo hecho a mano del bicho 12 (Archie, Archaeopteryx, Raro, 4,8 studs, 127 piezas), fiel a su hoja de ChatGPT (comparado de frente y en 3/4). Es mitad ave, mitad dinosaurio, negro azabache e inclinado hacia delante. Tiene las alas muy abiertas y levantadas, de plumas negras con una franja verde tornasol (metálica) y puntas blancas en las de fuera, y 3 garras blancas en cada muñeca. El hocico es largo y está abierto (boca roja, dientes blancos). Tiene ojo dorado, cresta de plumas en punta y gorguera verde, garras blancas en los pies y una cola de reptil con plumas a los dos lados con la punta blanca. Le caen plumas negras (ritmo 4) y suelta destellos verdes (ritmo 4). Da saltitos aleteando, mueve la cola y pasea. Sin sonidos.
- **Dónde:** `ServerStorage.CreatureBuilders.Archie` → `ServerStorage.Models.Bichos["12"]` (sin cambios en el rig: usa `Hop` + `WingFlap`/`WingSpeed`).
- **Probado:** en Play, con `/bicho 12 base` + `/abrir`: salta (0,38 studs), aletea, pasea 1,7 studs y están los dos emisores. Sin errores en la consola.
- **Notas:** la primera cuenta de ChatGPT se quedó sin imágenes gratis; esta hoja se hizo con otra cuenta. El siguiente es el 13 (Dilo Abanico, Raro, 5,8 studs).

## 2026-10-20 · bbogatell (Claude) · Bichos 9, 10 y 11 hechos a mano (Dimorfo Bocazas, Cabezón Pachy, Galli Avestruz)

- **Qué:** los tres primeros Raros, cada uno fiel a su hoja de ChatGPT (comparados de frente, de lado y en 3/4). Sin sonidos.
  - **9 · Dimorfo Bocazas** (4,8 studs, 85 piezas): pterosaurio gris oscuro de pie, con alas de membrana morada abiertas hacia arriba (triángulos hechos con cuñas), un pico enorme de frailecillo a franjas negro, amarillo y naranja, abierto y con dientes blancos de dos tamaños, ojo amarillo, cresta naranja y cola fina acabada en un rombo morado. Le caen plumitas moradas de las alas (ritmo 5, textura `rbxassetid://242842525`). Chilla abriendo y cerrando el pico, aletea suave y pasea.
  - **10 · Cabezón Pachy** (5,6 studs, 73 piezas): bípedo robusto verde oliva inclinado para embestir, con una cúpula crema enorme rodeada de pinchos grises y un vendaje blanco con cruz roja, ojos amarillos, hocico y barriga color tostado y cola gruesa. Polvo en los pies (ritmo 5). Cada pocos segundos da un cabezazo y salen 3 estrellitas amarillas.
  - **11 · Galli Avestruz** (6,2 studs, 59 piezas): dinosaurio-avestruz de patas larguísimas gris oscuro (una levantada, corriendo), cuerpo beige con rayas marrones en el lomo, cuello largo blanco por delante, ojo amarillo grande y pico negro. Líneas de velocidad blancas hacia atrás (ritmo 8) y polvo en los pies (ritmo 5). Corre en el sitio de vez en cuando.
- **Dónde:** `ServerStorage.CreatureBuilders.DimorfoBocazas`, `CabezonPachy` y `GalliAvestruz` → `ServerStorage.Models.Bichos["9"]`, `["10"]` y `["11"]`. `ReplicatedStorage.CreatureRigs` (Generic): nuevos atributos `Scream`, `Headbutt` (+ emisor `Stars`) y `Jog`. Docs: `GUIA_BICHOS.md`, `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play, con `/bicho 9 base`, `/bicho 10 base`, `/bicho 11 base` + `/abrir`: los tres pasean. El Dimorfo abre el pico, el Pachy se inclina 0,35 rad en el cabezazo y el Galli mueve las patas. Todos los emisores están. Sin errores en la consola.
- **Notas:** el siguiente es el 12 (Archie, Raro, 4,8 studs).

## 2026-10-20 · bbogatell (Claude) · Bicho 8 · Leaelly Polar hecho a mano

- **Qué:** modelo hecho a mano del bicho 8 (Leaelly Polar, Poco común, 4,3 studs, 96 piezas), fiel a su hoja de ChatGPT. Es un bípedo erguido blanco nieve con manchas y rayas grises en el lomo, ojos azules enormes, orejeras rosa con diadema, una bufanda de anillos blancos y azul hielo enrollada al cuello y una cola larguísima de anillos que se enrosca hacia arriba al final. Las garras son grises y lleva puños azules en los tobillos. Le caen copos de nieve encima (ritmo 4, textura de copo `rbxassetid://1190797289`). Tirita de frío y echa vaho por la boca, mueve la cola y pasea por la base. Sin sonidos.
- **Dónde:** `ServerStorage.CreatureBuilders.LeaellyPolar` → `ServerStorage.Models.Bichos["8"]`. `ReplicatedStorage.CreatureRigs` (Generic): nuevo atributo `Shiver` y emisor `Breath` para tiritar y echar vaho. Docs: `GUIA_BICHOS.md` (también la nota de medir la altura antes de añadir piezas invisibles de efectos), `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play, con `/bicho 8 base` + `/abrir`: tirita, pasea 2 studs y salen la nieve y el vaho. Sin errores en la consola.
- **Notas:** el siguiente es el 9 (Dimorfo Bocazas, Raro, 4,8 studs).

## 2026-10-20 · bbogatell (Claude) · Bicho 7 · Ovi Ladrón hecho a mano

- **Qué:** modelo hecho a mano del bicho 7 (Ovi Ladrón, Poco común, 4,6 studs, 117 piezas), fiel a su hoja de ChatGPT. Es un oviraptor naranja de bloques inclinado hacia delante, con cuello largo, ojos enfadados, pico amarillo curvo y una cresta roja alta en media luna. Abraza con los brazos un huevo blanco con motas azules y cara de pillo. Los brazos llevan alas de plumas amarillas con la punta negra, la cola acaba en un abanico de plumas y las patas tienen garras gris oscuro. Destellos blancos alrededor del huevo (ritmo 2). Mira a los lados escondiendo el huevo, mueve la cola y pasea por la base. Sin sonidos.
- **Dónde:** `ServerStorage.CreatureBuilders.OviLadron` → `ServerStorage.Models.Bichos["7"]`. `ReplicatedStorage.CreatureRigs` (Generic): nuevo atributo `Sneak` y rol `Hug` para la mirada pilla. Docs: `GUIA_BICHOS.md`, `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play, con `/bicho 7 base` + `/abrir`: la cabeza gira 0,62 rad y el huevo 0,29 rad hacia el otro lado, pasea 1,5 studs y hay destellos. Sin errores en la consola.
- **Notas:** el siguiente es el 8 (Leaelly Polar, 4,3 studs).

## 2026-10-20 · bbogatell (Claude) · Altura propia para cada bicho

- **Qué:** las 198 fichas tienen ahora una línea `- **Altura:** N studs` con su altura exacta, elegida según la especie, la forma (bebés y bichos bajos y anchos más bajos; cuellos largos, crestas y alas más altos) y el valor dentro de su rareza. Casi todas caen en el rango de la tabla «Escalada por rareza» y como mucho se salen un poco. Los bichos ya hechos (1-6 y 191) mantienen la altura con la que se construyeron, y los especiales (175-198) la que ya ponía su ficha.
- **Dónde:** `docs/BICHOS_DINOSAURIOS.md` (fichas y nota en la tabla de rarezas), `docs/GUIA_BICHOS.md` (usar la altura de la ficha al escalar y en el prompt de ChatGPT).
- **Probado:** comprobado que las 198 fichas tienen su línea de altura.
- **Notas:** el siguiente bicho por hacer es el 7 (Ovi Ladrón, 4,6 studs).

## 2026-10-20 · bbogatell (Claude) · Bicho 6 · Micro Raptor hecho a mano

- **Qué:** modelo hecho a mano del bicho 6 (Micro Raptor, Poco común), fiel a la hoja de referencia: raptor negro inclinado hacia delante, ojo amarillo enfadado, cresta de 3 plumas, 4 alas (brazos y patas emplumadas) con puntas azul eléctrico, cola larga con abanico de plumas y garras grises. Destellos azules en las puntas de las alas (rate 3 en total). Bate las alas suavemente, mueve cabeza y cola y pasea por la base. Sin sonidos.
- **Dónde:** `ServerStorage.CreatureBuilders.MicroRaptor` → `ServerStorage.Models.Bichos["6"]` (98 piezas, 4,5 studs). `ReplicatedStorage.CreatureRigs` (Generic): nuevos atributos `WingFlap` y `WingSpeed` para controlar el aleteo. Docs: `GUIA_BICHOS.md`, `BICHOS_DINOSAURIOS.md`.
- **Probado:** en Play, con `/bicho 6 base` + `/abrir`: pasea (1,7 studs en 10 s), las alas se mueven y hay destellos. No sale ningún error de `CreatureAnim` en la consola.
- **Notas:** el siguiente es el 7.

## 2026-10-20 · bbogatell (Claude) · Bicho 5 · Hipsi Velocín hecho a mano
**Qué:** quinto bicho de la lista, copiado de su ficha visual de ChatGPT (comparando las vistas 3/4 y lateral).
- **Hipsi Velocín** (Común, chibi, 3,8 studs, 61 piezas, sin partículas):
  - corredor de pie, de ladrillos verde hoja;
  - cabeza grande de bloques con studs encima y hocico ancho;
  - ojos enormes en las esquinas de la cara;
  - **cinta roja** en la frente con nudo y dos tiras detrás;
  - barriga blanca y lunares verde oscuro;
  - bracitos hacia delante, piernas largas con deditos y cola recta y larga.
- **Animaciones:** respira, parpadea, balancea la cola, mira alrededor y camina. Su animación propia son los **estiramientos de corredor**: cada 7-12 s abre las piernas, se inclina hacia delante desde las caderas y aguanta la postura.
- **Rig genérico:** nuevos atributos `Stretch` + `BodyPivot`.

**Dónde:** `ServerStorage.CreatureBuilders.HipsiVelocin`, `ServerStorage.Models.Bichos["5"]` y `ReplicatedStorage.CreatureRigs` (Generic: `Stretch`).

**Probado:** en Play, con `/bicho 5 base` + `/abrir`: se pasea y se estira (la cabeza baja al inclinarse). Sin errores.

## 2026-10-20 · bbogatell (Claude) · Bicho 4 · Loro-saurio hecho a mano
**Qué:** cuarto bicho de la lista, copiado lo más fiel posible de su ficha visual de ChatGPT (comparando frente, lado y 3/4).
- **Loro-saurio** (Común, chibi, 3,6 studs, 68 piezas, sin partículas). Muy de bloques, como en la imagen:
  - cabeza cúbica verde oliva más grande que el cuerpo, con studs redondos encima;
  - ojos grandes a los lados con borde negro;
  - pico de loro naranja cuadrado con gancho hacia abajo y raja;
  - 2 pinchos amarillos en cada mejilla;
  - cuerpo de ladrillo con bultos de studs a los lados y barriga clara;
  - 4 patas cortas con pies gris oscuro;
  - abanico de 7 varillas rojizas en la cola, abierto como un pavo real.
- **Animaciones:** respira, parpadea, balancea la cola, mira alrededor y camina con 4 patas. Su animación propia es **masticar**: cada pocos segundos aparece una hojita verde en el pico y mueve la mandíbula unos 2,5 s.
- **Rig genérico:** nuevo atributo `Chew` y papel `Snack` (piezas que solo se ven mientras mastica).
- **`GUIA_BICHOS.md`:** cómo ver la imagen de ChatGPT en grande para copiarla bien, y `Chew`/`Snack`.

**Dónde:** `ServerStorage.CreatureBuilders.LoroSaurio`, `ServerStorage.Models.Bichos["4"]` y `ReplicatedStorage.CreatureRigs` (Generic: `Chew`/`Snack`).

**Probado:** en Play, con `/bicho 4 base` + `/abrir`: mastica (aparece la hoja y se mueve la mandíbula) y se pasea. Sin errores.

## 2026-10-20 · bbogatell (Claude) · Guía para hacer los bichos
**Qué:** nueva `docs/GUIA_BICHOS.md` con todo el proceso para que otro Claude siga haciendo los bichos igual: ficha visual en ChatGPT (cuenta, prompt, límite de imágenes), constructor con `CreatureBuilders.Kit` y convenciones, rig `Generic` (roles y atributos), rigs propios, caminar, partículas y texturas que funcionan, cómo probarlo con `/bicho N base` + `/abrir`, y cómo registrarlo. El siguiente bicho es el 4.

## 2026-10-20 · bbogatell (Claude) · Bicho 3 · Proto Bebé hecho a mano
**Qué:** tercer bicho de la lista, con su ficha visual de ChatGPT.
- **Proto Bebé** (Común, chibi de bebé, 3,4 studs, 41 piezas, sin partículas):
  - cuadrúpedo rechoncho color arena con studs;
  - gola corta y redonda marrón claro con 3 lunares oscuros;
  - pico de loro gris con punta ganchuda y un bultito en la nariz;
  - ojos grandes y mofletes;
  - cola corta;
  - cáscara de huevo blanca con el borde roto de gorrito.
- **Animaciones:** respira, parpadea, balancea la cola, mira alrededor y camina con sus 4 patas (en diagonal). Su animación propia es el **bostezo**: cada 6-12 s abre el pico, cierra los ojos y echa la cabeza un poco atrás.
- **Rig genérico:** papel `Jaw` (se abre alrededor de `JawPivot` con el atributo `Yawn`) y marcha de 4 patas (las patas en diagonal comparten `Side`).

**Dónde:** `ServerStorage.CreatureBuilders.ProtoBebe`, `ServerStorage.Models.Bichos["3"]` y `ReplicatedStorage.CreatureRigs` (Generic: `Jaw`/`Yawn`).

**Probado:** en Play, con `/bicho 3 base` + `/abrir`: bosteza (abre el pico y cierra los ojos) y se pasea. Sin errores.

## 2026-10-20 · bbogatell (Claude) · Bicho 2 · Compi hecho a mano
**Qué:** segundo bicho de la lista, con su ficha visual de ChatGPT.
- **Compi** (Común, chibi, 3,6 studs, 49 piezas, sin partículas):
  - bípedo pequeñito inclinado hacia delante, verde lima con studs;
  - cabeza grande y redonda con ojos grandes de cartoon, mofletes y 4 dientecitos;
  - barriga amarillo crema y rayas verde oscuro en la cabeza, el lomo y la cola;
  - bracitos de 2 dedos y cola larga de 4 segmentos.
- **Animaciones:** respira, parpadea, balancea la cola, mira alrededor y camina por la base con pasitos rápidos. Su animación propia son los **saltitos nerviosos**: cada pocos segundos, cuando está quieto, da 2-3 saltitos.
- **Rig genérico:** nuevo atributo `Hop` (altura de los saltitos) para los bichos que saltan.

**Dónde:** `ServerStorage.CreatureBuilders.Compi`, `ServerStorage.Models.Bichos["2"]` y `ReplicatedStorage.CreatureRigs` (Generic: `Hop`).

**Probado:** en Play, `/bicho 2 base` + `/abrir`: sale en la base, se pasea y salta (los pies suben 0,3 studs). Sin errores.

## 2026-10-20 · bbogatell (Claude) · Los bichos se pasean por la base (animación de caminar)
**Qué** (lo pidió bbogatell):
- Los bichos hechos a mano se pasean por la base: de vez en cuando caminan despacio a un punto cercano dentro de un círculo pequeño alrededor de donde se dejaron (2,5-7 studs según su tamaño), se giran hacia donde van y se paran unos segundos. Solo en las bases, no en las vistas previas.
- **Dodo Corriente:** animación de caminar con pasitos rápidos de sus patas cortas (las patas se balancean alternas), y el cuerpo gordo sube y baja y se bambolea de lado.
- **Mecha Krakenoide:** no tiene patas, así que se desliza y los tentáculos ondean más rápido mientras avanza.
- **Documento:** los bichos no tenían animación de caminar. Añadida a la guía común de `BICHOS_DINOSAURIOS.md` para todos, con cómo hacerlo según el tipo (con patas, voladores o sin patas) y cómo marcar las patas al modelar.

**Cómo:** lo hace cada cliente en `StarterPlayerScripts.CreatureAnim` (estado `wander`: mueve la Root del modelo y el resto la sigue). El rig `Generic` de `CreatureRigs` tiene el papel `Leg` (atributos `Side` y `LegPivot`) y la marcha (`StepRate` y `Waddle`). El letrero y el aviso de vender van con el bicho.

**Probado:** en Play, en 10 s el Krakenoide se movió 8 studs y el Dodo se desplazó moviendo las patas. Sin errores.

**Nota:** cada jugador ve el paseo calculado en su propio ordenador, así que dos jugadores pueden ver al mismo bicho en sitios algo distintos de su círculo (es decorativo).

## 2026-10-20 · bbogatell (Claude) · Bicho 1 · Dodo Corriente hecho a mano + rig genérico
**Qué:** primer bicho de la lista hecho con el proceso nuevo (ficha visual de ChatGPT → modelo → animación).
- **Dodo Corriente** (Común, chibi, 3,8 studs, 32 piezas, sin partículas):
  - cuerpo gris azulado muy gordo con studs y barriga más clara;
  - patitas naranjas cortas;
  - pico enorme y curvo amarillo pálido con la punta ganchuda marrón;
  - ojos de despistado, uno más grande que el otro;
  - alitas con la punta blanca;
  - penacho de 3 plumas blancas en la cola.
- **Animación:** respira (1 → 1,03 en 2 s), parpadea cada 3-5 s, balancea la cola, tuerce la cabeza a los lados de vez en cuando, mueve las alitas y mira un poco alrededor.
- **Rig genérico nuevo** (`ReplicatedStorage.CreatureRigs.Generic`) para los bichos sencillos. Las piezas se marcan con `Role` (Head, Eye, Tail, Wing) y el modelo lleva `HeadPivot`, `TailPivot`, `TailSway` y `HeadTilt`.
- **Kit** para los constructores (`ServerStorage.CreatureBuilders.Kit`: `Kit.new(id)` y `Kit.finish(m, rig)`), para que cada bicho nuevo sea solo su forma.

**Dónde:**
- `ServerStorage.CreatureBuilders.DodoCorriente` y `Kit`.
- `ServerStorage.Models.Bichos["1"]`.
- `ReplicatedStorage.CreatureRigs`.
- El proceso está apuntado en `BICHOS_DINOSAURIOS.md`.

**Probado:** en Play, `/bicho 1 base` + `/abrir`: el Dodo sale en la base con su letrero «COMÚN» y la cabeza animada. Sin errores.

## 2026-10-20 · bbogatell (Claude) · Nombre de bichos y fósiles en el color de su rareza
**Qué** (lo pidió bbogatell): el letrero de encima de cada bicho y cada fósil tiene ahora:
- el **nombre en el color de su rareza**;
- una **etiqueta con la rareza** (p. ej. «MUTANTE», «LEGENDARIO II», «★ ÉPICO») en una píldora de ese color;
- en los bichos, debajo, lo que generan en verde («+1.0B 💰/s»).

La cuenta atrás de los fósiles se ha subido un poco para no pisar el letrero.

**Dónde:** `DiamondServer.Looks` (`label`) y `StarterPlayerScripts.BaseFx` (altura de la cuenta atrás).

**Probado:** en Play, el Mecha Krakenoide sale en verde con «MUTANTE» y el Huevo de Oro en dorado con «LEGENDARIO II», con la cuenta atrás encima (capturas). Sin errores.

**Nota:** hay una carpeta `ServerScriptService._tmpLooks` con una copia vieja de Looks que no he tocado. ¿Es de seguo970?

## 2026-10-20 · bbogatell (Claude) · Los bichos no llevan sonido
**Qué** (lo pidió bbogatell): quitado el zumbido del Mecha Krakenoide. Su «zumbido» queda solo como la vibración de las antenas. Regla para todos los bichos a partir de ahora: ningún sonido. Está apuntada en la guía de estilo de `BICHOS_DINOSAURIOS.md`, y por si acaso `Looks.creature` borra cualquier `Sound` que traiga un modelo de bicho.

**Dónde:** `ServerStorage.CreatureBuilders.MechaKrakenoide`, `ServerStorage.Models.Bichos["191"]` y `DiamondServer.Looks`.

## 2026-10-20 · bbogatell (Claude) · Comando /bicho para sacar un bicho concreto
**Qué:** comando de prueba `/bicho <número>` (o `/bicho <número> base`). Da un fósil de la rareza de ese bicho que, al abrirse, da justo ese bicho. Con `/abrir` sale al momento. Ejemplo: `/bicho 191 base` y luego `/abrir` = Mecha Krakenoide.

**Dónde:**
- `DiamondServer.Main`: comando `GiveCreatureFossil`.
- `Fossils.rollCreature`: respeta `entry.creature`.
- `Fossils.give`: acepta un 4.º parámetro con el bicho.
- `Bases`: el hueco guarda `cr` y `hatch` lo pasa.

**Probado:** en Play, con `/bicho 191 base` + `/abrir` y con `/bicho 191` en las manos, dejándolo en la base + `/abrir`: las dos veces sale el 191. Sin errores.

## 2026-10-20 · bbogatell (Claude) · Los bichos salen a tamaño real en la base
**Qué** (lo decidió bbogatell): en la base los bichos ya no se encogen para caber en un hueco de 9×16 studs, sino que salen a su tamaño real (la altura de su rareza o la del modelo hecho a mano). Los grandes ocupan más sitio, y no pasa nada si se montan unos encima de otros. El Mecha Krakenoide sale con sus 20 studs.

**Dónde:** `DiamondServer.Bases` (`draw`: `Looks.creature(b)` sin límites).

**Probado:** en Play, un fósil Mutante abierto con `/abrir` da un Mecha Cocodonte de 13 studs, y el Krakenoide sale de 20,6 en la base (captura). Sin errores.

**Ojo:** los Divinos genéricos miden hasta 32 studs, así que una base llena de bichos grandes estará muy apretada.

## 2026-10-20 · bbogatell (Claude) · Primer bicho hecho a mano: 191 · Mecha Krakenoide
**Qué** (lo pidió bbogatell): modelo final del bicho 191 a partir de su ficha en `BICHOS_DINOSAURIOS.md` y de una imagen de referencia de ChatGPT.
- **Modelo** (20,6 studs de alto, 293 piezas): pedestal metálico con bordes de neón, centro plateado del que salen 8 tentáculos de cable negro con anillos de neón morado y garras mecánicas de 3 dedos. Las 2 delanteras van levantadas con las garras abiertas; las otras 6 se apoyan en el suelo y levantan la punta. Tiene torso blindado con núcleo de reactor, hombreras, rejillas de escape, cuello de cable y cabeza de mosasaurio de acero con la boca abierta, dientes, ojos de neón morado, cresta y 2 antenas.
- **Partículas y efectos (12, los de la ficha):**
  1. Rayos entre tentáculos (5 Beams que parpadean y se curvan).
  2. Chispas.
  3. Humo de las rejillas.
  4. Vapor del cuello.
  5. Destellos.
  6. Luces (núcleo, ojos y pedestal).
  7. Aceite que gotea de las garras.
  8. Relámpagos (emisor y rayos en zigzag entre garras).
  9. Burbujas.
  10. Anillos (2 anillos de neón que giran).
  11. Pulsos (el núcleo late y sale una onda del pedestal cada 4 s).
  12. Zumbido eléctrico (sonido en bucle, se oye de cerca).

  Lleva además el contorno morado de los Mutantes.
- **Animación en reposo:**
  - respira (1 → 1,03 en 2 s);
  - parpadea cada 3-5 s;
  - mueve la cabeza y abre y cierra la mandíbula;
  - los tentáculos se balancean con una onda que baja por el cable;
  - las antenas vibran con el zumbido.

**Cómo:**
- `ServerStorage.Models.Bichos["191"]` es el modelo final (Looks ya usaba esa carpeta si existe).
- Lo construye `ServerStorage.CreatureBuilders.MechaKrakenoide`; para regenerarlo, ejecutar `require(game.ServerStorage.CreatureBuilders.MechaKrakenoide)()` en la barra de comandos.
- La animación la hace cada cliente: el nuevo `ReplicatedStorage.CreatureRigs` define los tentáculos y la animación, y el nuevo `StarterPlayerScripts.CreatureAnim` la aplica a los modelos con la etiqueta `CreatureRig`. Tiene en cuenta la escala, porque las bases encogen los bichos, y el modelo es `Atomic` para StreamingEnabled.

**Probado:** en Play:
- a tamaño real en el lobby, se anima (los tentáculos se mueven y salen relámpagos);
- en una base, encogido, también se anima;
- sin errores.

**Ojo:** en las bases todos los bichos se encogen para caber en su hueco (9 studs de ancho y 16 de alto, `Bases.draw` → `Looks.creature(b, 9, 16)`). Este, al ser tan ancho por los tentáculos, se queda en ~5 studs de alto. Hay que decidir si los bichos grandes pueden ocupar más sitio.

## 2026-10-20 · bbogatell (Claude) · Máquina de Fósiles nueva: modelo 3D hecho con código
**Qué** (lo pidió bbogatell): rediseño de la Máquina de Fósiles.
- **Referencia:** imagen hecha con ChatGPT (la segunda que generó): máquina morada y dorada estilo bloques con tolva de tierra, tubería, engranajes, cúpula de cristal con fósiles, pantalla «TIERRA → FÓSIL», palanca y cinta de salida.
- **Modelo:** generado con un script de Python (`trimesh`), sin Blender, en `tools/modelos/maquina_fosiles.py`. Está hecho de cajas, cilindros, tubos, una espiral para los amonites y calaveras de dinosaurio. Tiene 13 piezas, una por material (Purple, Gold, Glass, Bone, Neon…), con unos 18.000 triángulos en total, todas por debajo del límite de Roblox. El script exporta `.glb`/`.obj` y saca una imagen de prueba con un renderizador propio (`maquina_fosiles_preview.png`).
- **Importación:** bbogatell lo importó con *Import 3D*. Luego en Studio:
  - se giró 180° y se colocó en el sitio de la máquina anterior (x 36, z −250);
  - se le pusieron colores y materiales a cada pieza (cristal transparente en la cúpula, neón en las luces y metal en la palanca);
  - se le añadió el texto de la pantalla («TIERRA ⬇️ FÓSIL»), luces, brillitos en la cúpula y polvo sobre la tolva;
  - se reutilizó el cartel de arriba y el `MachinePrompt`;
  - se añadieron `Chute` (sobre la cinta de salida) y `PromptPart` (delante), que son lo que usa el código;
  - el modelo es persistente con StreamingEnabled.

**Dónde:** `Workspace.Map.Lobby.FossilMachine` (MeshParts nuevos). La anterior está en `ServerStorage.FossilMachineV2Backup` (y la primera sigue en `FossilMachineBackup`). No hay cambios de código.

**Probado:** en Play: E delante de la máquina abre la ventana; comprar un fósil Común cobra 1.000 de tierra y te lo da en las manos (captura). Sin errores.

**Notas:** para cambiar el modelo, edita el script, vuelve a generarlo (`python tools/modelos/maquina_fosiles.py <carpeta>`, requiere `pip install trimesh numpy scipy pillow manifold3d mapbox_earcut`) e impórtalo otra vez.

## 2026-10-20 · bbogatell (Claude) · Fuera la Tienda de Palas física; la de Estelas ocupa su sitio
**Qué** (lo pidió bbogatell):
- Se quita el puesto «Tienda de Palas» del lobby. Las palas se siguen comprando con el botón «Tienda» del HUD.
- La Tienda de Estelas (con su icono que bota) se ha movido exactamente a ese sitio: 34 studs hacia el portón, en el mismo hueco de la plaza.

**Dónde:**
- `Workspace.Map.Lobby.Shop` se ha movido a `ServerStorage.ShovelShopBackup` por si se quiere recuperar.
- `Workspace.Map.Lobby.TrailShop` está ahora en x −72, z −205.

No hay que tocar código: `DiamondClient.Main` busca `Lobby.Shop` con `FindFirstChild`.

**Probado:** en Play, junto al puesto en su nuevo sitio, E abre la ventana de estelas, y la tienda de palas ya no está en el lobby. Sin errores.

## 2026-10-20 · bbogatell (Claude) · Avisos en pantalla más cortos y claros
**Qué** (lo pidió bbogatell): se han reescrito todos los avisos de pantalla (unos 60): título de 2-4 palabras con un emoji de icono, y debajo qué hacer en pocas palabras. Ejemplos:

| Momento | Ahora pone |
|---|---|
| Sale un fósil | «🥚 ¡FÓSIL RARO!» + «[E] para cogerlo» (en móvil, «Tócalo para cogerlo») |
| Lo coges | «🏠 ¡LLÉVALO A TU BASE!» + «🐢 Vas más lento · 🏏 ¡que no te peguen!» |
| Lo dejas en la base | «✅ ¡FÓSIL A SALVO!» + «⏳ Se abre en 1 min» |
| Sale el bicho | «🎉 ¡PROTO BEBÉ!» + «+3 💰 por segundo» |
| Pala nueva | «⛏️ PALA 3!» + «🔓 Parcela 2 abierta» |
| Suelo duro | «🪨 ¡DEMASIADO DURO!» + «Necesitas la Pala 5 🛒» |
| Trampa / hielo | «🪤 ¡ATRAPADO!» / «❄️ ¡CONGELADO!» + «5 s sin moverte» |
| Evento | «⭐ ¡FÓSIL RARO ENTERRADO!» + «Parcela 3 · busca la luz 🔦» |
| Errores | «💰 Te faltan 25.0K», «🏠 Base llena · vende o agrándala», «🔒 Primero la Pala 4», «🏠 Entra en tu base»… |

**Avisos pequeños nuevos:** los mensajes cortos (errores, «¡Se te cayó el fósil!», ventas, rayos X…) ya no salen como un cartel enorme en medio de la pantalla. Ahora son una **píldora pequeña** justo debajo del centro, que se apila si salen varios y desaparece a los 1,8 s. Los carteles grandes siguen siendo para los momentos importantes.

**Dónde:**
- `DiamondClient.Fx.toast` (nuevo), que usa `Menus.toast`.
- Textos de `DiamondClient.Main`, `Menus` y `Tutorial`.
- Los `msg`/`Toast` de `DiamondServer.Main`, `Fossils`, `Bases`, `Training`, `Lane` e `Items`.

Los comandos de prueba (/dinero…) no se han tocado.

**Probado:** en Play:
- coger un fósil (cartel nuevo);
- comprar sin dinero la base y la cinta: dos píldoras apiladas debajo del centro, sin tapar el cartel (captura);
- sin errores en la consola.

## 2026-10-20 · bbogatell (Claude) · Tutorial: flechas del suelo bien orientadas e icono de chincheta
**Qué** (lo pidió bbogatell):
- Las flechas del suelo del tutorial salían giradas (eran el carácter «▲» en una SurfaceGui, que no apuntaba hacia donde iban). Ahora cada flecha es una **V de 2 barras de neón naranja** que apunta siempre al destino y avanza hacia él.
- El icono del paso «Ve a la Parcela 1» era la flecha azul ➡️; ahora es una chincheta 📍.

**Dónde:** `DiamondClient.Tutorial` (`buildArrow`: barras con el atributo `Off` = posición dentro de la flecha; `STEPS[2].icon`).

**Probado:** en Play, paso 2: las V apuntan hacia el portón, vistas desde arriba y desde detrás del jugador (capturas). Sin errores.

## 2026-10-19 · bbogatell (Claude) · Estelas rehechas: cada una con su tema (rayos, alas, órbitas, huellas…)
**Qué** (bbogatell pidió que no fueran solo cambios de color): las 20 estelas son nuevas y cada una tiene algo propio:

| # | Estela | Qué tiene |
|---|---|---|
| 1 | Polvo | Nubes de polvo a los pies. |
| 2 | Huellas Brillantes | Huellas de neón en el suelo. |
| 3 | Burbujas | Pompas de jabón. |
| 4 | Corazones | Corazones que suben. |
| 5 | Jardín | Flores que caen y florecitas en el suelo. |
| 6 | Melodía | Notas musicales. |
| 7 | Fuego | Llamas y chispas, con pisadas que arden. |
| 8 | Ventisca | Nieve, niebla y cristales de hielo que salen del suelo. |
| 9 | Fantasmal | Fantasmas y niebla. |
| 10 | Tóxica | Burbujas verdes y charcos de ácido. |
| 11 | Sakura | Remolino de pétalos. |
| 12 | Estrellas Fugaces | Estrellas y 2 cometas en órbita. |
| 13 | Tormenta Eléctrica | Rayos en zigzag que caen al suelo, chispazos y bolas eléctricas. |
| 14 | Inframundo | Calaveras, fuego, rayos rojos y pisadas de fuego. |
| 15 | Galaxia | 3 planetas en órbita inclinada y polvo de estrellas. |
| 16 | Dragón | Alas de dragón con huesos que aletean, fuego, chispas y rayos rojos. |
| 17 | Arcoíris (99 R$) | Cinta arcoíris, 6 cometas de colores, estrellas, corazones y huellas arcoíris. |
| 18 | Agujero Negro (199 R$) | Un agujero negro con disco brillante te sigue, con rayos morados y ondas expansivas. |
| 19 | Divina (399 R$) | Alas de ángel, aureola dorada, plumas y huellas de oro. |
| 20 | Supernova (799 R$) | Todo: ondas y rayos arcoíris, 8 cometas, aureola arcoíris, huellas y ~210 partículas/s. |

Las estelas grandes llevan una segunda cinta más fina a la altura del pecho. Todo es decorativo (sin bonus) y se compra en cualquier orden. En la tienda, cada tarjeta tiene su icono y una frase.

**Cómo:**
- La cinta y las partículas las pone el servidor (se replican). `Training.trailFx` tiene un preset por tipo de partícula, con texturas de la Creator Store (corazón, calavera, fantasma, flor, pétalo, burbuja, estrella, nota, rayo blanco, rayo rojo, bola eléctrica, brillo) y las de Roblox.
- Los extras (huellas, rayos, órbitas, ondas, alas y aureola) los dibuja cada cliente para todos los jugadores a menos de 160 studs, con el nuevo LocalScript `StarterPlayerScripts.TrailExtras`, que lee el atributo `TrailId` del personaje. No cargan la red.
- Las partículas y los extras de movimiento solo salen mientras corres o entrenas.
- Equipar ya no guarda al momento (se guarda al minuto o al salir), para no gastar llamadas al DataStore si alguien cambia mucho de estela.

**Dónde:**
- `Config.TRAINING.trails` (20 nuevas, con `fx`, `extras`, `icon` y `desc`; precios de 100 a 10T).
- `DiamondServer.Training` (`TEX`, `preset`, `trailFx`, `equipTrail`).
- Nuevo `StarterPlayerScripts.TrailExtras`.
- `DiamondClient.Menus` (icono y descripción en las tarjetas).

**Probado:** en Play:
- comprar las 20 (16 con dinero y 4 simuladas);
- capturas corriendo de Tormenta Eléctrica (rayo que cae), Divina (alas y aureola), Dragón (alas con huesos), Agujero Negro (agujero con disco y onda), Supernova, Ventisca (cristales en el suelo) y Melodía (notas);
- sin errores en la consola.

**Sin probar:** con varios jugadores a la vez (rendimiento con muchas estelas grandes juntas).

**Guardados:** se mantienen los números de estela; si alguien tenía la estela n, ahora tiene la nueva estela n.

## 2026-10-19 · bbogatell (Claude) · Estelas solo decorativas y sin orden; icono que bota sobre la Tienda de Estelas
**Qué** (lo pidió bbogatell):
- **Las estelas ya no dan ningún bonus:** son solo decorativas. `Config.perStep` ya no usa la estela, así que la cinta da lo mismo con o sin estela.
- **Se puede comprar cualquiera sin las anteriores**, por ejemplo la 16 directamente. Ya no hay candados de «Anterior»; cada tarjeta dice lo vistosa que es (Sencilla, Con efectos, Brillante, Épica, Legendaria, ¡EXAGERADA!) en vez del multiplicador.
- **La Tienda de Estelas se ve más:**
  - encima del puesto hay un icono grande ✨ «¡ESTELAS!» que bota, con un brillo que gira, el ✨ que late y chispas;
  - el puesto es persistente (StreamingEnabled), así que se ve desde todo el lobby.

**Dónde:**
- `Config`:
  - `ownsTrail(t, n)` nuevo;
  - `bestTrail` lo usa;
  - `perStep` sin estela;
  - comentario de `TRAINING.trails` (el campo `mult` queda sin usar).
- `DiamondServer.Training`: `buyTrail(n)` sin orden (guarda en `p.training.owned`), y el bucle de la cinta llama a `perStep(tread, 0, mult)`.
- `DiamondServer.Data`: atributos `TrailsOwned` y `TrailEquip` (quitados `Trail`, `TrailCash` y `TrailsR`).
- `DiamondClient.Menus` (ventana `Trails`).
- `DiamondClient.Main` (animación del icono).
- `Workspace.Map.Lobby.TrailShop.FloatIcon`.

**Guardados:** los que compraron estelas antes siguen teniendo las 1..`trail` (las de dinero compradas en orden) más las de Robux; las nuevas compras van a `owned`.

**Probado:** en Play:
- comprar la 16 sin dinero: «Te faltan…»;
- comprar la 8 directamente con 1T: la tienes y la llevas puesta;
- `perStep` con estela = sin estela (2);
- la ventana sin candados (captura);
- el icono botando sobre el puesto visto desde la plaza (captura);
- sin errores en la consola.

## 2026-10-19 · bbogatell (Claude) · 20 estelas y Tienda de Estelas física, monedas más grandes, sin aviso al cavar en tu base
**Qué** (lo pidió bbogatell):
- **20 estelas** (antes 11 «rastros»), cada vez más exageradas:
  - van de una línea fina gris (Polvo) a la **Supernova**: arcoíris ancho de 4 studs, ~430 partículas/s (estrellas, brillos, orbes, chispas y plumas) y luz propia;
  - por el medio hay burbujas, fuego, nieve, humo, pétalos, estrellas…
  - las 16 primeras se compran con dinero y en orden (100 → 6000Q); las 4 últimas con Robux cuando quieras: Arcoíris 99, Cósmica 199, Divina 399 y Supernova 799;
  - todas multiplican los pasos en la cinta (x1,5 … x150), y cuenta la mejor que tengas;
  - puedes equipar cualquiera de las tuyas o quitártela;
  - las partículas solo salen mientras te mueves.

  Las 11 primeras tienen el mismo multiplicador y precio que los rastros antiguos, así que el número guardado (`p.training.trail`) significa lo mismo y no hace falta tocar ningún guardado. Las de Robux van aparte (`p.training.rtrails`).
- **Tienda de Estelas física:** puesto morado y blanco al lado de la Tienda de Palas, con:
  - cartel «✨ TIENDA DE ESTELAS ✨»;
  - estelas de neón en exposición sobre el mostrador;
  - tarros de colores;
  - un arcoíris encima que se ve de lejos.

  Con E se abre su ventana: 20 tarjetas con la muestra de colores, el multiplicador y Comprar / Equipar / ✔ Equipada. **Ya no está en la tienda del HUD** (quitada la tarjeta «Rastro» de Velocidad); solo se compra en el puesto.
- **Las monedas del HUD se ven un poco más grandes** que la velocidad y la tierra.
- **Sin «Aquí no se cava»** cuando das un palazo dentro de tu base (entre tus fósiles). Fuera de la base sigue saliendo.

**Dónde:**
- `Config.TRAINING.trails` (20, con `w`/`life`/`glow`/`fx`/`light`/`rainbow`/`robux`), `Config.PRODUCTS.Trail17-20` y `Config.bestTrail`.
- `DiamondServer.Training`: `buyTrail(n)`, `grantTrail`, `equipTrail`, `ownsTrail`, `trailFx` nuevo y el bucle que enciende las partículas al moverte.
- `DiamondServer.Data`:
  - atributos `Trail` (la mejor), `TrailCash`, `TrailsR` y `TrailEquip`;
  - ahora requiere `Config`.
- `DiamondServer.Main`: `BuyTrail(n)`, `EquipTrail`, y las estelas en `BuyRobux` y `ProcessReceipt`.
- `DiamondClient.Menus`: ventana `Trails` (`buildTrails`, `refreshTrails`), sin la tarjeta Rastro.
- `DiamondClient.Main`: `TrailPrompt` abre `Trails`, y `r.noDig` calla dentro de tu base.
- `DiamondClient.HUD`: filas Speed 0,22, Coins 0,31 y Dirt 0,22.
- `Workspace.Map.Lobby.TrailShop` (quitada una mata de flores que había en ese sitio).

**Probado:** en Play:
- abrir el puesto con E (captura);
- comprar la 1 y la 2, y la 3 sin la 2 da «Primero compra la Estela de Hierba»;
- Supernova con compra simulada: 5 emisores y luz;
- equipar la 1 y volver a la 20;
- las partículas se encienden al moverte;
- capturas de la Supernova corriendo (arcoíris con estrellas, muy brillante);
- monedas más grandes en el HUD;
- sin errores en la consola.

**Sin probar:** cómo se ven las estelas de otro jugador (2 jugadores).

## 2026-10-19 · bbogatell (Claude) · Tutorial más rápido y visual, flechas que avanzan, icono de pala
**Qué** (lo pidió bbogatell tras probar el tutorial):
- **Ir a la parcela ya no es eterno:**
  - en los pasos 2-6 del tutorial (ir a la parcela, cavar, coger, volver a la base y dejar el fósil) corres como mínimo a **45**. Unos 7 s de la base a la parcela 1, antes ~20 s;
  - además, la velocidad inicial de todos sube de 16 a **20** (`TRAINING.walkBase`). También afecta al modo lento.
- **Instrucciones mucho más cortas y visuales:**
  - tarjeta más pequeña con un icono grande y 2-4 palabras («Ve a la Parcela 1», «Clic para cavar», «Coge el fósil [E]», «Llévalo a tu base», «¡Monedas cada segundo!», «Compra la Pala 2»…);
  - 11 puntos de progreso debajo (verde = hecho, amarillo = ahora);
  - «Saltar ⏭» (pide confirmar);
  - resumen final de una línea por punto;
  - con una ventana abierta (la tienda), la tarjeta baja abajo para no tapar el título.
- **Flechas que se mueven:** en vez de la línea, una fila de flechas ▲ amarillas tumbadas en el suelo que avanzan desde ti hasta el objetivo (aparecen y desaparecen suavemente en los extremos, 160 studs como mucho). La flecha que bota encima del objetivo sigue igual.
- **Icono de pala en vez de pico**, el dibujo de pala con mango dorado `rbxassetid://66677176` (`UI.ICONS.shovel`, que ya estaba pero no se usaba). Está en:
  - la fila de la pala del HUD (abajo a la izquierda);
  - la pestaña «Palas» de la tienda;
  - el paso «Clic para cavar» del tutorial;
  - el cartel del portón «PARCELAS · FÓSILES» (2 iconos a los lados).

  Quitados los ⛏️ del distintivo «SIGUIENTE PALA», del aviso de la barrera y del cronómetro del evento.

**Dónde:**
- `DiamondClient.Tutorial`: `STEPS`, `buildCard` con los puntos, flechas en `buildArrow`/`pointAt` y la tarjeta baja con `Menus.isOpen`.
- `DiamondClient.Menus`:
  - `Menus.isOpen`;
  - campo `icon` en las categorías;
  - badge sin ⛏️.
- `DiamondClient.HUD` (icono de pala, cronómetro ⏱️).
- `DiamondClient.Main`: `TUTORIAL_SPEED` = 45 en `wantSpeed`, y aviso de la barrera con 💎.
- `Config.TRAINING.walkBase` = 20.
- `Workspace.Map.Lane.Gateway.Board.Title` (texto sin ⛏️ + `ShovelIcon0`/`ShovelIcon1`).

**Probado:** en Play:
- paso 2 con WalkSpeed 45 y las flechas avanzando hacia el portón (captura);
- paso 3 con el icono de pala y «Clic para cavar»;
- pala en el HUD, en la pestaña Palas y en el portón;
- con la tienda abierta, la tarjeta baja abajo;
- sin errores en la consola.

**Notas:** busqué una textura de flechas en la biblioteca, pero las que cargaban se estrechaban en perspectiva, así que las flechas son piezas propias.

## 2026-10-19 · bbogatell (Claude) · Tutorial para jugadores nuevos
**Qué:** tutorial guiado de 11 pasos, aprendiendo jugando como en *Roba un huevo* (diseño acordado con bbogatell):
1. Bienvenida.
2. Ir a la parcela 1.
3. Cavar: el primer fósil sale seguro en la 5.ª palada (un Común I).
4. Cogerlo con E.
5. Llevarlo a la base. Si se te cae, vuelve al paso 4. Si estás en el hoyo, brilla «Salir del hoyo».
6. Dejarlo con un clic: el primero se abre en 8 s.
7. Esperar al bicho.
8. «Tu bicho te da monedas cada segundo».
9. Correr en tu cinta (10 pasos, unos 5 s).
10. Abrir la Tienda (se abre en Palas) y comprar la pala 2.
11. Resumen con la Máquina de Fósiles, el diamante y el bate, y el botón «¡A jugar!».

Cómo se ve:
- Tarjeta arriba con «PASO n/11», un icono y el texto. Los textos cambian en móvil («Toca…»).
- Línea naranja en el suelo hasta el destino y flecha que bota encima.
- El botón del HUD que hay que usar brilla y tiene una mano que lo señala.
- «Saltar tutorial» pide confirmar con un segundo clic y no da premio.

Mientras dura:
- No te pueden pegar ni con el bate ni con la pala, ni quitarte el fósil.
- No sale la bienvenida de siempre, y la ventana del diario se abre al terminar.

Al acabar: premio de 1 trampa de oso y 1 poder de hielo. **La pala 2 cuesta ahora 50** (antes 2.200), para que el tutorial la compre con las monedas del primer bicho.

Quién lo hace:
- Los jugadores nuevos.
- Los guardados antiguos sin progreso (ni monedas, ni tierra, ni pala 2, ni velocidad, ni nada en la base).
- Los demás jugadores no lo ven.

**Dónde:**
- Nuevo `DiamondServer.Tutorial`:
  - `p.tutorial` (número de paso o `"done"`) y el atributo `Tutorial`;
  - `reach`, `back`, `finish` y `clientNext`;
  - ganchos `onDig` y `onTreadStep`, y `protected`;
  - `resolve` (lo llama `Data.load`);
  - atributo `BaseCenter` para la flecha.
- Ganchos en `Fossils`:
  - `onDig` fuerza el fósil con `Fossils.tutorialFossil`;
  - `pickUp` avanza el paso;
  - `drop` vuelve al paso 4;
  - `hit` no quita el fósil durante el tutorial.
- Ganchos en `Bases.place` (abre en 8 s) y `hatch`, en `Training` (pasos en la cinta) y en `Items.useBat` (salta a quien hace el tutorial).
- `Main`:
  - el golpe de pala no toca a quien hace el tutorial;
  - `BuyShovel` avanza el paso;
  - handlers `TutNext` y `TutSkip`;
  - comando `/tutorial`.
- Nuevo `DiamondClient.Tutorial` (ScreenGui propio `Tutorial`, DisplayOrder 8, encima de los menús).
- `DiamondClient.Main`: lo arranca, y la bienvenida y el diario esperan.
- `Config.SHOVELS[2].price` = 50.

**Probado:** en Play, el tutorial entero con un jugador nuevo:
- la tarjeta sale y el diario no;
- paso 2 con la flecha;
- 5 paladas → fósil y paso 4;
- E → paso 5, con la flecha a la base;
- entrar → paso 6;
- clic en el suelo → paso 7, y a los 8 s sale el Proto Bebé (+3/s) → paso 8 → paso 9 con brillo en la velocidad;
- 6 s en la cinta → paso 10;
- Tienda (se abre en Palas) → comprar la pala 2 → resumen → «¡A jugar!»: +1 trampa, +1 hielo y se abre el diario.

También probados `/tutorial` y «Saltar tutorial» con la tienda abierta (se quita sin premio). Sin errores en la consola.

**Sin probar:** que el bate no te toque durante el tutorial (hacen falta 2 jugadores) y el guardado real del paso.

**Notas:** en Studio no se carga el guardado, así que cada Play sale el tutorial. Para no verlo, pon `NoTutorial` = true en `Workspace` o sáltalo (está en PRUEBAS).

## 2026-10-19 · bbogatell (Claude) · Ronda de cambios jugando: tienda, x2 Velocidad, carteles, modo lento, luz, inercia y Máquina de Fósiles
**Qué** (lo pidió bbogatell mientras jugaba):
- **Tienda:**
  - Fuera la tarjeta del Bate (todos lo tienen desde el principio).
  - Los packs de monedas cubren todo el juego: 10K (25 R$), 1M (49), 100M (99), 10B (199), 1T (399), 100T (799) y 10Q (1499). Al final las últimas palas cuestan 15T-68T y las mejores cintas 1Q-15Q.
- **Botón «x2 Velocidad»:** ya no abre la tienda. Compra directamente el siguiente multiplicador y luego ofrece x4, x8, x16…
- **Cartel de la cinta:** el botón de dinero se pone verde si te llega y rojo si no. Se actualiza solo con tus monedas.
- **Cartel «Agrandar base»:** ahora está FUERA de la base, al otro lado del caminito, delante de la mitad izquierda (la cinta está delante de la derecha). Tiene un botón físico que se pulsa con el ratón (verde o rojo igual que el de la cinta). Ya no hay aviso de E, y se ha quitado la zona de la base reservada para el cartel.
- **Modo lento:** botón pequeño a la izquierda (debajo de «x2 Velocidad»), ON/OFF. En ON corres a 16, la velocidad de empezar, aunque hayas entrenado. No se guarda: al entrar siempre está en OFF.
- **Luz propia** (PointLight cálida) cuando estás dentro de un hoyo, para verte en el fondo.
- **«Soltar fósil» y «Salir del hoyo»** ya no se tapan: si salen los dos, «Soltar fósil» sube.
- **Un poco de inercia** al correr: la velocidad tarda unos 0,2 s en llegar al máximo y en pararse (antes era de golpe).
- **Ventana de la Máquina de Fósiles:** las rarezas van en grupos con separadores sutiles (Básicos, Avanzados, «✨ Los mejores ✨» con un borde dorado suave que late, y Especiales). Así no parecen todas igual de buenas.
- **Máquina de Fósiles nueva** (modelo hecho a mano con studs, 87 piezas). Tiene:
  - cúpula de cristal llena de huevos de colores de rareza, con brillitos;
  - pantalla «TIERRA ➜ FÓSIL», botones, manómetro y palanca;
  - tolva de tierra con tubería a la izquierda;
  - engranaje y chimenea con humo a la derecha;
  - bandeja de salida con un huevo;
  - columnas con focos.

  Mantiene `Chute`, `PromptPart` y `MachinePrompt`, que es lo que usa el código. La antigua está en `ServerStorage.FossilMachineBackup`. Busqué en la biblioteca, pero los modelos gratis eran máquinas de gacha de otros juegos con scripts y otro estilo, así que no usé ninguno.

**Dónde:**
- `Config.PRODUCTS` (`Coins10k`…`Coins10q`; quitados `Coins5k`/`50k`/`500k`) y `Config.BASE.upgradeSign` = `{x = -12, z = 39}`.
- `DiamondClient.Menus` (sin `shop.cards.Bat`; `MACHINE_GROUPS`).
- `DiamondClient.HUD` (botón `SlowMode`).
- `DiamondClient.Main`:
  - `promoBtn` → `BuyRobux SpeedX…`;
  - `wantSpeed` con `SlowMode`;
  - `DigLight` e `INERTIA_RATE` = 12 en el Heartbeat;
  - posición de `DropFossil`;
  - el clic de carteles acepta `BaseButton`;
  - bucle que colorea los botones con la etiqueta `PriceButton`.
- `DiamondServer.Bases.upgradeSign` (botón `BuyBase` con `BaseButton`/`Owner`/`Price`).
- `DiamondServer.Training.sign` (`Owner`/`Price` en `BuyCash`).
- `Workspace.Map.Lobby.FossilMachine`.

**Probado:** en Play.
- Botones de los carteles rojos con 0 monedas y verdes tras `/dinero 30000`.
- Clic en «Agrandar base»: pasa a Base grande y cobra 25K.
- Clic en «x2 Velocidad»: `SpeedMult` 0→1 y el botón pasa a «x4 · 9 R$».
- Modo lento: con 1M de velocidad, WalkSpeed 16 en ON y 119 en OFF.
- Inercia medida: arranca de 0 a 119 en ~0,1 s con la versión de 22 y luego la bajé a 12 (~0,2 s; esta última no la medí).
- Dentro de un hoyo: `DigLight` encendida y «Soltar fósil» encima de «Salir del hoyo» (captura).
- Tienda: Monedas y Objetos (sin Bate). Ventana de la máquina con los grupos (capturas).
- Sin errores en la consola.

**Notas:**
- Los IDs de los packs de monedas nuevos siguen a 0 (están en PENDIENTES, como los demás productos).
- Para seguo970: el cartel de agrandar base ya no está dentro de la base.

## 2026-10-19 · bbogatell (Claude) · Cinta delante de la base, al otro lado del caminito, y «Base enorme» de 20 studs
**Qué:**
- La cinta de correr cambia de sitio (lo pidió bbogatell): ahora va en la hierba al otro lado del caminito, delante de la mitad derecha de la base vista desde el lobby. El corredor mira a su base y el cartel de mejora (con sus botones físicos) está a la derecha de la cinta, mirando al lobby.
- En la fila de atrás, la cinta queda detrás de las bases de delante, justo donde crecían con las mejoras. Por eso **«Base enorme» crece ahora 20 studs en vez de 30** (bbogatell eligió esta opción). «Base grande» sigue en 15. Si alguien tenía cosas guardadas más atrás de donde llega ahora su base, se mueven dentro al entrar.
**Dónde:**
- `Config.BASE.tread` = `{x = 10, z = 39.7, signX = 18.5, signZ = 39}` (respecto al centro de la base).
- `Config.BASE.upgrades[2].extra` = 20.
- `DiamondServer.Training.placement`.
- `DiamondServer.Bases.ensurePositions` (mete dentro los `oz` que se salen).
**Probado:** en Play.
- La cinta de la base 1 sale en x −80,5 / z −265,5, sobre la hierba y fuera del caminito (captura).
- Clic con el ratón en el botón de Robux: la cinta pasa al nivel 2.
- Subido a la cinta: +30 de velocidad en 3 s.
- Sin errores en la consola.
- En la fila de atrás la cinta ocupa z −363,8..−350,8. El caminito acaba en −364 y la valla de una base de delante con «Base enorme» queda en −350, sin solaparse. Comprobado con cuentas, no en Play con 2 jugadores.
**Notas:** para seguo970: si cambias el tamaño de las bases o los caminitos, revisa `Config.BASE.tread`, porque la cinta de la fila de atrás está justo entre el caminito y el fondo de la base de delante.

## 2026-10-19 · bbogatell (Claude) · Cinta de correr fuera de la base y cartel con botones físicos
**Qué:**
- La cinta de correr y su cartel de mejora ya no están dentro de la base. Van fuera, en la franja de hierba del lado de fuera de cada base (lejos del camino central), junto a la entrada, como en *Roba un huevo*. Las bases de los extremos usan la franja junto al borde del lobby y las del centro el hueco de 12 studs entre bases. El cartel está delante de la cinta y mira al caminito.
- El cartel tiene 2 **botones físicos** que se pulsan con el ratón (o tocándolos en el móvil): rojo «🏃 $precio» (dinero) y morado «R$ precio» (Robux). El botón se hunde al pulsarlo. Ya no hay avisos de E/R. Si pulsas la cinta de otro, sale «Esta cinta no es tuya».
- Como la cinta ya no está dentro, se ha quitado la zona de la base donde no se podían dejar fósiles.
**Dónde:**
- `Config.BASE.tread` = `{side = 31, z = 10, signZ = 21}` (distancia hacia fuera desde el centro de la base, posición de la cinta y posición del cartel).
- `DiamondServer.Training`: `sign` (tablero y botones `BuyCash`/`BuyRobux` con el atributo `TreadButton` y un `ClickDetector` solo para el cursor de mano), `placement` y `refresh` (sin ProximityPrompts).
- `DiamondClient.Main`, bloque «treadmill sign buttons»: un `InputBegan` hace un raycast al botón, comprueba que la cinta sea tuya, anima el botón y envía `Request("UpgradeTread", kind)`.
- `DiamondServer.Bases` (quitada la comprobación de `B.tread`).
**Probado:** en Play.
- La cinta sale en x −126 junto a la base 1, fuera de la valla.
- Clic con el ratón en el botón de dinero sin dinero: aviso de que faltan monedas.
- Clic en el de Robux: compra simulada de Studio, la cinta pasa a Sci-Fi y el cartel se actualiza (botones rojo a la izquierda y morado a la derecha).
- Subido a la cinta en su nuevo sitio: +30 de velocidad en 3 s, con los zapatos encima de la cabeza.
- Sin errores en la consola.
**Notas:** los clics virtuales del MCP no activan `ClickDetector.MouseClick`, pero sí `UserInputService`. Por eso el clic se lee en el cliente, y así también se puede probar. Con la piel «angelical», las alas de la cinta pueden asomar un poco por la valla en los huecos de 12 studs (no colisionan).

## 2026-10-19 · bbogatell (Claude) · Zapatos encima de la cabeza y zapato del HUD que tiembla en la cinta
**Qué:**
- Al correr en tu cinta, en cada paso salen encima de tu cabeza zapatos 👟 y un «👟 +N» (lo que ganas) que suben y se desvanecen, como en *Roba un huevo*. No dependen del ajuste «Números».
- El zapato de la fila de velocidad (abajo a la izquierda del HUD) tiembla mientras entrenas y vuelve a su sitio al bajarte.
- El cliente vuelve a tener el aviso de cinta mejorada (`TreadUp`: destello, confeti y cartel con el nombre de la cinta). El servidor lo enviaba, pero el cliente ya no tenía el manejador.
**Dónde:** `DiamondClient.Main` (`shoeBurst`, `handlers.Step` y `handlers.TreadUp`, antes de `handlers.DigFx`). `DiamondClient.HUD` (justo después de crear `speedRow`: un `RenderStepped` que mueve `speedRow.Icon` mientras `OnTreadmill` o `Training` está activo).
**Probado:** en Play, subido a la cinta de mi base: salen los zapatos con «+2» encima de la cabeza (captura), el zapato del HUD rota entre −14° y +14°, y no hay errores en la consola.
**Notas:** los billboards de los zapatos van sin `AlwaysOnTop`, porque con `AlwaysOnTop` no salían en las capturas de Studio.

## 2026-10-19 · seguo970 (Claude) · Prueba de la progresión entera y arreglos
**Qué:** se ha jugado la progresión de principio a fin (jugador nuevo → cavar → fósil → base → bicho → palas 1-30 por las 15 parcelas → evento de fósil raro → evento del diamante → final). Arreglos:
- **Parcela 13 (Grieta Dimensional): no se podía cavar.** Usaba `Granite`, que no es un material de terreno de Roblox: el hoyo salía relleno de hierba por debajo de la capa de asfalto y cada palada daba error en el servidor (sin tierra ni fósiles). Ahora es `Brick` en morado.
- **El haz de luz del fósil raro** no se veía de lejos (StreamingEnabled): ahora es un modelo persistente y se ve desde el lobby.
- Con la base al máximo, el aviso de «base llena» ya no dice «agrándala».
**Dónde:** `Config.PLOTS[13]` (`terrain`/`veins` = `Brick`) y `Config.TERRAIN_COLORS` (quitado `Granite`, `Brick` morado). `DiamondServer.Fossils` (`buryEventFossil`: modelo `RareFossilBeam` con `ModelStreamingMode = Persistent` y la pieza `Beam` dentro). `DiamondServer.Bases.place` (mensaje de base llena).
**Probado:** en Play, todo con un jugador: 60 paladas en la parcela 1 (+151 de tierra, 1 fósil), coger con E, «Superficie», dejarlo en la base, se abre en 15 s y da 3 💰/s; comprar las 30 palas y cavar en cada parcela con su pala mínima (con la anterior «demasiado duro»); comprobación automática de las 15 parcelas, los 60 fósiles y los bichos que salen (0 errores); Máquina de Fósiles (lejos, sin tierra, con fósil en las manos), soltar fósil; agrandar la base 2 veces y dejar un fósil al fondo; base llena; vender; cinta (+2 por paso, mejora y rastro); regenerar con el jugador dentro; evento de fósil raro (sale ★, da un bicho Eterno); `/empezar`, cavar hasta el diamante, recogerlo y paso al infierno. Tras los arreglos: la parcela 13 da tierra y sin errores en la consola. **Sin probar:** lo de 2 jugadores (bate, trampa, hielo, robar fósiles) y el guardado real.
**Notas:** el terreno de los hoyos lo pone el servidor al arrancar, así que en Edit la parcela 13 se sigue viendo con hierba (da igual).

## 2026-10-19 · seguo970 (Claude) · Lobby pulido: suelo, plaza, barandilla y simetría
**Qué:** repaso del lobby (antes del portón de las parcelas), sin cambiar el estilo de studs:
- **Suelo sin huecos:** 576 rendijas (detrás de la fila de bases de atrás y a los lados de la de delante) por donde se veía el terreno realista, tapadas con hierba. 51 baldosas de un verde más claro que no pegaban con sus vecinas, igualadas al tono de alrededor (incluido el parche claro que quedaba delante de la plaza, resto de la escalera antigua al campo).
- **Plaza:** el borde delantero ya no tiene la abertura de la escalera antigua (los 2 trozos de camino que salían por ahí son ahora hierba). Los 4 bordes quedan pegados a la plaza (antes había una franja de hierba de 2 studs en 3 lados y en el otro no). El borde de atrás tiene ahora una abertura del ancho del camino central, para que el camino entre limpio en la plaza en vez de pasar por encima del borde.
- **Barandilla de delante:** rojo y blanco alternos de punta a punta (en el centro había 10 tramos de otro tono y dos blancos seguidos).
- **Fuera los bordes negros** de los hoyos antiguos (18 `PitLip`), 6 de ellos asomaban junto a las bases.
- **Simetría:** jardinera del borde este a la misma altura que la del oeste; pinos de los lados en espejo (añadido el del este que faltaba a z −330) y bajados al suelo los 3 que flotaban; matas de flores en espejo (73 copiadas al lado que les faltaba, 11 quitadas porque al otro lado no había sitio).
**Dónde:** `workspace.Map.Lobby.Floor` (Grass, Path, PlazaBorder, PitLip), `Lobby.Props.Rail`, `Lobby.Props.Flowers` (Leaf/Bloom/Center, Planter, Pine). Copia de lo quitado o cambiado en `ServerStorage.LobbyPolishBackup`. Sin cambios en scripts.
**Probado:** comprobación automática del suelo (0 huecos alrededor de la plaza), todas las matas apoyadas en el suelo y ninguna sobre camino o plaza; capturas desde arriba y del portón; en Play: se sale de la plaza hacia las bases por la abertura y se pasa el borde lateral hasta la tienda. Sin errores.
**Notas:** quedan asimetrías **a propósito**: la Máquina de Fósiles (solo a la derecha del camino), la cascada (pared este) y los colores de los rankings (azul / amarillo).

## 2026-10-19 · seguo970 (Claude) · Agrandar la base
**Qué:** la base se puede **agrandar dos veces con monedas**, en un cartel verde «Agrandar base» dentro de la base (en la esquina de la entrada, enfrente de la cinta de correr). Crece **hacia atrás**, lejos de la entrada, y la valla se rehace a la nueva medida:
- Normal: 50×50, 12 sitios.
- **Base grande** (25K monedas): 50×65, 16 sitios.
- **Base enorme** (1,5M monedas): 50×80, 20 sitios.
Se guarda con la partida. Al irte, la base vuelve a su tamaño normal para el siguiente que la use. No se pueden dejar fósiles encima del cartel.
**Dónde:** `Config.BASE.upgrades` (nombre, `extra` de largo, `slots` de más y precio) y `Config.BASE.upgradeSign`. `DiamondServer.Bases`: nivel guardado en `p.base.lvl`, `applySize` (alarga `Platform` hacia −Z y rehace `Fence`), cartel con `ProximityPrompt` (E), `Bases.upgrade`, `Bases.setLevel`; «dentro de la base», sitios y cartel de encima ya tienen en cuenta el tamaño; atributo del jugador `BaseLevel`. `Main`: petición `UpgradeBase`, `Debug "baseLevel"` y comando `/base nivel <1-3>`.
**Probado:** en Play: sin monedas avisa de lo que falta; con monedas sube a 65 y luego a 80 (plataforma y valla), la tercera vez dice «¡Tu base ya es la más grande!»; dejar un fósil al fondo de la parte nueva funciona; el cartel de encima pasa a «1/20». Sin errores. No probado: con 2 jugadores, y salir y volver (el DataStore está apagado en Studio).
**Notas:** los precios son una propuesta (a la altura de las palas 5-6 y 9): ajustadlos en `Config.BASE.upgrades`. Detrás de cada base solo hay sitio para 30 studs de más; si se añade otro nivel, hay que mover cosas del lobby.

## 2026-10-19 · seguo970 (Claude) · Bases pegadas a los caminitos laterales, con sitio para crecer
**Qué:** las 8 bases tienen ahora **la entrada pegada al caminito lateral** que sale del camino central: la fila de delante al de z −276 y la de atrás al de z −368. Detrás de cada base queda hierba libre (34 studs en la fila de delante y 30 en la de atrás) para que en el futuro la base se pueda **agrandar un par de veces hacia dentro**, lejos del camino. La **cinta de correr** ya no está delante de la base (quedaría encima del camino): va **dentro**, en la esquina de la entrada, con su cartel mirando al camino, y ahí no se pueden dejar fósiles.
**Dónde:** `Lobby.PlotFrames` movidas en Z (+5 la fila de delante → centro z −305; +29 la de atrás → centro z −397; atributo `MovedToPaths`). Suelo: 96 baldosas de hierba nuevas tapando los hoyos antiguos que quedaban a la vista, 14 `PitLip` y unas flores de `Props.Flowers` quitadas (copia en `ServerStorage.LobbyBasesMoveBackup`). `Config.BASE.tread` (posición y zona de la cinta dentro de la base), `Training` (`placement`), `Bases.place` (no deja fósiles encima de la cinta).
**Probado:** en Play: la cinta sale dentro de la base (x +16, z +13), subirse funciona y suma velocidad; dejar un fósil encima de la cinta da «Ahí está tu cinta de correr…» y en otro sitio se deja bien. Captura desde arriba. Sin errores.
**Notas:** agrandar la base todavía **no existe**: solo se ha dejado el sitio. Si se hace, la base debe crecer hacia −Z (lejos de la entrada) y hay que tener en cuenta `Config.BASE.half` y la valla `Fence`. Los fósiles ya guardados se dibujan relativos al centro de la base, así que se mueven con ella.

## 2026-10-19 · seguo970 (Claude) · Bases con vallas de madera como en «Roba un huevo»
**Qué:** las 8 bases del lobby ya no tienen borde blanco, postes morados con farolillos ni puerta amarilla: ahora las rodea **una valla de madera de postes y dos travesaños**, como las granjas de «Roba un huevo», con textura de studs y una **entrada de 12 studs delante** (donde estaba la puerta). La plataforma verde y todo lo demás de la base sigue igual.
**Dónde:** `workspace.Map.Lobby.PlotFrames.PlotN` → nuevo `Fence` (`FencePost` 1,4×5×1,4 cada 6 studs y `FenceRail` a 1,6 y 3,5 de altura, 1 stud dentro del borde). Quitados `Border`, `Post`, `Lamp`, `GatePost` y `GateTop`; copia en `ServerStorage.PlotFramesBackup`. Sin cambios en scripts (solo usan `Platform`, `Spot`, `Floor` y `TitleAnchor`).
**Probado:** en Play: se asigna la base, `InOwnBase` funciona dentro y se deja un fósil con clic; capturas desde arriba y dentro del juego. Sin errores.
**Notas:** la valla **no choca** (como el borde de antes y la regla de colisiones del mapa): se puede saltar o atravesar. Si queréis que solo se entre por la puerta, hay que activar `CanCollide` en `Fence`.

## 2026-10-19 · seguo970 (Claude) · Icono de la tierra: cubo de tierra
**Qué:** el icono de la tierra es ahora un **cubo de tierra** marrón con manchas y contorno oscuro (imagen que pasó seguo970), en el HUD, la Máquina de Fósiles y lo que vuela al cavar.
**Dónde:** `DiamondClient.UIKit` → `UI.ICONS.dirt` = `rbxassetid://135332230770845` (subida desde Studio con la cuenta de seguo970: fondo blanco quitado, recortada a 512×512). `UI.dirtIcon` vuelve a ser un `UI.icon` normal.
**Probado:** en Play: la imagen carga y se ve en el HUD y en la máquina (captura). Sin errores.
**Notas:** la imagen es de la cuenta de seguo970; si algún día no carga en el juego publicado (permisos de la imagen), hay que subirla con la cuenta dueña del juego.

## 2026-10-19 · seguo970 (Claude) · Icono de la tierra: trozo de tierra simple
**Qué:** el icono de la tierra (la divisa) es ahora un trozo de tierra marrón sencillo con contorno, sacado de la Creator Store, en vez del montón dibujado con piezas. Sale en el HUD, en la Máquina de Fósiles (cabecera y precios) y en lo que vuela al contador al cavar.
**Dónde:** `DiamondClient.UIKit` → `UI.ICONS.dirt` = `rbxassetid://91931004002192` (imagen del decal «Pile Of Dirt UI Image», 80942902348690) y `UI.dirtIcon` (amplía la imagen ×2,74 y la centra, porque el dibujo solo ocupa el centro).
**Probado:** en Play: la imagen carga y se ve en el HUD y en la máquina (captura). Sin errores.
**Notas:** para sacar el id de imagen de un decal de la Creator Store: `InsertService:LoadAsset(idDelDecal)` en el servidor del Play y leer `Decal.Texture` (en Edit no funciona igual).

## 2026-10-19 · seguo970 (Claude) · Menos fósiles al cavar, máquina más cara, soltar el fósil e icono de tierra
**Qué:**
- **Menos fósiles al cavar:** 2 % por palada (antes 6 %), más o menos uno cada 50 paladas.
- **Máquina de Fósiles mucho más cara**, para que lo bueno sea cavar: cada rareza cuesta unas 5 veces la tierra que sacas, de media, hasta que te sale cavando. Común 1.000 · Poco común 4.000 · Raro 7.500 · Épico 15K · Legendario 30K · Mítico 60K · Cósmico 200K · Secreto 500K · Eterno 2M · Divino 7,5M · Brainrot 150K · Mutante 1,5M.
- **Soltar el fósil:** mientras llevas uno sale el botón «⬇️ Soltar fósil (G)» abajo en el centro (también con la tecla G). Cae delante de ti y cualquiera lo puede coger.
- **Icono nuevo de la tierra:** un montón de tierra marrón con studs, dibujado con piezas de interfaz (sin imagen). Sale en el HUD, en la máquina (cabecera y precios) y en lo que vuela al contador al cavar. El texto flotante ahora dice «+N tierra».
**Dónde:** `Config.FOSSIL.chance` y `Config.DIRT.prices`; `DiamondServer.Main` (`handlers.DropFossil`, usa `Fossils.drop`); cliente `Main` (botón y tecla G, texto del aviso al coger un fósil), `UIKit` (`UI.dirtIcon`), `HUD`, `Menus` (máquina), `Fx.flyIcons` (icono `"dirt"`).
**Probado:** en Play: botón oculto sin fósil y visible con fósil; soltar deja el fósil en el suelo y vuelve a esconder el botón; soltar sin fósil da «No llevas ningún fósil»; captura de la máquina con los precios y del HUD. Sin errores. No probado: la tecla G a mano y en móvil.
**Notas:** el cálculo de los precios supone unos 2,7 bloques por palada con la pala 1, escalados por el radio de la pala mínima de cada parcela. Se intentó usar la imagen «Dirt Pile» de la Creator Store, pero solo se puede cargar con su id de imagen, que no se pudo sacar.

## 2026-10-19 · seguo970 (Claude) · Vuelven los fósiles al cavar en las parcelas
**Qué:** al cavar en las parcelas del carril vuelve a poder salir un fósil (6 % por palada que saca tierra), con la rareza según la tabla de cada parcela y luego I/II/III, como antes. Sale suelto en el suelo con el aviso «¡FÓSIL …! pulsa E para cogerlo». **La tierra se sigue dando** en cada palada y la Máquina de Fósiles sigue igual: ahora son dos maneras de conseguir fósiles.
**Dónde:** `DiamondServer.Fossils` → `Fossils.onDig` (vuelve a usar `Fossils.roll(n)` y `Config.FOSSIL.chance`).
**Probado:** en Play: 60 paladas en la parcela 1 → +164 de tierra y 1 fósil Común suelto en el suelo. Sin errores. No probado: cogerlo con E (código que no se ha tocado).
**Notas:** la probabilidad se cambia en `Config.FOSSIL.chance` (0,06).

## 2026-10-19 · bbogatell (Claude) · Cavar da tierra, Máquina de Fósiles, dejar el fósil con clic y retoques del HUD
**Qué:**
- **Cavar ya no da monedas ni fósiles al azar: da TIERRA** (más por bloque cuanto más avanzada es la parcela: de 1 a 800). La tierra vuela hacia su contador del HUD.
- **Máquina de Fósiles** en el lobby (entre la estatua y las bases): canjeas tierra por un fósil de la **rareza que elijas**, si está desbloqueada (se desbloquea al poder cavar en la primera parcela donde sale) y si te llega la tierra (Común 60 … Divino 2M; Brainrot 15K, Mutante 150K). Sale I/II/III al azar (60/30/10) directamente a tus manos, y hay que estar al lado de la máquina. El fósil raro de los eventos sigue enterrado en el carril.
- **El fósil se deja haciendo clic** en el suelo de tu base (con un círculo que sigue al ratón y el aviso «Haz clic donde quieras dejar el fósil»); ya no hay botón ni tecla F.
- HUD: botón de Tienda **verde**; velocidad y monedas **más pequeñas** y nueva fila de **tierra**; **quitado el botón Base**; el **contador de arriba** sale grande al entrar y a los 4 s se encoge hacia arriba.
- **Arreglado:** al quitar la compra antigua de velocidad se habían borrado sin querer los manejadores del servidor para dejar fósiles en la base; vuelven a estar.
**Dónde:** `Config.DIRT` (tierra por bloque, precios, `unlockPlot`, `Config.rarityUnlocked`), `Lane.dig` (tierra), `Fossils.buyFromMachine` y `Fossils.place(pos)`, `Bases.place(..., clicked)`, `Data` (`p.dirt`, atributo `Dirt`), `Main` (`BuyFossil`, `PlaceFossil` con posición, comando `/tierra`); mapa `Lobby.FossilMachine`; cliente `Main` (clic para dejar, tierra al cavar, abrir la máquina), `HUD`, `Menus` (ventana de la máquina).
**Probado:** en Play: una palada en la parcela 1 da 7 de tierra y 0 monedas; Épico bloqueado con la pala 1; lejos de la máquina no deja canjear; al lado sale un fósil Raro a las manos; clic fuera de la base rechazado y dentro se deja en el punto exacto; capturas del HUD. Sin errores.
**Notas:** `Config.DIG_VALUE` ya no existe. Los precios en tierra son una propuesta inicial: hay que probarlos jugando.

## 2026-10-19 · bbogatell (Claude) · La velocidad se entrena en una cinta de correr (copiado de «Roba un huevo»)
**Qué:** la velocidad **ya no se compra: se entrena**, como en «Roba un huevo» (datos de varias guías de fans; los números cambian algo entre ellas):
- **Cinta de correr** delante de cada base (al lado de la puerta). Súbete: el personaje se queda mirando al frente y **corre sin moverse** mientras la cinta se mueve. **Cada paso (2 por segundo) suma velocidad**, con «👟 +N» flotando. Para bajarte, pulsa una dirección.
- **11 niveles de cinta, cada uno con su aspecto**: Básica (+2 por paso, gratis), Sci-Fi (+5, 15K), Fuego (+12, 250K), Famoso (+30, 5M), Dorada (+80, 120M), Congelada (+100, 3B), Bloque de la Suerte (+200, 75B), Hacker (+500, 2T), Demoníaca (+1K, 50T), Angelical (+2K, 1Qa) y Astral (+3K, 15Qa). Al lado, un **cartel «Mejora · Nivel N > Nivel N+1»** con el precio en dinero y en Robux (49 … 1.299 R$; el 8 → 9 cuesta 799, como en la referencia). Se mejora con E (dinero) o R (Robux).
- **Rastros** (tienda, en orden, con dinero): multiplican cada paso de ×1,5 a ×20 (100 … 5Qa) y se ven detrás del personaje.
- **Multiplicadores de Robux** para siempre: x2 por 3 R$, x4 por 9, x8 por 29, x16 por 79, x32 por 199, x64 por 399 y x128 por 799. La oferta azul del HUD enseña siempre el siguiente.
- **De velocidad a carrera:** empiezas a 16 studs/s; 900 → 28, 10K → 55, 100K → 87, 1M → 119, 1B → 218, 20B → 260; tope 400. Fórmula: 16 + 14,23 · ln(1 + v/700). El HUD enseña la velocidad entrenada (p. ej. «620K»).
- Fuera lo antiguo: correr más rápido con monedas, el «+1 nivel» y el pase «Correr VIP». Quien los tuviera empieza a entrenar desde 0 (las monedas y la pala se quedan).
**Dónde:** `Config.TRAINING` (cintas, rastros, multiplicadores, pasos por segundo), `Config.walkSpeedOf`, `Config.perStep`, productos generados `Config.PRODUCTS.Tread2-11` y `SpeedX2…SpeedX128` (IDs a 0). Servidor nuevo: `DiamondServer.Training` (modelo de cada cinta, cartel con avisos, pasos, mejoras, rastros, multiplicadores). `Data`: `p.training` (atributos `SpeedStat`, `Tread`, `Trail`, `SpeedMult`). `Main`: `UpgradeTread`, `BuyTrail`, recibos, comando `/velocidad`. Cliente nuevo: `StarterPlayerScripts.TreadFx` (subirse y correr en la cinta, cinta moviéndose); `Main` (velocidad desde `SpeedStat`, avisos `Step` y `TreadUp`), `HUD` (velocidad entrenada y oferta del siguiente multiplicador), `Menus` (pestaña Velocidad: cinta destacada, cinta con Robux, rastro y multiplicadores).
**Probado:** en Play: en la cinta 2 pasos por segundo a +2 cada uno; mejorar 7 veces con dinero hasta la Hacker (negra y verde neón); rastro y x2 → 1.500 por paso (500 × 1,5 × 2); la tienda enseña el siguiente nivel a 50T o 799 R$. Sin errores.
**Notas:** crear en el Creator Dashboard los productos de las 10 mejoras de cinta y de los 7 multiplicadores y poner sus IDs en `Config.TRAINING`. No he copiado las pociones ni los packs de «1.000 millones de velocidad» de «Roba un huevo».

## 2026-10-19 · bbogatell (Claude) · Movimiento sin inercia de verdad: arranca y para en seco
**Qué:** al dejar de pulsar, el personaje **se para de golpe** (antes, a mucha velocidad, se deslizaba un rato) y al pulsar **arranca ya a toda velocidad**, como en «Roba un huevo». Girar también es instantáneo. Sigue cortándose lo que añadan los choques y los golpes del bate siguen empujando.
**Dónde:** cliente `DiamondClient.Main`, apartado «Movement»: la velocidad horizontal es siempre la dirección que pulsas × tu velocidad, o cero si no pulsas nada.
**Probado:** en Play a velocidad 600: de 0 al máximo en 0,014 s (un fotograma) y al soltar W se para en 0 s, sin deslizarse (0 studs).

## 2026-10-19 · bbogatell (Claude) · Velocidad sin inercia (como «Roba un huevo»), obstáculos atravesables y HUD nuevo
**Qué:**
- **Velocidad como en «Roba un huevo»:** siempre corres a tu velocidad, sin mantener Shift, y la animación es siempre la misma de correr, a un ritmo fijo. **Sin inercia:** si al chocar el motor de físicas te lanza, esa velocidad extra se corta en el mismo fotograma, así que ya no sales volando contra las paredes. Tampoco te caes ni haces el muñeco de trapo al chocar. Los golpes del bate siguen empujando (0,7 s de margen).
- **Se atraviesa todo lo que estorba al correr** (1.550 piezas): arcos, carteles y adornos de las 15 parcelas, bordillos, barandillas y muretes de la llegada al campo, columnas del portón; en el lobby, vallas, postes y puertas de las bases, barandillas, flores, tienda, cofre, rankings, estatua y bordillos; en el campo, la valla visible, el arco, el marcador y los pilones. Siguen chocando los suelos, las paredes de los acantilados, las barreras invisibles, el techo, la escalera del campo y la barrera del evento.
- **HUD nuevo, copiado de la referencia:**
  - Izquierda, a media altura: botón grande rojo «🛒 Tienda» y debajo la oferta azul «⚡ Correr VIP x1,3 · SOLO 299 R$», que desaparece si ya lo tienes.
  - Abajo a la izquierda, en grande: tu pala, tu velocidad (zapatilla con un «+» que abre la tienda de velocidad) y tus monedas en verde.
  - Derecha: botones cuadrados **Base** (nuevo: te lleva a tu base, salvo si llevas un fósil), Diario, VIP, Invitar y Ajustes.
**Dónde:** cliente `DiamondClient.Main` (apartado «Movement»: velocidad, animación, anti-inercia; `knockUntil` en `Knock`), `DiamondClient.HUD` (columna izquierda, estadísticas y botones de la derecha nuevos; `HUD.promoBtn`, `speedBtn`, `levelBtn`, `baseBtn`); servidor `Main` (`GoBase`). Mapa: `CanCollide = false` en los adornos (lista arriba); `ServerStorage.LaneKit.buildPlot` lo aplica solo al rehacer una parcela.
**Probado:** en Play, corriendo a 600 de lado contra la pared del carril durante 3 s: te paras en la pared y no subes ni un stud. «Base» te lleva a tu base. Capturas del HUD. Sin errores.
**Notas:** el ajuste «Correr con Shift» ya no hace nada (siempre corres).

## 2026-10-19 · bbogatell (Claude) · Fuera el prado, techo invisible, objetos (bate, alfombra, trampas, hielo) y tienda nueva
**Qué:**
- **Quitado el prado** delante del lobby (donde estaba el campo del diamante): ahora hay **montañas de studs** que suben desde la barandilla, y una barrera invisible en el borde del lobby.
- **Techo invisible** en todo el mapa a y = 222: nadie puede subir demasiado (la alfombra además se para en 210).
- **Bate** (gratis, todos lo tienen): ahora **se noquea con el bate, no con la pala**. Golpea al jugador que tengas delante, lo empuja y, si lleva un fósil, le quita «vida» (el daño de tu pala).
- **Alfombra Mágica** (pase de Robux): al equiparla aparece bajo tus pies y **vuelas** hacia donde mires: WASD o el joystick, Espacio para subir, Ctrl o Q para bajar, Shift para el turbo; en móvil, botones ▲ ▼.
- **Trampas de Oso** (Robux, se gastan: packs de 3 y 10): se dejan en el suelo delante de ti y quien las pise (menos tú) **se queda atrapado 5 s**; como mucho 5 tuyas a la vez y duran 3 min.
- **Poder de Hielo** (Robux, se gasta: packs de 3 y 10): **congela 5 s** al jugador más cercano (18 studs), con un rayo y un bloque de hielo.
- **Tienda rehecha**, siguiendo las tiendas de simuladores de Roblox: cabecera con el título, tus monedas y el botón de cerrar; a la izquierda las categorías con icono y nombre (**Palas, Velocidad, Objetos, VIP, Monedas**); en cada una, un **artículo destacado** grande (la siguiente pala, correr más rápido, la alfombra, x2 monedas, el mejor pack) y debajo una **cuadrícula de tarjetas** con su estado (equipada, tuya, precio en verde o rojo, bloqueada, «tienes N»).
- Al aparecer en tu base miras hacia fuera y la puerta es más alta, para que no tape la cámara.
**Dónde:** mapa: `Map.Meadow` borrado, `Map.FrontMountains` (140 bloques), `Map.SkyLimit` (techo), barrera nueva en `Map.Bounds` (z −139); bases: `GateTop`/`GatePost` más altos y `Spot` mirando a +Z. `Config.ITEMS`, `Config.PASSES.MagicCarpet`, `Config.PRODUCTS.Traps3/Traps10/Freeze3/Freeze10` (IDs a 0). Servidor nuevo: `DiamondServer.Items` (herramientas, golpe del bate, trampas, hielo, `stun`, alfombra). `Main`: herramientas al aparecer, compras, el remote `Hit` de la pala ya no hace nada, comando `/objetos`. `Data`: `p.items` (atributos `Traps`, `FreezeCharges`). Cliente: `StarterPlayerScripts.CarpetFly` (vuelo), `Main` (la pala solo cava, avisos `Stunned` y `FreezeBeam`), `Menus` (tienda nueva y gancho de prueba `DebugOpenMenu`).
**Probado:** en Play: `/objetos` da las 4 herramientas; la alfombra sube hasta 210 y vuela por el carril; la trampa se queda en el suelo y descuenta una; el bate hace su animación; compras simuladas de la alfombra y las trampas; capturas de las pestañas Palas, Velocidad y Objetos. Sin errores. **Sin probar con 2 jugadores:** que la trampa y el hielo atrapen a otro y que el bate empuje y tire el fósil.
**Notas:** crear en el Creator Dashboard el pase «Alfombra Mágica» y los productos de trampas y hielo, y poner sus IDs en `Config`.

## 2026-10-19 · bbogatell (Claude) · Velocidad máxima al correr: 600
**Qué:** el nivel 100 de correr más rápido baja de 900 a **600**. Siguen siendo 100 niveles, los 10 primeros igual (30 → 55); el resto de la curva se suaviza: nivel 25 = 101, 50 = 218, 75 = 384, 90 = 508. Los precios no cambian.
**Dónde:** `Config.SPEED.run.curve`.
**Probado:** en Play: nivel 100, WalkSpeed 600 y 605 studs recorridos en 1 s.

## 2026-10-19 · bbogatell (Claude) · Correr más rápido: 100 niveles, el 100 a 900
**Qué:** correr más rápido pasa a **100 niveles**. Los 10 primeros igual (30 → 55); luego la curva se acelera hasta **900 en el nivel 100** (nivel 25 = 110, 50 = 278, 75 = 541, 90 = 745). Precios: nivel 1 = 4.000, 10 = 53,5K, 25 = 4M, 50 = 5,4B, 75 = 7,3T, 90 = 551T, 100 = 9,8Q (más o menos un día de lo que generan los mejores bichos).
**Dónde:** `Config.SPEED.run` (`max` 100, `curve`, `price`).
**Probado:** en Play: comprar los 100 niveles seguidos (el 101 dice «nivel máximo»); corriendo, WalkSpeed 900 y 907 studs recorridos en 1 s.

## 2026-10-19 · bbogatell (Claude) · Correr más rápido: 50 niveles (el 50, exagerado)
**Qué:** correr más rápido pasa de 10 a **50 niveles**. Los 10 primeros siguen igual (30 → 55); desde el 11 cada nivel sube más que el anterior: nivel 20 = 90, 30 = 144, 40 = 217 y **50 = 310** (10 veces lo normal). Con el pase Correr VIP, ×1,3. Precios nuevos que crecen más despacio para que el último encaje con la economía de las palas: nivel 1 = 4.000, 10 = 325K, 20 = 43M, 30 = 5,7B, 40 = 754B, 50 = 99,8T.
**Dónde:** `Config.SPEED.run` (`max` 50, `curve` = velocidad de cada nivel, `price`), `Config.speedOf` (usa `curve` si existe).
**Probado:** en Play: comprar niveles seguidos hasta el 49; corriendo, WalkSpeed 300 y 305 studs recorridos en 1 s.

## 2026-10-19 · bbogatell (Claude) · Solo se mejora correr, pestaña «Velocidad» en la tienda y comando /dinero
**Qué:** ya no se puede comprar andar más rápido (andar se queda en 16); solo **correr más rápido** (10 niveles con monedas, +1 nivel con Robux) y el pase **Correr VIP** (×1,3, ahora solo al correr). La velocidad tiene su **propia pestaña en la tienda** (icono del brazo, entre Palas y VIP) en vez de estar dentro de VIP. Comando nuevo **`/dinero <cantidad>`** para darte monedas (admite `5000`, `5k`, `2.5m`, `1b`, `3t`).
**Dónde:** `Config.SPEED.walk` (máx. 0), `Config.speedOf` (el pase solo para correr), quitado `Config.PRODUCTS.SpeedWalk`, `Config.PASSES.SpeedPass` renombrado; cliente `Menus` (pestaña `velocidad`, la de VIP queda con x2 Monedas y los packs); servidor `Main` (comando `/dinero`).
**Probado:** en Play: `/dinero 2.5m` por el chat da 2.500.000; comprar andar dice «nivel máximo»; correr sí; con el pase andar sigue a 16; la pestaña Velocidad tiene sus 3 tarjetas y en VIP ya no hay velocidad.
**Notas:** quien hubiera comprado niveles de andar los conserva guardados, pero ya no hacen nada.

## 2026-10-19 · bbogatell (Claude) · Bases más grandes e iguales, fósiles en el suelo donde quieras y «abrir ya» con Robux
**Qué:**
- **Bases nuevas, iguales para todos:** 50×50 studs (antes el hoyo era de 28×28), una plataforma de studs con borde blanco, puerta en la parte delantera, postes con farol en las esquinas y el cartel del dueño en alto. **Quitado el decorado por nivel de pala** (`PlotDecor` ya no se usa). Recolocadas para que quepan: x ±33 y ±95, z −310 y −426. Apareces dentro de tu base.
- **El fósil se deja donde quieras de tu base:** al entrar en ella con un fósil sale el botón **«📍 DEJAR FÓSIL AQUÍ [F]»** y se deja en el suelo delante de ti (ya no se entrega solo). Caben 12 cosas y tiene que haber 5 studs entre una y otra. El bicho sale en el mismo sitio.
- **Animación al abrirse:** el fósil **levita** un poco, **gira despacio**, **se ilumina** cada vez más y **suelta partículas** (trocitos que caen y una neblina de su color), cada vez más fuerte según pasa el tiempo; en el último 10 % se agrieta y tiembla. Cuenta atrás encima.
- **Abrir ya con Robux:** al acercarte a un fósil tuyo sale «⚡ Abrir ya (Robux)» (tecla R; solo lo ve el dueño). El precio depende de lo que le queda: 9 R$ (< 10 min), 29 (< 1 h), 79 (< 6 h), 149 (más). Los IDs están a 0: en Studio se simula y en el juego publicado dice «Próximamente».
**Dónde:** mapa `Lobby.PlotFrames.Plot1-8` rehecho (`Platform`, `Border`, `Post`, `Lamp`, `GatePost`, `GateTop`, marcadores invisibles `Floor` y `Spot`); copia de las antiguas en `ServerStorage.PlotFramesBackup`; 52 baldosas tapando los huecos de los hoyos viejos. `Config.BASE` (`slots` 12, `half` 25, `floorY` 19, `minGap` 5), `Config.PRODUCTS.OpenNow1-4` y `Config.openNowProduct`. Servidor: `Bases` reescrito (posiciones `ox`/`oz` en `p.base.slots`; las partidas guardadas con pedestales se colocan solas en cuadrícula; `requestOpen`/`grantOpen`), `Fossils.place` (atributo `InOwnBase`), `Plots` (sin decorado ni terreno), `Main` (`PlaceFossil`, recibos de `OpenNow`). Cliente: `Main` (botón y tecla F), `BaseFx` reescrito (levitar, girar, brillo, partículas, grietas).
**Probado:** en Play: apareces en tu base; fuera de la base no sale el botón y dentro sí; dejar un fósil (queda delante, flotando, con luz y partículas); no deja poner otro a menos de 5 studs; «abrir ya» simulado → sale el bicho (Velocirraptor). Captura con 4 fósiles abriéndose. Sin errores.
**Notas:** crear los 4 productos «Abrir ya» en el Creator Dashboard y poner sus IDs en `Config.PRODUCTS.OpenNow1-4`.

## 2026-10-19 · bbogatell (Claude) · Arreglada de verdad la pala que colgaba de la mano (pala repetida al entrar)
**Qué:** la entrada anterior se equivocaba: el problema **no era StreamingEnabled**. Desde el gran cambio el servidor tarda más en arrancar (rellena los 15 hoyos), así que el jugador que ya estaba dentro se procesaba **dos veces** (por `PlayerAdded` y por el bucle final de `Main`) y recibía **dos palas**. La primera se borraba pero dejaba en la mano una unión `RightGrip` vieja, y `DigAnim` movía esa en vez de la buena: la pala colgaba recta y la animación de cavar se veía mal. Arreglado por los dos lados y **StreamingEnabled vuelve a estar activado**.
**Dónde:** `DiamondServer.Main` (`onPlayer` solo una vez por jugador, tabla `joined`), `ReplicatedStorage.DigAnim` (`updateGrip` usa la `RightGrip` cuya pieza es el `Handle` de la herramienta que llevas y borra las que se han quedado sin pieza), `Workspace.StreamingEnabled = true`.
**Probado:** en Play, sin tocar nada desde que apareces: una sola `RightGrip`, la pala a 0,74 studs de la mano izquierda (antes 2,2) y cogida con las dos manos; igual a mitad de una palada. Con y sin streaming. Captura.

## 2026-10-19 · bbogatell (Claude) · La pala vuelve a ir cogida con las dos manos (StreamingEnabled desactivado)
**Qué:** desde el gran cambio la pala colgaba recta de la mano con la hoja en el suelo, y la animación de cavar se veía mal. La causa era **StreamingEnabled**: con él, el cliente ve la soldadura de la mano (`RightHand.RightGrip`) sin su pieza (`Part1` vacío), y `DigAnim` no puede colocar la pala en la mano izquierda. Lo he vuelto a desactivar y la pala vuelve a estar como antes.
**Dónde:** `Workspace.StreamingEnabled = false`. No se ha tocado `DigAnim` ni `ShovelLook`. Los arreglos para streaming (estatua `Persistent`, `WaitForChild`, botón «Superficie» calculado con `Config`) se quedan: no molestan.
**Probado:** en Play: la pala queda a 0,7 studs de la mano izquierda, como manda la animación (con streaming estaba a 2,2). Capturas antes y después.
**Notas:** si algún día se quiere StreamingEnabled (el brief lo pedía), antes hay que hacer que `DigAnim` no dependa de esa soldadura, por ejemplo con su propia soldadura creada en el cliente.

## 2026-10-19 · bbogatell (Claude) · Quitada la roca realista entre el portón y la parcela 1
**Qué:** detrás de la antigua pared del fondo del lobby quedaba terreno realista (roca, hasta y=34) que se veía al cruzar el portón del carril. Borrado, y también cualquier terreno por encima del suelo del carril fuera de los hoyos (plazas, caminos y acantilados de las 15 parcelas).
**Dónde:** terreno: x ±210, z −440…−576 (portón y plaza de la parcela 1); en cada parcela, la plaza y los lados con |x| > 68, de y 14 a 186. Los hoyos no se han tocado.
**Probado:** recorrido de todo el carril cada 4 studs: no queda terreno por encima de y=20 fuera de los hoyos; captura desde el portón.

## 2026-10-18 · bbogatell (Claude) · Gran cambio, fase 6: mejoras de velocidad
**Qué:** en la tienda (pestaña VIP, apartado «Velocidad») se compra con monedas **andar más rápido** y **correr más rápido** (10 niveles cada uno: andar 16 → 31, correr 30 → 55). Con Robux: **+1 nivel de andar**, **+1 nivel de correr** (productos) y el pase **Velocidad VIP** (×1,3 para siempre). Los IDs están a 0 (en Studio la compra se simula). Se guarda en el perfil (`p.speed`).
**Dónde:** `Config.SPEED` (precios y pasos), `Config.speedOf`, `Config.PASSES.SpeedPass`, `Config.PRODUCTS.SpeedWalk/SpeedRun`; servidor `Main` (`BuySpeed`, Robux y `ProcessReceipt`), `Data` (atributos `SpeedWalk`/`SpeedRun`); cliente `Menus` (tarjetas) y `Main` (velocidad real, menos el peso del fósil que llevas).
**Probado:** en Play: comprar 2 niveles de andar (cobra 2.500 + 11.500), +1 de correr y el pase simulados: velocidad 16 → 24,7. Sin errores.

## 2026-10-18 · bbogatell (Claude) · Gran cambio, fases 4 y 5: fósiles, bichos y bases
**Qué:**
- **Fósiles:** al cavar en el carril puede salir uno (6 % por palada): primero la rareza con la tabla de la parcela y luego I/II/III (60/30/10; 50/30/20 en la última parcela de cada rareza). Se coge con **E**, se lleva **encima de la cabeza** y frena según su peso (−10/−20/−30 %, raros −35 %). **No se venden.** Si te pegan con la pala le quitan «vida» (60; cada golpe resta el daño de la pala del que pega): a 0 se cae y cualquiera lo puede coger. También se cae si mueres o te vas.
- **Evento de fósiles raros (★/★★):** `/evento` (o el atributo `ReplicatedStorage.FossilEventRequest`, o `Config.FOSSIL_EVENT.schedule`) entierra **un solo fósil raro por servidor** en una parcela al azar, con un **haz de luz** hasta el cielo. El primero que cava al lado lo saca y se avisa a todo el servidor; mientras lo lleva tiene **contorno visible a través de las paredes**. Dan bichos dos rarezas más arriba y, según la ficha, bichos de Evento (parcelas 11-15, Eternos, Divinos, Pizza Dorada, Mutantes).
- **Bases:** las 8 parcelas del lobby son las bases (una por jugador): el hoyo se cierra con un suelo de studs y hay **10 pedestales** (el decorado por nivel de pala sigue alrededor). El fósil se entrega solo al entrar en tu base y ahí está **a salvo**. Se abre con su tiempo (10 s – 18 h) **aunque estés desconectado**, con cuenta atrás encima; en el último 10 % se agrieta y tiembla; al terminar explota y sale el **bicho** (I mitad baja, II cualquiera, III mitad alta + 10 % de la rareza siguiente; Divino repite y se queda el mejor; Brainrot/Mutante según su ficha). Los bichos **generan monedas cada segundo** (lo de `BICHOS_DINOSAURIOS.md` × `Config.CREATURE_INCOME_MULT`) y se pueden **vender** (mantener E: lo que generan en 60 s) para hacer sitio. El cartel de la base dice de quién es y cuánto genera.
- **Modelos provisionales:** fósiles (roca de studs del color de su rareza con hueso, huella, cráneo… en relieve; luz y partículas según el tipo; los raros con contorno) y bichos (dinosaurio de bloques con la forma que sugiere su nombre, colores y tamaño de su rareza, luz y partículas), con una etiqueta con su nombre real. Si existe `ServerStorage.Models.Fosiles.<id>` o `ServerStorage.Models.Bichos.<id>`, se usa ese modelo.
**Dónde:** `Config.Creatures` (198 bichos), `Config.Fossils` (13 rarezas, 60 fósiles con id, tamaño, tiempo, aspecto y reglas especiales), `Config.FOSSIL`, `Config.BASE`, `Config.FOSSIL_EVENT`; servidor nuevo: `DiamondServer.Fossils`, `DiamondServer.Bases`, `DiamondServer.Looks`; cambiados `Main` (arranque, golpes en el lobby y el carril —no en el campo—, comandos), `Data` (`p.base`), `Plots` (sin terreno ni minerales); cliente: `Main` (avisos), `StarterPlayerScripts.BaseFx` (cuenta atrás, grietas y temblor).
**Probado:** en Play: dar un fósil R-III, llevarlo (velocidad 16 → 11,2), entregarlo en la base, abrirlo (Iguano Pulgar, mitad alta), vender; evento: haz de luz, cavar hasta él, aviso, cogerlo, abrirlo (Poco común ★★ → Carno Toro, Épico); 59 paladas en la parcela 7 → 8 fósiles de sus rarezas; `/fosil C-III` por el chat. Sin errores. **Sin probar:** quitar fósiles a golpes con **2 jugadores**, la cuenta atrás y las grietas vistas en pantalla, y el guardado real (en Studio el DataStore está apagado).

## 2026-10-18 · bbogatell (Claude) · Gran cambio, fase 3: 30 palas nuevas, pala mínima por parcela y economía nueva
**Qué:** las 30 palas tienen los **nombres y rarezas de `PALAS.md`** (de Pala de Rama de Helecho a Pala Divina del Diamante; 10 rarezas, 3 palas cada una). Radio, ritmo y daño son los de antes; los **precios se han recalculado** para la economía de los bichos: abrir la parcela siguiente cuesta lo que generan 6 bichos típicos de tu parcela durante 4 min (parcela 1) … 2 h (parcela 14); las palas pares cuestan el 45 % de la impar siguiente (de 2.200 a 68T). **La parcela N pide la pala 2N−1 o mejor**: con una peor sale «¡DEMASIADO DURO!» y no se cava. Cavar en el carril da monedas (`Config.DIG_VALUE`, de 1 a 310M por bloque según la parcela). La tienda muestra qué parcela abre cada pala. Si alguien deja un modelo final en `ServerStorage.Models.Palas.<id>` (con una pieza `Handle`), se usa ese en vez del de `ShovelLook`.
**Dónde:** `Config.SHOVELS` (tabla escrita a mano, fácil de cambiar), `Config.DIG_VALUE`, `Config.shovelDamage` (lee la tabla), `DiamondServer.Lane.dig`, `DiamondServer.Shovels.build`, cliente: `Main` (avisos), `Menus` (tarjetas de la tienda), `HUD` (nombre de la pala), `DebugLevelKey`.
**Probado:** en Play: con la pala 1 se cava en la parcela 1 y da monedas; en la parcela 2 sale «demasiado duro»; comprar las palas 2 y 3 y cavar en la parcela 2. Sin errores.
**Notas:** quien tenía partida guardada conserva su pala y sus monedas. Las parcelas personales ya no pagan minerales escondidos.

## 2026-10-18 · bbogatell (Claude) · Gran cambio, fase 2: carril de 15 parcelas y el campo al final
**Qué:** detrás del lobby hay un **portón** («PARCELAS · FÓSILES», donde estaba la mina) que lleva a un **carril de 15 parcelas compartidas**, una detrás de otra (z −520 a −3040). Cada parcela: plaza con **arco** (número y nombre), **cartel con la pala necesaria** (texto + modelo 3D de la pala), hoyo de **terreno realista de 112×112×32** con los materiales del documento, caminos de studs a los lados, acantilados y montañas de studs con los colores de su tema, partículas de ambiente y su decorado (dodo gigante, nenúfares, amonites y gotas de ámbar, cañón con huellas, selva con braquiosaurio y cascada, bloques de hielo con mamuts, volcán humeante, puente-esqueleto de mosasaurio, arcos de costillas y calaveras, cuevas de cristal, templo con columnas y guardianes, islas flotantes, rocas flotantes y dragón fracturado, planetas y constelación, trono del T-Rex Galáctico con portal dorado). El decorado crece con el número de parcela. Al entrar en una parcela cambia el ambiente (tinte, niebla; noche en la 14). **El campo del diamante se ha movido al final del carril** (centro z −3208, girado para que la escalera dé al carril), con plaza de llegada, barandilla y montañas alrededor. Donde estaba el campo ahora hay un **prado de studs** con un estanque; cerrado el hueco de la escalera del lobby. Los hoyos se **regeneran** cada 5 min o al cavar el 80 %: aviso 8 s antes y quien esté dentro sale al borde. Activado **StreamingEnabled**.
**Dónde:** mapa nuevo `workspace.Map.Lane` (`Gateway`, `Plot01`…`Plot15` con `Floor`, `Cliffs`, `Arch`, `ShovelSign`, `Ambience`, `Decor`; `FieldEnd`) y `workspace.Map.Meadow`; generadores en `ServerStorage.LaneKit` y `ServerStorage.LaneThemes` (solo en Edit). Servidor: `DiamondServer.Lane` (terreno, cavar, regenerar, textos de arcos y carteles). Cliente: `StarterPlayerScripts.LaneFx` (ambiente). `Config.LANE`, `Config.PLOTS` (las 15 parcelas: nombre, tema, terreno, colores, ambiente, % de fósiles), `Config.TERRAIN_COLORS`, `Config.plotCenter/plotAt`, `Config.FIELD_CENTER` (el `Event` ya usa el nuevo centro). Borrados: la mina, la pared del fondo del lobby en el portón, la barrera invisible del fondo y las montañas que tapaban el carril. Copia del terreno del campo en `ServerStorage.FieldTerrainBackup`.
**Probado:** en Play: llegar a las parcelas 2 y 10 con streaming (carteles con su pala), cavar, regenerar con el jugador dentro (sale al borde). Capturas del carril (parcelas 1, 7, 15) y del campo nuevo. Sin errores. **Sin probar:** el evento del diamante en su nuevo sitio y la cinemática final.
**Notas:** con StreamingEnabled el cliente no tiene todo el mapa: usar `WaitForChild`/`FindFirstChild` o cálculos con `Config` (la estatua del lobby es `Persistent`). Terreno: el color de un material es global, por eso cada parcela usa materiales distintos (`Config.TERRAIN_COLORS`).

## 2026-10-18 · bbogatell (Claude) · Gran cambio, fase 1: fuera gnomos, talismanes y cavar en las parcelas personales
**Qué:** primera fase del gran cambio (carril de 15 parcelas, fósiles y bichos). Quitados del todo los **gnomos** (aparición, música de persecución, contador, alarma, `/gnomo`, nodo de la mina y grupos de colisión `Gnome`/`MineGate`, que se creaban desde el script) y los **talismanes** (pedestales, llevar/robar, intercambio con F, panel de mejoras, atributos `Buff_*`, `/talisman`). **Migración:** al cargar el perfil se borran los talismanes guardados; se mantienen el nivel (pala) y las monedas. Las **8 parcelas personales ya no se cavan** (aviso «Aquí no se cava»): en la fase 5 serán las bases.
**Dónde:** borrados `DiamondServer.Gnomes`, `DiamondServer.Talismans`, `StarterPlayerScripts.GnomeFx`, `StarterPlayerScripts.TalismanFx`, `DiamondClient.TalismanUI`, `ReplicatedStorage.TalismanLook`. Limpiados `Main` (servidor y cliente), `Config` (sin `TALISMAN_*`, `GNOME*`, `gnomeReach`), `UIKit` (sin los sonidos del gnomo), `Data` (`p.talismans = nil` al cargar) y `Plots.hit` (devuelve `noDig`). Golpear a otros jugadores sigue funcionando (servirá para robar fósiles).
**Probado:** en Play, sin errores en la consola; cavar en tu parcela devuelve `noDig` y sale el aviso.
**Notas:** el campo del diamante se mueve en la fase 2 (al final del carril). El comando de Debug `simpit` se ha quitado (era de los hoyos personales).

## 2026-10-18 · seguo970 (Claude) · Arreglados huecos y grietas del mapa
**Qué:** la escalera al campo ya no tiene un hueco arriba por el que se veía el vacío (un escalón más, a media altura) y ahora se puede subir andando del campo al lobby sin saltar. Rellenadas las grietas por las que se veía el vacío entre las paredes del lobby y las montañas (esquina este lobby/campo y detrás de la pared del fondo). Revisado todo el entorno del lobby y del campo cada 4 studs: no quedan columnas vacías ni terreno realista a la vista.
**Dónde:** `Field.Stairs` (2 `Step` nuevos en z −163 y −165; el de −165 queda bajo el suelo del lobby), `Mountains.Fill` (+239 bloques de 4×4 a la altura media de lo que los rodea).
**Probado:** en Play: bajar y subir la escalera andando; capturas de las dos esquinas y del fondo. Sin errores.
**Notas:** desde muy alto se ve el cielo por encima del borde del mundo (las montañas acaban en ±640); desde el suelo no se ve.

## 2026-10-18 · seguo970 (Claude) · Quitada la piedra que asomaba en la esquina lobby/campo
**Qué:** ya no asoma una roca de terreno realista entre los bloques en la esquina del lobby con el campo. Revisado todo el mapa columna a columna (cada 4 studs): no queda terreno visible fuera de las parcelas y del campo.
**Dónde:** terreno borrado en las dos esquinas (|x| 148…212, z −160…−120, y −16…80); 21 restos más tapados o recortados por todo el mapa (17 bloques nuevos en `Mountains.Fill`).
**Probado:** capturas de las dos esquinas, sin piedra. No se ha tocado el lobby ni el campo.

## 2026-10-18 · seguo970 (Claude) · Sin hierbitas saliendo entre las baldosas
**Qué:** ya no sale hierba realista entre las baldosas de studs alrededor del campo. Solo queda hierba con briznas dentro de la barrera del campo del diamante.
**Dónde:** terreno: `Grass` y `LeafyGrass` → `Ground` (no tiene briznas) en todo el mapa salvo el campo (|x|, |z| < 120). Terreno borrado (y −8…60) debajo de las baldosas de `Field.StudRing` (fuera de ±124), donde antes quedaban franjas sin limpiar.
**Probado:** capturas desde la franja de la valla: sin briznas fuera de la barrera. No se ha tocado nada dentro del campo.
**Notas:** la hierba con briznas sale de los materiales de terreno `Grass`/`LeafyGrass`; si hace falta terreno fuera del campo, usar `Ground`.

## 2026-10-18 · seguo970 (Claude) · Todo el mapa en studs salvo las parcelas y el campo
**Qué:** regla nueva de estilo: **solo el interior de las parcelas de los jugadores y el recuadro del campo del diamante (dentro de la barrera, ±122) tienen textura realista**; todo lo demás es de studs. Quitados los 4 árboles junto al cartel grande. Valla de madera y farolillos del campo cambiados por valla y farolas de bloques con studs (mismas posiciones, con paredes invisibles para que sigan frenando igual). Arco «Campo del Diamante», marco, postes y letrero del cartel grande, escalera, bordes de las parcelas y cabeceras de los rankings pasan de madera/piedra realista a plástico con studs (mismos colores); las rocas de la base de los postes son bloques de piedra. El suelo de studs alrededor ahora llega hasta la barrera (incluye la franja de la valla y el talud entre las columnas del sur), y ya no asoma césped realista entre las baldosas ni en la escalera. Tapados restos de terreno detrás de las paredes del lobby y en las esquinas.
**Dónde:** `Field.Jumbotron` (sin `BigTree`, `PostBase` nuevos), `Field.Arch` (`PostBase`), `Field.Stairs`, `Field.Walkway.StudFence` (raíles, postes, farolas, `FenceCollider` invisibles; se borraron las MeshParts `Fence` y `Lantern`), `Field.StudRing` rehecho (872 baldosas + 1 al pie de la escalera), `Mountains.Fill` (278 bloques de relleno), `Lobby.PlotFrames.*.Rim`, `Lobby.Boards.*.Header`. Todas las Parts del mapa con material realista (Wood, WoodPlanks, Cobblestone, Basalt…) → SmoothPlastic + textura de studs. Terreno: borrado por encima del fondo de cada baldosa y en la escalera. Copias: `ServerStorage.FieldPropsBackup` (cartel, arco, escalera y valla originales), `ServerStorage.FieldRingBackup` (terreno).
**Probado:** en Play: bajar la escalera hasta el campo, andar por la franja de fuera, la valla frena por el este y el norte. Sin errores. **Sin probar:** el evento (cavar dentro del campo) y la cinemática final.
**Notas:** al terreno del campo se le ha dejado la hierba realista solo dentro de la barrera. Si alguien añade algo nuevo al mapa, usar la textura `rbxassetid://6348166067` (2 studs por casilla).

## 2026-10-18 · seguo970 (Claude) · Suelo de studs alrededor del recinto del diamante
**Qué:** la hierba realista que rodea el recinto del campo (fuera de la valla de madera, hasta las montañas de bloques) y el talud bajo la barandilla del lobby **fuera de las columnas de las esquinas** ahora son baldosas de studs de 8×8 en los mismos verdes que el lobby, en escalones donde el terreno subía. **No se ha tocado** el interior del recinto (valla, pasarela, barrera y campo), ni el talud entre las dos columnas del sur, ni la escalera ni el arco.
**Dónde:** nuevo `workspace.Map.Field.StudRing` (575 baldosas con colisión, sin sombras). Terreno realista borrado por encima de cada baldosa (lo de debajo queda oculto). Zona: |x| de 134 a 176 y z de −140 a 176, más z 134…176 por el norte; talud del sur (z −140…−125) solo con |x| > 124. Copia del terreno original en `ServerStorage.FieldRingBackup`.
**Probado:** en Play: andar por la franja este sobre las baldosas, sin errores. Los FPS no cambian con o sin las baldosas.
**Notas:** misma textura que el suelo del lobby (`rbxassetid://6348166067`, 2 studs por casilla). Para deshacer: borrar `StudRing` y `Terrain:PasteRegion(FieldRingBackup, Vector3int16.new(-44, -4, -35), true)`.

## 2026-10-18 · seguo970 (Claude) · Mina centrada y los gnomos salen de la mina
**Qué:** quitado el trozo de montaña de bloques que asomaba en la esquina del fondo izquierda del lobby (ahora se ven las paredes con pinos) y los restos de terreno liso que flotaban encima. La entrada de la mina queda centrada con el camino central y el túnel es negro por dentro (ya no se ven ladrillos ni hiedra). Los gnomos ya no aparecen en un punto al azar: salen siempre de la mina y bajan por el camino central.
**Dónde:** `workspace.Mountains.LobbyBack` borrado (85 bloques). Terreno por encima de y=36 borrado en todo el lobby (x ±208, z −528…−136). `Lobby.Cliffs.Mine` movida +4 en X (atributo `Centered`), `Mine.Dark` adelantado a z=−469,7; `Props.Gutter` de la mina movida +4; 2 ladrillos de relleno en `Cliffs.Back` (x=−14). `DiamondServer.Gnomes`: nodo 14 = entrada de la mina (0, −455) unido al nodo 8; aparecen en (0, −466) dentro del túnel. Grupos de colisión nuevos: `Gnome` y `MineGate` (la barrera invisible del fondo, `Bounds` en z=−454, deja pasar a los gnomos pero no a los jugadores).
**Probado:** en Play: gnomo legendario y normal salen de la mina y recorren el camino central; el jugador sigue parado por la barrera en z≈−451. Sin errores.
**Notas:** si se mueve la barrera del fondo o la mina, revisar `MINE_SPAWN`/nodo 14 en `Gnomes` (el script busca la barrera por posición, z≈−454 y x≈0).

## 2026-10-18 · seguo970 (Claude) · Montañas nevadas de bloques con studs
**Qué:** las montañas de terreno liso que rodean todo el mapa (hierba, roca y nieve) ahora son de bloques cuadrados con textura de studs, en escalones de 16×16 studs y 8 de alto. Siguen la misma forma y altura que antes: hierba en verde, roca en gris y nieve en blanco arriba (casquete de 8 studs sobre roca).
**Dónde:** nuevo `workspace.Mountains` (~5.200 piezas, sin colisión ni sombras, fuera de `Map` para que la cinemática final no las mueva una a una). Terreno de las montañas borrado fuera de la zona de juego (y ≥ −16): todo fuera de x ±208 / z −528…192, los lados del campo más allá de los muros (|x| > 176) y las crestas detrás de la pared del fondo del lobby. **No se ha tocado** el terreno del lobby, de las parcelas ni del campo del evento. `DiamondServer.Finale` (`buildHell`): también destruye `Mountains` al pasar al infierno. Copia del terreno original en `ServerStorage.MountainsBackup` (TerrainRegion).
**Probado:** en Play: sin errores, 60 FPS con y sin las montañas. Capturas desde el lobby y el campo. **Sin probar:** la cinemática final/infierno y en móvil.
**Notas:** misma textura que el lobby (`rbxassetid://6348166067`) pero a 4 studs por casilla para que se vean de lejos. Para deshacer: borrar `workspace.Mountains` y pegar `MountainsBackup` con `Terrain:PasteRegion(backup, Vector3int16.new(-160, -10, -160), true)`.

## 2026-10-18 · bbogatell (Claude) · Sin texto «PARCELA LIBRE»
**Qué:** las parcelas sin dueño ya no muestran título flotante. Las ocupadas siguen mostrando nivel, terreno y nombre del jugador.
**Dónde:** `DiamondServer.Plots` → `setSign` (el BillboardGui `Title` se desactiva si no hay dueño).
**Probado:** en Play: 7 parcelas libres sin texto, la propia con «TIERRA».

## 2026-10-18 · bbogatell (Claude) · Lobby: sin marcos de color, sin farolillos, sin estandartes, sol desde arriba
**Qué:** quitados los marcos de color de las parcelas (ahora hierba alrededor de cada hoyo), todos los farolillos (41: paredes, plaza, escalera, mina, tienda) y los 3 estandartes del fondo. El sol ilumina desde arriba, un poco inclinado (mediodía).
**Dónde:** `Lobby.Floor` (PlotFrame → Grass), `Lobby.Cliffs`, `Lobby.Props`, `Lobby.Shop`. `Lighting`: ClockTime 13, GeographicLatitude 23 (dirección del sol ≈ (−0,26, 0,97, 0)), Atmosphere y ColorCorrection neutras (**afecta a todo el juego**).
**Probado:** en Play, 60 FPS, sin errores.

## 2026-10-18 · bbogatell (Claude) · Lobby rehecho más fiel a la imagen de referencia
**Qué:** suelo verde musgo con cuadrícula (baldosas de 8 en tonos distintos) en vez del tablero chillón; caminos de piedra con bordillo; plaza con borde elevado; marcos de color gruesos y elevados alrededor de cada hoyo. Paredes de piedra oscura más altas (4 terrazas, hasta ~110 de alto) con frente de bloques, musgo, hiedra, pinos de capas (oscuros y lima) y faroles en la repisa. Mina con arco de piedra, vigas, raíles y faroles. Estandartes grandes (20×42). Cascada en 4 saltos con pozas. Tienda nueva de madera (toldo a cuadros, estantes con pociones, barriles, faroles colgando). Cofre del diario grande morado y dorado con gema y brillos sobre pedestal escalonado. Rankings con marco blanco grueso, esquinas de color, cabecera de madera y base de color. ~180 matas de flores, jardineras, pilares de piedra con faroles y escombros junto a la escalera. Luz de atardecer.
**Dónde:** `workspace.Map.Lobby` → `Floor`, `Cliffs` (East/West/Back + `Mine`, `WallLanterns`), `Props` (`Banners`, `Waterfall`, `Flowers`, `StairDeco`, `Gutter`…), `Shop`, `Daily`, `Statue`, `Boards.*.NewFrame`. `Lighting` (ClockTime 17,3, Brightness 3, Atmosphere/ColorCorrection cálidas: **afecta a todo el juego**). `ServerStorage.LobbyKit.pine` mejorado.
**Probado:** en Play: 60 FPS (la primera versión iba a 14 FPS por ~18.000 piezas en las paredes; se rehizo con bloques más grandes y sin sombras: ~4.700). Se puede entrar en la parcela, ir a la tienda y al cofre. Sin errores.
**Notas:** sin sombras en paredes, flores y suelo por rendimiento. El cartel de la derecha sigue siendo el de GANADOR (el juego escribe ahí el ganador), no «Síguenos». El ranking sigue siendo TOP NIVEL (no hay «diamantes» en el juego).

## 2026-10-18 · bbogatell (Claude) · Lobby como la imagen de referencia (paredes de piedra, mina, cascada)
**Qué:** el lobby queda rodeado por paredes de bloques de piedra con studs en 4 terrazas, con hierba encima, enredaderas colgando y pinos de bloques; al fondo, la entrada de una mina con vigas de madera y antorchas, y 3 estandartes (⚔️ rojo, 💎 azul, 🎁 morado). Cascada en la pared este con poza. Farolas de piedra con farol, jardineras de flores, rocas y arbustos. Tienda de madera con estantería de botellas, cofre del diario morado y dorado, pedestal del diamante azul/blanco/verde, marco oscuro alrededor de cada hoyo, rankings con postes de madera. Iluminación más cálida (tarde).
**Dónde:** `workspace.Map.Lobby` → nuevo `Cliffs` (paredes, `Tier4`, `Mine`), más cosas en `Props` (`Banners`, `Waterfall`, `Lanterns`, `Planters`, `PlotRims`, `EdgeGreen`, rodapié de piedra). Terreno de las montañas cercanas quitado donde van las paredes. `Lighting.ClockTime` 16,6 y `ColorCorrection` algo más cálida (**afecta a todo el juego**). Herramienta nueva para construir: `ServerStorage.LobbyKit` (bloques con studs, pinos, faroles, jardineras, estandartes).
**Probado:** en Play: 59 FPS, andar hasta la tienda, el diario, la pared este (para en x≈129), la mina (para en z≈−451) y bajar la escalera al campo. Sin errores.
**Notas:** unas 4.000 piezas nuevas. Si en móvil va lento, se pueden quitar `Cliffs.Tier4` (la fila más alta y lejana).

## 2026-10-18 · bbogatell (Claude) · Lobby estilo studs (más simple)
**Qué:** se quitan del lobby todos los árboles, arbustos, rocas, setas, bancos y la valla. Suelo nuevo de bloques con textura de studs (estilo *Roba un huevo* / *Steal a Brainrot*): cuadros verdes en dos tonos, caminos grises, plaza clara alrededor del diamante y una base de color distinta por parcela con su hoyo libre. Tienda, cofre del diario, pedestal del diamante y bases de los rankings rehechos con bloques de studs de colores; barandilla roja/blanca sobre el campo (hueco en la escalera), borde blanco alrededor y farolas de bloques. Solo el lobby: el campo del evento y la decoración de las parcelas no se han tocado.
**Dónde:** `workspace.Map.Lobby` → nuevos `Floor` (317 baldosas) y `Props`; rehechos dentro de `Shop`, `Daily`, `Statue`, `Boards` (se conservan las partes con scripts: `PromptPart`, `Glow`, carteles, `DiamondAnchor`, `BigDiamond`, paneles de ranking). Terreno del lobby: hierba → Ground y aplanado bajo el suelo. Copia de lo borrado en `ServerStorage.LobbyBackup`. Textura de studs: `rbxassetid://6348166067` (decal 6348166071), 2 studs por casilla.
**Probado:** en Play: andar por el lobby y hasta las parcelas, avisos de la tienda y del diario a su alcance, parcela de nivel 14 encima de su base de color, escalera al campo despejada. Sin errores.
**Notas:** el suelo está a y=18 (antes la hierba estaba a 16–18). `LobbySpawn` movido a y=18,5.

## 2026-10-16 · bbogatell (Claude) · Repositorio compartido del equipo
**Qué:** se crea este repositorio con la documentación del juego y el registro de cambios para trabajar en equipo con seguo970.
**Dónde:** solo este repositorio (no se ha tocado el juego).

## 2026-10-15 · bbogatell (Claude) · Gnomos más fáciles de golpear y menos frecuentes
**Qué:** alcance para pegar al gnomo ~15–21 studs (según tamaño), no hace falta apuntar perfecto. Aparece cada 8–15 min (antes 1,5–2,5).
**Dónde:** `ReplicatedStorage.Config` (`GNOME.interval`, `gnomeReach`), `DiamondClient.Main` (`hitTarget`), `DiamondServer.Main` (`Hit`).
**Probado:** golpes a 6, 10 y 14 studs con el gnomo pequeño.

## 2026-10-15 · bbogatell (Claude) · Sonidos del gnomo y contador
**Qué:** alarma «Alerta» al aparecer (se repite según el tamaño), música «Level Fun+ (Chase Theme)» mientras está vivo, sonido de monedas en cada golpe y contador de 4 min hasta que se escapa (en pantalla y encima del gnomo).
**Dónde:** `DiamondClient.UIKit` (`SOUNDS.alarm/gnomeChase/gnomeHit`), `GnomeFx`, `DiamondServer.Gnomes` (atributo `ExpiresAt`).
**Probado:** sí, en Play.

## 2026-10-15 · bbogatell (Claude) · 4 tamaños de gnomo
**Qué:** Gnomo / Raro / Épico / Legendario, cada vez más grande, con más vida y más efectos (el legendario es arcoíris). Cada uno suelta un talismán de su rareza. Contorno rojo que se ve a través de las paredes y aviso en pantalla.
**Dónde:** `Config.GNOME_TIERS`, `DiamondServer.Gnomes` (`addEffects`), `GnomeFx`.

## 2026-10-15 · bbogatell (Claude) · Gnomos y talismanes
**Qué:** nueva mecánica completa: gnomo con vida que se golpea con la pala (animación nueva de pegar, cada pala hace más daño), suelta talismanes que se llevan a la parcela, 8 pedestales con mejoras, robos, intercambio y guardado. Comandos `/gnomo` y `/talisman`.
**Dónde:** `DiamondServer.Gnomes`, `DiamondServer.Talismans`, `ReplicatedStorage.TalismanLook`, `DiamondClient.TalismanUI`, `TalismanFx`, `DigAnim` (pegar).
**Probado:** con 1 jugador (matar, recoger, entregar, mejoras). **Sin probar con 2 jugadores.**

## Antes (resumen)
- Barreras invisibles en el borde del mapa y del infierno.
- Animación de cavar del usuario (Blender) y postura al llevar la pala con las dos manos.
- Cartel encima del diamante del lobby (título, contador, 10.000 ROBUX).
- Barras de volumen de música y efectos en Ajustes.
- 30 palas modeladas por piezas y reducidas a un tamaño que no atraviesa el suelo.
- Economía: un hoyo completo siempre da para la siguiente pala; hoyos más hondos en cada nivel.
- Decoración de las 30 parcelas, títulos flotantes encima de las parcelas.
- Parcelas personales de terreno real, 30 niveles de terreno y minerales con física.
- Evento del diamante, cinemática final e infierno.



