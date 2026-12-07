-- CazaSound 1.0
-- Recognize the song playing on your Mac and open it in your favourite music service.
-- Reconoce la cancion que suena en tu Mac y la abre en tu servicio de musica favorito.

-- ===== AJUSTES / SETTINGS =====
-- Servicio fijo: deja "" para elegir cada vez, o escribe uno de la lista (ej. "Spotify").
-- Fixed service: leave "" to choose each time, or type one from the list (e.g. "Spotify").
property servicioFijo : ""
-- Dominio de Amazon Music de tu pais (music.amazon.es, music.amazon.com, music.amazon.co.uk, music.amazon.de, music.amazon.com.mx ...)
-- Amazon Music domain for your country
property amazonDominio : "music.amazon.es"
-- true = pausar YouTube en Safari / pause YouTube in Safari
property pausarYouTube : true
-- true = silenciar otras webs de Safari (directos) sin cortarlas / mute other Safari tabs (live streams) without stopping them
property silenciarOtras : true
-- ==============================

on run {input, parameters}
	-- 1. Cancion reconocida / recognized song
	set cancion to ""
	try
		set cancion to (item 1 of input) as text
	end try
	if cancion is "" then
		try
			set cancion to the clipboard as text
		end try
	end if
	if cancion is "" then
		display dialog "CazaSound no ha recibido ninguna cancion." buttons {"OK"} default button 1 with title "CazaSound"
		return input
	end if

	-- 2. YouTube en pausa, otras webs en silencio / pause YouTube, mute other tabs
	if application "Safari" is running then
		tell application "Safari"
			repeat with w in windows
				try
					repeat with t in tabs of w
						try
							if (URL of t) contains "youtube.com" then
								if pausarYouTube then do JavaScript "document.querySelectorAll('video,audio').forEach(function(m){m.pause()})" in t
							else
								if silenciarOtras then do JavaScript "document.querySelectorAll('video,audio').forEach(function(m){m.muted=true})" in t
							end if
						end try
					end repeat
				end try
			end repeat
		end tell
	end if

	-- 3. Elegir servicio / choose service
	set servicios to {"Amazon Music", "Spotify", "Apple Music", "YouTube Music", "Deezer", "Tidal", "SoundCloud"}
	set servicio to servicioFijo
	if servicio is "" then
		try
			tell me to activate
		end try
		set eleccion to choose from list servicios with title "CazaSound" with prompt (cancion & return & return & "Donde quieres escucharla? / Where do you want to listen?") default items {item 1 of servicios} OK button name "Escuchar" cancel button name "Cancelar"
		if eleccion is false then return input
		set servicio to item 1 of eleccion
	end if

	-- 4. Abrir la busqueda / open the search
	set q to do shell script "osascript -l JavaScript -e 'function run(a){return encodeURIComponent(a[0])}' " & quoted form of cancion
	if servicio is "Amazon Music" then
		my abrir("https://" & amazonDominio & "/search/" & q, "Amazon Music")
	else if servicio is "Spotify" then
		try
			do shell script "open -Ra Spotify"
			do shell script "open " & quoted form of ("spotify:search:" & q)
		on error
			my abrir("https://open.spotify.com/search/" & q, "")
		end try
	else if servicio is "Apple Music" then
		my abrir("https://music.apple.com/search?term=" & q, "")
	else if servicio is "YouTube Music" then
		my abrir("https://music.youtube.com/search?q=" & q, "")
	else if servicio is "Deezer" then
		my abrir("https://www.deezer.com/search/" & q, "")
	else if servicio is "Tidal" then
		my abrir("https://listen.tidal.com/search?q=" & q, "")
	else if servicio is "SoundCloud" then
		my abrir("https://soundcloud.com/search?q=" & q, "")
	end if
	return input
end run

-- Abre la direccion en la app indicada si existe; si no, en el navegador
-- Opens the address in the given app if installed; otherwise in the browser
on abrir(direccion, nombreApp)
	if nombreApp is not "" then
		try
			do shell script "open -Ra " & quoted form of nombreApp
			do shell script "open -a " & quoted form of nombreApp & " " & quoted form of direccion
			return
		end try
	end if
	do shell script "open " & quoted form of direccion
end abrir
