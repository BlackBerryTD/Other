extends RefCounted

# Generated from build_meridian_pixels.py. Each part stores x, y, z and palette index.
const MODELS := {
	&"Fighter": {
		"rig": Vector3i(44, 6, 3),
		"palette": ["242731", "3e302e", "44454e", "454557", "485862", "52566c", "5d4338", "7c8790", "83849a", "88604a", "914d44", "91b7c0", "a3adb0", "a68757", "a9a9bb", "add7d9", "b87754", "d0ad70"],
		"parts": {
			&"left_leg": [976,
				"eNoV0juO40AQREGA11JlFkl3v7Mj6f5H2ZBRVj8jA+hHfxyP/nS/3G/3x/11X+6f+3ZP93Lv47Ha1a52tatd7WpXu9rVrvbUntpTe2pP" +
				"7ak9taf21J7aU3vZcekv/aW/9Jf+0l/6S3/pL/2lv3W37tbdult36+7vY3iGZ3iGZ3iGZ3imn/ene7n3MTzDMzzDMzzDMzzDMzzDMzzD" +
				"MzzDMzzDMzzDMzzDMzzDMyzDMizDMizDMizDMizDMixza3mGZ3iGZ3iGZz6e+3mEKUxhClOYwhSmMKWf5uXeR5jCFKYwhSlMYQpTmMIU" +
				"pjCFKUxhClOYwhSmMIUpTGEKU5jCFKYwhSlMYQpTmMIUpjCFKUxhClOYwlR/r1zlKle5ylWucpWr/XQv9z7KVa5ylatc5SpXucpVrnKV" +
				"q1zlKle5ylWucpWrXOWqv1e2spWtbGUrW9nKVrayla1c5SpXucpVrnIty7Isy7Isy7Isy9q/9q/9a//av/av/buf9+exdq/da/favXav" +
				"3Wv32r12r51r59q5dq6da+fa+R/j+8WV"],
			&"left_boot": [968,
				"eNoV0luupDAQRMH5QrproiptA/3e/34m+Eg1bR0BIbFn/tuztj2HnXbZw572srd97LvtY5p2aId2aId2aId2aId23O1v26d+6qd+6qd+" +
				"6qd+6qd+6qd+6pd+6Zd+6Zd+6Zd+6Zd+6Zf+0B7aQ3toj/fffnz+9pPndH46P8+tMm3ZYff/yx72tJe97WNf+23FWIzFWIzFWIzFWIzF" +
				"WIzFWIzFWIzFWIzFWIzFWIzFWIzFWIzFWIzFWIzFWIzFWIzFWIzFWEvPWZzFWZzFWZx1Oucszrqdl+vr2Jq3eTv39WmXPexpL3vbx772" +
				"25q3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eeP7DW9y" +
				"X5922cOe9rK3fey7hTWsYQ1rWMMa1rCGNawZd/vbwhrWsIY1rGENa1jDGtawhjWsYQ1rWMMa1rCGNaxhDWs4wxnOcIYznPH9hjOc4Rze" +
				"d3jf4T3GvH+decbwjOEZwz2Ge/wH3fq8jg=="],
			&"left_arm": [840,
				"eNoVzkFu3EAMBMCjgMD/2WFzopHkZzix197//8GlAwFRPWDXY//aHvvTfJuf7bHsy77sy37YD/thP+yn/bSf9tN++b6+t/H3yzzN/f2z" +
				"jf3jz9j/mf/m0y7XM/SM/c5f21jyJV9yvUPv0Dv0jiU/ZIeMYTAMhsEwDtkpO2U8g2fwDJ5xyi7/uMbtuvx7f74VX/EVX/EVX/EVX/EV" +
				"X/EVX+13/tqKr/iKr/iKr/iKr/iKr/iKr/iKr/iKr/iKr/iKr/iKr/jqcveSX59GzlqsxVqsYQ1rWMMa1rCGNaxhDWtYs9/5a8vyhje8" +
				"4Q1veMMb3vDmkDOHOcxhDnOYw5xTzh3ucIc73OEOd7jDHe5whzvc4Q53czd3czd3czd3czd3czd3c/d+56+tuZu7uZu7uZu7uZu7ufvw" +
				"hr3Zm73Zm73Zm73Z+/SGv/mbv/mbv/mbv/mbuZmbuZmbeTJNpsk0mab+qX/qn/qnrqlr6pq6prvT3enudHe6N937BXbWuDI="],
			&"left_forearm": [980,
				"eNoV00lu6mAQRWG9iZEYPdaSBFeVjbAtmVk6GtMk+19HPgZXoOsq6Rzpr5f5uHmZT3Jev8wXv8vmdf6SbzmuX+eTnOUii1z1t83b/CGf" +
				"8rV+m7/lKCc5y0UWucpN7uYem+38Lh/r7fwpX/ItRzmttvNZLv4vcpWb3OWx3h58P5xX7f7atPub3OXRtMMiukE36IZn99O0o37Uj/pR" +
				"P+pH/aSbdJNu0s3v6xZPi6fF0+Jp5+OqxdPiaeeLLLqr3OQuj3V7MIOpfTIdLqvYL01gC2yBLbDF/qeJ4fwvhosschXfcQbOGJ7ff5sY" +
				"zYxmRjOjGcyBOTAH5hjNTGYmM5OZyQyHmO7/g0NMZngEj+ARPIJH8AgewSN4BI/gETyCR/AIHsEjeASP5JE8kkfySB7JI3kkj+SRPJJH" +
				"8kgeOTy//zbJI3kkj+SRPJJH8kgeySN5JI/kkTySR/JIHskjeSSP5JE8kkd6H8kjeaT3kTySR/JIHskjOSSHwl7YC3thL8yFubyRwlyY" +
				"a3j2P03hLbyFt7yVwlt4C2/hLZyFs7yZwlk4C2d5w4WxMBbGwlgYy9svb78wFsbCWBgLY2Hs3EvnXjo7nZ3OTmens9PZ6ex0djo7nXvp" +
				"3EvvDnt32JvtzfZme7O92d4d9u5w53537nfn28797tzvH0cDz8Y="],
			&"right_leg": [1104,
				"eNoV0juO5EAMREFAB2uJSdLa+U/33P8oGzJoVRovgLoe78f1+HCf7st9ux/3e1znm/N+ej+9n95P76f3835/Htdlc9lcNpfNZXPZXDaX" +
				"zWVT3st7eS/v5b281+9Rj3/uzb27D/fpvty3+3H35ule7u8oTaWpNJWm0lSaSlNpKk112p622kpbaSttpa20lbbSVtrqsr1sS0fZay2t" +
				"pbW0ltbSWndr2Zd92ccudrGLXexil98jPOEJT3jCE57w5HG/P93L/R3hCU94whOe8IQnPOEJT3jCE57whCc84QlPeMITnvCEJSxhCUtY" +
				"whKWsIQlLGFJbHnCE57whCc8uT15Hs3UTM3UTM3UTM3UTP24Ny/3dzRTMzVTMzVTMzVTMzVTMzVTMzVTMzVTMzVTMzVTMzVTMzVTMzVT" +
				"MzVTMzVTMzVTMzVTMzVTMzVTMzVTMzVTM42/N1zDNVzDNVzDNVzDNY9793J/x3AN13AN13AN13AN13AN13AN13AN13AN13AN13AN13AN" +
				"1/h7wzZswzZswzZswzZswzZswzZcwzVcwzVcwzVcy7Isy7Isy7Isy7L6V//qX/2rf/Wv/j3v9+exulf36l7dq3t1r+7VvbpX5+pcnatz" +
				"da7O1fkfUMnlfQ=="],
			&"right_boot": [1008,
				"eNoV0sut5DAQA8A9GXhJjSWyPd/889nygVBbICQV4HXuY5051rKue+2xtnmbtznm5NiP9W8/tvWeKyOXPOUlb/nI99jnEl3n7lP31D11" +
				"T91T99Q9dc+7+zv20nf/dv92/176S3/pL/2lv/SX/tLf+t64vXF74976W3/rb/2tv/W3fnQZ9m2Ibt5/O5+/XZ7ar/32yGPJlsj9PXLJ" +
				"U17ylo985XeEMYxhDGMYwxjGMIYxjGEMYxjDGMYwhjGMYQxjGMMYxjCGMYxhDGMYwxjGMIYxjGHM1ucMZzjDGc5wpvY5w5nbOebJUd7y" +
				"9nHPlZFLnvKSt3zkK7+jvOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve" +
				"8pZ3/L/DO497roxc8pSXvOUj32NYh3VYh3VYh3VYh3VYh3XOu/s7hnVYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3U4h3M4" +
				"h3M4h3P8v8M5nMN5ee/lvZd3XOte7bnjcsfljssZlzP+A94oyg0="],
			&"right_arm": [840,
				"eNoVzkFu3EAMBMCjgCBfikbSDpvzB9vrtff/f0jpQEAUG9P12L+3x/4yP+Z3ewz7sA/7sB/2w37YD/tpP+2n/bRfvq+fbf77Ni9zf/9u" +
				"c//4M/dP82Wednc9U8/c7/t7m0NmyAyZIaN76p66p+45ZA6ZQ+aQOWR4Js/kmTzzkDllTplT5pRhnIyTcTLOU+byj3Xe1su/x+tvMRdz" +
				"MRdzMRdzMRdzMRdzMdd+399bMRdzMRdzMRdzMRdzMRdv8RZv8RZv8RZv8RZrsRZrsRZrsRZrsdblfrlfT+POXdzFXdzhDne4wx3ucIc7" +
				"3OEOd7iz3/f3FuYwhznMYQ5zmMMc3vCGN7zhDW94wxrWsIY1rGENa1jDGtawhjWsYQ1rszZrszZrszZrszZrszZrs/Z+399bszZrszZr" +
				"szZrszZrszZrszZrszZrszZrszZrszZrszZr8zVf8zVf8y39S//Sv/QvfUvf0rf0LR1Lx9KxdCzvLu8u7y7vLu8t7/0Hg07B+A=="],
			&"right_forearm": [456,
				"eNoV0LuNQzEMRUE4UbwdWRLweFmA1//+6/C8gAkPgQF4XB/juD7Ny7zHMf8vx7wb+2k/7ee5/4xj3S7H0pe+9KUvfelL39rWtra1re33" +
				"qOvdPMzTvMy5+4yat0vxilfzYXRe8Wqe/TuKWcxi1nLDLGYxi1nLzXbDLnZtN+zar7867f0Z4Ycffvjhhx9++OGHH3744Wee/TvCDz/8" +
				"8MMPP/zwww8//PDDDz/88MNvdrOb3exmNrP9uJnN7Hnu3fKa17z24+Y1r3nNa05z2o+b05zm/ABLnGVc"],
			&"torso": [2744,
				"eNoV1ltu5EYSBVAYULeAgj+61yNmvJJawdjWWyrZ+9/DnPoIkKy8BCMOEiw+xPPlIV7U6+Uhn5TrdJ2uy3W5Ltflup2383Y+r/cP86be" +
				"7x7mw/Hz/lh//3Gsf9Tz5Vgv6lW9qXf1oT4vRzwp6555eOYR1sN6WA/rejj0cOjh0MOR1tN6Wk/rejr0dOjp0NNR1st6WS/rbV2fhz4P" +
				"fR5tva239bY+ehw9ztP9MXIjN3IjN3IjN7fc192xZbfsfr4/9ovrV8c39e78w9HM++v3Wn9dltmX2dd6cv6sXtSrelPv6kN9qq/LYrAY" +
				"LAaLwWKwGCwGi8GKW+Z6WSwWi8VisVgsFovFYrFYKZe33PdlcVlcFpfFZXFZXBaXxWWVbMmWLKPFaDFajBajxWgxWoxWy7Ysq8Vqjfw8" +
				"/1zzouRZLVaL1WK1Rn6u94vX4rX2k/Nn9XK3mC1mi9litpit/XW3zuffsf53CXbBLtgFu2AX7IJdsAt2wS7YBbtgF+yCXbALdsEu2AW7" +
				"iFvmegl2wS7YBbtgF+yCXbALdpHXH5Hf6t8fwS/4Bb/gF/yCX/ALfsEvSr7kS55hMAyGwTAYBsNgGAyDYbR8y/ct/9+PGLMyDabBNOy/" +
				"sP9iXn/GvCn3Mw2mwTSYBtNgGkyDaTANpsE0mAbTYBpMk2fyTJ7JM3kmz+SZPJNn8kyeyTN5ZsiHfMizTbbJNtkm22SbbJNtxi1/Vd+X" +
				"TPekezgn5+ScnJNzck7OyTk5J+fknJyz3Ffu4528k3fyTt7JO3kn7+SdvJN38s7WZ7u33cs+2Sf7ZJ/sk32yT/bJPtkn+2Sf3JN7ck/u" +
				"Oc+/knvay2kv57z/zPlQ7uWec/0zuSf33E/On9XLXe5Xxzf17vzD8VN93RX34l7ci3txL+7FvbgX9+Je3It7cS/uxb24F/fiXtyLe3Ev" +
				"7sW9uFfc8lf1fSnuxb24F/fiXtyLe3Ev7sW9uBf34l7ci3txL+7FvbgX9+Je3It7cS/uxb24F/fiXtyLe3Ev7sW9uBf34l7ci3txL+7F" +
				"vbgX9+Je3It72e/FvbjXvP0q+73s95rPnzVf6vpncS/uxb24F/fiXtyLe3Ev7nVzP//+Xec/v5t/82/+zb/5N//m3/ybf/Nv/s2/+Tfz" +
				"Zt7Mm3kzb+bNvJl33DLXS3Nuzs25OTfn5tycm3Nzbs7NuTk33+bbfJtv822+zbf5Nt/m23ybbzNtps20mTbTZtpMm2kzbabNtPuW/+9H" +
				"c22uzbW5Ntfm2lzbfm6uzbXt57afm2tzba7Ntbk21+baXJtrc22uzbW5NtdhOkyH6TAdpsN0mA7TYTpMh+kwHabDdJgO02E6TIfpMJ24" +
				"Za6XYTpMh+kwHabDdJgO02E6ect9X4bn8Byew3N4Ds/hOTyH5/hfG/9rw3JYDsthOSyH5bAclsNy/K8Nu2E37IbdsBt2w27YDbuZz1/D" +
				"bryDh92wG+/g8Q4eduMdPN7Bw268g8c7eNhtXpvXZrVZbVab1Wa1WW1Wm9PmtDltTpvT5rQ5bU6bz+az+Ww+m8/ms/lsPpvJZrKZbCab" +
				"yWaymWwmm8PmsDlsDpvD5rA5bA7b/Nv82zfQNv82/zb/Nv82/zb/nlvOPGbfZt/m3ube5t7m3ube5t7m3v7LT/Oc5jnNc+r/1P+p/1P/" +
				"p35P/Z76PfV79tP9qb9Tf6f+znm+P+fl7vRNefqmPH1Tnr4pT9+Uj5736HmPnvfoeY/79tvX3f8BcA5gAA=="],
			&"head": [1436,
				"eNoV1FtuIkkQBdCREBKSpen9mMp4VRUbmbYB9/7/5/RHygXxyHtsw2e+bp/5dn5un+W5PJfn9tye++d2z6fzct6O1+W13rveu957e92v" +
				"613/Xf8Wr8sW78uW37fN7GZ2M7uZ3cp75jfzm/nN/Nbes2Nz52bHZsda78taP86fy4qv24pv5+m8vFYLtVDL37eV6u5a7lruWu5aqZ7q" +
				"pV7q7l3uXe5d7l2lXuqt5v7Vz+ty/3L/arVWm9dHrK9brG/n6byc9yXkCrkift9CtpAtZItQly1kC9ki/7uFfCFfyBfyhXyReuQL+aL0" +
				"yBgyhowhY8gYpUfGkDFaXc6QM/yeQs5odTlDzhi1URu1ef2KeV9j1Pbvj9ifH8mQDMmQDMmQDMmQDMmQDMmQDMmQDMmQDMmQDMmQDMmQ" +
				"DMmQDMmQDMmQDMmQDMmQDMmQrYcjOZIjOZIjOZIjOXLU5+uaLMmS8/on5+2n+u69/XkrlmKp9ff55bwvxVIsxVIsxVIsxVIsxVIsxVIs" +
				"xVIsxVIsxVIsxVIsxVIsxVIsxVIsxVIsxVIsxVIsxVIsxVIsxVIsxVIsxVKjzlIstX9fa3/+2yzN0izN0izN0izN0izN0izN0izN0izN" +
				"0izN0izN0izN0izN0izN0izN0izN0izN0izN0RzN0RzN0RzN0Rztf6sZmqH9PZqhGUbWWX9//rmMnCPnyDlyjpwj58g5Mo6MI+PIODKO" +
				"jCPjyDjyjXwj38g38o18I9/IN7KNbCPb9OvX9Ps6so1sMz8fu++D3X27/bv9u/27z/9u/27nbudu5+4zv9uz+5zvjLvP+T7m5s/lsOOw" +
				"47DjsOOw47Dj8H112HHYcdhx2HH4vjrsOeQ57DnsOXxfneZOc6e509xp5jRzmjnNnPpP35Gn/lP/Q+9D70PvQ99D30Pfw86Hnoee/wFx" +
				"jU1X"],
			&"weapon": [148,
				"eNodzEkWQDAQANGdbORW/WgziZAB9z+GYvGXVY2stv1tphUHjx0BB05EJGQUXLiNylCpjJgwY8FqlZeKq1U8dgQcOBGRkFFw4Xs9dUfb" +
				"4wXOLSHN"],
		},
	},
	&"Rogue": {
		"rig": Vector3i(44, 6, 3),
		"palette": ["242731", "283b4b", "3e302e", "405969", "444258", "52566c", "5d4338", "78888c", "7c8790", "83849a", "88604a", "91b7c0", "a68757", "a9a9bb", "add7d9", "d0ad70"],
		"parts": {
			&"left_leg": [976,
				"eNoV0juS40AQQ0GHt1IBRdLd7+xIuv9RNmWU1c9ARvSjP45Hf7pf7rf74/66L/fPfbune7n38Vjtale72tWudrWrXe1qV3tqT+2pPbWn" +
				"9tSe2lN7ak/tqb3suPSX/tJf+kt/6S/9pb/0l/7S37pbd+tu3a27dff3MTzDMzzDMzzDMzzTz/vTvdz7GJ7hGZ7hGZ7hGZ7hGZ7hGZ7h" +
				"GZ7hGZ7hGZ7hGZ7hGZ7hGZZhGZZhGZZhGZZhGZZhGZa5tTzDMzzDMzzDMx/P/TzCFKYwhSlMYQpTmNJP83LvI0xhClOYwhSmMIUpTGEK" +
				"U5jCFKYwhSlMYQpTmMIUpjCFKUxhClOYwhSmMIUpTGEKU5jCFKYwhSlMYaq/V65ylatc5SpXucrVfrqXex/lKle5ylWucpWrXOUqV7nK" +
				"Va5ylatc5SpXucpVrnLV3ytb2cpWtrKVrWxlK1vZylaucpWrXOUqV7mWZVmWZVmWZVmWZe1f+9f+tX/tX/vX/t3P+/NYu9futXvtXrvX" +
				"7rV77V671861c+1cO9fOtXPt/A+Ej8d9"],
			&"left_boot": [968,
				"eNoV0kuupDAQRNEeMXhbIjNsA/Xf/376MAgVZV0BR2LP/LdnbXsOO+2yhz3tZW/72HfbxzTt0A7t0A7t0A7t0A7tuNvftk/91E/91E/9" +
				"1E/91E/91E/91C/90i/90i/90i/90i/90i/9oT20h/bQHu+//fj87SfP6fx0fp5bZdqyw+7/lz3saS9728e+9tuKsRiLsRiLsRiLsRiL" +
				"sRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsZaesziLsziLszjrdM5ZnHU7L9fXsTVv83bu69Mue9jTXva2j33t" +
				"tzVv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv88b3G97k" +
				"vj7tsoc97WVv+9h3C2tYwxrWsIY1rGENa1gz7va3hTWsYQ1rWMMa1rCGNaxhDWtYwxrWsIY1rGENa1jDGtZwhjOc4QxnOOP7DWc4wzm8" +
				"7/C+w3uMef8684zhGcMzhnsM9/gP6tK8lg=="],
			&"left_arm": [440,
				"eNoVzsuNxDAMBNGDkjKbgCU5jf3Zk38Q+3zgpQhU9XF+jeP8dj/u1/25exwTm9jEJjZf9oxjYQtb2MIWtrGNbWzfoziLsziLszjrfPkz" +
				"ird4i7d4i7fmyz+juIu7uIu7uGvh/MVf/PX6N37xXPiFX/h1j+hGN7rRjW7Olz8j00872tGOdrQz399nZPnpRz/60Y9+9LP9bIgNsSE2" +
				"xIbYEBtiQ2yIDW1D29A2tA1tQ9vQ+q3f+q3f+j1f/oxefvqt3/qt3/qt39tPv/Vbv/Vb/x/BCV3q"],
			&"left_forearm": [500,
				"eNoV0T1ugjEQBFApxZcU3IedbbAtyvyiBELg/ufIo5hmvNp9kveHy7Y//MpV/rb9OItu6IZuPLrbtp/6qZ/6qZ/6qV+6pVu6pTuednU4" +
				"b2Vv2Vv2lr11uG01vp9q/MhZLuLdjXKjxuP9vtU0M81MM9OMe+VeuVfu1TSzzCwzy8wy436t63O5X8vM8fWljm/yLh/yKV9y2oUtbGEL" +
				"W9jCFrawhS1sYQtb2DIe7/ctbGELW9jCFrawhS1sYQtb2MIWtrCFLWxhC1vYwha2sIWtuZqruZqreZqn/UfzNE+PR3/bmqVZmqX9S7M0" +
				"S7M0SzM0Q/ufZmiGZmh3/gEkpWh1"],
			&"right_leg": [1104,
				"eNoV0juS40AMREGH5xKJAmDt/Eea+x9lkwasLuNlRF+P9+N6fLhP9+W+3Y/7Pa7zzXk/vZ/eT++n99P7eb8/j+uyuWwum8vmsrlsLpvL" +
				"5rIp7+W9vJf38l7e6/eoxz/35t7dh/t0X+7b/bh783Qv93eUptJUmkpTaSpNpak0laY6bU9bbaWttJW20lbaSltpK2112V62paPstZbW" +
				"0lpaS2tprbu17Mu+7GMXu9jFLnaxy+8RnvCEJzzhCU948rjfn+7l/o7whCc84QlPeMITnvCEJzzhCU94whOe8IQnPOEJT3jCEpawhCUs" +
				"YQlLWMISlrAktjzhCU94whOe3J48j2ZqpmZqpmZqpmZqpn7cm5f7O5qpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqp" +
				"mZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmcbfG67hGq7hGq7hGq7hmse9e7m/Y7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iG" +
				"a/y9YRu2YRu2YRu2YRu2YRu2YRuu4Rqu4Rqu4RquZVmWZVmWZVmWZVn9q3/1r/7Vv/pX/573+/NY3at7da/u1b26V/fqXt2rc3WuztW5" +
				"Olfn6vwP9R3npQ=="],
			&"right_boot": [1008,
				"eNoV0juu5DAQA8CNHLxDjSWyPd/732fLAaG2QEgqwOvcxzpzrGVd99pjbfM2b3PMybEf699+bOs9V0YuecpL3vKR77HPJbrO3afuqXvq" +
				"nrqn7ql76p5393fspe/+7f7t/r30l/7SX/pLf+kv/aW/9b1xe+P2xr31t/7W3/pbf+tv/egy7NsQ3bz/dj5/uzy1X/vtkceSLZH7e+SS" +
				"p7zkLR/5yu8IYxjDGMYwhjGMYQxjGMMYxjCGMYxhDGMYwxjGMIYxjGEMYxjDGMYwhjGMYQxjGMOYrc8ZznCGM5zhTO1zhjO3c8yTo7zl" +
				"7eOeKyOXPOUlb/nIV35Hectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre8" +
				"5S3v+H+Hdx73XBm55CkvectHvsewDuuwDuuwDuuwDuuwDuucd/d3DOuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDutwDudw" +
				"DudwDuf4f4dzOIfz8t7Ley/vuNa92nPH5Y7LHZczLmf8B+sAyhU="],
			&"right_arm": [440,
				"eNoVzrmVxDAMREGDeYmUntAIYi9p8g9iiwac/kbhPr7GfXy7H/fr/twz7mmf9mmf9mmfe3/HvbSlLW1pS1va0k7t1E7t1E7tfEZxilOc" +
				"4hSnjr2/o1jFKlaxilWsmrt9RrGKVaxiFatYtTRWsYpVrNrWqV32y37ZL/v1jPghfogf4of4Icfe3xF++OGHH37m3j8j7LDDDjvssMMN" +
				"N9xwww033HDDDbe5zW1uc5vb3GY2s5nN7Lm3dzSvec1rXvOa1axmNesfFWxjAA=="],
			&"right_forearm": [520,
				"eNoV0TluAzEQBEBAwdqB/iSS0E5P4FOQT/n/73Ap6IQ9QBfA/fS17adv+ZHfbR8fh318ivfhfXgf9/fbts/rYZ/6qZ/6qZ/6qZ/6pVu6" +
				"pVu6pVu68+VYp8+tbJWtslW26nTbalwPZbNs1vgSvc2yWePe/21lt+yW3Zpu7Jbdslt2a7pZbuyX/Vpu7Nf6eSj7tdycnx7r/Cwv8ipv" +
				"8i6XY9jCFrawhS1sYQtb2MIWtrCFLePe/21hC1vYwha2sIUtbGELW9jCFrawhS1sYQtb2MIWtrCFLWzN1VzN1VzN0zztf5qneXrc329b" +
				"szRLs7T/aZZmaZZmaYZmaP/TDM3QDG3nH3Vsc5U="],
			&"torso": [2244,
				"eNoV1Ftu20gQQFEgRJzPLCjqejV3MJP4bcuT/e9hDj8KIOGi1PeI8K94On7Fs3k5fuWjcZ/u0325L/flvty363bdL8dt/f52W3/Mk+vn" +
				"4xaPxnVc1/4er+bNvJsP83ncfP7N5998/s3n39JO2kk7aSevnftx870333vzvTffeyt7Za/slb2yV/banjPdnOl2nanttb221/ba3jjn" +
				"OOfYG3tjb+yNvbE39rad/efbWv8eS8fSsXQsHUvH0rF0LB1Lx4r7sbQsLUvL0rK0LC1Ly9KytKy89r6OpWfpWXqWnqVn6Vl6lp6lZ+lZ" +
				"ZVfT0rQ0LU1L09K0NC1NS9Nqu7qWrjX25+lhzbOxr21pW9qWtjX29S19sf45QmP47WJd94+un8zzEbpDd8R1/WJezZt5Nx/m09yP0B26" +
				"Q3foDt2hO3SH7tAdef8e+WX++x7aQ3toD+2hPbSH9tAe2qPsl/2yrz/0h/7QH/pDf+gP/aE/2n7b72v/7/cYTTyCR/AIv3X4rWNeHmJe" +
				"jed5BI/gETyCR/JIHskj13X/6PrJPJsX82rezLv5MJ9Hhv2wH/aZJbNklsySWTJLZsks49q/m68j0zPpGX7JL/klv+SX/JJf8kt+yS/5" +
				"Jb8sz5XnOCbH5Jgck2NyTI7JMTkmx+SYHLOdsz3bnmWaTJNpMk2myTSZJtNkmkyTaTJNnskzeSbPnKcfyTO9X+n9ynl7yHk3nuWZPJNn" +
				"8SyexbPWdf/o+sk8mxfzat7Mu/kwn0fxLJ7Fs3gWz+JZPItn8SyexbPi2r+br6N4Fs/iWTyLZ/EsnsWzeBbP4lk8i2fxLJ7Fs3gWz+JZ" +
				"PItn8SyexbN4Fs/iWTyLZ/EsnsWzeBbP4lk8i2fxLJ7Fs3gWz+JZPItn8Sye5f0snsWz5vVHeT/L+1nz8VDz+VA86/I8f/+s88/P5tpc" +
				"m2tzba7Ntbk21+baXJtrc22uzbJZNstm2SybZbNslh3Xzv1ofs2v+TW/5tf8ml/za37Nr/k1v+bW3Jpbc2tuza25Nbfm1tyaW3NrVs2q" +
				"WTWrZtWsmlWzalbNqll1X/t/vzev5tW8mlfzal7Nq71/zat5tfevvX/Nq3k1r+Y1rIbVsBpWw2pYDZNhMnFdv5hX82bezYf5NPdjmAyT" +
				"YTJMhskwGSbDZJhMXntfx/AYHsNjeAyP4TE8hsfwGP/bx//2YTEshsWwGBbDYlgMi2Ex/reP9tE+2kf7aB/to320j/aZjx+jfbSP9q1t" +
				"a9vatratbWvb2ra2rW3r2rq2rq1r69q6tq6ta+e1cz+2pq1pa9qatqataWvamramrWnr2Xq2nq1n69l6tp6tZ+vZWraWrWPr2Dq2jq1j" +
				"69h+w61hazid/3T+0/lPZz2d9XTW01lPZzqd6XSm05lO33v63tP3/g9xAeST"],
			&"head": [2880,
				"eNoV1kuOFLgSQNGXKqEWQq8XBLbjY7s2AvWF/Y/7MLCUpfDknnIq43u8f/0eH87n1+/pc/qcPpfP5XN9fv0xfz1+zBfn1Xlz3p0P5/Px" +
				"Y/16+rFenFfnzXl3PpzPpx9hFmZhFmZhFmZhlmZplmZplmZplmZlVmZlVmZlVmZl1mZt1mZt1mZt1mbbbJtts222zbbZ/nwa49djjBfn" +
				"1Xlz3p0P5/Mx5k/HXOPQODQOjUPjmH/nvx9j/XwaWofWoXVoHVqH1qF1rN9PI9zRPDQPzUPz0Dw0D80j3El3tA/tQ/vQPrQP7UP7SHfK" +
				"HQaDwWAwGAwGg8FgMMqddofFYDFYDBaDxWAxWIx2Z7uzf/0z9ovz6rw5786H8+n8fprj52OymWwmm8lmsplsJps5fj8mn8ln8pl8Jp/J" +
				"Z/KZfOb8e+fPYzKajCajyWgymowmo8loMprrz9PkNOPX1xkvzqvz5rw7H86n4164x2qme+leupfueaPTG53e6GQ10z1es9wpd+rty/R2" +
				"p7c7Oc0yZzX7/dtkMtvf++c/82/7/vO09C/9S//Sv/Qv/Uv/0r/0r/HnsRgsBovBYrAYLAaLwWKwGCwGi8FisBgsBovBYrAYLAaLwWKw" +
				"4ufXxWAxWAwWg8VgMVgMFoPFYKV7DBaDxWAxWAwWg8VgMVgMVrnDYDFY5Q6DxWD5/i4Oi8Nq8zZv837/d/XHl8VkMVn79dvab46/uQSX" +
				"4BJcgktwCS7BJbgEl+ASXIJLcAkuwSW4BJfgElyCS3AJLsEluASX4BJcgktwCS7BJbgEl+ASXIJLcAkuwSW4BJfgElyCS3AJLsEluASX" +
				"4BLlHptgE2yCTbAJNsEm2ASbaHf65UvwCT7R7/+LdqfdYRSMYpttM0bBKBklo2SUjJJRMkpGySgZJaNklIySUTJKRskoGSWjZJSMklEy" +
				"SkbJKBklo2SUjJJRMkpGySgZJaNklIySUTJKRskoGSWjZJSMklEySkbJKBklo2SUjJJRMkpGySgZJaNklIySUTJKRsko2x1GySgZJaPc" +
				"r19yv/0/GSWjYlSMilExKkbFqBgVo2JUjIpRMSpGxagYFaNiVIyKUTEqRsWoGBWjYlSMilExKkbFqBgVo2JUjIpRMSpGxagYFaNiVIyK" +
				"UTEqRsWoGBWjYlSMik/xKT7Fp/gUn+JTfIpP+X4Vm2JT3k+xKS7FpXgUj+bRPJpH82gezaN5NI/m0TyaR/NoHs2jeTSP5tE8mkfzaB7N" +
				"o3k0j+bRPJpH82gezaNZNItm0SyaRbNoFs2iWTSH5tAcmkNzaA7NoTk0h2bQDJpB1/u/XR9fuj6/NYNm0Hpbb+ttvVvv1rv1br1b79a7" +
				"9W69W+/WurVurVvr1rq1bq1b655/7/x5bK1b69a6tW6tW+vWurVurVvr9vuydW6dW+fWuTVujdtvyta39W19W9/WtrVtvyNb2/Ybsv1/" +
				"t//v1rV1bb8hW9vWtv1+bH1b39F2tB1tR9vRdrQdbUfX0XV0HV1H19F1dJ35d/77cTQdTUfT0XQ0HU1H09F0NB09x15x7BXHXnHsFcde" +
				"cewVx15xtB1dx15x7BXHXnHsFcdecewVx15xNB59x15x7BXHXnHsFcdecewVx15xtB6dx15x7BXHXnHsFcdecewVx15xGBx7xbFXHHvF" +
				"sVcce8WxVxx7xbFXHDZX99V9dV/dV/fVfXVfvVfv1Xv1Xr1X79V7dV6dV+fVeXVenVfn1Xf1XX1X39V39V19V9fVdXVdXVfX1XV1XT1X" +
				"z9Vz9Vw9V8/Vc+2M18547YzXznjtjNfOeO2Mz97Os7fz7Dvy7K08eyvPvgvP3sazt/Hsu/8ff9aUsA=="],
			&"cape": [2120,
				"eNoV1UmOgzAURVFFWVUwbjDGDKtN39b+N1EngztIZOldPv+Z3fCx2Q2f+MI3fvCLPQ44bnbhY7sLn/jCN37wiz0OOOLk3BkXXHHDfbMb" +
				"T9vdeMZlO+w+NsPuE1+bYfjYDsMnvvDt9w9+sccBR5xwxgVX3DaD/EH+IH+QP8gf5A/hhDPkhCtuuDv/wHMT5AV5QV4YvvGDX+xxwHEb" +
				"PGfwnMFzBjlBTpAT5AQ5IbzPnHDGBVfccMcDT7zwtw2eO3ju4LnD6Nzo3Ojc6Nz43I7hYzOGT3zhGz/4xR4HHHHCeTOOH9tx/MQXvvGD" +
				"X+xxwBEnnHFx/oob7njgiRf+NmO8bMd4xQ13PMAnvvC3jWYQzSCaQTSDaAbRDCKHyCFyiBwihzi+/9/jgCNOOOOCK26444EnXtsYnY/O" +
				"R+ej89F5TpFT5BQ5RU6RU4zv85zS3zbxSrwSr8Qr8Uq8kneTvJvk3STvJnk3iWvimrgmrolr4pq4Jq6Ja+KaxvfZC6644Y4HnnhBLrfE" +
				"LXFL3BK3xC1xS9yyvcr2KturbK+yvcr2KturbK+yvcrcM/fMPXPP3DP3zD1zz+F95oQzLrjihjseeOIFebwz78w78868M+/MO/POvDPv" +
				"omtF14quFY6FY+FYdK3oWtG1omtF14quFV0rulZ0reha0bXCtXAtXAvXwrVwLVwL18K1cC1ci64VXSu6VsILf5vCq/AqvAqvwmviMnGZ" +
				"uEzmNZnXZF6TeU3mNZnXZF6TeU3mNXGYOEwcJg4Thym8z5xwxgVX3HDHA0+8IM+8JvOazGsyr8m8Jl4Tr4nXxGviVWVWmVVmlVllVplV" +
				"ZpVZZVaZVWa1X9V+VftV7Ve1X9V+VftV7Ve1X1VuHd9nL7jihjseeOIFufar2q9qv6r9qvar2q9qv6r9mnnNvGZeM6+Z18xr5jBzmDnM" +
				"HGYO8/j+f48DjjjhjAuuuOGOB554bWd9nPVx1sdZH2d9nDnNnGZOM6eZ08xpju/znPSxub+a+6u5v5r7q7m/mvurub+a+6u5v5r7q7m/" +
				"GtfGtXFtXBvXxrVxbVwb18a1cW3ur+b+au6v5v5q7q/m/mrur+b+atwat8atcWvcGrfGrXFb7Ndivxb7tdivxX4t9muxX4v9WuzXYqaL" +
				"mS5mupjpYqaLmS7e9eJdL+F95oQzLrjihjseeOIFebwX3osZL2a8mPFixosZL2bc9bDrYdfDzq1z69y6HnY97HrY9bDrYdfDroddD7se" +
				"dj3setg5do6dY+fYOXaOnWPn2Dl2jp1j18Ouh10PV9/21bd99W1f5a3yVnmrvFXeKm81i9UsVrNY5axyVjmrnFXOKmf1HlfvcfVtX33b" +
				"V9/2Vc7q2VfPvnr2f5cXubc="],
		},
	},
	&"Wizard": {
		"rig": Vector3i(44, 6, 3),
		"palette": ["242731", "323c5a", "3e302e", "3f314d", "454557", "465478", "52566c", "5d4338", "6e5d47", "778dab", "7da6a6", "83849a", "88604a", "8acbc0", "91b7c0", "a68757", "a9a9bb", "add7d9", "b8a685", "d0ad70", "d7f0cc"],
		"parts": {
			&"left_leg": [976,
				"eNoV0juS40AQQ0GDx1IBRdLd7+xIuv9RNmWU1c9ARvSjP45Hf7pf7rf74/66L/fPfbune7n38Vjtale72tWudrWrXe1qV3tqT+2pPbWn" +
				"9tSe2lN7ak/tqb3suPSX/tJf+kt/6S/9pb/0l/7S37pbd+tu3a27dff3MTzDMzzDMzzDMzzTz/vTvdz7GJ7hGZ7hGZ7hGZ7hGZ7hGZ7h" +
				"GZ7hGZ7hGZ7hGZ7hGZ7hGZZhGZZhGZZhGZZhGZZhGZa5tTzDMzzDMzzDMx/P/TzCFKYwhSlMYQpTmNJP83LvI0xhClOYwhSmMIUpTGEK" +
				"U5jCFKYwhSlMYQpTmMIUpjCFKUxhClOYwhSmMIUpTGEKU5jCFKYwhSlMYaq/V65ylatc5SpXucrVfrqXex/lKle5ylWucpWrXOUqV7nK" +
				"Va5ylatc5SpXucpVrnLV3ytb2cpWtrKVrWxlK1vZylaucpWrXOUqV7mWZVmWZVmWZVmWZe1f+9f+tX/tX/vX/t3P+/NYu9futXvtXrvX" +
				"7rV77V671861c+1cO9fOtXPt/A+0RcaJ"],
			&"left_boot": [968,
				"eNoV0kuupDAQRNGeMXk7IjNsA/Xf/376MAgVZV0BR2LP/LdnbXsOO+2yhz3tZW/72HfbxzTt0A7t0A7t0A7t0A7tuNvftk/91E/91E/9" +
				"1E/91E/91E/91C/90i/90i/90i/90i/90i/9oT20h/bQHu+//fj87SfP6fx0fp5bZdqyw+7/lz3saS9728e+9tuKsRiLsRiLsRiLsRiL" +
				"sRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsZaesziLsziLszjrdM5ZnHU7L9fXsTVv83bu69Mue9jTXva2j33t" +
				"tzVv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv88b3G97k" +
				"vj7tsoc97WVv+9h3C2tYwxrWsIY1rGENa1gz7va3hTWsYQ1rWMMa1rCGNaxhDWtYwxrWsIY1rGENa1jDGtZwhjOc4QxnOOP7DWc4wzm8" +
				"7/C+w3uMef8684zhGcMzhnsM9/gPuGq9jA=="],
			&"left_arm": [440,
				"eNoVzrFtxEAMBdFoA3ckfgLaXbVhn326/ovwU8BkCMz84/wex/njXu7X/bn3OCY2sYlNbD7sHsfCFrawhS1sYxvb2H6P4izO4izO4qzz" +
				"4fco3uIt3uIt3poP/4ziLu7iLu7iroXzF3/x1+Pf+MVzvb7qwi/8eo/oRje60Y1uzoffI9NPO9rRjna0M5/fZ2T56Uc/+tGPfvSz/WyI" +
				"DbEhNsSG2BAbYkNsiA1tQ9vQNrQNbUPb0Pqt3/qt3/o9H36PXn76rd/6rd/6rd/bT7/366v1W7/1/wGDOF7S"],
			&"left_forearm": [892,
				"eNoV0jty20AQBNAQZTmT7sKdHgQCQBKpxI8ly9L9z+HHYJLGTLFfcQ/H9+lwvJiruU2H05uRnWQn2emR3afDWX6Wn+Vn+Vl+vk/j9dP8" +
				"NV/m3zSWDyNbZItseWTf01jlq3yVr/JVvso32SbbZJvs+GbezcVczc34Hb2GXkOvodfQa+g19Bp6Db2GXkOv8ei1X17Gfn0e+83cX+r1" +
				"YypdS9fStXSt1++plvvvWv6YD/NpfNe79K7l8f1nqtXOame1s9phKIZiKIZa7Wx2Njubnc0OU21fv4qpNjtcxVVcxVVcxVVcxVVcxVVc" +
				"xVVcxVVcxVVcxVW7bL881X41N3N/ClvYwha2sIUtbGELW9jCFrawZXl8/5nCFrawhS1sYQtb2MIWtrCFLWxhC1vYwha2sIUtbGELW9jC" +
				"FrawhS1sYQtb2MIWtrCFLfvlOf63+N+y35+bq7maq7map3naG2ue5unlkX9PzdIszdLeWrM0S7M0SzM0Q3tzzdAMzdD6t/6tf+vf+rf+" +
				"rX/r3/q3/q1/69/6t/6tf+vf+rf+7c217q17e3Oz29nt7HZ2O7uZ3cxuZjf/Ae7ZvCA="],
			&"right_leg": [1104,
				"eNoV0juS40AMREGD9xKJAmDt/Eea+x9lkwasLuNlRF+P9+N6fLhP9+W+3Y/7Pa7zzXk/vZ/eT++n99P7eb8/j+uyuWwum8vmsrlsLpvL" +
				"5rIp7+W9vJf38l7e6/eoxz/35t7dh/t0X+7b/bh783Qv93eUptJUmkpTaSpNpak0laY6bU9bbaWttJW20lbaSltpK2112V62paPstZbW" +
				"0lpaS2tprbu17Mu+7GMXu9jFLnaxy+8RnvCEJzzhCU948rjfn+7l/o7whCc84QlPeMITnvCEJzzhCU94whOe8IQnPOEJT3jCEpawhCUs" +
				"YQlLWMISlrAktjzhCU94whOe3J48j2ZqpmZqpmZqpmZqpn7cm5f7O5qpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqp" +
				"mZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmcbfG67hGq7hGq7hGq7hmse9e7m/Y7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iG" +
				"a/y9YRu2YRu2YRu2YRu2YRu2YRuu4Rqu4Rqu4RquZVmWZVmWZVmWZVn9q3/1r/7Vv/pX/573+/NY3at7da/u1b26V/fqXt2rc3WuztW5" +
				"Olfn6vwPovPmkQ=="],
			&"right_boot": [1008,
				"eNoV0juu5DAQA8DNnLwzjSWyPd/732fLAaG2QEgqwOvcxzpzrGVd99pjbfM2b3PMybEf699+bOs9V0YuecpL3vKR77HPJbrO3afuqXvq" +
				"nrqn7ql76p5393fspe/+7f7t/r30l/7SX/pLf+kv/aW/9b1xe+P2xr31t/7W3/pbf+tv/egy7NsQ3bz/dj5/uzy1X/vtkceSLZH7e+SS" +
				"p7zkLR/5yu8IYxjDGMYwhjGMYQxjGMMYxjCGMYxhDGMYwxjGMIYxjGEMYxjDGMYwhjGMYQxjGMOYrc8ZznCGM5zhTO1zhjO3c8yTo7zl" +
				"7eOeKyOXPOUlb/nIV35Hectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre8" +
				"5S3v+H+Hdx73XBm55CkvectHvsewDuuwDuuwDuuwDuuwDuucd/d3DOuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDutwDudw" +
				"DudwDuf4f4dzOIfz8t7Ley/vuNa92nPH5Y7LHZczLmf8B98myxU="],
			&"right_arm": [440,
				"eNoVzrF1xDAMRMGIgZsSST1hUYR99un6L8KjAMn+YHAd3+M6ftzL/bo/9x7XtE/7tE/7tM9nv8e1tKUtbWlLW9rStra1rW1ta/s9ilOc" +
				"4hSnOHU8+z2KVaxiFatYxar5tM8oVrGKVaxiFauWxipWsYpVj7W1036+vuq0n/bzPeKH+CF+iB/ihxzPfo/www8//PAzn/0zwg477LDD" +
				"DjvccMMNN9xwww033HCb29zmNre5zW1mM5vZzJ7Pdo/mNa95zWte79dXs5rVrH/WvGPo"],
			&"right_forearm": [456,
				"eNoV0MuJQ0EMRcFlMzgodzc8XQXg8T//OFxvoY2OoEDH9TGO69O8zHsc8/9yzLuxn/bTfp77zzjW7XIsfelLX/rSl770rW1ta1vb2n6P" +
				"ut7NwzzNy5y7z6h5uxSveDUfRucVr+bZv6OYxSxmLTfMYhazmLXcbDfsYtd2w679+qvT3p8Rfvjhhx9++OGHH3744YcffubZvyP88MMP" +
				"P/zwww8//PDDDz/88MMPP/xmN7vZzW5mM9uPm9nMnufeLa95zWs/bl7zmte85jSn/bg5zWnOD9GrZww="],
			&"torso": [3592,
				"eNoV10lyHDkSRmFjmaXKuOhV3UYMwAcgWBpKs1iaJar7/nfoLxe/ZWSag4F4D44An/bfN0/7mTy/ebpcL9fL9Xa9XW/Xp+vz2e3T8/nN" +
				"3fx8uZtf5OvlLj6J7+F7+J6+p+/pe/perst1uXafu34hL+Wfmzv3unOvO/e6W35ffl/X31/Ja3kjb+Xdzd3++/ZuP5Pnonar3Wq32q12" +
				"v7k5xsMfx/hXPl+O8eVyzE/iel6vv8o3+S4/5Kf8uhzmf5j/Yf6H+R+hJtSEmlAT15rHy+G5Ds91eK7Dcx2pLtWlulSX6lJdqfPMh2c+" +
				"PPNR6kpdqSt1pQ6HA4cDh6MfxJzbmDamjWlj2pg2po3B6cDpwOnA6cDpwOnA6Vivb4/1Rt7KO3nvtw/yUfzt5W/zeGB38HjsFz5fyj/y" +
				"6naMj5eB08Bp4DRwGjgNnAZOA6eB05iPl4HVwGpgNbAaWA2sBlYDq4HViGvd78vAa+A18Bp4DbwGXgOvgdfAa+A1Ui1mA7OB2cBsYDYw" +
				"G5gNzAZmox5vB24Dt4HbwG3gNtrY/vzn6C9iLHYDu4Hd6J9qft0M/MZ6djvW88tYL+Sl/COv5LW8kbfyTt6r+yAf5UHcY/99meODfJSH" +
				"P6Y1Nscn15/ly2XiN/Gb83r9Vb7Jd/khP+WXPF4mfhO/id/Eb+I38Zv4TfwmfjMen8z4Lf99MjGcGE4MJ4YTw4nhxHBiODGcqT7Vp3oc" +
				"J44Tx4njxHHiOHGcOE4cZ6kv9XWt/9+TienEdGI69eTsj/IgnhHbaV1O63L2V799k++3s3/49Pfa38N2WpvT2pzW5rQ2p7U5rc2J7cR2" +
				"Yjuxneu94LhwXA/iHle21ubcz32+kJfyj7y6BOaBeWAemAfmgXlgHuOrfJPv8kN+yq9LTPVT/VTPS/ASvAQvwUvwErwELzGv9Y/y+xJh" +
				"TBjDUXAUHAVHwVFwFBwFR8FRcBQcBUeRxqVxXAVXwVVwFVwFV8FVcBVcBVfBVXAVZZ5lbBnLW/AWvAVvwVvwFrwFb8Fb8Ba8BW/BWdiv" +
				"w34d3AV3wV30K3ktb+StvJP38kE+yoO4X3/y+fk2+otP99Mz0d//jP4h7sdr8Bq8Bq/Ba/AavAavYW8Oe3PYm8PeHPacsOeEPSfsOcFr" +
				"8Bq8Bq/Ba/AavMbV634tb+StvJP3wvXGZD9ckvfkPXlP3pP35D15T96T9+Q9eU/ek/fkPXlP3pP35D15T96T9+Q9eU/ec17rH+X3JXlP" +
				"3pP35D15T96T9+Q9eU/ek/fkPXlP3pP35D15T96T9+Q9eU/ek/fkPXlP3pP35D15T96T9+Q9eU/ek/fkPXlP3pP35D15T96T9+Q9eU/e" +
				"k/fkPXlP3pP35D15T96T9+Q9eU/ek/fUz6mfUz8n79nfbtNemfbK7J//yf71V/KevCfvyXvynrwn78l78p68J+/Je/KevCfvyXt616Qz" +
				"Q3rXpPd0ek+n93R6T6f3dHpP5zZ+G7+N38Zv47fx+9+/0jkjnTPSOSPPFzdlLZS1UNZCWQtlLZS1UNZCWQtlLZS1UNZCWQtlLRT/xX/x" +
				"X/wX/8V/8V/817zWPF6K8+K8OC/Oi/PivDgvzovz4rw4L86L6+K6uC6ui+viurgurovr4rq4Lq6L3+K3+C1+i9/it/gtfovf4rf4rbrW" +
				"/+9JcVzcFrfFbfFX/BV/pW9L35a+Lf5K3xZ/xV/p29K3xV/xV/wVf8Vf8Vf8FX/FX/FX/BV/xV/xV/wVf6VvS9+Wvi19W/q29G3p29K3" +
				"pW9L35a+LX1b+rb0benb4q+5aq6aq+aquWqumpPmpOf1+qt8k+/yQ37KL3m8NCfNSXPSnDQnzUlz0pw0Jx3Xut+X5qP5aD6aj+aj+Wg+" +
				"mo/mo50x2hmjuWgumovmorloLpqL5qK56FKLf+Pf+DfujXvrm9Y3rW/ae7C9B9t7sL0Hu3/6NBb3xr1xb9wb98a9cW/vwfYebO/B9h5s" +
				"78H2HmzvwfYebNwb98a9cW/cG/fGvXFf2C3sFnYLu4Xdwm5ht7Bb2C3cFm4Lt4Xbwm3htnBbuK241jxeFmYLs4XZwmxhtjBbmC3MFmYr" +
				"H28XXguvhdfCa+G18Fp4LbxW/bpZWC2sFlYLq4XVwmnhtKzPZX0u63NZn8tZbGG0nMOWc9hyDlvOYcs5bDmHLYwWRgujhdFyDlvOYcs5" +
				"bDmHLYwWRhuHjcPGYXvm7Zm3Z96eeXu27dm2Z9uebZv/Nv9t/ttct7luc936auurbc7bnDZvm7fN2+Zt87Z5287W29l6O1tvZ+utX7Z+" +
				"2fpl65dtr9ucbXvddq7eztXbuXo7V5/ud9qrT3v16b6n+57ue9qrT3v1aa8+7dWnvfo0h9McTnM4zeE0h9McTnM49eypZ089e+rZ0/9B" +
				"p3ue/g867a+n/fW0v57219P+etpfT/vraX+9N4d7c7g3h3v3uHePe/e4N+97e/S9ed/bb+/tt/f22/8Dmgz88w=="],
			&"head": [1436,
				"eNoV1Ety4kgUBdAeEEyIcHRtxyjfTxIb6bIB1/7nfWqQYcH75D224TNft898Oz+3z/Jcnstze27P/XO759N5OW/H6/Ja713vXe+9ve7X" +
				"9a7/rn+L12WL92XL79tmdjO7md3MbuU985v5zfxmfmvv2bG5c7Njs2Ot92WtH+fPZcXXbcW383ReXquFWqjl79tKdXctdy13LXetVE/1" +
				"Ui919y73Lvcu965SL/VWc//q53W5f7l/tVqrzesj1tct1rfzdF7O+xJyhVwRv28hW8gWskWoyxayhWyR/91CvpAv5Av5Qr5IPfKFfFF6" +
				"ZAwZQ8aQMWSM0iNjyBitLmfIGX5PIWe0upwhZ4zaqI3avH7FvK8xavv3R+zPj2RIhmRIhmRIhmRIhmRIhmRIhmRIhmRIhmRIhmRIhmRI" +
				"hmRIhmRIhmRIhmRIhmRIhmTI1sORHMmRHMmRHMmRHDnq83VNlmTJef2T8/ZTfffe/rwVS7HU+vv8ct6XYimWYimWYimWYimWYimWYimW" +
				"YimWYimWYimWYimWYimWYimWYimWYimWYimWYimWYimWYimWYimWYimWYqlRZymW2r+vtT//bZZmaZZmaZZmaZZmaZZmaZZmaZZmaZZm" +
				"aZZmaZZmaZZmaZZmaZZmaZZmaZZmaZZmaZbmaI7maI7maI7maI72v9UMzdD+Hs3QDCPrrL8//1xGzpFz5Bw5R86Rc+QcGUfGkXFkHBlH" +
				"xpFxZBz5Rr6Rb+Qb+Ua+kW/kG9lGtpFt+vVr+n0d2Ua2mZ+P3ffB7r7d/t3+3f7d53+3f7dzt3O3c/eZ3+3Zfc53xt3nfB9z8+dy2HHY" +
				"cdhx2HHYcdhx+L467DjsOOw47Dh8Xx32HPIc9hz2HL6vTnOnudPcae40c5o5zZxmTv2n78hT/6n/ofeh96H3oe+h76HvYedDz0PP/8Zm" +
				"UKk="],
			&"cape": [2120,
				"eNoV1UmSgzAQRNHwwocyQgNCiGWPnse+/yX6efEXdigiP0Wl2A0fm93wiS984we/2OOA42YXPra78IkvfOMHv9jjgCNOzp1xwRU33De7" +
				"8bTdjWdctsPuYzPsPvG1GYaP7TB84gvffv/gF3sccMQJZ1xwxW0zyB/kD/IH+YP8Qf4QTjhDTrjihrvzDzw3QV6QF+SF4Rs/+MUeBxy3" +
				"wXMGzxk8Z5AT5AQ5QU6QE8L7zAlnXHDFDXc88MQLf9vguYPnDp47jM6Nzo3Ojc6Nz+0YPjZj+MQXvvGDX+xxwBEnnDfj+LEdx0984Rs/" +
				"+MUeBxxxwhkX56+44Y4HnnjhbzPGy3aMV9xwxwN84gt/22gG0QyiGUQziGYQzSByiBwih8ghcojj+/89DjjihDMuuOKGOx544rWN0fno" +
				"fHQ+Oh+d5xQ5RU6RU+QUOcX4Ps8p/W0Tr8Qr8Uq8Eq/EK3k3ybtJ3k3ybpJ3k7gmrolr4pq4Jq6Ja+KauCauaXyfveCKG+544IkX5HJL" +
				"3BK3xC1xS9wSt8Qt26tsr7K9yvYq26tsr7K9yvYq26vMPXPP3DP3zD1zz9wz9xzeZ04444IrbrjjgSdekMc78868M+/MO/POvDPvzDvz" +
				"LrpWdK3oWuFYOBaORdeKrhVdK7pWdK3oWtG1omtF14quFV0rXAvXwrVwLVwL18K1cC1cC9fCteha0bWiayW88LcpvAqvwqvwKrwmLhOX" +
				"ictkXpN5TeY1mddkXpN5TeY1mddkXhOHicPEYeIwcZjC+8wJZ1xwxQ13PPDEC/LMazKvybwm85rMa+I18Zp4TbwmXlVmlVllVplVZpVZ" +
				"ZVaZVWaVWWVW+1XtV7Vf1X5V+1XtV7Vf1X5V+1Xl1vF99oIrbrjjgSdekGu/qv2q9qvar2q/qv2q9qvar5nXzGvmNfOaec28Zg4zh5nD" +
				"zGHmMI/v//c44IgTzrjgihvueOCJ13bWx1kfZ32c9XHWx5nTzGnmNHOaOc2c5vg+z0kfm/urub+a+6u5v5r7q7m/mvurub+a+6u5v5r7" +
				"q3FtXBvXxrVxbVwb18a1cW1cG9fm/mrur+b+au6v5v5q7q/m/mrur8atcWvcGrfGrXFr3Bq3xX4t9muxX4v9WuzXYr8W+7XYr8V+LWa6" +
				"mOlipouZLma6mOniXS/e9RLeZ04444IrbrjjgSdekMd74b2Y8WLGixkvZryY8WLGXQ+7HnY97Nw6t86t62HXw66HXQ+7HnY97HrY9bDr" +
				"YdfDroedY+fYOXaOnWPn2Dl2jp1j59g5dj3setj1cPVtX33bV9/2Vd4qb5W3ylvlrfJWs1jNYjWLVc4qZ5WzylnlrHJW73H1Hlff9tW3" +
				"ffVtX+Wsnn317Ktn/wfCfLzp"],
			&"weapon": [748,
				"eNod0slu20AARMFrDhZ0UP6IbXFalLPvq7PYWqL8/zWlHBoiB4TwUJjkuE5Odl7f5mBHO9n1/c9mm8f11vn2//NlM0+H1Twd7WTn1ZyH" +
				"9eybOc7jPM5zPfdt/m7GtL0Z02zjyZjqd2eL7e3Ontlze2EvffPKXnt+Y2/tnb23D/bRPtln+2Jf7Zt9t3v7YT/tl/32Pw9+H+2wGpqH" +
				"5qF5RFM0RVM0RVM0RVM0RVM0RVM0RVM0RVM0RVM0RVM0RVM0RVM0RVM0RVM0RVM0RROvwWvwGrwGr5Fr02Uzrl6356dlVmZlVmZlVmZl" +
				"VmZlVmZlVmZlVmZlVmZlVmZlVmZlVmZlVmZlVmZlVmZlVmZlVmZl1ulgRzvdlFd5lVd5lVd5lVd5lVd5lVd5lVd5lVd5lVd5lVd5lVd5" +
				"lVd5lVd5lVd5lVd5lVd5lVejJ3py7blsymrnfOdu7tzNnbPF8+L+Lu7v4v4uzvfe99733v8BTByyVw=="],
		},
	},
	&"Cleric": {
		"rig": Vector3i(44, 6, 3),
		"palette": ["242731", "3e302e", "454557", "4a574d", "505846", "52566c", "5d4338", "6e5d47", "777d64", "83849a", "88604a", "91b7c0", "a68757", "a9a9bb", "abb092", "add7d9", "d0ad70", "f5cb83"],
		"parts": {
			&"left_leg": [976,
				"eNoV0juS40AQQ0GDx1IBRdLd7+xIuv9RNmWU1c9ARvSjP45Hf7pf7rf74/66L/fPfbune7n38Vjtale72tWudrWrXe1qV3tqT+2pPbWn" +
				"9tSe2lN7ak/tqb3suPSX/tJf+kt/6S/9pb/0l/7S37pbd+tu3a27dff3MTzDMzzDMzzDMzzTz/vTvdz7GJ7hGZ7hGZ7hGZ7hGZ7hGZ7h" +
				"GZ7hGZ7hGZ7hGZ7hGZ7hGZZhGZZhGZZhGZZhGZZhGZa5tTzDMzzDMzzDMx/P/TzCFKYwhSlMYQpTmNJP83LvI0xhClOYwhSmMIUpTGEK" +
				"U5jCFKYwhSlMYQpTmMIUpjCFKUxhClOYwhSmMIUpTGEKU5jCFKYwhSlMYaq/V65ylatc5SpXucrVfrqXex/lKle5ylWucpWrXOUqV7nK" +
				"Va5ylatc5SpXucpVrnLV3ytb2cpWtrKVrWxlK1vZylaucpWrXOUqV7mWZVmWZVmWZVmWZe1f+9f+tX/tX/vX/t3P+/NYu9futXvtXrvX" +
				"7rV77V671861c+1cO9fOtXPt/A+0RcaJ"],
			&"left_boot": [968,
				"eNoV0kuupDAQRNEeMXhbIjNsA/Xf/376MAgVZV0BR2LP/LdnbXsOO+2yhz3tZW/72HfbxzTt0A7t0A7t0A7t0A7tuNvftk/91E/91E/9" +
				"1E/91E/91E/91C/90i/90i/90i/90i/90i/9oT20h/bQHu+//fj87SfP6fx0fp5bZdqyw+7/lz3saS9728e+9tuKsRiLsRiLsRiLsRiL" +
				"sRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsZaesziLsziLszjrdM5ZnHU7L9fXsTVv83bu69Mue9jTXva2j33t" +
				"tzVv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv88b3G97k" +
				"vj7tsoc97WVv+9h3C2tYwxrWsIY1rGENa1gz7va3hTWsYQ1rWMMa1rCGNaxhDWtYwxrWsIY1rGENa1jDGtZwhjOc4QxnOOP7DWc4wzm8" +
				"7/C+w3uMef8684zhGcMzhnsM9/gP6tK8lg=="],
			&"left_arm": [840,
				"eNoVzkFy3DAMBMCrDzr4N0sMGFGSn+HEXnv//4e0DqgSNCxMP/bv7bE/zY/53R7LvuzLvuyH/bAf9sN+2k/7aT/tl+/rZxt/vs3T3N+/" +
				"29g/38b+1/wzX3a5nqFn7Hf+2saSL/mS6x16h96hdyz5ITtkDINhMAyGcchO2SnjGTyDZ/CMU3b5xzVu1+Xfx/O9+Iqv+Iqv+Iqv+Iqv" +
				"+Iqv+Gq/89dWfMVXfMVXfMVXfMVXfMVXfMVXfMVXfMVXfMVXfMVXfMVXl7uX/PoyctZiLdZiDWtYwxrWsIY1rGENa1jDmv3OX1uWN7zh" +
				"DW94wxve8IY3h5w5zGEOc5jDHOaccu5whzvc4Q53uMMd7nCHO9zhDne4m7u5m7u5m7u5m7u5m7u5m7v3O39tzd3czd3czd3czd3czd2H" +
				"N+zN3uzN3uzN3uzN3qc3/M3f/M3f/M3f/M3fzM3czM3czJNpMk2myTT1T/1T/9Q/dU1dU9fUNd2d7k53p7vTvenef1t5uyI="],
			&"left_forearm": [772,
				"eNoV0jtu3EAQRVE44WQGtJnpepUMmxCp0PrYI8uj/a/Dh0EnjxXcA/D6/OtyfX713rx37+Ny3W27bbfttt122A7bYTtsx8dl3D6Xcfvr" +
				"fXn/lrHePdtqW23ruT2WMe3TPu3TPu3Tvtk222bbbFqGlqFlaBlahpahZWgZWoaWoWVoGVqGlnG2vLw+jZc37/2pbveltJW20lba6vZY" +
				"av39o9Y/3t379HzXWTprPb9/LzXdTDfTzXSjuTSX5tJc083mZnOzudncMNT29bMYanPDURzFURzFURzFURzFURzFURzFURzFURzFURzh" +
				"CEc4whGOcIQjHOEIRzjCEY6s5/fvJRzhCEc4whGOcIQjHOEIRzjCEY5whCMc4QhHOMIRjnCEIxzhCEc4whGOcIQjHOEIRzM0QzM0Q2tv" +
				"7e1fae2tvddzfyytu3W37vbPtO7W3bpbd+ttve3fab2tt/W21tbaWltra22trbW1ttbW2lpba2ttra31PzCWoW0="],
			&"right_leg": [1104,
				"eNoV0juS40AMREGD9xKJAmDt/Eea+x9lkwasLuNlRF+P9+N6fLhP9+W+3Y/7Pa7zzXk/vZ/eT++n99P7eb8/j+uyuWwum8vmsrlsLpvL" +
				"5rIp7+W9vJf38l7e6/eoxz/35t7dh/t0X+7b/bh783Qv93eUptJUmkpTaSpNpak0laY6bU9bbaWttJW20lbaSltpK2112V62paPstZbW" +
				"0lpaS2tprbu17Mu+7GMXu9jFLnaxy+8RnvCEJzzhCU948rjfn+7l/o7whCc84QlPeMITnvCEJzzhCU94whOe8IQnPOEJT3jCEpawhCUs" +
				"YQlLWMISlrAktjzhCU94whOe3J48j2ZqpmZqpmZqpmZqpn7cm5f7O5qpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqp" +
				"mZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmcbfG67hGq7hGq7hGq7hmse9e7m/Y7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iG" +
				"a/y9YRu2YRu2YRu2YRu2YRu2YRuu4Rqu4Rqu4RquZVmWZVmWZVmWZVn9q3/1r/7Vv/pX/573+/NY3at7da/u1b26V/fqXt2rc3WuztW5" +
				"Olfn6vwPovPmkQ=="],
			&"right_boot": [1008,
				"eNoV0juu5DAQA8CNHLxDjSWyPd/732fLAaG2QEgqwOvcxzpzrGVd99pjbfM2b3PMybEf699+bOs9V0YuecpL3vKR77HPJbrO3afuqXvq" +
				"nrqn7ql76p5393fspe/+7f7t/r30l/7SX/pLf+kv/aW/9b1xe+P2xr31t/7W3/pbf+tv/egy7NsQ3bz/dj5/uzy1X/vtkceSLZH7e+SS" +
				"p7zkLR/5yu8IYxjDGMYwhjGMYQxjGMMYxjCGMYxhDGMYwxjGMIYxjGEMYxjDGMYwhjGMYQxjGMOYrc8ZznCGM5zhTO1zhjO3c8yTo7zl" +
				"7eOeKyOXPOUlb/nIV35Hectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre8" +
				"5S3v+H+Hdx73XBm55CkvectHvsewDuuwDuuwDuuwDuuwDuucd/d3DOuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDutwDudw" +
				"DudwDuf4f4dzOIfz8t7Ley/vuNa92nPH5Y7LHZczLmf8B+sAyhU="],
			&"right_arm": [788,
				"eNoVzjGy2zAMBcA2BYtcyJQoEwDvkORbku9/h6yKNxaMN+C++6e9+yl3e2++N9/bJebdvJt3824e5mEe5mE+fB9Xm6+7zf7n1+x/5Z/8" +
				"mD9yin1/9t82N51NZ9PZdLw3vTe9N703N51dZ9fZdXYdhskwGSbD3HWGztAZOkOHa3JNrsk1h87hP775+A7/vc/f8fq0eJ1yyd2COZiD" +
				"OZiDOZiDOfqz/7ZgDuZgDuZgDuZgDuZgDt7gDd7gDd7gDd7gDdZgDdZgDdZgDdZgjcP+sD9+xJ47uIM7uJM7uZM7uZM7uZM7uZM7uZM7" +
				"+7P/tmRO5mRO5mRO5mRO5uRN3uRN3uRN3uRN1mRN1mRN1mRN1mRN1mRN1mQtvno9v5fcrfiKr/iKr/iKr/iqP/tvK77iK77iK77iK77i" +
				"K77iK77iK77iK77iK77iK77iK77iK6bVn5xyyd2W+8v95f5yf7m53FxuLjeXO8ud5c5y5z9v2biG"],
			&"right_forearm": [456,
				"eNoV0LuNQzEMRUE4UbgtWRLweFmA1//+6/C8gAkPgQF4XB/juD7Ny7zHMf8vx7wb+2k/7ee5/4xj3S7H0pe+9KUvfelL39rWtra1re33" +
				"qOvdPMzTvMy5+4yat0vxilfzYXRe8Wqe/TuKWcxi1nLDLGYxi1nLzXbDLnZtN+zar7867f0Z4Ycffvjhhx9++OGHH3744Wee/TvCDz/8" +
				"8MMPP/zwww8//PDDDz/88MNvdrOb3exmNrP9uJnN7Hnu3fKa17z24+Y1r3nNa05z2o+b05zm/ABI3mVW"],
			&"torso": [3952,
				"eNoV19lu3LoWRVFcIInrwQjyPSmR3HuTcvrGSXzcNznn///hjnpYsAxRVeSasyjpfX149b4+yqdX76fj6Xg6Xo6X4+V4d7w73j+9Ovab" +
				"w7Hfyt3hOK7F/8P/w//h//B/+D/8n47TcTr2Pcf6LF/kq9ydH+teHs6O9ejv0/nR9x99/9H3H6ex09hp7Pwm3+WH/JTLV0fzO5rf0fyO" +
				"y9hl7DJ2GbuMXcYuY9flq61d/W9r/8jNYWu3h61fi+N+Or6Te3mQR3k6bNa1WddmXZt1bcP54fxwfjhvnZt1bta5WecWzofz4Xw4n85b" +
				"+2btm7Vv6Xw6n86n87rYdLHpYqsrMbe6Pt/KNeWack25plxTrqnTNc9nm342/Wz62fSz6WfTz6afTT+bfjb9bPrZ5i/5LX/Ed0zfMW/O" +
				"t3nrc+78vZcHx4/+Psnzu219OGzro3wSn6/TTaebTlv7c2h6a3premt6a3premt6a3pr/VleDk1/TX9Nf01/TX9Nf01/TX9tGDdO4/4e" +
				"mi6bLpsumy6bLpsumy6bLlsYG8aGsXptem16bXptem16bXptem1pbBqr36bfpt+m36bfVq6tmzetbsW1+m36bfpt+m3l2no5bzpu8+Oh" +
				"zU/yWb7IV/km3+WH/JRL+WXsb/kjvkfHbV77jBu5PWt6bnpuem56bnpu8/ms6bmtm3e9/T50vXZ+dn72du34Rm4PXddd172fju/kXh7k" +
				"UZ7kWV4OXddd113XXddd113XXddd113Xfby87uOv/Pu667vru+u767vru+u767vru+u7h/FhfBiv867zrvOu867zrvOu867zrvOexqfx" +
				"eRr/3+uu/67/rv/ut97rj1yJNeLQed553uvuTa978Xk4dBw6Dh2HjkPneud653rneud653rHoePQceg49PlLdDl1Oa/E9+DQceg4dBw6" +
				"Dh2HjkPHoePQceh873zv67N8ka/y7TCwGdgMbAY2A5uBzcBmtDu5lwd5lCd5PoxufDe+G4/fwG/gN/Ab+A38Bn4Dv9FP41/k72EM1wzX" +
				"YDmwHFgOLAeWA8uB5cByYDmwHFgOLEe4LlyH6cB0YDowHZgOTAemA9OB6cB0YDowHWme6dp0Lb4D34HvwHfgO/Ad+A58B74D34HvwHdg" +
				"O9wvhvvFwHhgPDAe9U2+yw/5KZfyS37LH7kS34f/qJu3A//hdzj8Dkc9vBn1KL4P/1Ev7wb+A/+B/8B/4D/wH/gPe92w1w173bDXDb/D" +
				"4Xc4/A6H3+HAf8xrn3Ejt2dj3vl7Lw+OH/19kuezgf/Af+A/8B/4D/zHif/6Lj/kp1zKL+HE0t26OgQ/gh/Bj+BH8CP4EfwIfgQ/gh/B" +
				"j+BH8CP4EfwIfgQ/gh/Bj+BH8CP4EfwIfkQ/jX+Rv4fgR/Aj+BH8CH4EP4IfwY/gR/Aj+BH8CH4EP4IfwY/gR/Aj+BH8CH4EP4IfwY/g" +
				"R/Aj+BH8CH4EP4IfwY/gR/Aj+BH8CH4EP4IfwY/gR/Aj+BH8CH4EP4IfwY/gR/Aj+BH8CH4EP4IfwY/gR/Aj+BH8CPtD8CP4EXX/NuwP" +
				"YX+IenoT9Swv74IfwY/gR/Aj+BH8CH4EP4IfwY/gR/Aj+BH8CH4EP4IfwY/gR/Aj+BH8CH4EP4If4RkjPGOEZ4xwP4z15W2sr/JNvssP" +
				"+SmX8kt+yx+5kn/exf7hbewf5ZN8fpucSc4kZ5IzyZnkTHImOZOcSc4kZ5IzyZnkSfIkeZI8SZ4kT5InyZPspzEvh+RGciO5kdxIbiQ3" +
				"khvJjeRGciO5kdxITiQnkhPJieREciI5kZxITiQnkhPJieRB8iB5kDxIHiQPkgfJg+RB8iB5kHka/9/r5EJyIDmQHEicE+fEOXFOnBPn" +
				"xDntA4lz4pz2gbQPJM6Jc+KcOCfOiXPinDgnzolz4pw4J86Jc+KcOCfOiXPinDgnzolz4pw4J86Jc9oH0j6Q9oG0D6R9IO0DaR9I+0Da" +
				"B9I+kPaBtA+kfSDtA2kfSJwL08K0MC1MC9PCtLAr7Kqfju/kXh7kUZ7kWV4OhV1hV9gVdoVdYVfYFXaFXY3TuL+Hwq1wK9wKt8KtcCvc" +
				"CrfCrTwvleelwqwwK8wKs8KsMCvMCrPCrDwvFU6FU+FU+BQ+hU/hU/gUPoVP4VP4VD29LXzKfbrwKXwKn8Kn8Cl8Cp9yny736XKfLvfp" +
				"cp8u9+lyny736cKn3KfLfbrwKffpcp8ufMp9utynC5/Cp/ApfAqfwqfwKXymjqeOp46njqeOp46njqeOp26nbqdup26nbqdup26nbqc+" +
				"pz6nPqc+pz6nPqc+pz6nDqcOpw6nDqcOpw6nDqcOp+6m7qbupu6m7qZn+am7qbupu6m7qbupu1mna57Ppt6m58zpOXN6zpyeM6fnzOk5" +
				"c+pt6m3qbept8nryevJ68nrqbeps6mzqbOps6mzqbOps6mt6vlx6WXpZell6WHpYelh6WNa9rHtZ97LuldfnyzqXdS7rXNa1rGtZ1/Lb" +
				"XX67y/pW3Zyvuj1b3t+W97fl/W15f1ve35Y1LS4sLiwuLC4sLiwuLL/V5be6/FaX3+qypmVNy5qWNS1zXhgvjJe9dnn3WN49lneP3Vx2" +
				"95TdPWU3p92cdnPa63Tuu/yQn3L5ajeH3Rx2c9jNYTeH3Rx2c9jNYTeH3Rz2eRp7d77rbtfdrrtddzvfdvv+bt/f7fu7uezmspvLfpqL" +
				"d8vdu+Xu3XL3bnlhbhfmdmFuF777wndf+O4Ln3HhMy58xoX35wvvzxfen/8PngZXyg=="],
			&"head": [1436,
				"eNoV1EtuIkkUBdAWEgNktWo/JuP9MpONdNmAa//zPjUIOeF94h7b8Jmv22e+nZ/bZ3kuz+W5Pbfn/rnd8+m8nLfjdXmt9673rvfeXvfr" +
				"etd/17/F67LF+7Ll920zu5ndzG5mt/Ke+c38Zn4zv7X37Njcudmx2bHW+7LWj/PnsuLrtuLbeTovr9VCLdTy922luruWu5a7lrtWqqd6" +
				"qZe6e5d7l3uXe1epl3qruX/187rcv9y/Wq3V5vUR6+sW69t5Oi/nfQm5Qq6I37eQLWQL2SLUZQvZQrbI/24hX8gX8oV8IV+kHvlCvig9" +
				"MoaMIWPIGDJG6ZExZIxWlzPkDL+nkDNaXc6QM0Zt1EZtXr9i3tcYtf37I/bnRzIkQzIkQzIkQzIkQzIkQzIkQzIkQzIkQzIkQzIkQzIk" +
				"QzIkQzIkQzIkQzIkQzIkQzJk6+FIjuRIjuRIjuRIjhz1+bomS7LkvP7Jefupvntvf96KpVhq/X1+Oe9LsRRLsRRLsRRLsRRLsRRLsRRL" +
				"sRRLsRRLsRRLsRRLsRRLsRRLsRRLsRRLsRRLsRRLsRRLsRRLsRRLsRRLsdSosxRL7d/X2p//NkuzNEuzNEuzNEuzNEuzNEuzNEuzNEuz" +
				"NEuzNEuzNEuzNEuzNEuzNEuzNEuzNEuzNEtzNEdzNEdzNEdzNEf732qGZmh/j2ZohpF11t+ffy4j58g5co6cI+fIOXKOjCPjyDgyjowj" +
				"48g4Mo58I9/IN/KNfCPfyDfyjWwj28g2/fo1/b6ObCPbzM/H7vtgd99u/27/bv/u87/bv9u527nbufvM7/bsPuc74+5zvo+5+XM57Djs" +
				"OOw47DjsOOw4fF8ddhx2HHYcdhy+rw57DnkOew57Dt9Xp7nT3GnuNHeaOc2cZk4zp/7Td+Sp/9T/0PvQ+9D70PfQ99D3sPOh56Hnf/us" +
				"TeM="],
			&"cape": [2120,
				"eNoV1TmSgzAURdHEgbdkhAaEEGGPnsfe/yb6OLiBXap6l89/Yjd8bHbDJ77wjR/8Yo8Djptd+Njuwie+8I0f/GKPA444OXfGBVfccN/s" +
				"xtN2N55x2Q67j82w+8TXZhg+tsPwiS98+/2DX+xxwBEnnHHBFbfNIH+QP8gf5A/yB/lDOOEMOeGKG+7OP/DcBHlBXpAXhm/84Bd7HHDc" +
				"Bs8ZPGfwnEFOkBPkBDlBTgjvMyecccEVN9zxwBMv/G2D5w6eO3juMDo3Ojc6Nzo3Prdj+NiM4RNf+MYPfrHHAUeccN6M48d2HD/xhW/8" +
				"4Bd7HHDECWdcnL/ihjseeOKFv80YL9sxXnHDHQ/wiS/8baMZRDOIZhDNIJpBNIPIIXKIHCKHyCGO7//3OOCIE8644Iob7njgidc2Ruej" +
				"89H56Hx0nlPkFDlFTpFT5BTj+zyn9LdNvBKvxCvxSrwSr+TdJO8meTfJu0neTeKauCauiWvimrgmrolr4pq4pvF99oIrbrjjgSdekMst" +
				"cUvcErfELXFL3BK3bK+yvcr2KturbK+yvcr2KturbK8y98w9c8/cM/fMPXPP3HN4nznhjAuuuOGOB554QR7vzDvzzrwz78w78868M+/M" +
				"u+ha0bWia4Vj4Vg4Fl0rulZ0reha0bWia0XXiq4VXSu6VnStcC1cC9fCtXAtXAvXwrVwLVwL16JrRdeKrpXwwt+m8Cq8Cq/Cq/CauExc" +
				"Ji6TeU3mNZnXZF6TeU3mNZnXZF6TeU0cJg4Th4nDxGEK7zMnnHHBFTfc8cATL8gzr8m8JvOazGsyr4nXxGviNfGaeFWZVWaVWWVWmVVm" +
				"lVllVplVZpVZ7Ve1X9V+VftV7Ve1X9V+VftV7VeVW8f32QuuuOGOB554Qa79qvar2q9qv6r9qvar2q9qv2ZeM6+Z18xr5jXzmjnMHGYO" +
				"M4eZwzy+/9/jgCNOOOOCK26444EnXttZH2d9nPVx1sdZH2dOM6eZ08xp5jRzmuP7PCd9bO6v5v5q7q/m/mrur+b+au6v5v5q7q/m/mru" +
				"r8a1cW1cG9fGtXFtXBvXxrVxbVyb+6u5v5r7q7m/mvurub+a+6u5vxq3xq1xa9wat8atcWvcFvu12K/Ffi32a7Ffi/1a7Ndivxb7tZjp" +
				"YqaLmS5mupjpYqaLd71410t4nznhjAuuuOGOB554QR7vhfdixosZL2a8mPFixosZdz3setj1sHPr3Dq3roddD7sedj3setj1sOth18Ou" +
				"h10Pux52jp1j59g5do6dY+fYOXaOnWPn2PWw62HXw9W3ffVtX33bV3mrvFXeKm+Vt8pbzWI1i9UsVjmrnFXOKmeVs8pZvcfVe1x921ff" +
				"9tW3fZWzevbVs6+e/R91ZMMf"],
			&"weapon": [832,
				"eNoV0EmO2zAUBNBlgECLPpP1Sf5S5nlO2tP9r5DnRcE2YVZJb+znbewXucptG+V3XZ5G+V23p3k6b/N0kavctrk/izN3pjtzf5zdt1nO" +
				"3Z3uTnfn4245H86G/w5n47at07Oc5SJXeZzdt6V36V16l96ld+ldepfepXfpXXqX3jWc6166l+716B73rfW3/tbf+lt/6+99vux9Sb/o" +
				"PT4PeSWv5Y28lXfyXj74z0f55Ptn+SJf5Zt8lx/yU37Jb/kjf/3/n0/73qO9R3uP9h7tPbrsl/2yX/bLftkv+2W/7Jf9sl/2y37ZL/tl" +
				"v+yX/bJf9st+2S/7Zb/sl31ezat5Na/m1byaV/NqXs2reTWvsAqrsAqrcAqncAqncAqncAqncAqncAqncAqncAqncAqncAqncAqncAqn" +
				"cAqncAqncAqn7I9tz8MpnMIpnMIpnMIpnMIpnMIpnMIpnMIpnMIpnMIpnMIpnMIpnMIpnMIpnMIpnMIpnMIojMIojA7PeHjGwzMenvFw" +
				"53DncOdw5z/yqcPR"],
		},
	},
	&"Ranger": {
		"rig": Vector3i(44, 6, 3),
		"palette": ["242731", "304c42", "3e302e", "436354", "4e4c3a", "52566c", "5d4338", "6e5d47", "739176", "78918a", "83849a", "88604a", "91b7c0", "a9a9bb", "ad794c", "add7d9", "b8ad86", "d0ad70"],
		"parts": {
			&"left_leg": [976,
				"eNoV0juS40AQQ0GHt1IBRdLd7+xIuv9RNmWU1c9ARvSjP45Hf7pf7rf74/66L/fPfbune7n38Vjtale72tWudrWrXe1qV3tqT+2pPbWn" +
				"9tSe2lN7ak/tqb3suPSX/tJf+kt/6S/9pb/0l/7S37pbd+tu3a27dff3MTzDMzzDMzzDMzzTz/vTvdz7GJ7hGZ7hGZ7hGZ7hGZ7hGZ7h" +
				"GZ7hGZ7hGZ7hGZ7hGZ7hGZZhGZZhGZZhGZZhGZZhGZa5tTzDMzzDMzzDMx/P/TzCFKYwhSlMYQpTmNJP83LvI0xhClOYwhSmMIUpTGEK" +
				"U5jCFKYwhSlMYQpTmMIUpjCFKUxhClOYwhSmMIUpTGEKU5jCFKYwhSlMYaq/V65ylatc5SpXucrVfrqXex/lKle5ylWucpWrXOUqV7nK" +
				"Va5ylatc5SpXucpVrnLV3ytb2cpWtrKVrWxlK1vZylaucpWrXOUqV7mWZVmWZVmWZVmWZe1f+9f+tX/tX/vX/t3P+/NYu9futXvtXrvX" +
				"7rV77V671861c+1cO9fOtXPt/A+Ej8d9"],
			&"left_boot": [968,
				"eNoV0kuupDAQRNEeMXlLIjNsA/Xf/376MAgVZV0BR2LP/LdnbXsOO+2yhz3tZW/72HfbxzTt0A7t0A7t0A7t0A7tuNvftk/91E/91E/9" +
				"1E/91E/91E/91C/90i/90i/90i/90i/90i/9oT20h/bQHu+//fj87SfP6fx0fp5bZdqyw+7/lz3saS9728e+9tuKsRiLsRiLsRiLsRiL" +
				"sRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsZaesziLsziLszjrdM5ZnHU7L9fXsTVv83bu69Mue9jTXva2j33t" +
				"tzVv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv88b3G97k" +
				"vj7tsoc97WVv+9h3C2tYwxrWsIY1rGENa1gz7va3hTWsYQ1rWMMa1rCGNaxhDWtYwxrWsIY1rGENa1jDGtZwhjOc4QxnOOP7DWc4wzm8" +
				"7/C+w3uMef8684zhGcMzhnsM9/gP96q8ng=="],
			&"left_arm": [440,
				"eNoVzsuNxDAMBNGDkjKbgCU5jf3Zk38Q+3zgpQhU9XF+jeP8dj/u1/25exwTm9jEJjZf9oxjYQtb2MIWtrGNbWzfoziLsziLszjrfPkz" +
				"ird4i7d4i7fmyz+juIu7uIu7uGvh/MVf/PX6N37xXPiFX/h1j+hGN7rRjW7Olz8j00872tGOdrQz399nZPnpRz/60Y9+9LP9bIgNsSE2" +
				"xIbYEBtiQ2yIDW1D29A2tA1tQ9vQ+q3f+q3f+j1f/oxefvqt3/qt3/qt39tPv/Vbv/Vb/x/BCV3q"],
			&"left_forearm": [436,
				"eNoV0EFuwzAQA0CgB6E/srgXS3pDa8dx/v+OjA+8cAkNoG0/27a/5JJ328YhuqEbuvF0d9umfuqnfuqnfuqXbumWbr1b3w855SWXPN3d" +
				"+vj76eNfDjnF3fvd+30890/r02baTJtpw+qszuqsPm2WzbJZNsuG3df12x973S388MMPP/zwww8//PDDDz/8jOf+aeGHH3744Ycffvjh" +
				"hx9++OGHH3744Re72MUudjGLWf60mMWs8fS2vOIVr/xt8YpXvOIVpzjlj4tTnOJ8Ab8NWyo="],
			&"right_leg": [1104,
				"eNoV0juS40AMREGH5xKJAmDt/Eea+x9lkwasLuNlRF+P9+N6fLhP9+W+3Y/7Pa7zzXk/vZ/eT++n99P7eb8/j+uyuWwum8vmsrlsLpvL" +
				"5rIp7+W9vJf38l7e6/eoxz/35t7dh/t0X+7b/bh783Qv93eUptJUmkpTaSpNpak0laY6bU9bbaWttJW20lbaSltpK2112V62paPstZbW" +
				"0lpaS2tprbu17Mu+7GMXu9jFLnaxy+8RnvCEJzzhCU948rjfn+7l/o7whCc84QlPeMITnvCEJzzhCU94whOe8IQnPOEJT3jCEpawhCUs" +
				"YQlLWMISlrAktjzhCU94whOe3J48j2ZqpmZqpmZqpmZqpn7cm5f7O5qpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqp" +
				"mZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmcbfG67hGq7hGq7hGq7hmse9e7m/Y7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iG" +
				"a/y9YRu2YRu2YRu2YRu2YRu2YRuu4Rqu4Rqu4RquZVmWZVmWZVmWZVn9q3/1r/7Vv/pX/573+/NY3at7da/u1b26V/fqXt2rc3WuztW5" +
				"Olfn6vwP9R3npQ=="],
			&"right_boot": [1008,
				"eNoV0juu5DAQA8CNnLw7jSWyPd/732fLAaG2QEgqwOvcxzpzrGVd99pjbfM2b3PMybEf699+bOs9V0YuecpL3vKR77HPJbrO3afuqXvq" +
				"nrqn7ql76p5393fspe/+7f7t/r30l/7SX/pLf+kv/aW/9b1xe+P2xr31t/7W3/pbf+tv/egy7NsQ3bz/dj5/uzy1X/vtkceSLZH7e+SS" +
				"p7zkLR/5yu8IYxjDGMYwhjGMYQxjGMMYxjCGMYxhDGMYwxjGMIYxjGEMYxjDGMYwhjGMYQxjGMOYrc8ZznCGM5zhTO1zhjO3c8yTo7zl" +
				"7eOeKyOXPOUlb/nIV35Hectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre8" +
				"5S3v+H+Hdx73XBm55CkvectHvsewDuuwDuuwDuuwDuuwDuucd/d3DOuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDutwDudw" +
				"DudwDuf4f4dzOIfz8t7Ley/vuNa92nPH5Y7LHZczLmf8B/fYyh0="],
			&"right_arm": [440,
				"eNoVzrmVxDAMREGDeYmUntAIYi9p8g9iiwac/kbhPr7GfXy7H/fr/twz7mmf9mmf9mmfe3/HvbSlLW1pS1va0k7t1E7t1E7tfEZxilOc" +
				"4hSnjr2/o1jFKlaxilWsmrt9RrGKVaxiFatYtTRWsYpVrNrWqV32y37ZL/v1jPghfogf4of4Icfe3xF++OGHH37m3j8j7LDDDjvssMMN" +
				"N9xwww033HDDDbe5zW1uc5vb3GY2s5nN7Lm3dzSvec1rXvOa1axmNesfFWxjAA=="],
			&"right_forearm": [456,
				"eNoV0MuJQ0EMRUHwopms3N3wdBWAx//843C9hTY6ggId18c4rk/zMu9xzP/LMe/GftpP+3nuP+NYt8ux9KUvfelLX/rSt7a1rW1ta/s9" +
				"6no3D/M0L3PuPqPm7VK84tV8GJ1XvJpn/45iFrOYtdwwi1nMYtZys92wi13bDbv2669Oe39G+OGHH3744Ycffvjhhx9++Jln/47www8/" +
				"/PDDDz/88MMPP/zwww8//PCb3exmN7uZzWw/bmYze557t7zmNa/9uHnNa17zmtOc9uPmNKc5P2H2ZWo="],
			&"torso": [3232,
				"eNoV1ltyGtkSQNEIE37os4dj4OTrFCO417b8kpHd3fMfQi8+MgRBFhR7qaK4xPPpEl/Nt9MlvxjP0/P0vDwvz8vz8rw9bo/72+l6fn26" +
				"nn8/XS/+Xvxdn95c12fzfLqur6drfDEex+Ox/fhufpif5sX8Ol193tXnXX3e1edd007aSTtpJx8799PVeVydx9V5XJ3HteyVvbJX9spe" +
				"2Wt7zvHqHK+Pc2x7ba/ttb22N85znOfYG3tjb+yNvbE39rad/fnN+vj13fr4zXw3P8xP8/JunZ+N185eO3vt7LWz186P136Z+9PSZ+mz" +
				"zn+e1sX+xf7F/sX+xf7F/sX+xf7Fvo5Lx3Wxf/X46vH6/2npuHRcOi4dl45Lx6Xj0nHpuOJ+WlouLZeWS8ul5dJyabm0XFqufOy9npae" +
				"S8+l59Jz6bn0XHouPZeeS89VdjVdmi5Nl6ZL06Xp0nRpujRdbVfXpesa++P7ju+r7dJ2abu0Xdqusa/v0jc+Pr8LjUPj0Dg0Do1D4/j4" +
				"y7za+W3+vInzl3ehe+geuofuoXvoHrqH7qF76B66h+6hd+gdeofeoXfoHXqH3qF36B1ax/rfKfQO/8fh/zjWF4+fzddTMAgGEY/H38x3" +
				"88P8NC/ml7mfgkEwCAbBIBgEg2AQDIJB5P1t5Kv5/TY4BIfgEByCQ3AIDsEhOETZL/tln0WwCBbBIlgEi2ARLIJFtP2234/9P29jfCc2" +
				"wSbYhP/78H8fo81owybYBJtgE2yCTbJJNskm2SSbZJNskk2ySBbJIlkki2SRLPL8eP3+lCySRbJIrVPr1Dq1Tq1T69Q6tU6tU+tc38x3" +
				"88P8NC/m1ynDftgP+zySR/JIHskjeSSP5JHx2L+b11OmY9IxbJJNskk2ySbZJJtkk2ySTbJJNlmOK8cxSkbJKBklo2SUjJJRMkpGySgZ" +
				"ZTvPdmw7llfySl7JK3klr+SVvJJX8kpeyStZJatklaxynj8kq3QdpesoR+PRmFWySlbJqlgVq2JVrIpVsSpWxaq4FJc6Px7fn4pLcSku" +
				"xaW41NV7XL3H1XtcvcfVe7AqVsWqWBWrYlWsilWxKlbFqlgVq2JVrIpVsSpWxapYFatiVayKVbGqeOzfzeupWBWrYlWsilWxKlbFqlgV" +
				"q2JVrIpVsSpWxapYFatiVayKVbEqVsWqWBWrYlWsilWxKlbFqlgVq2JVrIpVsSpWxapYFatiVayKVbEqVuW6KlbFqub7h3JdleuqRvfR" +
				"nVU9rI5Pf9Xx+a9m1syaWTNrZs2smTWzdn2166tdX+36atdXc2yOfX68fn9qjs2xOTbH5tjMmlkza2bNrJk1s2bWzJpZM2tmzayZNafm" +
				"1JyaU3NqTs2pOXU8du6nZtNsmk2zaTbNptk0m2bTbJpNs2kmzaSZNJNm0kyaSTNpJs2kmTST5tAcmkNzaA7NoTk0h+bQHJpD92P/z9tm" +
				"0SyaRbNoFs2iWbTrplk0i3bdtOumWTSLZtEshsNwGA7DYTgMh3H/Gfefcf+Z86d3c/5svphn4xg2w2bYDJthM2yGzbAZNsNm3IfGfWjc" +
				"h8Z9aNyHxn1o3IfGfWjYzeWx9/f7ufxj/n0/HIfhMByGw3AYDsNhNawmHo+/me/mh/lpXswvcz8Nq2E1rIbVsBpWw2pYDavJx97raTgN" +
				"p+E0nIbTcBpOw2k4jd8E4zfBMBpGw2gYDaNhNIyG0TAavwmGyTAZJsNkmAyTYTJMhsnMy4dhMkyGydZ567x13jpvnbfOW+et89Z567x1" +
				"3ue7eX3aOu+L4y6OuzjO763t99bWfeu+dd+6b9237vviON237lvLreXWcmu5tdxabi23llvLrePWceu4ddw6bh23jlvHnY+d+2lruDXc" +
				"Gm4Nt4Zbw63h1nBruDXc+m39tn5bv63f1m/rt/Xb+m3ttnZbt63b1m3rtnXbum3/y1uzrdmh2aHZodmh2aHZodmh2aHZodmh2aHZodlx" +
				"fn13aHNoc2hzaHNoc2hzaHNcXt8fl9/mj/nb/GP+fX/odOh06HRocmhyaHJocvjuh+9++O6H7374fofvd/h+N+d0c04353RzTjfndHNO" +
				"N+d0c04353RzTjefefOZN59585k3n/kf3dm7zg=="],
			&"head": [2880,
				"eNoV1kuKHLgSQNGXFIbG+NH7sSXFR1JtxK6vvf9xHw8EWYQm95SSjO/x/vV7fDifX7+nz+lz+lw+l8/1+fXH/PX4MV+cV+fNeXc+nM/H" +
				"j/Xr6cd6cV6dN+fd+XA+n36EWZiFWZiFWZiFWZqlWZqlWZqlWZqVWZmVWZmVWZmVWZu1WZu1WZu1WZtts222zbbZNttm+/NpjF+PMV6c" +
				"V+fNeXc+nM/HmD8dc41D49A4NA6NY/6d/36M9fNpaB1ah9ahdWgdWofWsX4/jXBH89A8NA/NQ/PQPDSPcCfd0T60D+1D+9A+tA/tI90p" +
				"dxgMBoPBYDAYDAaDwSh32h0Wg8VgMVgMFoPFYDHane3O/vXP2C/Oq/PmvDsfzqfz+2mOn4/JZrKZbCabyWaymWzm+P2YfCafyWfymXwm" +
				"n8ln8pnz750/j8loMpqMJqPJaDKajCajyWiuP0+T04xfX2e8OK/Om/PufDifjnvhHquZ7qV76V66541Ob3R6o5PVTPd4zXKn3Km3L9Pb" +
				"nd7u5DTLnNXs92+TyWx/75//zL/t+8/T0r/0L/1L/9K/9C/9S//Sv8afx2KwGCwGi8FisBgsBovBYrAYLAaLwWKwGCwGi8FisBgsBovB" +
				"ip9fF4PFYDFYDBaDxWAxWAwWg5XuMVgMFoPFYDFYDBaDxWAxWOUOg8VglTsMFoPl+7s4LA6rzdu8zfv939UfXxaTxWTt129rvzn+5hJc" +
				"gktwCS7BJbgEl+ASXIJLcAkuwSW4BJfgElyCS3AJLsEluASX4BJcgktwCS7BJbgEl+ASXIJLcAkuwSW4BJfgElyCS3AJLsEluASX4BJc" +
				"gkuUe2yCTbAJNsEm2ASbYBNsot3ply/BJ/hEv/8v2p12h1Ewim22zRgFo2SUjJJRMkpGySgZJaNklIySUTJKRskoGSWjZJSMklEySkbJ" +
				"KBklo2SUjJJRMkpGySgZJaNklIySUTJKRskoGSWjZJSMklEySkbJKBklo2SUjJJRMkpGySgZJaNklIySUTJKRskoGSWjbHcYJaNklIxy" +
				"v37J/fb/ZJSMilExKkbFqBgVo2JUjIpRMSpGxagYFaNiVIyKUTEqRsWoGBWjYlSMilExKkbFqBgVo2JUjIpRMSpGxagYFaNiVIyKUTEq" +
				"RsWoGBWjYlSMilExKj7Fp/gUn+JTfIpP8Sk+5ftVbIpNeT/FprgUl+JRPJpH82gezaN5NI/m0TyaR/NoHs2jeTSP5tE8mkfzaB7No3k0" +
				"j+bRPJpH82gezaN5NI9m0SyaRbNoFs2iWTSLZtEcmkNzaA7NoTk0h+bQHJpBM2gGXe//dn186fr81gyaQettva239W69W+/Wu/VuvVvv" +
				"1rv1br1b69a6tW6tW+vWurVurXv+vfPnsbVurVvr1rq1bq1b69a6tW6t2+/L1rl1bp1b59a4NW6/KVvf1rf1bX1b29a2/Y5sbdtvyPb/" +
				"3f6/W9fWtf2GbG1b2/b7sfVtfUfb0Xa0HW1H29F2tB1dR9fRdXQdXUfX0XXm3/nvx9F0NB1NR9PRdDQdTUfT0XT0HHvFsVcce8WxVxx7" +
				"xbFXHHvF0XZ0HXvFsVcce8WxVxx7xbFXHHvF0Xj0HXvFsVcce8WxVxx7xbFXHHvF0Xp0HnvFsVcce8WxVxx7xbFXHHvFYXDsFcdecewV" +
				"x15x7BXHXnHsFcdecdhc3Vf31X11X91X99V99V69V+/Ve/VevVfv1Xl1Xp1X59V5dV6dV9/Vd/VdfVff1Xf1XV1X19V1dV1dV9fVdfVc" +
				"PVfP1XP1XD1Xz7UzXjvjtTNeO+O1M14747UzPns7z97Os+/Is7fy7K08+y48exvP3saz7/5/3V6VeA=="],
			&"cape": [2120,
				"eNoV1UmOgzAURVFFWVUwbjDGDKtN39b+N1EngztIZOldPv+Z3fCx2Q2f+MI3fvCLPQ44bnbhY7sLn/jCN37wiz0OOOLk3BkXXHHDfbMb" +
				"T9vdeMZlO+w+NsPuE1+bYfjYDsMnvvDt9w9+sccBR5xwxgVX3DaD/EH+IH+QP8gf5A/hhDPkhCtuuDv/wHMT5AV5QV4YvvGDX+xxwHEb" +
				"PGfwnMFzBjlBTpAT5AQ5IbzPnHDGBVfccMcDT7zwtw2eO3ju4LnD6Nzo3Ojc6Nz43I7hYzOGT3zhGz/4xR4HHHHCeTOOH9tx/MQXvvGD" +
				"X+xxwBEnnHFx/oob7njgiRf+NmO8bMd4xQ13PMAnvvC3jWYQzSCaQTSDaAbRDCKHyCFyiBwihzi+/9/jgCNOOOOCK26444EnXtsYnY/O" +
				"R+ej89F5TpFT5BQ5RU6RU4zv85zS3zbxSrwSr8Qr8Uq8kneTvJvk3STvJnk3iWvimrgmrolr4pq4Jq6Ja+KaxvfZC6644Y4HnnhBLrfE" +
				"LXFL3BK3xC1xS9yyvcr2KturbK+yvcr2KturbK+yvcrcM/fMPXPP3DP3zD1zz+F95oQzLrjihjseeOIFebwz78w78868M+/MO/POvDPv" +
				"omtF14quFY6FY+FYdK3oWtG1omtF14quFV0rulZ0reha0bXCtXAtXAvXwrVwLVwL18K1cC1ci64VXSu6VsILf5vCq/AqvAqvwmviMnGZ" +
				"uEzmNZnXZF6TeU3mNZnXZF6TeU3mNXGYOEwcJg4Thym8z5xwxgVX3HDHA0+8IM+8JvOazGsyr8m8Jl4Tr4nXxGviVWVWmVVmlVllVplV" +
				"ZpVZZVaZVWa1X9V+VftV7Ve1X9V+VftV7Ve1X1VuHd9nL7jihjseeOIFufar2q9qv6r9qvar2q9qv6r9mnnNvGZeM6+Z18xr5jBzmDnM" +
				"HGYO8/j+f48DjjjhjAuuuOGOB554bWd9nPVx1sdZH2d9nDnNnGZOM6eZ08xpju/znPSxub+a+6u5v5r7q7m/mvurub+a+6u5v5r7q7m/" +
				"GtfGtXFtXBvXxrVxbVwb18a1cW3ur+b+au6v5v5q7q/m/mrur+b+atwat8atcWvcGrfGrXFb7Ndivxb7tdivxX4t9muxX4v9WuzXYqaL" +
				"mS5mupjpYqaLmS7e9eJdL+F95oQzLrjihjseeOIFebwX3osZL2a8mPFixosZL2bc9bDrYdfDzq1z69y6HnY97HrY9bDrYdfDroddD7se" +
				"dj3setg5do6dY+fYOXaOnWPn2Dl2jp1j18Ouh10PV9/21bd99W1f5a3yVnmrvFXeKm81i9UsVrNY5axyVjmrnFXOKmf1HlfvcfVtX33b" +
				"V9/2Vc7q2VfPvnr2f5cXubc="],
			&"weapon": [212,
				"eNoNw8cNgDAQAMEOThRD/N+XYEyOxhjovwN2pIl1lFgnzly4cuPOQxLt2HPgScdLUm1p6XlLpg0NAx/JtWLNl58UWkaFVqzZ0LClZcee" +
				"A0dOnLlw5cadB086XvS8Gfjw5Rf9gI8vVQ=="],
		},
	},
}
