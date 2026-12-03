extends RefCounted

# Generated from build_meridian_pixels.py. Each part stores x, y, z and palette index.
const MODELS := {
	&"Fighter": {
		"rig": Vector3i(35, 8, 4),
		"palette": ["242731", "3e302e", "44454e", "485862", "593b32", "5d4338", "6e5d47", "7c8790", "825747", "884b38", "88604a", "914d44", "9e593b", "a3adb0", "a68757", "a96343", "ab6342", "b77b64", "b87754", "bcb4a2", "bd774c", "cf9b75", "d0ad70"],
		"parts": {
			&"left_leg": [1028,
				"eNoV00lu40AQBECgf+WujeRtFlui/v8YBw916UwoAxD41X/WV/91/9x/9+1+3Mu93b2+Rmd0Rmd0Rmd0Rmd0DvkhP+SH/JCf3k5vp7fT" +
				"2/m9tq1ta9vatnY/bz/u5d7udp+1bW1b29a2tW1tW9vWHh1b29a2tW3tQ37ID/kht7vtbrv72T3lp/yUn09u49K5dC6dS+fSuXSu9wrG" +
				"YAzGYAzGYIx+stt9VjAGYzAGYzAGYzAGY4wOZ3AGZ3AGZ3AGZ3DGocMarMEarMEarMEarMEarMEarMEarMEarMmarMmarMmarNlPdrvP" +
				"StZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkLf9/8RZv8RZv8RZv9ZPf7rOKt3iLt3iLt3iL" +
				"t3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3ibt3mbt3mbt3mbt/vJ79W+jeZt3uZt3uZt3ubteTqf1b6RZm7m" +
				"Zm7mZm7mZm7mZm7fTXM3d3M3d3M3d3M397AMy7CM7bE9tsf2zPP2cu819sbe2Bt7Y2/sjb3x2+O3x2//AqTCy9s="],
			&"left_boot": [1144,
				"eNoVzzl2wlAQRcFIiXdETxoRsP8NuRS8Y+Hfwa3X7MtrDjvtsrfd9lle62beV++r99X76n31vj7v3+W1udncbG42N5ubzc3mZnOzudnd" +
				"7G52N7ub3c3uZnezuzm8H94P74f30/fp+zyXmM12O+z5fdnbbvvYdwmdoTN0hs7QGTpDZ+iM9bn5LaE1tIbW0BpaQ2toDa2hNTZ3ekNv" +
				"6A29oTf0ht7QG7u73Z3u0B26Q3cc918cn784/Z8hGOIxXL6vY0mWZMl5vk+77G23fexrvyV5kid5kid5kid5kid5kid5kid5kid5kid5" +
				"kid5kid5kid5kid5kid5kid5kid5kid5kid5kid5kid5kid5kqd4iqfm+T7tsrfd9rGv/ZbiKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7i" +
				"KZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7maZ6e5/u0y95228e+S7M0S7M0S7M0S7M0S6/PzW9plmZplmZplmZp" +
				"lmZplmZplmZplmZplmZplmZplmZplmZplmZplmZplmZplmZplmYZjpnn72mXve22zzIMwzAMwzAMwzAMsz7v32X0j/7RP/pH/+gf/aN/" +
				"9I/20T7aR/toH+2jfbSP5tE8mkfz6Bydo/MfHsHbtg=="],
			&"left_arm": [960,
				"eNoV00nKpEAQgNGli6KPUzFBm2qfoIf6h7r/Qfq5CFC+RF4g+dz/Pp77P/MyH9tz/zRf5nt7Lm1pS1va0pa2tEM7tEM7tEM7tEM7tVM7" +
				"tVM7tVM7tcvz9bXFzw/zae7n7y32P49gCZbYX951lmCJ/e7vLXiCJ5bOEzzBEzyxdJ44NJ7gCZ7giUPjiVPjCZ7gCZ44tUu7Xkbji9t3" +
				"ab8+fyRnciZnciZnciZnciZnciZn7nd/b8mZnMmZnMmZnMmZnMmZnMmZnMmZnMmZnMmZnMmZnMmZnHn5LmuyJmuyJmuyJmuxFmuxFmux" +
				"FmuxFmuxFmux1n7391asxVqsxVqsxVqsxVr+c/EWb/EWb/EWb/GWf13MxVzMxVzMxVzMxVzMxVzMxVzMxVzMzdzMzdzMzdzMzdzMzdzM" +
				"zdz73d9br9+PXs6xN3uzN3uzN3uzN3sfzvA3f/M3f/M3f/M3f5/O2KHt0HZoO7Qd2g5th7ZD8zd/8zd/8zd/8w/rsI77M6zDOqzDOozD" +
				"OIzjDg3jMA7jMA7f8A3fuEfDN3zDN3zDNVzjHg3XcA3XcA3HcPwHukTIew=="],
			&"left_forearm": [1072,
				"eNoV1E1O60AQRWG9QZSBZ2+QfQBxVbUzwLbkSEDi/ML+l8LH4CohtymfI3X5ZVl3L8tFrt3LcvN5370uJznL2r0uF7nKTe7y8Ptz97Z8" +
				"ypecurflLKtc5Co3uctDnvLt3M9uv3zIZ7dfvuQkZ1nlst0vV7n5fpeHPOVbfrr9UX+8bvv386Z/X+UiV7nJfdOPX//68SRn0Y/6UT/q" +
				"R/2kn/STflpFP+kn/aSf9bN+1s/+f9bP+lk/65ePrsfd4+5x97j7Zd32uHvc/XKTu98e8pRv+en6ozPY+z/2420b+AN/4A/8gT/wB/7A" +
				"H/hjXEWPP/DH+Nc/NsEhOASH4BAcgkNwCA4xOcMjeASPmJ3hEfP1f/AIHsEjeASP4BE8gkfwCB7BI3gEj+ARPIJH8AgewSN4JI/kkTyS" +
				"R/JIHskjeSSP5JE8kkfyyPGvf2ySR/JIHskjeSSP5JE8kkfySB7JI3kkj+SRPJJH8kgeySN5JI90j5JH8kj3KHkkj+SRPJJHckgOhb/w" +
				"F/7CX/gLf+Ev/IW/3KPCX/gLf+Ev7IW9sBf2wl7YC3thL9yFu3CXe1S4C3fhLtzl/hfuwl24C3fhLntT9qZwF+7CXbgLd+FuWBqWhqVh" +
				"aZO/Pbt5dvPsZhebXWxmNjObmc3MZmYzs5nZzGxmNrvY7OJgxwc7Pjg7ODs4Ozg7ODvY8cGOH7wbDt4NB93Bu+Hg3fALp0Lafw=="],
			&"right_leg": [1056,
				"eNoV00mOIzEMBEBADyuLm4zp3f7/YybqQBgQ08o4lPb1tfb1bX7WfnyYT+Ps4exxn/2av7W33bbbdttu2227bRfOwln8rLj+mQ/zab7M" +
				"t7nPf82fea14yOgKXaErdIWu0BW64nFn3iu2nN7QG3pDb+gNvaE3ttyWC7mQCzmWYInbEnIhF6+VXMmVXMmVXMmVXMmV1515r+RKruRK" +
				"ruRKruRKruRKpmRKpmRKpmRKpmRKpuRJnuRJnuRJnuTJ2xMyKZMyKZMyKZMy+beKtViLtViLtVjruncv817FWqzFWqzFWqzFWqzFWqzF" +
				"WqzFWqzFWqzFWqzFWqzFWqzFWqzFWqzFWqzFWqzFWqzFWqzN2qzN2qzN2qx93buXea9mbdZmbdZmbdZmbdZmbdZmbdZmbdZmbdZmbdZm" +
				"bdZmbdZmbdZmbdZmbdZmbdZmbdZmbdbxHQzv8A7v8A7v8M5171/mvYZ3eId3eId3eId3eId1WId1WId1WId1WIdzOIdzOIdzOIdz4t7r" +
				"4BzO4RzO4RzO4Tych/NwHs7DeTgP57nu/Wsd7+hwHs7DeTgP5+E8nMf7OZyH83AezuOtHLbDdtgO29P9z+v+/VlP9z3d93Tf03//A+57" +
				"2OI="],
			&"right_boot": [1144,
				"eNoVzzF240AMRMGIyR5K5KABSL7/hbYY9DPlQfDrfM51PmWxtrG173Xux7zf3m/vt/fb++39ft9/13ncPG4eN4+bx83j5nHzuHncHDfH" +
				"zXFz3Bw3x81xc9yU9/Je3st7fMd3ctXnsWNl7++2sbWv/a7SWTpLZ+ksnaWzdJbOut+bv6u0ltbSWlpLa2ktraW1tNbjTm/pLb2lt/SW" +
				"3tJbeuu4O+50l+7SXbqr9l/V91/F/xmKoV5D++66whKWfN7vWNvY2td+9neFJzzhCU94whOe8IQnPOEJT3jCE57whCc84QlPeMITnvCE" +
				"JzzhCU94whOe8IQnPOEJT3jCE57whCc8zdM8/Xm/Y21ja1/72d/VPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3T" +
				"PM3TPM3TPM3TPM3TPM3TPM3TPM3TPM0zPMMzn/c71ja29rXfNSzDMizDMizDMizDMvd783cNy7AMy7AMy7AMy7AMy7AMy7AMy7AMy7AM" +
				"y7AMy7AMy7AMy7AMy7AMy7AMy7AMy7Asx37ev7G2sbXvtQzLsAzLsAzLsAx7v++/a/Wv/tW/+lf/6l/9q3/1r/bVvtpX+2pf7at9ta/m" +
				"1byaV/PqXJ2r8z8qDeSm"],
			&"right_arm": [960,
				"eNoV00mK3EAQQNGlFoWPZE1GMe267erqrvsfxE+LgBQ/QA+SvNa/j2v9Z57ma7nWl/k2P8u1fT6uTd/0Td/0Td/0Td/1Xd/1Xd/1Xd/1" +
				"XT+0Qzu0Qzu0Qzu00/n8XuL3l3mZ+/yzxPr5CKZgivXpW2cKpljv/l5i+3gEW7AFW2z22IIt2IItNnt8wRd8sdvhC77gC77Y7Rx2OIMz" +
				"DjucwRmcwRmHnVM7n0bjjtt9an9ev5I/+ZM/+ZM/+ZM/+ZM/+ZM/17u/l+RO7uRO7uRO7uRO7mRO5mRO5mRO5mRO5uRN3uRN3uRN3uRN" +
				"3jx15mRO5mRO5mRO5mIu5mIu5mIu5mIu5mIu5mKu9e7vpZiLuZiLuZiLuZiLuXiLt3iLt3iLt3iLtViLtViLtViLtViLtViLtViLtViL" +
				"tVmbtVmbtVmbtVmbtVmbtVl7vft7adZmbdZmbdZmbdZmbdZmbdZmbdZmbdZmbdZmbdZmbdZmbc7mbM7mbM7mbM5hGqbxjoZpmIZpmIZn" +
				"eMYbGp7hGZ7hGXc9POP9DM/wDM/wjHsenvF+hmd4hmd4xv/H//8DqBDXXQ=="],
			&"right_forearm": [560,
				"eNoV0sttxDAQA1Dk4AbSUCQd1sNR4v3130veHniQafMBgm/jOm7jLg95HrfpPJ2n83we58+fXHKXh3yevY5z7K9z/Mqf6G2cNk4b59BP" +
				"/dRP/bxEb/P8bE790i/90i/fL/3SL/16HcUtbnGLW9ziFre4xa1xiZ5b3Bqf/n0Uu9jFLnaxi13sYtf0Dr/4xa/lHX6tx3fxix9++OGH" +
				"H3744Ycffvjhhx9+xqd/H+GHH3744Ycffvjhhx9++OGHH3744Te/+c1vfvOb3/zmN7/de/Ob3/zmN7vZzW52s5vd7GY3t7nNbffe3OY2" +
				"t7nb5ra5bW6b2/+wbWwb28Y/eup4VA=="],
			&"torso": [1840,
				"eNoV1UtuHDcUQFEEgmEDhUwy0GIkku9DapzY7k+y/43k9IBo8bGgOrdbqv6Yt+tj3q+P9tr363P+tH5Zv62b9Zo9rs9lv+yX/Xrtn9dn" +
				"mIVZmIVZmKVZmqVZmqVZmZVZmZVZmbWZe36+7tlm/fz+uR9vY/5zjfnzjzF/Wb/9fLPu1uMaDINhMIz12j+vwTAYBsNgGAyDYTAMhsEw" +
				"GAbDYBgMg2EwjHafdh+WwTJYBstgGdvZdrZ/v419s79bfOfxPuff1+ScnJNzck7OyTk553xek3WyTtbJOlkn62SdrJN1sk7WyTpZJ+tk" +
				"nayTdbJO1sk6WSfrZJ19+zb7bjlrZ6yTdbJO1sk6Wed+fp/n9r54F+/iXbyLd/Eu3sW7eNcyZ17Mi3kxL+bFvJgX82Je8fyx4l/rvx+L" +
				"fbEv9sW+0lk6S2fl9+lYOpaOpWOV8+bQsrQsLcv7vrzvqx/flo6lY+lYOpaOpSP4gz/4gz/4gz/4gz/4Y7lmuWa5RktoCS2hJbSElghn" +
				"4UxTaApNoSk0habQFOmadI220BbaQltoC21R7lPuU67TGBpDY2gMjaExNIbG0BgaQ2P0/a/weYXG0BgaY9/+jH23Hm+pMTWmxtSYGlNj" +
				"akyNqTE1psbUmBpTY2pMjakxNabG1JgaU2NqTI2pMTWmxtSYGlNjakyNqTE1psbUmBpTY2pMjakxNabG1JgaU2NqTI2pMX2OqTE1psbU" +
				"mBpTY74az8/3PL/eS2tpLa2ltbSW1tJaWktr6St9pa/0lb7SV7pKV+kqXaWrdJWu0lN6Sk/pKT2lp/w9lo7SUTpKR+koHaWjdJSO0lE6" +
				"SkfpKB2lo3SUjtJROkpH6WgdraN1tI7W0TpaR+toHa2hNbSG1tAaWkNraA2toT0Hmr3Zm73Z23OgeZu3eZu3PQeatVmbtVmbtVnbc6B5" +
				"m7d52/9P+/9p3vYc2Jybc3Nuzs25OTfnZtyMm3Gv1/55bcbNuBk342bcjJtxM27GzbgZN+Nm3IybcTNuxs24GTfjZtyeq5txM27GzbgZ" +
				"N+P2nDq+e47vnsN3+A7f4Tt8h+/wnfXaP6/Dd/gO3+E7fIfv8B2+w3f4Dt/hO3yH7/AdrsN1uA7X4To8h+fwHJ7jOf/F8MXw5dqvfr0+" +
				"3v4HXzOMlw=="],
			&"head": [1624,
				"eNoV1Ftu40YQBdB8BIEHEDAWMtmNu17NPWQk2bKt/S9ijj4KNtkldt0Dst/W9+ktPtWXev7/OL2l63SdrtN1fZzf6q7cL/fL/XK/v09r" +
				"3c9rfaov/z+vH6cV7+cVH8qaZy/PXp69PHvl7bzSelpP6/Za9lr2WvZaZb2s23PZc9lz2XPZc9lz9UVd1U3pa32tr83Q+p4z9ePnGn2j" +
				"b/TN/WWN9e3edm/fTrHez7E+1F19qi/3vtXjFHE7hwwhQ8gQYV2GkCFkiLyeQ46QI+QIOSL1yBFyhBxRV6VHlpAlZInSI0vIErJE//4R" +
				"fVF65Yl+V3rlCXlCnpAnWu/8/yNG/+ifq9I/+kf/6J/Pf2P0j/6td+vderfeZ96td3/8iuNyiuP6GsftNRkkg2SQDJJBMkgGySAZJINk" +
				"kAySQTJIBskgGSSDZJAMkkEySAbJIOuiruqm9HFIDskhOSSH5JAckkNySA7JITkkh+SQHJJDckgOySE5JIfkkBySQ3LI+fwr58tf/RyS" +
				"Q3JIDskhOeTWu/Uev//J4/Kah30Pa8f7r2JSTIpJMSkmxaSYFJNiUkyKSTEpJsWkmBSTYlJMikkxKSbFpJgUk2JSTIpJMSkmxaSYFJNi" +
				"UkyKSTEpJsWkmBSTYlJMikkxKe96MSkmxaSYFJNiUkyKSXn3i0kxKSbFpJgUk2JSTGp/vNS+/1eHtcMakzpufzeP5tE8mkfzaB7No3k0" +
				"j+bRPJpH82gezaN5NI/m0TyaR/NoHs2jeTSL9p00i2bRLJpFs2gWzaJZNItm0SyaRbNoFs2iWTSL9n40i2bRLJpFs2gWzaJZtPejWTSL" +
				"ZtEsmkWzaBbNor0X7b1oBu29aO/FyD/yj/wj/8g/so/sI/vIPrKP7CP7yD1yj9wj98g9co/cI/fIPDKPzCPzyDwyj8wj8zjnRt6Rd5xz" +
				"I+/IO/KOvCPvyDvOuXHOjZwj3zgHxjk3zrmRZ3zz43sf3/s29zbrdiZvs+54Xj9O24zbjNtZvM24zbjNuM23zbfNt53D23zbfLseP3ff" +
				"X7YZDs86POvw28NvD32Hvj9TgXSP"],
			&"weapon": [148,
				"eNodzDEOgCAQAMHKUOGrLhEOBBQE9P8PcbWYctdJXP1vN14SMgoOnKhouNAxMHEblW1RcfBQBMRVeakkq5JRcOBERcOFjoGJ7/XYQBvx" +
				"ArrhIY8="],
		},
	},
	&"Rogue": {
		"rig": Vector3i(35, 8, 4),
		"palette": ["242731", "283b4b", "3e302e", "405969", "444258", "593b32", "5d4338", "6e5d47", "78888c", "7c8790", "825747", "884b38", "88604a", "9e593b", "a68757", "ab6342", "b77b64", "bcb4a2", "bd774c", "cf9b75", "d0ad70"],
		"parts": {
			&"left_leg": [1028,
				"eNoV0ztu60AQBMBkL+WdH8nsfWyJuv9hXAwm2W6oCxD41X/WV/91/9x/9+1+3Mu93b2+Rmd0Rmd0Rmd0Rmd0DvkhP+SH/JCf3k5vp7fT" +
				"2/m9tq1ta9vatnY/bz/u5d7udp+1bW1b29a2tW1tW9vWHh1b29a2tW3tQ37ID/kht7vtbrv72T3lp/yUn09u49K5dC6dS+fSuXSu9wrG" +
				"YAzGYAzGYIx+stt9VjAGYzAGYzAGYzAGY4wOZ3AGZ3AGZ3AGZ3DGocMarMEarMEarMEarMEarMEarMEarMEarMmarMmarMmarNlPdrvP" +
				"StZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkLf9/8RZv8RZv8RZv9ZPf7rOKt3iLt3iLt3iL" +
				"t3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3ibt3mbt3mbt3mbt/vJ79W+jeZt3uZt3uZt3ubteTqf1b6RZm7m" +
				"Zm7mZm7mZm7mZm7fTXM3d3M3d3M3d3M397AMy7CM7bE9tsf2zPP2cu819sbe2Bt7Y2/sjb3x2+O3x2//AqsAzd0="],
			&"left_boot": [1144,
				"eNoVzzl2wlAQRcFMkTdETxoRsP8NuRS8Y+Hfwa3X7MtrDjvtsrfd9lle62beV++r99X76n31vj7v3+W1udncbG42N5ubzc3mZnOzudnd" +
				"7G52N7ub3c3uZnezuzm8H94P74f30/fp+zyXmM12O+z5fdnbbvvYdwmdoTN0hs7QGTpDZ+iM9bn5LaE1tIbW0BpaQ2toDa2hNTZ3ekNv" +
				"6A29oTf0ht7QG7u73Z3u0B26Q3cc918cn784/Z8hGOIxXL6vY0mWZMl5vk+77G23fexrvyV5kid5kid5kid5kid5kid5kid5kid5kid5" +
				"kid5kid5kid5kid5kid5kid5kid5kid5kid5kid5kid5kid5kqd4iqfm+T7tsrfd9rGv/ZbiKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7i" +
				"KZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7maZ6e5/u0y95228e+S7M0S7M0S7M0S7M0S6/PzW9plmZplmZplmZp" +
				"lmZplmZplmZplmZplmZplmZplmZplmZplmZplmZplmZplmZplmYZjpnn72mXve22zzIMwzAMwzAMwzAMsz7v32X0j/7RP/pH/+gf/aN/" +
				"9I/20T7aR/toH+2jfbSP5tE8mkfz6Bydo/MfrEnc3A=="],
			&"left_arm": [640,
				"eNoV0Ltx5DAQBFADMS3mYxAkM7iTtFzln4gejDHQrOrXxdfxNV7Ht/tx7/Fa3st7ea/9fsbrlJ2yU3bKTtklu2SX7JJdz5jHf/flvt2P" +
				"e7udf8bUO/VOvVPv1DuXXO/UO/VOvfOU6Z16p965ey/ZLbtl93sEJzjBCU4cO3vcZwQnOMEJTnBi7fx3BCtYwQpWsOKU84IXvOAFL249" +
				"zGDGNu9nJDe5yU1ucvPY+WckN7nJTW5yc+38d6T/l+xkJzvZyU52+o/JT37yk5/85Cc/+clPfvGLX/ziF7+OnX9GrX/OdzvKjrKj7Cg7" +
				"yo46fbOj7Cg7yo6yo+yoyzc7yo6yo+woO8qOsqFsKBua3exmN7t5zWte83rt7BnNalazmtWsZjWjGc1oRjP+ANu/gbc="],
			&"left_forearm": [592,
				"eNoV0TFuwlAQBFApBUoabsPOuuL/L4okgEPC/e+SRzGFNfbOk3w63w+n8y4/8pBf+TucxvXtNG5yF/3QD/3QD/3UT/3Uz130Uz/1U7/0" +
				"S7/0y/dLv/RLv/SX/Vi2y3bZLttlu2yX7bJdtmvsorddtmu8+ueh7Jf9sl/2y37ZL/tlv6Z3GIqhGGp5h6HW470YiqEunx91+ZJvucpN" +
				"7rIfwxa2sIUtbGELW9jCFrawhS1sGa/+eQhb2MIWtrCFLWxhC1vYwha2sIUtbGELW9jCFrawhS1sYWu2Zmu2Zmu2Zmu2Zmu29s+ardma" +
				"rdmaq7maq7maq7maq7maqZmaqf2zZmqmZmqmtr25u7m7ubu5u03P7mzubO78A7hhdZk="],
			&"right_leg": [1056,
				"eNoV00mOIzEMBMCL3lUWNxnTu/3/x0zUgTAgppVxKO3ra+3r2/ys/fgwn8bZw9njPvs1f2tvu2237bbdttt22y6chbP4WXH9Mx/m03yZ" +
				"b3Of/5o/81rxkNEVukJX6ApdoSt0xePOvFdsOb2hN/SG3tAbekNvbLktF3IhF3IswRK3JeRCLl4ruZIruZIruZIruZIrrzvzXsmVXMmV" +
				"XMmVXMmVXMmVTMmUTMmUTMmUTMmUTMmTPMmTPMmTPMmTtydkUiZlUiZlUiZl8m8Va7EWa7EWa7HWde9e5r2KtViLtViLtViLtViLtViL" +
				"tViLtViLtViLtViLtViLtViLtViLtViLtViLtViLtViLtVibtVmbtVmbtVn7uncv817N2qzN2qzN2qzN2qzN2qzN2qzN2qzN2qzN2qzN" +
				"2qzN2qzN2qzN2qzN2qzN2qzN2qzN2qzjOxje4R3e4R3e4Z3r3r/Mew3v8A7v8A7v8A7v8A7rsA7rsA7rsA7rsA7ncA7ncA7ncA7nxL3X" +
				"wTmcwzmcwzmcw3k4D+fhPJyH83AeznPd+9c63tHhPJyH83AezsN5OI/3czgP5+E8nMdbOWyH7bAdtqf7n9f9+7Oe7nu67+m+p//+By22" +
				"2vI="],
			&"right_boot": [1144,
				"eNoVzzF240AMRMGM0Z5J5KABSL7/hbYY9DPlQfDrfM51PmWxtrG173Xux7zf3m/vt/fb++39ft9/13ncPG4eN4+bx83j5nHzuHncHDfH" +
				"zXFz3Bw3x81xc9yU9/Je3st7fMd3ctXnsWNl7++2sbWv/a7SWTpLZ+ksnaWzdJbOut+bv6u0ltbSWlpLa2ktraW1tNbjTm/pLb2lt/SW" +
				"3tJbeuu4O+50l+7SXbqr9l/V91/F/xmKoV5D++66whKWfN7vWNvY2td+9neFJzzhCU94whOe8IQnPOEJT3jCE57whCc84QlPeMITnvCE" +
				"JzzhCU94whOe8IQnPOEJT3jCE57whCc8zdM8/Xm/Y21ja1/72d/VPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3T" +
				"PM3TPM3TPM3TPM3TPM3TPM3TPM3TPM0zPMMzn/c71ja29rXfNSzDMizDMizDMizDMvd783cNy7AMy7AMy7AMy7AMy7AMy7AMy7AMy7AM" +
				"y7AMy7AMy7AMy7AMy7AMy7AMy7AMy7Asx37ev7G2sbXvtQzLsAzLsAzLsAx7v++/a/Wv/tW/+lf/6l/9q3/1r/bVvtpX+2pf7at9ta/m" +
				"1byaV/PqXJ2r8z+3leXM"],
			&"right_arm": [640,
				"eNoV0DmO5DAQRUGD9xIlAcVcvOmlVH3/i0zQSEOPwA9Ar+N7vI4f9+ve4zW/nDa1qc3dnvE69VM/9VM/9VO/tEu7tEu7nrGOL/ftftyv" +
				"e7vdP2PNf847YzEWYzEWY03vnMVZnMVZnMVZp7fLG2/xFm/x1vYub7d2a/d7BD/4wQ9+HLs97jOCG9zgBje4MXf/G8ENbnCDG9zgxumN" +
				"G9zgBje4wY1bZwc7tn0/I/nJT37yk5/H7p+R/OQnP/nJz7n730h2spOd7GQnO7nJTW5yk5vc5CY3ucktbnGLW9zi1rH7ZxS3uMUtbnGL" +
				"W8xiFrOYxSxe8YpXvOIVq1jFakYzmtGMtt2223bP/f2M9i/bdttu2227/cO23bbbdtv+Dx8qi5k="],
			&"right_forearm": [624,
				"eNoV0kFuwkAQBEApByu55EvxrhCengUDyf//kuLQB9MwXZK57ud23R/ylNd2HZ6H5+F5vLbj5y6nPOQp789+t2NfH8d+k7vo3TjcONw4" +
				"dv3QD/3Qj1P0bh7vm0M/9VM/9dPvp37qp37qL+d32S7bZbtsl+2yXbbLdtmu/RS97bJd+7v/28p+2S/7Zb/sl/2yX/Zr+A5DMRRDTd9h" +
				"qPn8LIZiqEt91SXSsuQmdzm/wxa2sIUtbGELW9jCFrawhS1s2d/93xa2sIUtbGELW9jCFrawhS1sYQtb2MIWtrCFLWxhC1vYwtZszdZs" +
				"zdZszdZszdZs7Z01W7M1W7M1V3M1V3M1V3M1V3M1UzM1U3tnzdRMzdRMbXu5u9xd7i53l//Tcme5s9z5BzEwhuE="],
			&"torso": [1480,
				"eNoV00tuGzEQAFEgAwRB1jmNTbI/pNeJbUlO7n+RPC0anmkOVFWS52Xerpd5v17a375fr/PdfJhPczPP3eN6Xe6X++V+Pe+/rtewC7uw" +
				"C7uwS7u0S7u0S7uyK7uyK7uyazvM1yezH9eYf66BMTAGxsAYGANjYAyMgTEwBsbAGBgDY2AMjIExMAbGwBj9/m30h3GGNbDGk7Xt98e3" +
				"iTfxJt7Em3gTb+JNvIk38SbexJt4E2/iTbyJN/Em3sSbeBNv4s2+fZ99N87aGebEXPP3tbSu5Rp/4S/8hb/wF/7CX/gLf8XXzxV/zb+f" +
				"i8fisXgsHiudpbN0Vj6P0+K0OC1Oq5w3Fq/Fa/Favofle1j9+L44LU7BKTjFfHf9vP90fTN38zBfVyzPLM8sz3AP7sE9uAf34B7hLJxp" +
				"CA2hITSEhtAQGiI9k57RElpCS2gJLaElCqdwynOaQlNoCk2hKTSFptAUmkJTaIq+/wjfdWgKTakpNaWmnM/7T9c3czcP83WlptSUmlJT" +
				"akpNqSk1pabUlJpSU2pKTakpNaWm1JSaUlNqSk2pKTWlptSUmlJTakpNqSk1pabUlJpSU2pKTakpNaXfKTWlpnw2nfdfeT5+lbbSVtpK" +
				"W2krbaWttJW20lN6Sk/pKT2lp3SUjtJROkpH6Sgdxb/4F//iX/yLf/n/Kt7Fu3gX7+JdvIt38S7exbt4F+/iXbyLd/Eu3s27eTev5tW8" +
				"mlfzal7Nq3k1r/beNZ/m03yaT3vvmkNzaA7Nob13jd/4jd/4jd/47b1rDs1hY27MjbkxN+bG3Jgbc2NuzI25MTfmxtyYG3NjbsyNuTE3" +
				"5sbcmBtzY27MjbfxDt7BO3gH7+AdvIN38A7ewTt4B+/gHbyDd/AO3sE7eAfv4Bycg3Nw3vzeb37vN7s3u/9uqDbW"],
			&"head": [3168,
				"eNoV1ltuXTcSBdAWhEYHCQyn08MxyXqQHEPHetue/xyy9FEw5NoH0F64uqe+zeeHb/PFvJo3824+zI+Hb+v58dt6Ma/mzbybD/Pj8VvY" +
				"hV3YhV3YhV3YpV3apV3apV3apV3ZlV3ZlV3ZlV3ZtV3btV3btV3btd2223bbbtttu223fzyO8fwwxot5NW/m3XyYHw9jPhl7HYeOQ8eh" +
				"49BxzM/9z4exnh6HrkPXoevQdeg6dB26jvXzcYSMzkPnofPQeeg8dB46j5BJGd2H7kP3ofvQfeg+dB8pUzIMBoPBYDAYDAaDwWCUTMuw" +
				"GCwGi8FisBgsBovRMltmP/829ot5NW/m3XyYH+bn4xxPD5PNZDPZTDaTzWQz2czx82HymXwmn8ln8pl8Jp/JZ87PzK+HyWgymowmo8lo" +
				"MpqMJqPJaK5fj5PTjOc/Z7yYV/Nm3s2H+WHkQo7VTLmUS7mUS7mUSzlWM+Xq+5fJbNazf2VLtmRLtmRLltks2ZZlN1u2336fLcNqtt22" +
				"20+/zW33abN/PS4+i8/is/gsPovP4rP4LD5r/HpYjBajxWgxWowWo8VoMVqMFqPFaDFajBajxWgxWowWo8VoMVrx9OditBgtRovRYrQY" +
				"LUaL0WK08unLYrQYLUaL0WK0GC1Gi9FitOrvP1Z9N/KcVr0YeU6L0+K0OC1Oi9Pq//+x2jPtmX4ynmnPtGfaM/3+39UffpZnt7b8lt/y" +
				"W57h2vL79a/Fcn1anu9f1nn6us7z1+AaXINrcA2uwTW4BtfgGlyDa3ANrsE1uAbX4Bpcg2twDa7BNbgG1+AaXINrcA2uwTW4BtfgGlyD" +
				"a3ANrsE1uAbXyO9fgm3ks5FlG2yDbbANtsE22AbbYBtsg22wDbbBNtgG22AbbINtsA22wTbYBttgG2yDbfT7v6I9057hG3yDb/ANvsE3" +
				"+Abf2J7ZnmEcjOP8/Z8437/G8bscmfPyV7JO1sk6WSfrZJ2sk3WyTtbJOlkn62SdrJN1sk7WyTpZJ+tknayTdbJO1sk6WSfrZJ2sk3Wy" +
				"TtbJOlkn62SdrJN1sk7WyTpZJ+tknayTdbJO1sk6WSfrZJ2sk3WyTtbJOlkn62SdrJN1sk7WyTpZJ+tknazT33+yTtbJOlkn62SdrJN1" +
				"sk7WuV9/z/32v2SdrPPIHBnWeZ7/XZyLc3EuzsW5OBfn4lyci3NxLs7FuTgX5+JcnItzcS7Oxbk4F+fiXJyLc3EuzsW5OBfn4lyci3Nx" +
				"Ls7FuTgX5+JcjMt3RTEuxsW4GBfjYlyMi3ExLsbFuBgX42JcjItxMS7GxbgYF+NiXIyLcTEuxsW4GJfPczEuvsW3+Bbf4lt8i2/xLa7F" +
				"tXyGy2e4uJbPcPkMN9tm22ybbbNtts222TbbZttsm22zbbbNttk222bbbJtts222zbbZNttm22ybbbNtts21uTbX5tpcm2tzba7NtZk2" +
				"02baTJtpM22mzbSZtndU82ye7R3VPJtn8+z68H+yPJtne0d1y3Jsfu27ttk1u/aO6m3HrH23NrNm1r5X2/fq5rQ5bU6b0+a0OW1Om9Pm" +
				"tBltRpvRZrQZbUab0Wa052fm18NmtBltRpvRZrQZbUab0Wa0GW3v881n89l8Np/NZrPZ3uGbzWaz2Ww2m83msrls7+1db79v3bfu27t5" +
				"67p13d7FW7+t39Hp6HR0OjodnY5OR6ejz9Hn6HP0OfocfY4+Z37ufz4cXY4uR5ejy9Hl6HJ0ObocXY4ex/123G/H/Xbcb8f9dtxvx/12" +
				"dDr6HPfbcb8d99txvx3323G/Hffb0evodNxvx/123G/H/Xbcb8f9dtxvR9ej53G/Hffbcb8d99txvx3323G/HQbH/Xbcb8f9dtxvx/12" +
				"3G/H/Xbcb4fN1fvqffW+el+9r95X76vv1ffqe/W9+l59r75Xz6vn1fPqefW8el49r35Xv6vf1e/qd/W7+l29rl5Xr6vX1evqdfW6+lx9" +
				"rj5Xn6vP1efqc93m121+3ebXbX7d5tdtft3m/wA5zsEI"],
			&"cape": [1520,
				"eNoV1EmSgzAQRNFwcCojBgFCLDwwQ9//JP28+AvbUmWqKsvP8vV4lm988H08w6t4hjc++GL23YIVG3Ycj2c1F89qwVqUapRqlGqUapTl" +
				"jAUrNuyPUt1S3VLdUt0yzFjgftiw43DuxPUI5asI5RsffIvgfnA/uB/C7/OMBSs27Dhw4sKNvyLwGfgMfIbKucq5yrnKueoqqvB6VOGN" +
				"D76YsTyq6lVU1RsffDFjweq3DTsOnLhw4+9R1WtR1Rt2HDhBp77xV9TeUVc/3vjgixkLVmzYceDEhbuoa+dr52vna+dr52nVtGpaNa2a" +
				"Vk2rrn/naTV/RUOv0bdG3xp9a/St0beGh4aHhoeGh4aHpvp9v2LDjgMnLtxQj2ZDs6HZ0GxoNjQbmg3N1txac2vNrTW3ln5Lv6Xfht/n" +
				"GQtWbNhx4MSFG+rw0/LT8tPy0/LT8tPy0/LT8tPyE2Uvyl6UvSh7Ufai7EXZi7IXZS/yEHmIPEQeIg+Rh8hD5CHyEGUvyl6UvRhu/D0i" +
				"vUgv0ov0Ir3O+zrv67yv875O7U7tTu0u/D7PWLBiw44DJy7cUMf7Ou/rvK/zvs77OnodvY5eR6+j16vfq9+r36vfq9+r35tfb369+fXm" +
				"16vXV7/vV2zYceDEhRvqmV9vfr359ebXm19vfr359eY30BuqH2988MWMBSs27Dhw4sJdDPI5yOcgn4N8DvI50BpoDbQGWgOtgdZQ/87T" +
				"ks9k/5L9S/Yv2b9k/5L9SzwkHhIPiYfEQ+Ih2b9k/5L9S/Yv2b9k/5L9S/Yv0Uw0E81EM9FMNBPNRHM0v9H8RvMbzW/03lF/R/0dw+/z" +
				"jAUrNuw4cOLCDXX4GfkZ9WTUk1FPRj0Z9WTUkyyXWS6zXGa5zHKZ5TLLZZbLLJeZdqadaWfamXamnWln2pl2lsssl1kuJzUnNSc1JzUn" +
				"9yf3J/cn9ye9m/Ru8l89+a+e/FdP7k+8TrxOvP4DChkzeA=="],
		},
	},
	&"Wizard": {
		"rig": Vector3i(35, 8, 4),
		"palette": ["242731", "323c5a", "3e302e", "3f314d", "465478", "593b32", "5d4338", "6e5d47", "778dab", "7da6a6", "825747", "884b38", "88604a", "8acbc0", "9e593b", "a68757", "a96343", "ab6342", "b77b64", "b8a685", "bcb4a2", "bd774c", "cf9b75", "d0ad70", "d7f0cc"],
		"parts": {
			&"left_leg": [1028,
				"eNoV0ztu60AQBMBgT+WdH8nsfWyJuv9hXAwm2W6oCxD41X/WV/91/9x/9+1+3Mu93b2+Rmd0Rmd0Rmd0Rmd0DvkhP+SH/JCf3k5vp7fT" +
				"2/m9tq1ta9vatnY/bz/u5d7udp+1bW1b29a2tW1tW9vWHh1b29a2tW3tQ37ID/kht7vtbrv72T3lp/yUn09u49K5dC6dS+fSuXSu9wrG" +
				"YAzGYAzGYIx+stt9VjAGYzAGYzAGYzAGY4wOZ3AGZ3AGZ3AGZ3DGocMarMEarMEarMEarMEarMEarMEarMEarMmarMmarMmarNlPdrvP" +
				"StZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkLf9/8RZv8RZv8RZv9ZPf7rOKt3iLt3iLt3iL" +
				"t3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3ibt3mbt3mbt3mbt/vJ79W+jeZt3uZt3uZt3ubteTqf1b6RZm7m" +
				"Zm7mZm7mZm7mZm7fTXM3d3M3d3M3d3M397AMy7CM7bE9tsf2zPP2cu819sbe2Bt7Y2/sjb3x2+O3x2//AqfhzNw="],
			&"left_boot": [1144,
				"eNoVzzl2wlAQRcFMkTdETxoRsP8NuRS8Y+Hfwa3X7MtrDjvtsrfd9lle62beV++r99X76n31vj7v3+W1udncbG42N5ubzc3mZnOzudnd" +
				"7G52N7ub3c3uZnezuzm8H94P74f30/fp+zyXmM12O+z5fdnbbvvYdwmdoTN0hs7QGTpDZ+iM9bn5LaE1tIbW0BpaQ2toDa2hNTZ3ekNv" +
				"6A29oTf0ht7QG7u73Z3u0B26Q3cc918cn784/Z8hGOIxXL6vY0mWZMl5vk+77G23fexrvyV5kid5kid5kid5kid5kid5kid5kid5kid5" +
				"kid5kid5kid5kid5kid5kid5kid5kid5kid5kid5kid5kid5kqd4iqfm+T7tsrfd9rGv/ZbiKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7i" +
				"KZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7maZ6e5/u0y95228e+S7M0S7M0S7M0S7M0S6/PzW9plmZplmZplmZp" +
				"lmZplmZplmZplmZplmZplmZplmZplmZplmZplmZplmZplmZplmYZjpnn72mXve22zzIMwzAMwzAMwzAMsz7v32X0j/7RP/pH/+gf/aN/" +
				"9I/20T7aR/toH+2jfbSP5tE8mkfz6Bydo/MfrEnc3A=="],
			&"left_arm": [640,
				"eNoV0LlxAzEQBEAHhhIi9jHuy0AixaPyT0QNYw3MVU1P3WN7jsf2cr/uPR679+69e+/rfY/HITtkh+yQHbJTdspO2Sk77zG3H/d0L/fr" +
				"3m7lnzH1Tr1T79Q79c5drnfqnXqn3nnI9E69U+9cvafskl2y6z2CE5zgBCe2ld3uM4ITnOAEJzixr/xvBCtYwQpWsOKQ84IXvOAFLy49" +
				"1+srmLHM6x7JTW5yk5vc3Fb+GclNbnKTm9zcV/430v9LdrKTnexkJzv9x+QnP/nJT37yk5/85Ce/+MUvfvGLX9vKP6P2b+e7HWVH2VF2" +
				"lB1lRx2+2VF2lB1lR9lRdtTpmx1lR9lRdpQdZUfZUDaUDc1udrOb3bzmNa95va/sHs1qVrOa1axmNaMZzWhGM/4BraqCYw=="],
			&"left_forearm": [984,
				"eNoV0jt220AQBMAMz0qtQBfhTs9GBkASCcWPrfvfxcVgAkyDy66HPZ2/l9P5bh7muZwuN2N3sbvYXd6713K62l/tr/ZX+6v99bWMP3fz" +
				"ME/zfv5r/i1jvf0e67e5G/kqX+WrfJVv8k2+ybeHkW/yTb7Jd/ku3+W73+/yXb7Ld/n5Zr6N/9d96D7Ocv2H/kP/of/Qf+g/9B/6D/2H" +
				"/kP/8e5/3L/G8fgcx9O8voqneIqneIqneIqneIqn1oeR8xRPre/8ZymmYiqmYiqmYiqmYqrNO1zFVVy1e4er9tev4iqu4iqu4iqu4iqu" +
				"4iqu4iqu4iqu4iqu4iqu4iquOuyO+0cdD/M0r4+whS1sYQtb2MIWtrCFLWxhC1vWd/6zhC1sYQtb2MIWtrCFLWxhC1vYwha2sIUtbGEL" +
				"W9jCFrawhS1sYQtb2MIWtrCFLWxhC1uO+2d8t/huOV6fzdZszdZszdZszdZszdbuYbM1W7M1W3M1V3M1V3M1V3M1VzM1UzO1e9hMzdRM" +
				"zdRMzdRMzdRMzdRMzdRMzdRMzdRMzdRMzdRMzdTuYfM0T7uHU9ep69R16jo3z7pN3aZu09nT2dPZ09nTmdOZ05nTmf8BNEPH7g=="],
			&"right_leg": [1056,
				"eNoV00mOIzEMBMCD/lUWNxnTu/3/x0zUgTAgppVxKO3ra+3r2/ys/fgwn8bZw9njPvs1f2tvu2237bbdttt22y6chbP4WXH9Mx/m03yZ" +
				"b3Of/5o/81rxkNEVukJX6ApdoSt0xePOvFdsOb2hN/SG3tAbekNvbLktF3IhF3IswRK3JeRCLl4ruZIruZIruZIruZIrrzvzXsmVXMmV" +
				"XMmVXMmVXMmVTMmUTMmUTMmUTMmUTMmTPMmTPMmTPMmTtydkUiZlUiZlUiZl8m8Va7EWa7EWa7HWde9e5r2KtViLtViLtViLtViLtViL" +
				"tViLtViLtViLtViLtViLtViLtViLtViLtViLtViLtViLtVibtVmbtVmbtVn7uncv817N2qzN2qzN2qzN2qzN2qzN2qzN2qzN2qzN2qzN" +
				"2qzN2qzN2qzN2qzN2qzN2qzN2qzN2qzjOxje4R3e4R3e4Z3r3r/Mew3v8A7v8A7v8A7v8A7rsA7rsA7rsA7rsA7ncA7ncA7ncA7nxL3X" +
				"wTmcwzmcwzmcw3k4D+fhPJyH83AeznPd+9c63tHhPJyH83AezsN5OI/3czgP5+E8nMdbOWyH7bAdtqf7n9f9+7Oe7nu67+m+p//+Bw4g" +
				"2eo="],
			&"right_boot": [1144,
				"eNoVzzF240AMRMGM0Z5J5KABSL7/hbYY9DPlQfDrfM51PmWxtrG173Xux7zf3m/vt/fb++39ft9/13ncPG4eN4+bx83j5nHzuHncHDfH" +
				"zXFz3Bw3x81xc9yU9/Je3st7fMd3ctXnsWNl7++2sbWv/a7SWTpLZ+ksnaWzdJbOut+bv6u0ltbSWlpLa2ktraW1tNbjTm/pLb2lt/SW" +
				"3tJbeuu4O+50l+7SXbqr9l/V91/F/xmKoV5D++66whKWfN7vWNvY2td+9neFJzzhCU94whOe8IQnPOEJT3jCE57whCc84QlPeMITnvCE" +
				"JzzhCU94whOe8IQnPOEJT3jCE57whCc8zdM8/Xm/Y21ja1/72d/VPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3T" +
				"PM3TPM3TPM3TPM3TPM3TPM3TPM3TPM0zPMMzn/c71ja29rXfNSzDMizDMizDMizDMvd783cNy7AMy7AMy7AMy7AMy7AMy7AMy7AMy7AM" +
				"y7AMy7AMy7AMy7AMy7AMy7AMy7AMy7Asx37ev7G2sbXvtQzLsAzLsAzLsAx7v++/a/Wv/tW/+lf/6l/9q3/1r/bVvtpX+2pf7at9ta/m" +
				"1byaV/PqXJ2r8z+3leXM"],
			&"right_arm": [640,
				"eNoV0DluAzEQRcGEgU81GyD2ktmSNfL9L+Ji0ME8Ar+AeWzP8dhe7te9x2P/cdqu7dq+2j0eh37oh37oh37op3Zqp3Zq5z3m9uOe7uV+" +
				"3dut/hlz/3beGZMxGZMxGXP3zpmcyZmcyZmceXg7vfEmb/Imby7v9HZpl3a9R/CDH/zgx7ba7T4juMENbnCDG/vqfyO4wQ1ucIMb3Di8" +
				"cYMb3OAGN7hx6dfrK9ix7OseyU9+8pOf/NxW/4zkJz/5yU9+7qv/jWQnO9nJTnayk5vc5CY3uclNbnKTm9ziFre4xS1ubat/RnGLW9zi" +
				"Fre4xSxmMYtZzOIVr3jFK16xilWsZjSjGc1o2227bfe+vu/R/mXbbtttu223f9i223bbbtv/78aMRQ=="],
			&"right_forearm": [560,
				"eNoV0jtuxDAQA9DOSJ0LRVKxHo4S7+/+d8nbgoVMmw8QfBvXcRt3ecjzuE3n6Tyd5/M4f/7kkrs85PPsdZxjf5/jV/5Eb+O0cdo4h37q" +
				"p37q5yV6m+dnc+qXfumXfvl+6Zd+6dfrKG5xi1vc4ha3uMUtbo1L9Nzi1vj076PYxS52sYtd7GIXu6Z3+MUvfi3v8Gs9vopf/PDDDz/8" +
				"8MMPP/zwww8//PAzPv37CD/88MMPP/zwww8//PDDDz/88MMPv/nNb37zm9/85je/+e3em9/85je/2c1udrOb3exmN7u5zW1uu/fmNre5" +
				"zd02t81tc9vc/odtY9vYNv4B9FJ7fw=="],
			&"torso": [2332,
				"eNoV1VtuIzcQRmFoIARGgDzPXkYkq4pkw+O75fEl2f9G8vnhhy2Sap06XSR/9ffzr/5x/jX9nR/nS7/Km/yRd/ke+zxfhs/D5+Hz+P78" +
				"db6EsTAWxsJYGEtjaSyNpbE0VsbKWBkrY2Vs/j5d5p2Y89uX79+e5tbt6bLMLXPrXh7kUZ5Ol21u/765bHPb3Da3ze2nU+uv54axYWwY" +
				"G8aGsWFsGBvGhrFhbBgbxoaxYWwYG8aGsWFsGBvGhrFhbPMqbz8a1oa1YW1YG9aGtWFt6/6mrQd5lCd5NvYir+L7y/f37U3D3/bdTcfa" +
				"sXasHWvH2rF2rB1rx9qxdqwda8fasXasHWvH2rF2rB1rx9qxdqwda8fa5/tffX6INdOadSu/b/q68/deHuRRnuTZ+Iu8ylXefoz+ch68" +
				"juF/vAPvwDvwDrwD78A78A68I77+HvGv/Pf3wD1wD9wD90hzaS7NleepYahhqGGoYZT5eXsa6hjqGPNeHuRRnuRZXuRVruIZahzex/A+" +
				"xvw8De9jeB/D+xjqG+ob6hvqG+tZ1LPUs67i+/v2PLyPse/OodZQa/Trj+hv8sf/7/Ihn/J1jmHNsGZYw0lwEpwEJ8FJcBJhLsxxE9wE" +
				"N8FNcBPcBDeR1qQ1HAVHwVFwFBwFR1F+p/xOWcdVcBVcBVfBVXAVXAVXwVVwFVwFV8FVcBVcBVfBVXAV84+/7zcxP/z1DK6Cq+Aq7LOw" +
				"z8I+C/ss9G7o3dC7oXeDq+AquIpvV/teHuRRnuRZMG/M+3pOLpPL5DK5TC6Ty+QyuUwuk8vkMrlMLpPL5DK5TC6Ty+QyuUwuk8vkMrlM" +
				"LpPL5DK5TC6Ty+QyuUwuk8vkMrlMLpPL5DK5TC6Ty+QyuUwuk8vkMrlMLpPL5DK5TC6Ty+QyuUx9l/ou58c/OT9/JpfJZXKZXCaXyWVy" +
				"mVwml8llcplcpnMsuUznWDrH0jmWzrF0juW2flu/rd/W77efxWfxWXwWn8Vn8Vl8Fp/FZ3FYHBaHxWFxWBwWd8VdcVfcFXfFXXFXnBVn" +
				"xVlxVpwVZ2WPFlfFVXFVXBVXxVVxVVwVV8VVcVVcFVfFVXFVXBVXxVXpu9J3pe9K3xVXxVVxVVwVV8VVcVVcFVfFVXFVXJW+K65K35W+" +
				"K31X+q70Xem70nel70rfFVeTq8nV5GJyMbmYXEwuJheTi8nF5GI6XycHk4PJweRgOl+nuqe6p7qnuqfzdap5qnmqa6pr6oGpB6azZzp7" +
				"5vw6TbVNtU21TefPdP5M5890/kznz3T+TOfPdP5MtU21TbVNtS28C+/Cu/AuvAvvwrvwLrwL78K78C68C+/Cu/AuvAvvwrvwLrwL78K7" +
				"8C68C+/Cu7yH5S5Y7oLlLlhYF9aFdWFd7oLlLljuguUuWFg3vo1v49v4Nr6Nb+Pb+Da+jW/j2/g2vo1v49v4Nr6Nb+Pb+Da+jW/j29g2" +
				"to1tY9s8bh43j9u9ut2r27263atbj2w9svXI1iPbnbo53O7Uw5447InDsw/PPjzz8MzD8w7POzzv0HOHnjv03KHnDnvx8P3DXjzsxcNe" +
				"POzFw178H/R75VM="],
			&"head": [1624,
				"eNoV1Ftu40YQBdD8BAE8gDAWMlmNu17NPWQk2bKt/S9ijj4KNtkldt0Dst/W9+ktPtWXev7/OL2l63SdrtN1fZzf6q7cL/fL/XK/v09r" +
				"3c9rfaov/z+vH6cV7+cVH8qaZy/PXp69PHvl7bzSelpP6/Za9lr2WvZaZb2s23PZc9lz2XPZc9lz9UVd1U3pa32tr83Q+p4z9ePnGn2j" +
				"b/TN/WWN9e3edm/fTrHez7E+1F19qi/3vtXjFHE7hwwhQ8gQYV2GkCFkiLyeQ46QI+QIOSL1yBFyhBxRV6VHlpAlZInSI0vIErJE//4R" +
				"fVF65Yl+V3rlCXlCnpAnWu/8/yNG/+ifq9I/+kf/6J/Pf2P0j/6td+vderfeZ96td3/8iuNyiuP6GsftNRkkg2SQDJJBMkgGySAZJINk" +
				"kAySQTJIBskgGSSDZJAMkkEySAbJIOuiruqm9HFIDskhOSSH5JAckkNySA7JITkkh+SQHJJDckgOySE5JIfkkBySQ3LI+fwr58tf/RyS" +
				"Q3JIDskhOeTWu/Uev//J4/Kah30Pa8f7r2JSTIpJMSkmxaSYFJNiUkyKSTEpJsWkmBSTYlJMikkxKSbFpJgUk2JSTIpJMSkmxaSYFJNi" +
				"UkyKSTEpJsWkmBSTYlJMikkxKe96MSkmxaSYFJNiUkyKSXn3i0kxKSbFpJgUk2JSTGp/vNS+/1eHtcMakzpufzeP5tE8mkfzaB7No3k0" +
				"j+bRPJpH82gezaN5NI/m0TyaR/NoHs2jeTSL9p00i2bRLJpFs2gWzaJZNItm0SyaRbNoFs2iWTSL9n40i2bRLJpFs2gWzaJZtPejWTSL" +
				"ZtEsmkWzaBbNor0X7b1oBu29aO/FyD/yj/wj/8g/so/sI/vIPrKP7CP7yD1yj9wj98g9co/cI/fIPDKPzCPzyDwyj8wj8zjnRt6Rd5xz" +
				"I+/IO/KOvCPvyDvOuXHOjZwj3zgHxjk3zrmRZ3zz43sf3/s29zbrdiZvs+54Xj9O24zbjNtZvM24zbjNuM23zbfNt53D23zbfLseP3ff" +
				"X7YZDs86POvw28NvD32Hvj86R3cN"],
			&"cape": [1520,
				"eNoV1EmSgzAQRNFwBJcyYhAgxMIDM/T9T9LPi7+wLVWmqrL8LF+PZ/nGB9/HM7yKZ3jjgy9m3y1YsWHH8XhWc/GsFqxFqUapRqlGqUZZ" +
				"zliwYsP+KNUt1S3VLdUtw4wF7ocNOw7nTlyPUL6KUL7xwbcI7gf3g/sh/D7PWLBiw44DJy7c+CsCn4HPwGeonKucq5yrnKuuogqvRxXe" +
				"+OCLGcujql5FVb3xwRczFqx+27DjwIkLN/4eVb0WVb1hx4ETdOobf0XtHXX1440PvpixYMWGHQdOXLiLuna+dr52vna+dp5WTaumVdOq" +
				"adW06vp3nlbzVzT0Gn1r9K3Rt0bfGn1reGh4aHhoeGh4aKrf9ys27Dhw4sIN9Wg2NBuaDc2GZkOzodnQbM2tNbfW3Fpza+m39Fv6bfh9" +
				"nrFgxYYdB05cuKEOPy0/LT8tPy0/LT8tPy0/LT8tP1H2ouxF2YuyF2Uvyl6UvSh7UfYiD5GHyEPkIfIQeYg8RB4iD1H2ouxF2Yvhxt8j" +
				"0ov0Ir1IL9LrvK/zvs77Ou/r1O7U7tTuwu/zjAUrNuw4cOLCDXW8r/O+zvs67+u8r6PX0evodfQ6er36vfq9+r36vfq9+r359ebXm19v" +
				"fr16ffX7fsWGHQdOXLihnvn15tebX29+vfn15tebX29+A72h+vHGB1/MWLBiw44DJy7cxSCfg3wO8jnI5yCfA62B1kBroDXQGmgN9e88" +
				"LflM9i/Zv2T/kv1L9i/Zv8RD4iHxkHhIPCQekv1L9i/Zv2T/kv1L9i/Zv2T/Es1EM9FMNBPNRDPRTDRH8xvNbzS/0fxG7x31d9TfMfw+" +
				"z1iwYsOOAycu3FCHn5GfUU9GPRn1ZNSTUU9GPclymeUyy2WWyyyXWS6zXGa5zHKZaWfamXamnWln2pl2pp1pZ7nMcpnlclJzUnNSc1Jz" +
				"cn9yf3J/cn/Su0nvJv/Vk//qyX/15P7E68TrxOs/blw0ng=="],
			&"weapon": [604,
				"eNod0kmO2zAUBNBlNm14qdxHFbfFkpx57vYQ5/5nyHMWBZIfEooP4CGX/SFXue2fc5aLXOVx/jMd87o/mh//7+/TMp93y3yRq9x2S172" +
				"i2+WmMc85nnMfZu/05gPT2N+luObMS/WIZVVNrOTvLf/IB/lk3yWL/JVvsl3+SE/5Zf89s+L9VXOu+E+w32G+4zoi77oi77oi77oi77o" +
				"i77oi77oi77oi77oi77oi77oiz7OwTk4B+fgHHn03afxcL67vS1rWcta1rKWtaxlLWtZy1rWspa1rGUta1nLWtaylrWsZe18lotcn8pZ" +
				"znKWs5zlLGc5y1nOcpaznOUsZznLWc5ylrOc5SxnORtd0ZVH130q42q+egurt7Cabfab97J5L5v3spmfnE/OJ+d/NJyOkg=="],
		},
	},
	&"Cleric": {
		"rig": Vector3i(35, 8, 4),
		"palette": ["242731", "3e302e", "4a574d", "505846", "593b32", "5d4338", "6e5d47", "777d64", "825747", "884b38", "88604a", "9e593b", "a68757", "a96343", "ab6342", "abb092", "b77b64", "bcb4a2", "bd774c", "cf9b75", "d0ad70", "f5cb83"],
		"parts": {
			&"left_leg": [1028,
				"eNoV00lu40AQBECgf+WujeRtFlui/v8YBw916UwoAxD41X/WV/91/9x/9+1+3Mu93b2+Rmd0Rmd0Rmd0Rmd0DvkhP+SH/JCf3k5vp7fT" +
				"2/m9tq1ta9vatnY/bz/u5d7udp+1bW1b29a2tW1tW9vWHh1b29a2tW3tQ37ID/kht7vtbrv72T3lp/yUn09u49K5dC6dS+fSuXSu9wrG" +
				"YAzGYAzGYIx+stt9VjAGYzAGYzAGYzAGY4wOZ3AGZ3AGZ3AGZ3DGocMarMEarMEarMEarMEarMEarMEarMEarMmarMmarMmarNlPdrvP" +
				"StZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkLf9/8RZv8RZv8RZv9ZPf7rOKt3iLt3iLt3iL" +
				"t3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3ibt3mbt3mbt3mbt/vJ79W+jeZt3uZt3uZt3ubteTqf1b6RZm7m" +
				"Zm7mZm7mZm7mZm7fTXM3d3M3d3M3d3M397AMy7CM7bE9tsf2zPP2cu819sbe2Bt7Y2/sjb3x2+O3x2//AqTCy9s="],
			&"left_boot": [1144,
				"eNoVzzl2wlAQRcFIiXdETxoRsP8NuRS8Y+Hfwa3X7MtrDjvtsrfd9lle62beV++r99X76n31vj7v3+W1udncbG42N5ubzc3mZnOzudnd" +
				"7G52N7ub3c3uZnezuzm8H94P74f30/fp+zyXmM12O+z5fdnbbvvYdwmdoTN0hs7QGTpDZ+iM9bn5LaE1tIbW0BpaQ2toDa2hNTZ3ekNv" +
				"6A29oTf0ht7QG7u73Z3u0B26Q3cc918cn784/Z8hGOIxXL6vY0mWZMl5vk+77G23fexrvyV5kid5kid5kid5kid5kid5kid5kid5kid5" +
				"kid5kid5kid5kid5kid5kid5kid5kid5kid5kid5kid5kid5kqd4iqfm+T7tsrfd9rGv/ZbiKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7i" +
				"KZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7maZ6e5/u0y95228e+S7M0S7M0S7M0S7M0S6/PzW9plmZplmZplmZp" +
				"lmZplmZplmZplmZplmZplmZplmZplmZplmZplmZplmZplmZplmYZjpnn72mXve22zzIMwzAMwzAMwzAMsz7v32X0j/7RP/pH/+gf/aN/" +
				"9I/20T7aR/toH+2jfbSP5tE8mkfz6Bydo/MfHsHbtg=="],
			&"left_arm": [960,
				"eNoV00mOnEAQQNFlb1j6KhWTZBLwCTxUV3fd/yB+LEIC/RR6IZSP/e/HY/9nnuZze+wv82W+t8fSlra0pS1taUs7tEM7tEM7tEM7tFM7" +
				"tVM7tVM7tVO7PF9fW/z8NC9zP39vsf/5CJZgif3pXWcJltjv/t6CJ3hi6TzBEzzBE0vniUPjCZ7gCZ44NJ44NZ7gCZ7giVO7tOtpNL64" +
				"fZf26/UjOZMzOZMzOZMzOZMzOZMzOXO/+3tLzuRMzuRMzuRMzuRMzuRMzuRMzuRMzuRMzuRMzuRMzuTMy3dZkzVZkzVZkzVZi7VYi7VY" +
				"i7VYi7VYi7VYi7X2u7+3Yi3WYi3WYi3WYi3W8p+Lt3iLt3iLt3iLt/zrYi7mYi7mYi7mYi7mYi7mYi7mYi7mYm7mZm7mZm7mZm7mZm7m" +
				"Zm7m3u/+3nr9/ujlHHuzN3uzN3uzN3uz9+EMf/M3f/M3f/M3f/P36Ywd2g5th7ZD26Ht0HZoOzR/8zd/8zd/8zf/sA7ruD/DOqzDOqzD" +
				"OIzDOO7QMA7jMA7j8A3f8I17NHzDN3zDN1zDNe7RcA3XcA3XcAzHf/9syqs="],
			&"left_forearm": [864,
				"eNoV0jFSG1EURNFyIFJH7IT/uidiZgqJACSwvf+9+BC8gN+idE+VXt4+nl7ePt3dPdzX08vV29Xb1dvV29XbzdvN283bzdvt62m93i/r" +
				"9eG+3Lf74/5e1v7xa+2f7u7su3237/bdftgP+2E/Hs5+2A/7YT/tp/20n/7/tJ/2037aNS/NS/PSvDQvzUvz0rw0L81L89K8NC/N66f5" +
				"/fN5vd/d43n0j/7RP/pH/+gf/aN/9M/+cHb9o3/2n/3fZRiGYRiGYRiGYRiGYQ6f4RiO4ZjTZzjm/P49HMMxHMMxHMMxHMMxHMMxHMMx" +
				"HMMxHMMxHMMxHMMRjnCEIxzhCEc4whGOcIQjHOHI/rP/u4QjHOEIRzjCEY5whCMc4QhHOMIRjnCEIxzhCEc4whGOcIQjHOEIRzjCEY5w" +
				"hCMc4ShHOcpRjnKUoxzlKEf9nspRjnKUowxlKEMZylCGMpSh+qu/+uv3VP3VX/3VX/3VX/3VX/3VX/3VX/3VX/3VX/3VX/2bnk3PpmfT" +
				"sx3+9v2b7998/387z6xc"],
			&"right_leg": [1056,
				"eNoV00mOIzEMBEBADyuLm4zp3f7/YybqQBgQ08o4lPb1tfb1bX7WfnyYT+Ps4exxn/2av7W33bbbdttu2227bRfOwln8rLj+mQ/zab7M" +
				"t7nPf82fea14yOgKXaErdIWu0BW64nFn3iu2nN7QG3pDb+gNvaE3ttyWC7mQCzmWYInbEnIhF6+VXMmVXMmVXMmVXMmV1515r+RKruRK" +
				"ruRKruRKruRKpmRKpmRKpmRKpmRKpuRJnuRJnuRJnuTJ2xMyKZMyKZMyKZMy+beKtViLtViLtVjruncv817FWqzFWqzFWqzFWqzFWqzF" +
				"WqzFWqzFWqzFWqzFWqzFWqzFWqzFWqzFWqzFWqzFWqzFWqzN2qzN2qzN2qx93buXea9mbdZmbdZmbdZmbdZmbdZmbdZmbdZmbdZmbdZm" +
				"bdZmbdZmbdZmbdZmbdZmbdZmbdZmbdbxHQzv8A7v8A7v8M5171/mvYZ3eId3eId3eId3eId1WId1WId1WId1WIdzOIdzOIdzOIdz4t7r" +
				"4BzO4RzO4RzO4Tych/NwHs7DeTgP57nu/Wsd7+hwHs7DeTgP5+E8nMf7OZyH83AezuOtHLbDdtgO29P9z+v+/VlP9z3d93Tf03//A+57" +
				"2OI="],
			&"right_boot": [1144,
				"eNoVzzF240AMRMGIyR5K5KABSL7/hbYY9DPlQfDrfM51PmWxtrG173Xux7zf3m/vt/fb++39ft9/13ncPG4eN4+bx83j5nHzuHncHDfH" +
				"zXFz3Bw3x81xc9yU9/Je3st7fMd3ctXnsWNl7++2sbWv/a7SWTpLZ+ksnaWzdJbOut+bv6u0ltbSWlpLa2ktraW1tNbjTm/pLb2lt/SW" +
				"3tJbeuu4O+50l+7SXbqr9l/V91/F/xmKoV5D++66whKWfN7vWNvY2td+9neFJzzhCU94whOe8IQnPOEJT3jCE57whCc84QlPeMITnvCE" +
				"JzzhCU94whOe8IQnPOEJT3jCE57whCc8zdM8/Xm/Y21ja1/72d/VPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3T" +
				"PM3TPM3TPM3TPM3TPM3TPM3TPM3TPM0zPMMzn/c71ja29rXfNSzDMizDMizDMizDMvd783cNy7AMy7AMy7AMy7AMy7AMy7AMy7AMy7AM" +
				"y7AMy7AMy7AMy7AMy7AMy7AMy7AMy7Asx37ev7G2sbXvtQzLsAzLsAzLsAx7v++/a/Wv/tW/+lf/6l/9q3/1r/bVvtpX+2pf7at9ta/m" +
				"1byaV/PqXJ2r8z8qDeSm"],
			&"right_arm": [924,
				"eNoV0zmO20AQQNFQCUNfZ7gZqi3z2Bot9z+IH4MCSfwG6gFE39e/t/v6zzzMz3Jfn+Zl3st9+77dN33TN33TN33TN33Xd33Xd33Xd33X" +
				"d/3QDu3QDu3QDu3QTu/na4mvH/M01/t7ifX7FkzBFOvDt84UTLFe/bPE9ucWbMEWbLE5xxZswRZssTnHF3zBF7szfMEXfMEXuzOHM5zB" +
				"GYcznMEZnMEZhzOndj6Mxh2X+9R+P38lf/Inf/Inf/Inf/Inf/Inf65X/yzJndzJndzJndzJndzJnMzJnMzJnMzJnMzJm7zJm7zJm7zJ" +
				"m7x56szJnMzJnMzJnMzFXMzFXMzFXMzFXMzFXMzFXOvVP0sxF3MxF3MxF3MxF3PxFm/xFm/xFm/xFmuxFmuxFmuxFmuxFmuxFmuxNl9/" +
				"Xc+XeS/N13zN13zN13zN1+vVP0vzNV/zNV/zNV/zNV/zNV/zNV/zNV/zNV/zNV/zNV/zNV+zNVuzDcMwjLsy6/X9NC/zXsb+sX/ck7F/" +
				"7B/7x/7xP8f+cUfG/rF/7B/7x78c+8cdGfvH/rF/7P8POOLRFw=="],
			&"right_forearm": [560,
				"eNoV0jtuxDAQA1CkcJ0jRVKxHo4S7+/+d8nbgoVMmw8QfBvXcRt3ecjzuE3n6Tyd5/M4f/7kkrs85PPsdZxjf53jV/5Eb+O0cdo4h37q" +
				"p37q5yV6m+dnc+qXfumXfvl+6Zd+6dfrKG5xi1vc4ha3uMUtbo1L9Nzi1vj076PYxS52sYtd7GIXu6Z3+MUvfi3v8Gs9votf/PDDDz/8" +
				"8MMPP/zwww8//PAzPv37CD/88MMPP/zwww8//PDDDz/88MMPv/nNb37zm9/85je/+e3em9/85je/2c1udrOb3exmN7u5zW1uu/fmNre5" +
				"zd02t81tc9vc/odtY9vYNv4BdSl4Sw=="],
			&"torso": [2524,
				"eNoV1sluHDkQRVEYQqu8MOCNvsZFMiJIJjSP1tD9/z/SR4sHu8hU8t2bLGb96e+nP/3j9Gf6d36czv1V3uSvvMv32OfpPHwePg+fx/fn" +
				"r9M5jIWxMBbGwlgaS2NpLI2lsTJWxspYGStj8+biPG/FnLXP32tPc/Pr13ldX5yX+WV+3cm9PMijfF6et/ltfpvf5rf5bX4/XrT+cmq6" +
				"Nl2brk3XpmvTtenadG26Nl2brk3XpmvTtenadG26Nl2brk3XpmvTtc1XefvRdG46N52bzk3npnPTuencdG46N52bzm09ybO8iHss91h/" +
				"L9t693cf8nnZMDVMDVPbn1cdQ8fQMXQMHUPH0DF0DB1Dx9AxdAwdQ8fQMXQMHUPH0DF0DB1Dx9AxdAwdQ5/v//T5Ia6ZrlnXciO3cif3" +
				"8iCP8nTRMXQMHUPH0DF0DB1Dx9DX16++369Gfz4Nz2GMtx8Dx8AxcAwcA8fAMXAMHAPHiK+fI/6V/34OPAPPwDPwjDSX5tJcuR+2gW1g" +
				"G9hGmZ/XFwPfwDfmndzLgzzKkzzLi7yKe2Afnt/w/Mb8/Gd4dsOzG57dwD1wD9wD91hPgmfhWa/i73EP3AP3wD329WnsG7k9BfbAHv31" +
				"R/Q3+ev/7/Ihn/J1iuGa4ZrhGo6Co+AoOAqOgqMIc2GOq+AquAqugqvgKriKdE26hrPgLDgLzoKz4CzKOmWdch13wV1wF9wFd8FdcBfc" +
				"BXfBXXAX3AV3wV1wF9wFd8FdcBfcxfz4HfZNcBfcBXdh34d9H/Z92Pdhz4Q9E/ZM2DPBXXAX6/0q1od8XgZ3wV18u9t3ci8P8ihPgmFj" +
				"2K+n5Da5TW6T2+Q2uU1uk9vkNrlNbpPb5Da5TW6T2+Q2uU1uk9vkNrlNbpPb5Da5TW6T2+Q2uU1uk9vkNrlNbpPb5Da5TW6T2+Q2uU1u" +
				"k9vkNrlNbpPb5Da5TW6T2+Q2uU1uk9vkNrlN+zK5TW6T2+Q2uU1uk9vkNrlNbpPb5Da5TW6T2+Q2uc19/Tv3jdzKndzLgzzKkzzLi7zK" +
				"21XxW/wWv8Vv8Vv8Fr/Fb/FbnBanxWlxWpwWp8VlcVlcFpfFZXFZXBaHxWFxWBwWh8Vh+U4Xd8VdcVfcFXfFXXFX3BV3xV1xV9wVd8Vd" +
				"cVfcFXfFXXFX3BV3xV1xV9wVd8VdcVfcFXfFXXFX3BV3xV1xV9wVd8Vd2ZdlX5Z9WfZl2ZdlX5Z9WfZl2ZdlX5Z9WdxN7iZ3k5vJzeRm" +
				"cjO5mdxMbiY3k5vp3J6cTE4mJ5OT6dyePEweJg+Th+ncnhxMDibOiXPinDgnzolzOrcn1ol1Yp3Or+n8ms6v6fyazq/p/JrOr+n8mlgn" +
				"1un8ms6viXU6tyfeiXfiXRgWhoVhYVgYFoaFYWFYGBaGhWFhWBgWhoVhYVgYFoaFYWFYGBaGhWFhWBgWhoVhYVjen8u7Z3n3LO+ehWFh" +
				"WBgWhuV5Lc9reV7L81oYFoaFYWFYGJb3ztZ767313npvvbfeW++t99Z767313npvvbfeW++t99Z767313npvvbfeW++t89Z567x13jpv" +
				"3jfvm/dtj217bNtj2x7bOm+dt85b563v1nfru/Xd3vfb+35732/v+8P37PA9O6x5WPOw1jG/P39eHtY5rHNY57DOYZ3DOod1Dvc53Odw" +
				"n8NvocNvocNvocNvof8BeRsUjA=="],
			&"head": [1624,
				"eNoV1Ftu40YQBdB8BIEHwhjKZDvuejX3kJFky7b2v4g5+ijYZJfYdQ/Iflvfp7f4VF/q+f/j9Jau03W6Ttf1cX6ru3K/3C/3y/3+Pq11" +
				"P6/1qb78/7x+nFa8n1d8KGuevTx7efby7JW380rraT2t22vZa9lr2WuV9bJuz2XPZc9lz2XPZc/VF3VVN6Wv9bW+NkPre87Uj59r9I2+" +
				"0Tf3lzXWt3vbvX07xXo/x/pQd/Wpvtz7Vo9TxO0cMoQMIUOEdRlChpAh8noOOUKOkCPkiNQjR8gRckRdlR5ZQpaQJUqPLCFLyBL9+0f0" +
				"RemVJ/pd6ZUn5Al5Qp5ovfP/jxj9o3+uSv/oH/2jfz7/jdE/+rferXfr3Xqfebfe/fErjsspjutrHLfXZJAMkkEySAbJIBkkg2SQDJJB" +
				"MkgGySAZJINkkAySQTJIBskgGSSDrIu6qpvSxyE5JIfkkBySQ3JIDskhOSSH5JAckkNySA7JITkkh+SQHJJDckgOySHn86+cL3/1c0gO" +
				"ySE5JIfkkFvv1nv8/iePy2se9j2sHe+/ikkxKSbFpJgUk2JSTIpJMSkmxaSYFJNiUkyKSTEpJsWkmBSTYlJMikkxKSbFpJgUk2JSTIpJ" +
				"MSkmxaSYFJNiUkyKSTEpJsWkvOvFpJgUk2JSTIpJMSkm5d0vJsWkmBSTYlJMikkxqf3xUvv+Xx3WDmtM6rj93TyaR/NoHs2jeTSP5tE8" +
				"mkfzaB7No3k0j+bRPJpH82gezaN5NI/m0Szad9IsmkWzaBbNolk0i2bRLJpFs2gWzaJZNItm0Sza+9EsmkWzaBbNolk0i2bR3o9m0Sya" +
				"RbNoFs2iWTSL9l6096IZtPeivRcj/8g/8o/8I//IPrKP7CP7yD6yj+wj98g9co/cI/fIPXKP3CPzyDwyj8wj88g8Mo/M45wbeUfecc6N" +
				"vCPvyDvyjrwj7zjnxjk3co584xwY59w450ae8c2P731879vc26zbmbzNuuN5/ThtM24zbmfxNuM24zbjNt823zbfdg5v823z7Xr83H1/" +
				"2WY4POvwrMNvD7899B36/gC36nMb"],
			&"cape": [1520,
				"eNoV1DmCgzAQRNHAAWcyYhEgROCFHeb+J5nn4Ae2pa5Sd7Wf5evxLN/44Pt4hlfxDG988MXsuwUrNuw4Hs9qLp7VgrUo1SjVKNUo1SjL" +
				"GQtWbNgfpbqluqW6pbplmLHA/bBhx+HciesRylcRyjc++BbB/eB+cD+E3+cZC1Zs2HHgxIUbf0XgM/AZ+AyVc5VzlXOVc9VVVOH1qMIb" +
				"H3wxY3lU1auoqjc++GLGgtVvG3YcOHHhxt+jqteiqjfsOHCCTn3jr6i9o65+vPHBFzMWrNiw48CJC3dR187XztfO187XztOqadW0alo1" +
				"rZpWXf/O02r+ioZeo2+NvjX61uhbo28NDw0PDQ8NDw0PTfX7fsWGHQdOXLihHs2GZkOzodnQbGg2NBuarbm15taaW2tuLf2Wfku/Db/P" +
				"Mxas2LDjwIkLN9Thp+Wn5aflp+Wn5aflp+Wn5aflJ8pelL0oe1H2ouxF2YuyF2Uvyl7kIfIQeYg8RB4iD5GHyEPkIcpelL0oezHc+HtE" +
				"epFepBfpRXqd93Xe13lf532d2p3andpd+H2esWDFhh0HTly4oY73dd7XeV/nfZ33dfQ6eh29jl5Hr1e/V79Xv1e/V79Xvze/3vx68+vN" +
				"r1evr37fr9iw48CJCzfUM7/e/Hrz682vN7/e/Hrz681voDdUP9744IsZC1Zs2HHgxIW7GORzkM9BPgf5HORzoDXQGmgNtAZaA62h/p2n" +
				"JZ/J/iX7l+xfsn/J/iX7l3hIPCQeEg+Jh8RDsn/J/iX7l+xfsn/J/iX7l+xfoploJpqJZqKZaCaaieZofqP5jeY3mt/ovaP+jvo7ht/n" +
				"GQtWbNhx4MSFG+rwM/Iz6smoJ6OejHoy6smoJ1kus1xmucxymeUyy2WWyyyXWS4z7Uw70860M+1MO9POtDPtLJdZLrNcTmpOak5qTmpO" +
				"7k/uT+5P7k96N+nd5L968l89+a+e3J94nXideP0HoG44vA=="],
			&"weapon": [688,
				"eNoVz0tW20AQhtFZBhwNWZFVQt31Kw8SCH7tfx1cDeoYt6mv++7rddnXm7mbx7KX73V73cv3eryOy3UZl5u5m8cy1i/jzM6wM9bz7LmM" +
				"cm532B12x7lbzjdnm//dnG2PZV6+zNXczN2cZ89l6k7dqTt1p+7UnbpTd+pO3ak7defmXHtqT+15trfn0vqt3/qt3/qt3+vbS6+7GT96" +
				"nT7bxBzmp7Nf5re//5h389f8Mx/m02//fWp7Y3tje2N7Y3tjl3Zpl3Zpl3Zpl3Zpl3Zpl3Zpl3Zpl3ZplzZnczZnczZnczZnczZnczZn" +
				"c4YxjGEMY/jCF77whS984Qtf+MIXvvCFL3zhC1/4whe+8IUv69l1F1/4whe+8IUvfOELX/jCF77whS984Qtf+MIXvvCFL3xhC1vYwna4" +
				"/3D/4f7D/Yedw85h57DzDaL7n70="],
		},
	},
	&"Ranger": {
		"rig": Vector3i(35, 8, 4),
		"palette": ["242731", "304c42", "3e302e", "436354", "4e4c3a", "593b32", "5d4338", "6e5d47", "739176", "78918a", "825747", "884b38", "88604a", "9e593b", "ab6342", "ad794c", "b77b64", "b8ad86", "bcb4a2", "bd774c", "cf9b75", "d0ad70"],
		"parts": {
			&"left_leg": [1028,
				"eNoV0ztu60AQBMBkL+WdH8nsfWyJuv9hXAwm2W6oCxD41X/WV/91/9x/9+1+3Mu93b2+Rmd0Rmd0Rmd0Rmd0DvkhP+SH/JCf3k5vp7fT" +
				"2/m9tq1ta9vatnY/bz/u5d7udp+1bW1b29a2tW1tW9vWHh1b29a2tW3tQ37ID/kht7vtbrv72T3lp/yUn09u49K5dC6dS+fSuXSu9wrG" +
				"YAzGYAzGYIx+stt9VjAGYzAGYzAGYzAGY4wOZ3AGZ3AGZ3AGZ3DGocMarMEarMEarMEarMEarMEarMEarMEarMmarMmarMmarNlPdrvP" +
				"StZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkTdZkLf9/8RZv8RZv8RZv9ZPf7rOKt3iLt3iLt3iL" +
				"t3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3iLt3ibt3mbt3mbt3mbt/vJ79W+jeZt3uZt3uZt3ubteTqf1b6RZm7m" +
				"Zm7mZm7mZm7mZm7fTXM3d3M3d3M3d3M397AMy7CM7bE9tsf2zPP2cu819sbe2Bt7Y2/sjb3x2+O3x2//AqsAzd0="],
			&"left_boot": [1144,
				"eNoVzzl2wlAQRcFMkTdETxoRsP8NuRS8Y+Hfwa3X7MtrDjvtsrfd9lle62beV++r99X76n31vj7v3+W1udncbG42N5ubzc3mZnOzudnd" +
				"7G52N7ub3c3uZnezuzm8H94P74f30/fp+zyXmM12O+z5fdnbbvvYdwmdoTN0hs7QGTpDZ+iM9bn5LaE1tIbW0BpaQ2toDa2hNTZ3ekNv" +
				"6A29oTf0ht7QG7u73Z3u0B26Q3cc918cn784/Z8hGOIxXL6vY0mWZMl5vk+77G23fexrvyV5kid5kid5kid5kid5kid5kid5kid5kid5" +
				"kid5kid5kid5kid5kid5kid5kid5kid5kid5kid5kid5kid5kqd4iqfm+T7tsrfd9rGv/ZbiKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7i" +
				"KZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7maZ6e5/u0y95228e+S7M0S7M0S7M0S7M0S6/PzW9plmZplmZplmZp" +
				"lmZplmZplmZplmZplmZplmZplmZplmZplmZplmZplmZplmZplmYZjpnn72mXve22zzIMwzAMwzAMwzAMsz7v32X0j/7RP/pH/+gf/aN/" +
				"9I/20T7aR/toH+2jfbSP5tE8mkfz6Bydo/MfrEnc3A=="],
			&"left_arm": [640,
				"eNoV0Ltx5DAQBFADMS3mYxAkM7iTtFzln4gejDHQrOrXxdfxNV7Ht/tx7/Fa3st7ea/9fsbrlJ2yU3bKTtklu2SX7JJdz5jHf/flvt2P" +
				"e7udf8bUO/VOvVPv1DuXXO/UO/VOvfOU6Z16p965ey/ZLbtl93sEJzjBCU4cO3vcZwQnOMEJTnBi7fx3BCtYwQpWsOKU84IXvOAFL249" +
				"zGDGNu9nJDe5yU1ucvPY+WckN7nJTW5yc+38d6T/l+xkJzvZyU52+o/JT37yk5/85Cc/+clPfvGLX/ziF7+OnX9GrX/OdzvKjrKj7Cg7" +
				"yo46fbOj7Cg7yo6yo+yoyzc7yo6yo+woO8qOsqFsKBua3exmN7t5zWte83rt7BnNalazmtWsZjWjGc1oRjP+ANu/gbc="],
			&"left_forearm": [528,
				"eNoV0Dtu5EAQREFgDWIvNJVJS93tShr97n8XhYw0iEdWAHy8vF+Pl6d92Kd92ff1WK//HuvN3k1f+tKXvvStb33r+2n61re+9aMf/ejH" +
				"90c/+tHP9zXc4Q53uMMd7nCHO9xZT9O5w53113+uYQ972MMe9rCHPezZ3uEPf/hzvMOf8/l/+MMPP/zwww8//PDDDz/88MMPP+uv/1zh" +
				"hx9++OGHH3744Ycffvjhhx9++OGXX3755Zdffvnll1//vfzyyy+/7LLLLrvssssuu9xyy63/Xm655ZZ7u3m7ebt5u3lvz27cbtxu/AK2" +
				"IWiX"],
			&"right_leg": [1056,
				"eNoV00mOIzEMBMCL3lUWNxnTu/3/x0zUgTAgppVxKO3ra+3r2/ys/fgwn8bZw9njPvs1f2tvu2237bbdttt22y6chbP4WXH9Mx/m03yZ" +
				"b3Of/5o/81rxkNEVukJX6ApdoSt0xePOvFdsOb2hN/SG3tAbekNvbLktF3IhF3IswRK3JeRCLl4ruZIruZIruZIruZIrrzvzXsmVXMmV" +
				"XMmVXMmVXMmVTMmUTMmUTMmUTMmUTMmTPMmTPMmTPMmTtydkUiZlUiZlUiZl8m8Va7EWa7EWa7HWde9e5r2KtViLtViLtViLtViLtViL" +
				"tViLtViLtViLtViLtViLtViLtViLtViLtViLtViLtViLtVibtVmbtVmbtVn7uncv817N2qzN2qzN2qzN2qzN2qzN2qzN2qzN2qzN2qzN" +
				"2qzN2qzN2qzN2qzN2qzN2qzN2qzN2qzjOxje4R3e4R3e4Z3r3r/Mew3v8A7v8A7v8A7v8A7rsA7rsA7rsA7rsA7ncA7ncA7ncA7nxL3X" +
				"wTmcwzmcwzmcw3k4D+fhPJyH83AeznPd+9c63tHhPJyH83AezsN5OI/3czgP5+E8nMdbOWyH7bAdtqf7n9f9+7Oe7nu67+m+p//+By22" +
				"2vI="],
			&"right_boot": [1144,
				"eNoVzzF240AMRMGM0Z5J5KABSL7/hbYY9DPlQfDrfM51PmWxtrG173Xux7zf3m/vt/fb++39ft9/13ncPG4eN4+bx83j5nHzuHncHDfH" +
				"zXFz3Bw3x81xc9yU9/Je3st7fMd3ctXnsWNl7++2sbWv/a7SWTpLZ+ksnaWzdJbOut+bv6u0ltbSWlpLa2ktraW1tNbjTm/pLb2lt/SW" +
				"3tJbeuu4O+50l+7SXbqr9l/V91/F/xmKoV5D++66whKWfN7vWNvY2td+9neFJzzhCU94whOe8IQnPOEJT3jCE57whCc84QlPeMITnvCE" +
				"JzzhCU94whOe8IQnPOEJT3jCE57whCc8zdM8/Xm/Y21ja1/72d/VPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3TPM3T" +
				"PM3TPM3TPM3TPM3TPM3TPM3TPM3TPM0zPMMzn/c71ja29rXfNSzDMizDMizDMizDMvd783cNy7AMy7AMy7AMy7AMy7AMy7AMy7AMy7AM" +
				"y7AMy7AMy7AMy7AMy7AMy7AMy7AMy7Asx37ev7G2sbXvtQzLsAzLsAzLsAx7v++/a/Wv/tW/+lf/6l/9q3/1r/bVvtpX+2pf7at9ta/m" +
				"1byaV/PqXJ2r8z+3leXM"],
			&"right_arm": [640,
				"eNoV0DmO5DAQRUGD9xIlAcVcvOmlVH3/i0zQSEOPwA9Ar+N7vI4f9+ve4zW/nDa1qc3dnvE69VM/9VM/9VO/tEu7tEu7nrGOL/ftftyv" +
				"e7vdP2PNf847YzEWYzEWY03vnMVZnMVZnMVZp7fLG2/xFm/x1vYub7d2a/d7BD/4wQ9+HLs97jOCG9zgBje4MXf/G8ENbnCDG9zgxumN" +
				"G9zgBje4wY1bZwc7tn0/I/nJT37yk5/H7p+R/OQnP/nJz7n730h2spOd7GQnO7nJTW5yk5vc5CY3ucktbnGLW9zi1rH7ZxS3uMUtbnGL" +
				"W8xiFrOYxSxe8YpXvOIVq1jFakYzmtGMtt2223bP/f2M9i/bdttu2227/cO23bbbdtv+Dx8qi5k="],
			&"right_forearm": [560,
				"eNoV0jtuxDAQA1AghZFbRVKxHo4S7+/+d8nbgoVMmw8QfBvXcRt3ecjzuE3n6Tyd5/M4f/7kkrs85PPsdZxjf53jV/5Eb+O0cdo4h37q" +
				"p37q5yV6m+dnc+qXfumXfvl+6Zd+6dfrKG5xi1vc4ha3uMUtbo1L9Nzi1vj076PYxS52sYtd7GIXu6Z3+MUvfi3v8Gs9votf/PDDDz/8" +
				"8MMPP/zwww8//PAzPv37CD/88MMPP/zwww8//PDDDz/88MMPv/nNb37zm9/85je/+e3em9/85je/2c1udrOb3exmN7u5zW1uu/fmNre5" +
				"zd02t81tc9vc/odtY9vYNv4B/mV4vw=="],
			&"torso": [2388,
				"eNoV1EtuHDcUBVDADchR5l6Mq4p8H7KncaTYlmQn+99GTg8ISSTR796j6jrG99sxftyO9rN/3M7xYr1a/1jfrcfez9s5/T39Pf09H3+/" +
				"3c6wF/bCXtgLe2kv7aW9tJf2yl7ZK3tlr+y1PTPPx8z+ebuO9+fr+Hi+Tj9PP8fft8vMy8zLzMvMy8zLzMvMy8zLzMvMy8zLzMvMy8zL" +
				"zMvMy8zLzMvMy8yrXz5d/Wo5M/sy+3rMXvbX66fx9e+n8fXFerX+sb5bP57G8c1ydjg7nB3ODmfH4+yn9fY85B/yj+PX8zjdP90/3T/d" +
				"P90/3T/dP90/3ddz6DlO9y+/X37Xd+g79B36Dn2HvkPfoe/Qd+g79B36Dn2HvkPfoe/Qd+g79B36Dn2HvkPf0ea3+fqOdqbz0Hl+/fY0" +
				"9Z56T72n3lPvqff8+tN6d+fD+vVpHn89TRaTxWQxWUwWk8VkMVlMFpPFZDFZTAaTwWQwGUwGk8FkMBlMBpPB1H+Ob7fp/z6nXCwmi8li" +
				"spgsJovJYrKYLGa8/Tnj3fr4czKZTCaTyWSms3SWzsrn8Zl8Jp/JZ5bzNovRZDQZTc/E9EzMlo/P5BN8gk/wCT7BJ/gEn+ATPIJH8Age" +
				"wSN4BI84Hudvz8EjeASP0Df0DX1D39A3xsunGGb5zoXvXPjOhe9cjLdbTHemO9MdLsEluASX4BJcIpyFMz7BJ/gEn+ATfIJPpDvpDqfg" +
				"FJyCU3AKTlHmlDnlHq/gFbyCV/AKXsEreAWv4BW8on/8EZ6p4BW8klfySl7JK3klr+SVvJJNssnj8fvbc7JJNskm2SSbvHzG5TMun3H5" +
				"jMtn8EpeySt5Ja/klbySV/JKXskreSWv5JW8klfySl7JK3klr+SVvJJX8kpeySt5Ja/klbySV/JKXskreSWv5JW8klfySl7JK3klr+SV" +
				"vJJX8kpe6flKXskrH1775Uvu1y/FrbgVt+JW3IpbcStu5Tkrz1l5zspzVp6zYlks63icvz0Xy2JZLItlsSxuxa24FbfiVtyKW3ErbsWt" +
				"WBWrYlWsilWxKkbFqBgVo2JUjIpRsSk2xabYFJtiU75zxaSYFJNiUkyKSTEpJsWkmBSTYlJMikkxKSbFpHk0j+bRPJpH82jvpPZOau+k" +
				"5tJcmktzaS7Npbk0l+bSXJpLc2nvo/Y+au+j9j5q76P2Pmrvo/Y+am59Pu79/tznv9Z/n5thM2yGzagZNaNm1IyaUTNqRs2ovaObTbNp" +
				"Ns2mvaObR/NoHs2jvaObRbNoFs2iWTSL9o5uHs1j6bZ0W7ot3ZZuS7d1vFnvz0u3pdfSa+m19Fp6Lb3W6Y5eS68l+5J9yb5kX7Iv2Zfs" +
				"S/Yl+5J9yb5kX7Iv2ZfsS/Yl+5J9yb5kX7Iv2ZfsS/Yl+5J9yb3k3nJvubfcW+4t95Z7y72P96ct85Z5y7xl3jJvmbfM+3z/vM8P65f1" +
				"2/rX+u/z1mHrsHXYOmwdtg5bh63D1mHrsHXYOmwdtg5bh63D1mHrsHXYOmzZt+xb9i37Xea7zHeZ7zLfZb7LfJf5LvNdprtMd5nuMt1l" +
				"uvsu3X2X7j7n7nP+B9Ks9O0="],
			&"head": [3168,
				"eNoV1ltuXTcSBdAWhEYHCWwEnZ6NSdaD5Bg61tv2/OeQpY+CIdc+gPbC1T31bT4/fJsv5tW8mXfzYX48fFvPj9/Wi3k1b+bdfJgfj9/C" +
				"LuzCLuzCLuzCLu3SLu3SLu3SLu3KruzKruzKruzKru3aru3aru3aru223bbbdttu2227/eNxjOeHMV7Mq3kz7+bD/HgY88nY6zh0HDoO" +
				"HYeOY37ufz6M9fQ4dB26Dl2HrkPXoevQdayfjyNkdB46D52HzkPnofPQeYRMyug+dB+6D92H7kP3oftImZJhMBgMBoPBYDAYDAajZFqG" +
				"xWAxWAwWg8VgMViMltky+/m3sV/Mq3kz7+bD/DA/H+d4ephsJpvJZrKZbCabyWaOnw+Tz+Qz+Uw+k8/kM/lMPnN+Zn49TEaT0WQ0GU1G" +
				"k9FkNBlNRnP9epycZjz/OePFvJo3824+zA8jF3KsZsqlXMqlXMqlXMqxmilX379MZrOe/StbsiVbsiVbssxmybYsu9my/fb7bBlWs+22" +
				"3X76bW67T5v963HxWXwWn8Vn8Vl8Fp/FZ/FZ49fDYrQYLUaL0WK0GC1Gi9FitBgtRovRYrQYLUaL0WK0GC1Gi9GKpz8Xo8VoMVqMFqPF" +
				"aDFajBajlU9fFqPFaDFajBajxWgxWowWo1V//7Hqu5HntOrFyHNanBanxWlxWpxW//+P1Z5pz/ST8Ux7pj3Tnun3/67+8LM8u7Xlt/yW" +
				"3/IM15bfr38tluvT8nz/ss7T13WevwbX4Bpcg2twDa7BNbgG1+AaXINrcA2uwTW4BtfgGlyDa3ANrsE1uAbX4Bpcg2twDa7BNbgG1+Aa" +
				"XINrcA2uwTW4Rn7/Emwjn40s22AbbINtsA22wTbYBttgG2yDbbANtsE22AbbYBtsg22wDbbBNtgG22AbbKPf/xXtmfYM3+AbfINv8A2+" +
				"wTf4xvbM9gzjYBzn7//E+f41jt/lyJyXv5J1sk7WyTpZJ+tknayTdbJO1sk6WSfrZJ2sk3WyTtbJOlkn62SdrJN1sk7WyTpZJ+tknayT" +
				"dbJO1sk6WSfrZJ2sk3WyTtbJOlkn62SdrJN1sk7WyTpZJ+tknayTdbJO1sk6WSfrZJ2sk3WyTtbJOlkn62Sd/v6TdbJO1sk6WSfrZJ2s" +
				"k3Wyzv36e+63/yXrZJ1H5siwzvP87+JcnItzcS7Oxbk4F+fiXJyLc3EuzsW5OBfn4lyci3NxLs7FuTgX5+JcnItzcS7Oxbk4F+fiXJyL" +
				"c3EuzsW5OBfnYly+K4pxMS7GxbgYF+NiXIyLcTEuxsW4GBfjYlyMi3ExLsbFuBgX42JcjItxMS7Gxbh8notx8S2+xbf4Ft/iW3yLb3Et" +
				"ruUzXD7DxbV8hstnuNk222bbbJtts222zbbZNttm22ybbbNtts222TbbZttsm22zbbbNttk222bbbJtts22uzbW5Ntfm2lyba3Ntrs20" +
				"mTbTZtpMm2kzbabNtL2jmmfzbO+o5tk8m2fXh/+T5dk82zuqW5Zj82vftc2u2bV3VG87Zu27tZk1s/a92r5XN6fNaXPanDanzWlz2pw2" +
				"p81oM9qMNqPNaDPajDajPT8zvx42o81oM9qMNqPNaDPajDajzWh7n28+m8/ms/lsNpvN9g7fbDabzWaz2Ww2l81le2/vevt96751397N" +
				"W9et6/Yu3vpt/Y5OR6ej09Hp6HR0OjodfY4+R5+jz9Hn6HP0OfNz//Ph6HJ0ObocXY4uR5ejy9Hl6HL0OO6343477rfjfjvut+N+O+63" +
				"o9PR57jfjvvtuN+O++2434777bjfjl5Hp+N+O+6343477rfjfjvut+N+O7oePY/77bjfjvvtuN+O++2434777TA47rfjfjvut+N+O+63" +
				"43477rfjfjtsrt5X76v31fvqffW+el99r75X36vv1ffqe/W9el49r55Xz6vn1fPqefW7+l39rn5Xv6vf1e/qdfW6el29rl5Xr6vX1efq" +
				"c/W5+lx9rj5Xn+s2v27z6za/bvPrNr9u8+s2/wc/h8EJ"],
			&"cape": [1520,
				"eNoV1EmSgzAQRNFwcCojBgFCLDwwQ9//JP28+AvbUmWqKsvP8vV4lm988H08w6t4hjc++GL23YIVG3Ycj2c1F89qwVqUapRqlGqUapTl" +
				"jAUrNuyPUt1S3VLdUt0yzFjgftiw43DuxPUI5asI5RsffIvgfnA/uB/C7/OMBSs27Dhw4sKNvyLwGfgMfIbKucq5yrnKueoqqvB6VOGN" +
				"D76YsTyq6lVU1RsffDFjweq3DTsOnLhw4+9R1WtR1Rt2HDhBp77xV9TeUVc/3vjgixkLVmzYceDEhbuoa+dr52vna+dr52nVtGpaNa2a" +
				"Vk2rrn/naTV/RUOv0bdG3xp9a/St0beGh4aHhoeGh4aHpvp9v2LDjgMnLtxQj2ZDs6HZ0GxoNjQbmg3N1txac2vNrTW3ln5Lv6Xfht/n" +
				"GQtWbNhx4MSFG+rw0/LT8tPy0/LT8tPy0/LT8tPyE2Uvyl6UvSh7Ufai7EXZi7IXZS/yEHmIPEQeIg+Rh8hD5CHyEGUvyl6UvRhu/D0i" +
				"vUgv0ov0Ir3O+zrv67yv875O7U7tTu0u/D7PWLBiw44DJy7cUMf7Ou/rvK/zvs77OnodvY5eR6+j16vfq9+r36vfq9+r35tfb369+fXm" +
				"16vXV7/vV2zYceDEhRvqmV9vfr359ebXm19vfr359eY30BuqH2988MWMBSs27Dhw4sJdDPI5yOcgn4N8DvI50BpoDbQGWgOtgdZQ/87T" +
				"ks9k/5L9S/Yv2b9k/5L9SzwkHhIPiYfEQ+Ih2b9k/5L9S/Yv2b9k/5L9S/Yv0Uw0E81EM9FMNBPNRHM0v9H8RvMbzW/03lF/R/0dw+/z" +
				"jAUrNuw4cOLCDXX4GfkZ9WTUk1FPRj0Z9WTUkyyXWS6zXGa5zHKZ5TLLZZbLLJeZdqadaWfamXamnWln2pl2lsssl1kuJzUnNSc1JzUn" +
				"9yf3J/cn9ye9m/Ru8l89+a+e/FdP7k+8TrxOvP4DChkzeA=="],
			&"weapon": [172,
				"eNoNw9kNgCAQQMESNrbi2cD+iOANyKH9l+GbZFo9pNWTF296BkbpdOPOh0l6dVyZWWRQyyqjGi58+cmkczOp4UJLx5Ubdx48efGmZ2Dk" +
				"w8TMwsqXX/MDceslJQ=="],
		},
	},
}
