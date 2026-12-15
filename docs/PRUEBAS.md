# Cómo probar

## Comandos de chat (solo en Studio o con la cuenta del dueño)
| Comando | Qué hace |
|---|---|
| `/ticket [n]` | Te da `n` tickets dorados enteros, directos al inventario (por defecto 1). |
| `/fosil <id o nombre> [parcela]` | Te da ese fósil en las manos (p. ej. `/fosil C-III`, `/fosil amonites`). Ids: `C-I`, `C-II`, `C-III`, `C-S1` (★), `C-S2` (★★), igual con `PC`, `R`, `E`, `L`, `M`, `CO`, `S`, `ET`, `D`, `B`, `MU`. La parcela cuenta para los raros que dan bichos de Evento (por defecto 11). |
| `/fosil <id> base [parcela]` | Lo pone directamente en un sitio libre de tu base. |
| `/bicho <número>` · `/bicho <número> base` | Te da un fósil (en las manos o directamente en tu base) que al abrirse da ese bicho concreto, p. ej. `/bicho 191` = Mecha Krakenoide. Úsalo con `/abrir` para verlo al momento. |
| `/abrir` | Abre ya todos los fósiles de tu base. |
| `/llenar [cantidad] [id]` | Prueba de rendimiento: llena las 8 bases del lobby con esa cantidad de bichos cada una (por defecto 12), alternando los bichos ya hechos a mano, o solo el bicho `id` (p. ej. `/llenar 20 191`). Solo se ven: no se guarda nada ni cambia los datos de nadie. `/llenar 0` los quita. |
| `/pasarela [número]` · `/pasarela fuera` | Pasarela flotante con los 198 bichos en orden (del que menos gana al que más), para ver auras y bordes. Con número te deja delante de ese puesto, p. ej. `/pasarela 150`. Solo carga los que tienes cerca. `fuera` la quita. |
| `/evento empezar [minutos]` · `/evento terminar` | Empieza o acaba un evento de fósil raro (uno por servidor, con haz de luz). |
| `/regenerar <1-15>` | Regenera esa parcela del carril (aviso y te saca del hoyo). |
| `/pala <1-30>` | Te da esa pala. |
| `/base borrar` | Vacía tu base. |
| `/base nivel <1-3>` | Pone tu base de ese tamaño (1 = normal, 2 = grande, 3 = enorme) sin pagar. |
| `/objetos` | Te da la alfombra mágica, 10 trampas y 10 poderes de hielo. |
| `/velocidad <cantidad>` | Te da velocidad (la estadística): `/velocidad 100k`, `/velocidad 2.5m`. |
| `/tierra <cantidad>` | Te da tierra para la máquina: `/tierra 5000`, `/tierra 2m`. |
| `/dinero <cantidad>` | Te da monedas: `/dinero 5000`, `/dinero 2.5m`, `/dinero 1b`, `/dinero 3t`. |
| `/finalizar` · `/finalizar ya` | Hace como si TÚ encontraras el Robux dorado (no guarda nada: `GoldHunt.finish`, sin la reclamación del DataStore). Con la cinemática del ganador, o `ya` sin ella (como en un servidor que arranca después). El terreno dorado queda cerrado hasta el próximo Play. |
| `/dorado <n>` | Te da n fósiles dorados sin abrir. Desde el 25/11 no hay mochila: aparecen a tu lado cuando estás en el terreno dorado, como mucho 3 a la vez en el suelo. ⚠️ Para entrar hace falta la Pala 30 (`Request:InvokeServer("Debug", "level", 30)`); si no, te echa a la plaza y el fósil no sale. |
| `/dorado gana` | El próximo fósil dorado que abras lleva el Robux dorado (en Studio no se guarda nada: el DataStore está apagado). |
| `/dorado fosil` | Tu próxima palada en el terreno dorado saca un fósil dorado. |
| `/dorado completa` · `/dorado completaticket` | Te deja con las piezas 1-4 de la Pala Robux (y sin la pala) o del ticket dorado: el próximo fósil dorado que abras trae la 5 y ves la animación de juntarlas. También `Request:InvokeServer("Debug", "gold", "completa"/"completaticket")`. |
| `/dorado pala` · `/dorado ticket` | El próximo fósil dorado que abras lleva una pieza (al azar) de la Pala Robux o del ticket dorado. También `Request:InvokeServer("Debug", "gold", "pala"/"ticket")`. |
| `/palarobux` | Te pone en la mano la **Pala Robux** de prueba (solo cambia el aspecto: cavas con la fuerza de tu nivel). `/palarobux no` te devuelve tu pala normal. |
| `/tutorial` | Empieza el tutorial otra vez desde el paso 1. |

**Tutorial en Studio:** en Studio no se carga el guardado, así que cada Play eres un jugador nuevo y sale el tutorial. Para no verlo mientras pruebas otras cosas, pon el atributo `NoTutorial` = true en `Workspace` (en Edit), o pulsa «Saltar tutorial» dos veces.

## Desde un script (`Request:InvokeServer("Debug", ...)`, solo Studio)
`"coins", n` · `"level", n` · `"fossil", id` (a las manos) · `"fossilBase", id` · `Request:InvokeServer("PlaceFossil")` deja el que llevas · `Request:InvokeServer("DropFossil")` lo suelta en el suelo (como el botón o la G) · `"UpgradeTread", "cash"|"robux"` · `"BuyTrail"` · `"openAll"` · `"clearBase"` · `"event", true|false` · `"regen", n` · `"resetDaily"` · `"gold", n` (n fósiles dorados) · `"gold", "gana"` · `"gold", "fosil"` · `Request:InvokeServer("OpenGold")` abre uno de la mochila.

- `Request:InvokeServer("Debug", "tickets", n)`: te deja con n Tickets Dorados, para probar la Ruleta Dorada de la explanada. Para girar sin la ventana: `Request:InvokeServer("SpinGoldWheel", "GoldWheelW")` (o `"GoldWheelE"`), que devuelve `{ok, idx, t0, dur}`. Para forzar el próximo premio: `Request:InvokeServer("Debug", "goldWheelNext", i)`, donde i es 1 = 2 Tickets, 2 = Evento, 3 = Estela y 4 = Mítico.
- `Request:InvokeServer("Debug", "trail", n)`: te da la estela n (1-21, también la 21 Robux Dorado, que es exclusiva) y te la pone. Sirve para ver todas las estelas seguidas: un desfile de una en una con su icono y una carrera de lado a lado en el lobby (z = -360, x de -36 a 36) tarda unos 2 min.
- La tecla **E** sube de pala en Studio (`DebugLevelKey`), salvo si sale un aviso de «pulsa E».
- Para probar los golpes y robar fósiles: en Studio, pestaña **Prueba**, elige **2 jugadores** y dale a **Iniciar**.
- Las parcelas del carril empiezan en z = −520; centro de la parcela N: `Config.plotCenter(n)` (z = −632 − 168·(N−1)). El terreno dorado va de z −3124 a −3540 (x ±208); el portón está en z −3120 y fuera, en la plaza, en (0, 21, −3100) (desde el 30/11).

## Mejoras del terreno dorado (25/11)
- `Request:InvokeServer("Debug", "level", 30)` y después `Request:InvokeServer("BuyRobux", "GoldDynamite3")` (o `GoldBarrel`, `GoldChain`, `GoldDrill`): en Studio la compra se simula y la herramienta sale en la barra.
- Para usarla desde un script del cliente: `hum:EquipTool(t); t:Activate()` (sí llega al servidor). Teletransporta al jugador **por encima** del suelo (con un rayo): si queda dentro del terreno, cae al vacío.
- Comprobar: `workspace.GoldCharges` (cargas con mecha), el cráter y `workspace.GoldFossils`; el taladro, el atributo `GoldDrillUntil` y el contador del HUD.

## Trucos (para Claude con el MCP de Roblox Studio)
- El `studio_id` cambia en cada sesión: primero `list_roblox_studios`.
- No se puede editar en modo Edit mientras está en Play: para el Play primero.
- `user_mouse_input` con `mouseButtonUp` no dispara `Tool.Deactivated`, y la pala sigue cavando sola. Para probar mantener y soltar el clic, usa `tool:Activate()` y `tool:Deactivate()` en el cliente. Para cavar de verdad, un `mouseButtonDown` apuntando al suelo sí funciona.
- `execute_luau` restablece la cámara: para fijar una cámara de prueba usa `BindToRenderStep`.
- **Cámara fija tras las pruebas (30/11):** si mientras dura un `execute_luau` del cliente el juego cambia la cámara (por ejemplo, al acabar la cinemática de entrada, que la pone en `Custom`), el MCP la devuelve a `Scriptable`, y el jugador ya no puede moverla. Para que no pase, no esperes dentro de un `execute_luau` mientras dura la intro. Para arreglarlo, deja la cámara en `Custom` con `task.delay(1, ...)`, para que se aplique después de que acabe el `execute_luau`. **`screen_capture` con `camera_position` en Play también deja la cámara en `Scriptable`**: después, vuelve a ponerla en `Custom` (con `task.delay`). Además, Shift+P en Studio enciende y apaga la cámara libre (`Freecam`), que también deja la cámara quieta.
- Llevando un fósil encima, la E no abre los avisos (`ProximityPrompt`): en Studio sube de pala (`DebugLevelKey`). Suelta antes el fósil con G.
- **Devolver la cámara al jugador:** poner `CameraType = Custom` desde `execute_luau` no sirve. Al acabar, la herramienta la deja otra vez en `Scriptable` y el jugador no puede mover la cámara. Hay que crear un `LocalScript` en `PlayerGui` que ponga `CameraType = Custom` y `CameraSubject = Humanoid` (como `ArreglarCamara` del 25/11).
- Los clics virtuales no activan ClickDetectors ni `Tool.Activated`: usa `tool:Activate()`.
- Para escribir en el chat: `user_keyboard_input` con Slash, espera unos 600 ms, el texto y Return (`SendAsync` se queda colgado).
- Un `require()` de un módulo del servidor desde `execute_luau` crea **otra copia** del módulo: para probar, usa los remotes o los comandos.
- **Cambiar los datos de un jugador en un Play ya empezado (sin comando de prueba):** desde `execute_luau` en `Server`, crear un `Script` temporal en `ServerScriptService` con el código en `Source`. Ese script sí usa los módulos de verdad (`require(DS.Data).get(player)`) y se puede borrar solo con `script:Destroy()`. Ejemplo (02/12): poner la cinta a nivel 1 con `p.training.tread = 1`, `Data.publish` y `Training.refresh`. En Play, `script_read`/`script_grep` no ven los scripts del servidor: se lee su `.Source` con `execute_luau` en `Server`.
- Las capturas de pantalla pueden llegar con varios segundos de retraso.
- Si una `screen_capture` con `camera_position` falla (timeout), la cámara de Studio puede quedarse en `Scriptable` y **no se puede mover**. Arreglo (barra de comandos o `execute_luau` en Edit): `workspace.CurrentCamera.CameraType = Enum.CameraType.Fixed`. Cada persona tiene su propia cámara: hay que hacerlo en cada Studio.
- **Iconos de la Creator Store:** un `ImageLabel` no carga el id del decal, necesita el id de la imagen. Para sacarlo: `InsertService:LoadAsset(idDelDecal)` en el servidor del Play y leer `Decal.Texture` (con `insert_asset` en Edit sale el mismo id del decal, que no sirve). Comprueba que carga con `ContentProvider:PreloadAsync` (estado `Success`).
- No cambies `RightGrip.Part0` de una herramienta: Roblox la suelta y se cae del mundo.
- Un Highlight `AlwaysOnTop` tapa las partículas que hay delante del modelo.
- El Bloom del juego quema de blanco los Neon claros y el `Fire` de Roblox: usa partículas y colores menos intensos.
- **Edit cachea los `require`:** tras editar un módulo, `require` desde `execute_luau` en Edit devuelve la versión vieja. Para probar en Edit, clona el módulo (y los que usa) o prueba en Play.
- Para rehacer una parcela del carril: `require(game.ServerStorage.LaneKit).buildPlot(n)` (en Edit; con clones si has cambiado `LaneKit`/`LaneThemes`).
- En el chat, la primera vez puede no coger el foco: si el comando no hace nada, repítelo.
- Si la pala cuelga de la mano en vez de ir cogida con las dos: mira si hay más de una `RightGrip` en `RightHand` (pasa si al jugador se le da la pala dos veces).
- Los materiales de terreno válidos son pocos (Grass, Ground, Mud, Sand, Sandstone, Rock, Slate, Basalt, Ice, Glacier, Snow, Salt, Limestone, Cobblestone, Brick, Concrete, Pavement, Asphalt, CrackedLava, LeafyGrass, WoodPlanks): `Granite`, `Marble`, etc. son de piezas y en el terreno dan «Invalid terrain material».
- Con StreamingEnabled el cliente no tiene las piezas lejanas: para leer algo de una parcela lejana desde una prueba, hazlo en el `Server` o teletranspórtate antes. Tras un teletransporte largo espera 2-3 s antes de pedir algo al servidor que dependa de la posición.
- **Probar la apertura de un fósil dorado sin el servidor:** un `LocalScript` metido en `PlayerGui` que haga `require` de un clon de `DiamondClient.GoldOpen`, lo inicie con un `ScreenGui` propio y llame a `play({variant = 1-4, win = true/false, n = 1})` desde su propio bucle (si se llama desde `execute_luau`, la animación se corta al acabar la llamada). Con el atributo del jugador `GoldOpenHold` = true el resultado se queda en pantalla para la captura.
- La tienda se puede abrir desde un script de prueba con `LocalPlayer:SetAttribute("DebugOpenMenu", "Shop:objetos")` (pestañas: palas, velocidad, objetos, vip, monedas), porque los clics simulados del MCP no la abren.
- **Buscar agujeros en el suelo:** rayos hacia abajo **cada 1 stud** (no cada 4: una ranura de 4 studs entre dos filas de baldosas se escapa) y marcar los que no tocan nada o tocan por debajo de y = 12.
- **Probar en móvil:** `StudioDeviceSimulatorService` desde `execute_luau` en Edit: `SetDeviceAsync("iphone_17_pro")` (o `samsung_galaxy_a06`, el más pequeño), **después** `SetOrientationAsync(Enum.ScreenOrientation.LandscapeLeft)` (si no hay dispositivo da error), y luego Play. En Play no se puede cambiar de dispositivo. Al acabar, `StopSimulationAsync()`.
- **Consola y VR en el simulador:** dispositivos `xbox` / `ps5` (activa `GuiService:IsTenFootInterface()`) y `meta_quest_3` (activa `VRService.VREnabled`; la interfaz se ve en un panel flotante que `screen_capture` no enseña: comprobar posiciones con `AbsolutePosition`). En consola y VR no se pone orientación.
- **Panel de admin:** en Studio todos son admin: botón 🛡 de arriba o F2. Desde un script: `Remotes.Admin:InvokeServer("give", userId, "coins", 5000)` (ver acciones en `DiamondServer.Admin`). Cuidado: `ban` funciona de verdad también desde Studio.
- **País sin compras al azar:** atributo de `workspace` `DebugNoPaidRandom` = true antes de dar a Play (o poner `NoPaidRandom` al jugador desde el servidor).
- **Bloqueo del guardado:** `Data._useStore(almacénFalso, "A")` sobre un clon de `Data` (solo Studio) para simular dos servidores con un DataStore en memoria.
- **Límite de peticiones:** 30 seguidas y 12 por segundo; las de más devuelven `{ok = false, limited = true}` (al probar muchas cosas seguidas, espera un poco entre bloques).
