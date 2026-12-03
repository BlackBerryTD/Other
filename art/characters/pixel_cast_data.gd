extends RefCounted

# Generated from build_meridian_pixels.py. Each part stores x, y, z and palette index.
const MODELS := {
	&"Wanderer": {
		"palette": ["242731", "3d5556", "3e302e", "5d4338", "673930", "78918a", "7c8790", "835d4e", "88604a", "984b3c", "a3adb0", "a68757", "bb8d6a", "bcb4a2", "c07550", "d0ad70", "d4a778"],
		"parts": {
			&"left_leg": [700,
				"eNoV0UuSwlAMA8DKubAtXrbDN8D9rzKdhTYvLtQqLtfbdrne5SFPeclbDvnIV37bZf2J2+V2uV1ul9vldrldbpfb5XZ3s7vZ3exudjf7" +
				"sZWu0lW6SlfpKl11Pb995Cu/rfSUntJTekpP6Sk9paf0lJ7a3ekqXaWrdJWuOrv2z9Zzk7s85CkveW8d7/Ee7/Ee7/HO13zN13zN19fz" +
				"/RC/x9d8zdd8zdd8zdd8zdd8zdd8zdd8zdd8zdd8zdd8M39yk7s85Ckvecsh581XftswD/MwD/MwD/PEXdzFXdzZMDaMDWPD2DA2jA1j" +
				"w9gwNoz/c+wYO8aOsWPsGDvGjrFj7Bg7xoaxYWwYG8aGsSHsYQ972MMe9sz57bOFOcxhDnOYwxzmMIc1rGENa1jDGtawhi984Qtf+MIX" +
				"vvD9A8mJjQQ="],
			&"left_boot": [948,
				"eNoV0luupDAQRMGR+Ll7oiptA/3e/34m+Dhq2koBIbFn/tuztj2HTl16bPuYcj6cD+fD+bjPn3rprY+++m37tJ/2037aT/tpP+2n/bSf" +
				"9tN+2i/7Zb/sl/2yX/bLftkv+2W/7A/bw/awPWyP999+fP7207ufzk/n57lVppYO3f8vPfTUS2999NVvK8ZiLMZiLMZiLMZiLMZiLMZi" +
				"LMZiLMZiLMZiLMZiLMZiLMZiLMZiLMZiLMZiLMZiLMZiLMZa9pzFWZzFWZzFWadzzuKs23m5vo6teZu3c1+fuvTQUy+99dFXv615m7d5" +
				"m7d5m7d5m7d5m7d5m7d5m7d5m7d5m7d5m7d5m7d5m7d5m7d5m7d5m7d5m7d5m7d5m7d5m7d5m7d5m7d5m7d5m7d5mze+1fAm9/WpSw89" +
				"9dJbH323sIY1rGENa1jDGtawhjXj3v62sIY1rGENa1jDGtawhjWsYQ1rWMMa1rCGNaxhDWtYwxrOcIYznOEMZ3y/4QxnOIf3Hd53eI8x" +
				"719nnjE8Y3jGcI/hHv8BYL62AA=="],
			&"left_arm": [440,
				"eNoVzsuNxDAMBNGzMjKbgCU5i/3Zk38U+3zgpQhU9XF+jeP8dj/u1/25exwTm9jEJjZf9oxjYQtb2MIWtrGNbWzfoziLsziLszjrfPkz" +
				"ird4i7d4i7fmyz+juIu7uIu7uGvh/MVf/PX6N37xXPiFX/h1j+hGN7rRjW7Olz8j00872tGOdrQz399nZPnpRz/60Y9+9LP9bIgNsSE2" +
				"xIbYEBtiQ2yIDW1D29A2tA1tQ9vQ+q3f+q3f+j1f/oxefvqt3/qt3/qt39tPv/Vbv/Vb/x84s1+i"],
			&"left_forearm": [436,
				"eNoV0EFuwzAQA0Cguvc7FvdiSU9o7TjO/x+S8YEXLqEBtO1n2/aXXPJu2zhEN3RDN57ubtvUT/3UT/3UT/3SLd3SrXfr+yGnvOSSp7tb" +
				"H38/ffzLIae4e797v4/n/ml92kybaTNtWJ3VWZ3Vp82yWTbLZtmw+7p++2Ovu4Uffvjhhx9++OGHH3744Yef8dw/Lfzwww8//PDDDz/8" +
				"8MMPP/zwww8//GIXu9jFLmYxy58Ws5g1nt6WV7zilb8tXvGKV7ziFKf8cXGKU5wvPz9ZgQ=="],
			&"right_leg": [1012,
				"eNoV0juu41AMREFoY5LYJKN5f9v738qUA0Z9AdUBdJ8fx31+ui/37X7cr/tzj+O+7Jf9sl/2y37ZL/tlv+23/bbf9tt+22/7bS972cte" +
				"9rKXvez1OOr85z7cp/ty3+7H/bo/937zdK+jWIqlWIqlWIqlWIqlLu8u75iKqZiKqZiKqZiKqW7vbu/Kt/mKr/iKr/iKr/jq7Stvy9t4" +
				"E2/iTbyJN/k7wh72sIc97GHP+d4e7uleR9jDHvawhz3sYQ972MMe9rCHPexhD3vYwx72sIc73OEOd7jDHe5whzvciXfsYQ972MOetz2P" +
				"o/mbv/mbv/mbv/n7fO9P9zqav/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/nH/zMa" +
				"RsNoGA2jYTSMhjnfb57udYyG0TAaRsNoGA2jYTSMhtEwGkbDaBgNo2E0jIbRMBpGw/h/RsfoGB2jY3SMjtExOkbH6BgNo2E0jIbRMBqW" +
				"fdmXfdmXfdn3fG+PY5mXeZmXeZmXeZmXeVmXdVmXdVmXdVmXbdmWbdmWbdn+A4lq0Mk="],
			&"right_boot": [1008,
				"eNoV0sut5DAQA8AFfHlRjSWyPd/889nygVBbICQV4HXuY5051rKue+2xtnmbtznm5NiP9W8/tvWeKyOXPOUlb/nI99jnEl3n7lP31D11" +
				"T91T99Q9dc+7+zv20nf/dv92/176S3/pL/2lv/SX/tLf+t64vXF74976W3/rb/2tv/W3fnQZ9m2Ibt5/O5+/XZ7ar/32yGPJlsj9PXLJ" +
				"U17ylo985XeEMYxhDGMYwxjGMIYxjGEMYxjDGMYwhjGMYQxjGMMYxjCGMYxhDGMYwxjGMIYxjGHM1ucMZzjDGc5wpvY5w5nbOebJUd7y" +
				"9nHPlZFLnvKSt3zkK7+jvOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve" +
				"8pZ3/L/DO497roxc8pSXvOUj32NYh3VYh3VYh3VYh3VYh3XOu/s7hnVYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3U4h3M4" +
				"h3M4h3P8v8M5nMN5ee/lvZd3XOte7bnjcsfljssZlzP+A0H9xzU="],
			&"right_arm": [780,
				"eNoVzjlyQ1EIRcFMVV6U9Ac9LmzBtqb9r8LtgAAITt9vj8v99jQv87ncN/tm3+zb27jtbrvb7ra77W6H2+F2uB1ux+eyrub2/bVuP+bX" +
				"POxP8zJv47/5b/6bv9bSWlpLa2mt3X/33/11l+7SXbpLdx3+h//hz7AYFsNiWP+G0+10O91Ot/NzqevDPM3LvI0bZ3EWZ3EWZ3EWZ3EW" +
				"Z3EWZ3EWZ3EWZ3EWYzEWYzEWYzEWY/EVX/EVX/EVX/HV6Xf6cRZncRZncYYznOEMZzjDGc5whjOc4QxnOMMYxjCGMYxhDGP4whe+8IUv" +
				"fGELW9jCFrawhS1sYQtb2MIWtmZrtmZrtmZrtmZrtmZrtmZrtmZrtmZrtmZrtmZrtmZrtmZrtmZrtmZrtmZrtmZrtmZqpmZqpmYazdEc" +
				"zdEczdEardEardEandEZndEZndEYjdEYjdH4A8YQsWs="],
			&"right_forearm": [456,
				"eNoV0EuKQzEMRUGI572l2Ianq3E6//0vJPUGmugICnRcH+O4Ps3LvMcx/y/HvBv7aT/t57n/jGPdLsfSl770pS996Uvf2ta2trWt7feo" +
				"6908zNO8zLn7jJq3S/GKV/NhdF7xap79O4pZzGLWcsMsZjGLWcvNdsMudm037Nqvvzrt/Rnhhx9++OGHH3744YcffvjhZ579O8IPP/zw" +
				"ww8//PDDDz/88MMPP/zww292s5vd7GY2s/24mc3see7d8prXvPbj5jWvec1rTnPaj5vTnOb8ANfTY70="],
			&"torso": [2648,
				"eNoV1WtuGkkUgFEplhXxJ7OeQNd9FSuYiRM/cbz/TczhRwlEX5qu89HqSzyfLmnVb+uP5X177efTcf58PM5/H4+L14tXs0e8WK/Wm/Vu" +
				"fZwO3z/S5+nz9Hn6PO+f306H8x7OezjvUWbKTJkpM2WmzLQZv3ncf7PNtJk202bazPz6dsyTZWbMjJkxM2bGzHZ8P31bP/88rJ/P1ov1" +
				"ar1Z7w/r/Nty7OzY2bGzY2fHzvdjH9btcdnrstd1/npcF/MX8xfzF/MX8xfzF/MX8xfzTBaTdTF/eH94z2fxWXwWn8Vn8VlxOy1Gi9Fi" +
				"tBgtRovRYrQYLUaL0WK0GC1Gi9FitBgtRovRYrQYLUaL0WK0GK02w2lxWmN2XP+4flaL1WK1WK0xy2vxip+/H4JZMAtmwSyYBbP4+WF9" +
				"mvlrfX2L89NDcAyOwTE4BsfgGByDY3AMjsExOAa/4Bf8gl/wC37BL/gFv+AX7GL9e4r1n/XrWyzXtn57/+cU4TXur8/Wi/VqvVnv1od1" +
				"O0WaSTOMg3EwDsbBOBhH3r5Hflp/vwfrYB2sg3WwDtbBOlhHmS2zZZZ5MA/mwTyYB/NgHsyjzbbZvs9+fY9x/RqEBqFB+L+G/2sMg2Gg" +
				"QWgQGoQGoUFqkBqkBqlBapAapAapQTJP5sk8mSfzZJ7M83w/fntM5sk8mSfTZJpMk2kyTabJNJkm01zP1ov1ar1Z79aHdTtlmA2z3JN7" +
				"ck/uyT25J/fknnGf/Txlmk/zGqQGqUFqkBqkBqlBapAapAapQZbvlO9okVqkFqlFapFapBapRWqRWqQW2b7TvqNJapKapCapSWqSmqQm" +
				"qUlqkpqkHqlH6pF6pB45zz/SPZHuiRyOw1GPHPvRJDUpTUqT0qQ0KU1Kk9KkNCn+xb/O9/e3x+Jf/It/8S/+dTjH4RyHcxzOcTiHJqVJ" +
				"aVKalCalSWlSmpQmpUlpUpqUJqVJaVKalCalSWlSmpQmpUlpUppU3Gc/T6VJaVKalCalSWlSmpQmpUlpUpqUJqVJaVKalCalSWlSmpQm" +
				"pUlpUpqUJqVJaVKalCalSWlSmpQmpUlpUpqUJqVJaVKalCalSWlSmpQm5R4pTUqTco+Ue6SGrSalSd2bXH/9U9enf1qb1qa1aW1am9am" +
				"tWlt2v3S7pd2v7T7pd0vrVfr1ef78dtj69V6tV6tV+vV2rQ2rU1r09q0Nq1Na9PatDatTWvT2rQerUfr0Xq0Hq1H69FxP347tQatQWvQ" +
				"GrQGrUFr0Bq0Bq1Ba9Dsm32zb/bNvtk3+2bf7Jt9s2/mzbyZN/Nm3sybeTNv5s28+z779b25N/fm3tybe3Nv7s295+1Hc2/3QjNv5s28" +
				"mQ/v4T28h/fwHt7j+TCeD+P5MNyH+3Af7sN9uA/34T7ch/twH+7j2TCeDePZMJ4N49kwng3j2TCeDaPL6DK6jCajyWgymowmw37i/vps" +
				"vViv1pv1bn1Yt9OwH/bDftgP+2E/7If9ePYO82E+zIf5MB/mw3yYj2fvsB7Ww3pYD+thPayH9Xj2DtthO2yH7bAdtsN2/KeH7bAdtsN2" +
				"c9qcNqfNabPZbDaXzWVz2Vw2i81i2++2322/2363/W773fa47XHb47bHbY/bHrd9bfva9rXta9vXtq9tL9tetr1se9n2su1lu/7t+rdr" +
				"3659u/bt2vfcj72ftuvervvqGq6u4ep3r3736nevfuvqt65+6+rcV+f+H6LfP2k="],
			&"head": [2748,
				"eNoV1ktqpTcQgNEMLhhDErKfllQPSQtpv937X0COBwJDaaDvcM1fv+bL49d8dd6cd+fD+XS+Hr/Wy/Ov9eq8Oe/Oh/PpfD3/CrMwC7Mw" +
				"C7MwC7M0S7M0S7M0S7M0K7MyK7MyK7MyK7M2a7M2a7M2a7M222bbbJtts222zfbX8xgvjzFenTfn3flwPp2vx5i/HXONQ+PQODQOjWP+" +
				"zL8fY/1+HlqH1qF1aB1ah9ahdazv5xHuaB6ah+aheWgemofmEe6kO9qH9qF9aB/ah/ahfaQ75Q6DwWAwGAwGg8FgMBjlTrvDYrAYLAaL" +
				"wWKwGCxGu7Pd2S//jv3qvDnvzofz6Xw5389z/H5MNpPNZDPZTDaTzWQzx/dj8pl8Jp/JZ/KZfCafyWfOnzt/HpPRZDQZTUaT0WQ0GU1G" +
				"k9Fcf54npxkvf894dd6cd+fD+XS+HPfCPVYz3Uv30r10L91L99I9VjPd4zXLnXKn3p9muVPucJplzmrymO3v/fvf+dO9/zwv7Uv70r60" +
				"L+1L+9K+tC/ta/x5LP1L/9K/9C/9S//Sv/Qv/Uv/0r/0L/1L/9K/9C/9S//Sv/Sv+P330r/0L/1L/9K/9C/9S//Sv9I9/Uv/0r/0L/1L" +
				"/9K/9C/9q9zRv/Svckf/0r/KHQaLwWrzNm/z/vhn9efTYrKYLB6LR/AIHsEjeASP4BE8gkfwCB7BI3gEj+ARPIJH8AgewSN4BI/gETyC" +
				"R/AIHsEjeASP4BE8gkfwCB7BI3gEj+ARPIJH8AgewSN4BI/gETyCR/AIHlHuMQkmwSSYBJNgEkyCSTCJdqdfn4JLcIn++CvanXaHTbCJ" +
				"bbbNGAWjZJSMklEySkbJKBklo2SUjJJRMkpGySgZJaNklIySUTJKRskoGSWjZJSMklEySkbJKBklo2SUjJJRMkpGySgZJaNklIySUTJK" +
				"RskoGSWjZJSMklEySkbJKBklo2SUjJJRMkpGySgZJaNsdxglo2SUjHK/PeV+/y8ZJaNiVIyKUTEqRsWoGBWjYlSMilExKkbFqBgVo2JU" +
				"jIpRMSpGxagYFaNiVIyKUTEqRsWoGBWjYlSMilExKkbFqBgVo2JUjIpRMSpGxagYFaNiVIyKT/EpPsWn+BSf4lN8ik/5vyo2xab8fopN" +
				"cSkuxaN4NI/m0TyaR/NoHs2jeTSP5tE8mkfzaB7No3k0j+bRPJpH82gezaN5NI/m0TyaR/NoHs2iWTSLZtEsmkWzaBbNojk0h+bQHJpD" +
				"c2gOzaE5NINm0Ay6Pv7p+nxq/a2/tbbW1tpat9atdWvdWrfWrXVr3Vq31q1z69w6t86tc+vcOrfOPX/u/HlsnVvn1rl1bp1b59a5dW6d" +
				"W+f2Pdl6tp7tm7G9e3v39l3Y3rm9c/sG7H5/2t67vXf7Dmxv3t58vPd47/He473He4/3Hu893nq89Xjr8dbjrcdbj7ee+TP/fhzvPN55" +
				"vPN45/HO453HO493Hu883njsBsducOwGx25w7AbHbnDsBsf7j7cfu8GxGxy7wbEbHLvBsRscu8HRdTQdu8GxGxy7wbEbHLvBsRscu8HR" +
				"e7Qeu8GxGxy7wbEbHLvBsRscu8FhcOwGx25w7AbHbnDsBsducOwGx25w2FzdV/fVfXVf3Vf31X31Xr1X79V79V69V+/VeXVenVfn1Xl1" +
				"Xp1X39V39V19V9/Vd/VdXVfX1XV1XV1X19V19Vw9V8/Vc/VcPVfPtfdde9+1911737X3XXvftff9D1YtfBQ="],
			&"cape": [1980,
				"eNoV1UmSqzAQRdGJJyzJCAkhhJhV5w7c/f3v4h8PbkRFWaF3lc5MH/uvw7H/xg9+8YcTzrgcjuGrO4Zv/OAXfzjhjAuuztywYccdj8Nx" +
				"uHbH4Yat649fh/74fej7r67vv/Hj71/84YQzLrjihg077odebi+3l9vL7eX2cvtwxQ3uDzvueDj/xOsQZAVZof/BL/5wwhmXLnhX8K7g" +
				"/uD+4P7g/uD+ED6fX3HDhh13PPDEC2/864J3Bu8M3hkG5wbnBucG54ZXN4SvwxC+8YNf/OGEMy644nYYhq9uGL7xg1/84YQzLrjihs3Z" +
				"HXc88MQLb/w7DHHrhrjjjgee4BHf+NdF747eHb07enf07ig7yo6yo+w4fP53whkXXHHDhh13PPDEC+8uyo1yo9woN8qNcmP8fCY3/euS" +
				"7CQ7yU6yk+yk5knNk5onNU9qnvgkPolP4pP4JD6JT+KT+KThc27DjjseeOKFN+RxSpwSp8QpcUqcEqfEadQjox4Z9cioR0Y9MuqRUY+M" +
				"emTkO/Id+Y58R74j35HvGD6fX3HDhh13PPDEC2/I4TvyHfmOfEe+I9+R78h35DvyzeYkm5PMK/PK5iSbk2xOsjnJ5iSbk2xOsjnJ5iSb" +
				"k2xOMsfMMXPMHDPHzDFzzBwzx8wxc8zmJJuTbE5yeOPfIfPJfDKfzCfzmXhMPCb1mdRnUp9JfSb1mdRnUp9JfSbZk+xJ9iR7kj2Fz+dX" +
				"3LBhxx0PPPHCG3LUZ1KfSX0m9ZnUZ+Iz8Zn4THwmPkVekVfkFXlFXpFX5BV5RV6RV/RP0T9F/xT9U/RP0T9F/xT9U+SV4XNuw447Hnji" +
				"hTfk6Z+if4r+Kfqn6J+if4r+Kfpn5jPzmfnMfGY+s+xZ9ix7lj0Pn/+dcMYFV9ywYccdDzzxwrubo/PR+eh8dD46z2XmMnOZucxcZi5z" +
				"/JznYr6qXVPtmmrXVLum2jXVrql2TbVrql1T7ZrKsXKsHCvHyrFyrBwrx8qxcqx2TbVrql1T7Zpq11S7pto11a6pnCqnyqlyqpwqp8qp" +
				"clr0z6J/Fv2z6J9F/yz6Z9E/i/5Z1G9Rv0X9FvVb1G/xfS6+zyV8Pr/ihg077njgiRfekMN34buo6aKmi5ouarqo6aKmzVw1c9X4ND7N" +
				"XDVz1cxVM1fNXDVz1cxVM1fNXDVz1cxV49a4NW6NW+PWuDVujVvj1rg1bs1cNXPVzNXqd3X1u7rKWmWtslZZq6xV1urtq7ev7l/dv7p/" +
				"df/q/tX9q+9q9V2tfldXv6ur39XV/au3rt66eut/oRKkCg=="],
			&"weapon": [148,
				"eNodzDEOgCAQAMHCxEKedYkeKAIKCPr/f7haTLk7izfLbx8XCYhIOHAio6DiQkPHParooGLhsGKDN8pLJUwqEQkHTmQUVFxo6Phez2Rp" +
				"HV6SrCD5"],
			&"sheath": [880,
				"eNoVz0lSHEEQBMBDH/nQVG5lhhYkthlAgv//BO9DXLLSojwvdX9c6of8lF/yWx6OS5u3eZu3eZu3+ZiP+ZiP+ZjPw7H0LD1Lz9Kz9Kw6" +
				"53/krzzKkzzLy7H0L/1L/9K/9C/9q+23/bbf9tt+2/fv8u/y7/Lv8u86/x37Y3/sj/2xPy9H8ARP8ARP8ARP8ARP8ARP8ARP8ARP8ARP" +
				"8ARP8ARP8ARP8ESf+69ylZu8ybt8HMEZnMEZnMEZnMEZnMEZnMEZp3P0jJ7RM3pGz+jZ3rf37X1739639+19fxzpnnRPuifdk+5J96R7" +
				"0j3Jn/zJn/zJn/zJn32+v8pVbvIm76K3/8l/+bzL/rpL/uRP/uRP/uRP/uRP/uRP/uRP/uTP0TN6Rs/ocU+6J92T7kn3pHvSPXnes+1v" +
				"+/tTvo7iLM7iLM7iLM7iLM7iLM7iLM7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ7iKZ72b/u3/dv+bf+2f1t/62/9rb/1" +
				"t/7W03paT+tpPa3nG9DFq9M="],
		},
	},
	&"Breakwater_Shade": {
		"palette": ["242731", "292936", "332b3e", "393646", "3e302e", "485862", "54445b", "5d4338", "5d5a58", "6a746b", "6e5d47", "7b6575", "807267", "835d4e", "88604a", "a3adb0", "a9aa93", "d0ad70", "d2cdb0"],
		"parts": {
			&"left_leg": [976,
				"eNoV0juS40AQQ0GDx1IBRdLd7+xIuv9RNmWU1c9ARvSjP45Hf7pf7rf74/66L/fPfbune7n38Vjtale72tWudrWrXe1qV3tqT+2pPbWn" +
				"9tSe2lN7ak/tqb3suPSX/tJf+kt/6S/9pb/0l/7S37pbd+tu3a27dff3MTzDMzzDMzzDMzzTz/vTvdz7GJ7hGZ7hGZ7hGZ7hGZ7hGZ7h" +
				"GZ7hGZ7hGZ7hGZ7hGZ7hGZZhGZZhGZZhGZZhGZZhGZa5tTzDMzzDMzzDMx/P/TzCFKYwhSlMYQpTmNJP83LvI0xhClOYwhSmMIUpTGEK" +
				"U5jCFKYwhSlMYQpTmMIUpjCFKUxhClOYwhSmMIUpTGEKU5jCFKYwhSlMYaq/V65ylatc5SpXucrVfrqXex/lKle5ylWucpWrXOUqV7nK" +
				"Va5ylatc5SpXucpVrnLV3ytb2cpWtrKVrWxlK1vZylaucpWrXOUqV7mWZVmWZVmWZVmWZe1f+9f+tX/tX/vX/t3P+/NYu9futXvtXrvX" +
				"7rV77V671861c+1cO9fOtXPt/A+0RcaJ"],
			&"left_boot": [968,
				"eNoV0luupDAQRMERC7gboiptA/3e/34m+Eg1bR0BIbFn/tuztj2HnXbZw572srd97LvtY5p2aId2aId2aId2aId23O1v26d+6qd+6qd+" +
				"6qd+6qd+6qd+6pd+6Zd+6Zd+6Zd+6Zd+6Zf+0B7aQ3toj/fffnz+9pPndH46P8+tMm3ZYff/yx72tJe97WNf+23FWIzFWIzFWIzFWIzF" +
				"WIzFWIzFWIzFWIzFWIzFWIzFWIzFWIzFWIzFWIzFWIzFWIzFWIzFWEvPWZzFWZzFWZx1Oucszrqdl+vr2Jq3eTv39WmXPexpL3vbx772" +
				"25q3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eeP7DW9y" +
				"X5922cOe9rK3fey7hTWsYQ1rWMMa1rCGNawZd/vbwhrWsIY1rGENa1jDGtawhjWsYQ1rWMMa1rCGNaxhDWs4wxnOcIYznPH9hjOc4Rze" +
				"d3jf4T3GvH+decbwjOEZwz2Ge/wHTrC5Hg=="],
			&"left_arm": [440,
				"eNoVzsuNxDAMBNGbYjKbgCU5jf3Zk38Q+3zgpQhU9XF+jeP8dj/u1/25exwTm9jEJjZf9oxjYQtb2MIWtrGNbWzfoziLsziLszjrfPkz" +
				"ird4i7d4i7fmyz+juIu7uIu7uGvh/MVf/PX6N37xXPiFX/h1j+hGN7rRjW7Olz8j00872tGOdrQz399nZPnpRz/60Y9+9LP9bIgNsSE2" +
				"xIbYEBtiQ2yIDW1D29A2tA1tQ9vQ+q3f+q3f+j1f/oxefvqt3/qt3/qt39tPv/Vbv/Vb/x/bZl80"],
			&"left_forearm": [436,
				"eNoV0DGOwzAQA0BA1RX3H4vbWNIb7uw4zv/fkXHBhktoAG372bb9JZe82zYO0Q3d0I2nu9s29VM/9VM/9VO/dEu3dOvd+n7IKS+55Onu" +
				"1sffTx//csgp7t7v3u/juX9anzbTZtpMG1ZndVZn9WmzbJbNslk27L6u3/7Y627hhx9++OGHH3744YcffvjhZzz3Tws//PDDDz/88MMP" +
				"P/zwww8//PDDD7/YxS52sYtZzPKnxSxmjae35RWveOVvi1e84hWvOMUpf1yc4hTnCzbnWsQ="],
			&"right_leg": [1104,
				"eNoV0juS40AMREGD9xKJAmDt/Eea+x9lkwasLuNlRF+P9+N6fLhP9+W+3Y/7Pa7zzXk/vZ/eT++n99P7eb8/j+uyuWwum8vmsrlsLpvL" +
				"5rIp7+W9vJf38l7e6/eoxz/35t7dh/t0X+7b/bh783Qv93eUptJUmkpTaSpNpak0laY6bU9bbaWttJW20lbaSltpK2112V62paPstZbW" +
				"0lpaS2tprbu17Mu+7GMXu9jFLnaxy+8RnvCEJzzhCU948rjfn+7l/o7whCc84QlPeMITnvCEJzzhCU94whOe8IQnPOEJT3jCEpawhCUs" +
				"YQlLWMISlrAktjzhCU94whOe3J48j2ZqpmZqpmZqpmZqpn7cm5f7O5qpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqp" +
				"mZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmcbfG67hGq7hGq7hGq7hmse9e7m/Y7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iG" +
				"a/y9YRu2YRu2YRu2YRu2YRu2YRuu4Rqu4Rqu4RquZVmWZVmWZVmWZVn9q3/1r/7Vv/pX/573+/NY3at7da/u1b26V/fqXt2rc3WuztW5" +
				"Olfn6vwPovPmkQ=="],
			&"right_boot": [1008,
				"eNoV0tuN5DAQA8CDA9iQxhLZnmf++Vz5g1BbICQV4HXuY5051rKue+2xtnmbtznm5NiP9W8/tvWeKyOXPOUlb/nI99jnEl3n7lP31D11" +
				"T91T99Q9dc+7+zv20nf/dv92/176S3/pL/2lv/SX/tLf+t64vXF74976W3/rb/2tv/W3fnQZ9m2Ibt5/O5+/XZ7ar/32yGPJlsj9PXLJ" +
				"U17ylo985XeEMYxhDGMYwxjGMIYxjGEMYxjDGMYwhjGMYQxjGMMYxjCGMYxhDGMYwxjGMIYxjGHM1ucMZzjDGc5wpvY5w5nbOebJUd7y" +
				"9nHPlZFLnvKSt3zkK7+jvOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve" +
				"8pZ3/L/DO497roxc8pSXvOUj32NYh3VYh3VYh3VYh3VYh3XOu/s7hnVYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3U4h3M4" +
				"h3M4h3P8v8M5nMN5ee/lvZd3XOte7bnjcsfljssZlzP+A7SXxnU="],
			&"right_arm": [440,
				"eNoVzrmVxDAMREGPYYmUntAIYi9p8g9iiwac/kbhPr7GfXy7H/fr/twz7mmf9mmf9mmfe3/HvbSlLW1pS1va0k7t1E7t1E7tfEZxilOc" +
				"4hSnjr2/o1jFKlaxilWsmrt9RrGKVaxiFatYtTRWsYpVrNrWqV32y37ZL/v1jPghfogf4of4Icfe3xF++OGHH37m3j8j7LDDDjvssMMN" +
				"N9xwww033HDDDbe5zW1uc5vb3GY2s5nN7Lm3dzSvec1rXvOa1axmNesfL8lkSg=="],
			&"right_forearm": [456,
				"eNoV0LuNQzEMRUFAkYPtyZKAx8sCvP73X4fnBUx4CAzA4/oYx/VpXuY9jvl/Oebd2E/7aT/P/Wcc63Y5lr70pS996Utf+ta2trWtbW2/" +
				"R13v5mGe5mXO3WfUvF2KV7yaD6Pzilfz7N9RzGIWs5YbZjGLWcxabrYbdrFru2HXfv3Vae/PCD/88MMPP/zwww8//PDDDz/z7N8Rfvjh" +
				"hx9++OGHH3744Ycffvjhhx9+s5vd7GY3s5ntx81sZs9z75bXvOa1Hzevec1rXnOa037cnOY05wclymU2"],
			&"torso": [3796,
				"eNoV19tu28gWRVEgaCgPjTyc7zGr9qWKud9jdxIncZzu//+HM/SwAMnelIpzzSKpm/ntcjO/y/3lJr6K9+F9eJ/ep/fpfXpfXpfX5XXv" +
				"Jzd9ynN5Ia/ljbx9crP8b/nf8r/lf+ulvBIzy8y6zryT9/JBPsqnJzfbcdtx23Hbcdtx23Hbcdtx23Hbcdtx23Hbcdtx535yjLu/jvGP" +
				"fLsc4/vlmF/F63l9fS8/5Kf8kgf5fTmc7+F8D+d7ON8jzISZMBNm4jrzeDlwOHA4cDhwONJcmktzaS7Npbkyh9GB0YHRUebKXJkrc2UO" +
				"pwOno+/Eett8m2/zbb7Nt/k2j9eB14HXgdeB14HXgdeB17E+yxe5FZ+3fB5WB1YHVgdWY9xeBhYDi4HFwGJgMbAYWAwsBhZjPl4GHgOP" +
				"gcfAY+Ax8Bh4DDwGHiOuc38uA5OBycBkYDIwGZgMTAYmA5OByUizuAxcBi4Dl4HLwGXgMnAZuIwyy6nBqcGpwamB1cBqYDWwGu1z+tvT" +
				"0d/F5+A18Bp4DbxG+xzuDe4N7g3ujfXS317Ja3kjb+WdvJcP8lE+yWezX+RWfB+WY+/L2Kc8lxeXOb7Irdz9Nbk2x1evv8n3y8R4Yjzn" +
				"9fW9/JCf8kse5Lc8XibGE+OJ8cR4YjwxnhhPjCfGMx6fzfgj/z6bOE+cJ84T54nzxHniPHGeOM80n+bTPNYT64n1xHpiPbGeWE+sJ9az" +
				"zJf5us7/92ziPnGfuE/cJ+4T92kvz76VO3G++E++Tr7Ovn86+4f4bPwn/hP/if/Ef+I/8Z/2/rT3J5cnlyeXJ5cn/hP/if/Ef67Pgu/C" +
				"d92J78N/4j/xn1f++6W8ktfyRt7Ku0voJfQSegm9hF5CL6GXGPfyQ37KL3mQ35eY5qf5aV53obvQXegudBe6C92F7mJe5x/lzyXCMeEY" +
				"PYYeQ4+hx9Bj6DH0GHoMPYYeQ4+hx0jHpeP0GfoMfYY+Q5+hz9Bn6DP0GfoMfYY+o6yzHFuO1W3oNnQbug3dhm5Dt6Hb0G3oNnQbug29" +
				"hl5Dr6HX6JfySl7LG3kr7+S9fJCP8kk+yxe5lTvx3bqP/vZ36D7svbD3on8+jf4lvlv3ofvQfeg+dB+6D92H7kP3ofvQfbiOhetYuI6F" +
				"61jYe2Hvhb0X9l7oPtwLQveh+9B96D50H7oP3Yfu49r9fi8f5KN8ks/Ch43bvrvEuS/Jj+RH8iP5kfxIfiQ/kh/Jj+RH8iP5kfxIfiQ/" +
				"kh/Jj+RH8iP5kfxIfiQ/kh85r/OP8ueS/Eh+JD+SH8mP5EfyI/mR/Eh+JD+SH8mP5EfyI/mR/Eh+JD+SH8mP5EfyI/mR/Eh+JD+SH8mP" +
				"5EfyI/mR/Eh+JD+SH8mP5EfyI/mR/Eh+JD+SH8mP5EfyI/mR/Eh+JD+SH8mP5EfyI/mR/Eh+JD+SH8mP5EfyI10bkh/Jj+wff6drQ7o2" +
				"ZD88zf79NPmR/Eh+JD+SH8mP5EfyI/mR/Eh+JD+SH8mP5EfyI/mR/Eh+JD/Ss0J6VkjPCulZIT0rpPtf8iP5kfxIfiQ/kh/Jj+RH8iP5" +
				"kfzI/c//8urIecpzeSEv5ZW8vhR3ijvFneJOcae4U9wp7hR3ijvFneJOcaf4UnwpvhRfii/Fl+JL8aXmdebxUhwpjhRHiiPFkeJIcaQ4" +
				"UhwpjhRHiiPFjeJGcaO4UdwobhQ3ihvFjeJGcaO4UXwoPhQfig/Fh+JD8aH4UHwoPhQfqq7z/z0r3ZfuS/el39Jv6bf0W/ot/ZZ+y/4v" +
				"/ZZ+y/4v+7/0WHosPZYeS4+lx9Jj6bH0WHosPZYeS49lP5e+Sl+lr9JX6av0VfoqfZW+Sl+lr9JX66P10fpofbQ+Wh+Ne+Pe8/r6Xn7I" +
				"T/klD/JbHi+Ne+PeuDfujXvj3rg37o17x3Xuz6Uxb8wb88a8MW/MG/PGvDFvzzntOafxbrwb78a78W68G+/Gu/Fuzzlt37V91/Zd23eN" +
				"eWPeWDfWjXVj3Vg31o11Y91Ydz/83Vi3vdT2UttLbS+1vdT2UuugddA6aB20+2y7z7b7bLvPtvtsu8+2+2y7z7YO2n22XWvbtbZda9u1" +
				"tl1rWzetm9ZN62bhu/Bd+C58F74L34Xvwnfhu7Bd2C5sF7YL24XtwnZhu+I683hZuC5cF64L14XrwnXhunBduC5cF6YL04XpwnRhujBd" +
				"mC5MF6YLz4XnwnPhufBceC48F54Ly4XlwnJhubBcWC7eLhwXjgvHhePyvLg8Ly7Pi8vz4vK8uDwvLhwXjgvHhePi8uLy4vLi8sJx4bhw" +
				"XDguHDdWG6uN1cZl47Jx2bhs57+d/3b+2/lv57id43aO2/ls57Odz3Y+2/ls57PtyW1Pbue1rXtb97bubd1b/1v/W/9b/1v/W//bHtz2" +
				"4LYHtz24rXtb97bubd3bmrc1b2ve1zXrfut+u45uvyO23xHb74jTmk5rOq3ptKbTveJ0rzit7bS209rOvs69lw/yUT49Oa3ztM7TOk/r" +
				"PK3ztM7TOk/rPK3ztM7TOk/rPK3ztM7T9f10fT9d30/X99P1/XR9P63rtK7Tus7ruvwWPP0WPP0WPP0WPP0W/D+jdikE"],
			&"head": [2748,
				"eNoV1kuKZDcQQFE7BwWFJ8bbaUnxkbSSrn/1/sc+NRAkhAa6h4QXv+bL49d8dd6cd+fD+XS+Hr/Wy9Ov9eq8Oe/Oh/PpfD39CrMwC7Mw" +
				"C7MwC7M0S7M0S7M0S7M0K7MyK7MyK7MyK7M2a7M2a7M2a7M222bbbJtts222zfbX0xgvjzFenTfn3flwPp2vx5i/HXONQ+PQODQOjWP+" +
				"zL8fY/1+GlqH1qF1aB1ah9ahdazvpxHuaB6ah+aheWgemofmEe6kO9qH9qF9aB/ah/ahfaQ75Q6DwWAwGAwGg8FgMBjlTrvDYrAYLAaL" +
				"wWKwGCxGu7Pd2S//jP3qvDnvzofz6Xw5309z/H5MNpPNZDPZTDaTzWQzx/dj8pl8Jp/JZ/KZfCafyWfOnzt/HpPRZDQZTUaT0WQ0GU1G" +
				"k9Fcf54mpxkv/854dd6cd+fD+XS+HPfCPVYz3Uv30r10L91L99I9VjPd4zXLnXKn3p9nuVPucJplzmrymO33/v3P/Onef56W9qV9aV/a" +
				"l/alfWlf2pf2Nf48lv6lf+lf+pf+pX/pX/qX/qV/6V/6l/6lf+lf+pf+pX/pX/pX/P536V/6l/6lf+lf+pf+pX/pX+me/qV/6V/6l/6l" +
				"f+lf+pf+Ve7oX/pXuaN/6V/lDoPFYLV5m7d5f/y9+vN5MVlMFo/FI3gEj+ARPIJH8AgewSN4BI/gETyCR/AIHsEjeASP4BE8gkfwCB7B" +
				"I3gEj+ARPIJH8AgewSN4BI/gETyCR/AIHsEjeASP4BE8gkfwCB7BI3gEjyj3mASTYBJMgkkwCSbBJJhEu8MluASX6I+/ot1pd9gEm9hm" +
				"24xRMEpGySgZJaNklIySUTJKRskoGSWjZJSMklEySkbJKBklo2SUjJJRMkpGySgZJaNklIySUTJKRskoGSWjZJSMklEySkbJKBklo2SU" +
				"jJJRMkpGySgZJaNklIySUTJKRskoGSWjZJSMklEyynaHUTJKRsko99tz7vf/klEyKkbFqBgVo2JUjIpRMSpGxagYFaNiVIyKUTEqRsWo" +
				"GBWjYlSMilExKkbFqBgVo2JUjIpRMSpGxagYFaNiVIyKUTEqRsWoGBWjYlSMilExKkbFqPgUn+JTfIpP8Sk+xaf4FJtiU2zK/6fYFJfi" +
				"UjyKR/NoHs2jeTSP5tE8mkfzaB7No3k0j+bRPJpH82gezaN5NI/m0TyaR/NoHs2jeTSP5tEsmkWzaBbNolk0i2bRLJpDc2gOzaE5NIfm" +
				"0ByaQzNoBs2g6+Pvrs/n1t/6W2trba2tdWvdWrfWrXVr3Vq31q11a906t86tc+vcOrfOrXPr3PPnzp/H1rl1bp1b59a5dW6dW+fWuXVu" +
				"35OtZ+vZvhnbu7d3b9+F7Z3bO7dvwO735+2923u378D25u3Nx3uP9x7vPd57vPd47/He463HW4+3Hm893nq89XjrmT/z78fxzuOdxzuP" +
				"dx7vPN55vPN45/HO443HbnDsBsducOwGx25w7AbHbnC8/3j7sRscu8GxGxy7wbEbHLvBsRscXUfTsRscu8GxGxy7wbEbHLvBsRscvUfr" +
				"sRscu8GxGxy7wbEbHLvBsRscBsducOwGx25w7AbHbnDsBsducOwGh83VfXVf3Vf31X11X91X79V79V69V+/Ve/VenVfn1Xl1Xp1X59V5" +
				"9V19V9/Vd/VdfVff1XV1XV1X19V1dV1dV8/Vc/VcPVfP1XP1XHvftfdde9+1911737X3XXvf/004flo="],
			&"cape": [3192,
				"eNoV1leO6zoQRVHAHxrTsyIlUWQn55x95z+Jt/yxcUOzgdpVrEPN59+z+fwHv/ibzcvvYl7+4Bd/WPi/JVZYY4MtdtjjgCNOs3m1KObV" +
				"EiusscEWO+xxwBEnnJ2/4Iob7njM5vW5mNcXXIvyv2lWzqeinCd/ZnzhGz/4xR8WWGKFNTazskxFWWZ84Rs/+MUfFlhihTU22PqdHfY4" +
				"4IgTzrjgihvus5JPyafkU/Ip+ZR8yuqMC9Rd3XDHw/knXrOKRzVPyPjCN37wi7+iKv1c3ZW6K3VX6q7UXam7Kj8/X2CJFdbYYIsd9jjg" +
				"iFNRmUNlDpU5VOZQmUOl7krdlbordVfqrqrP2TMuuOKGOx544oU3/hWVuVTmUplLVTtXO1c7VztXv4q6nGZ1mZDxhW/84Bd/WMzqairq" +
				"KiHjC9/4wS/+sMDSuRXW2GCLHfY44IgTzrjM6npZ1PUKa2ywxQ57HHDECWdccPU7N9zxwBMvvPFvVjfXom5uuOOBJ/g1b/wrGrNpqg/f" +
				"+MEv/rDAEiusscEWO+yLpna+dr52vna+dl7tjdobtTdqb9TeqL2pP+cPOOKEMy644oY7HnjihXfRNM43zjfON843znNpuDRcGi4Nl4ZL" +
				"03zOc2n/Fa1717p3rXvXcmvdu9a9a9271r1r3bvW3Fpza82t5d5yb7m33FvubfU5s8QKa2ywxQ57HHDECWdcipZ7y73l3nJvubfcW+4t" +
				"95Z7y73l3taf81fccMcDT7zwBg+uLdeWa8u15dpybbm2XDv719m/zv519q+zf5396+xfZ/86fej0odOHTh86fej0odOHrvz8fIElVlhj" +
				"gy122OOAI05Fpx+dfnT60elHpx+dfnT60elHpx+dfnTV5+wZF1xxwx0PPPHCG+rXh04fOn3o9KHTh04fOn3o9KHTh04fgswMXIPMDDIz" +
				"yMwgM4PMDDIzyMwgM4PMDDIzyMwgMwP3wD1wD9wD98A9cA/cA/fAPXAP3IPMDDIzyMwgM4PMDDIzyMwgM4PMDDIzyMzAPXAP3AP3wD1w" +
				"D9wD98A9cA/cg8wMMjPIzFC98W8WeAaegWfgGXj25tebX29+vfn1au7V3Ku5Lz//XmCJFdbYYIsd9jjgiFPRm1dvXr159ebVm1ev5l7N" +
				"vZp7Nfdq7qvP2TMuuOKGOx544oU31GdevXn15tWbV29ePY+eR8+j59HzGNy7Qe8HvR/0fuAx8Bh4DDwGHoP9G+zfYP8G+zfYv8H+DfZv" +
				"sH9D9TmzxAprbLDFDnsccMQJZ1yKwf4N9m+wf4P9G+zfYP8G+zfYv8H+DfZv4DHUn/NX3HDHA0+88AYP+zfYv8H+DfZvsH+D/Rvs32D/" +
				"Rp4jz5HnyHPkNHIaOY3V59/f+MEv/rDAEiusscEWO+yLUZ6O8nSUp6M8HeXpyGnkNHIaOY2cRk5j/Tl/wBEnnHHBFTfc8cATL7yLUZ6O" +
				"8nSUp6M8HeXpyHHkOHIcOY4cR45j8znPUZ5G72D0DkbvYPQORu9g9A5G72D0DkbvYOQeuUfukXvkHrlH7pF75B69g9E7GL2D0TsYvYPR" +
				"Oxi9g9E7GL2D0TsYvYPROxi5R+6Re+QeuUfukXvkHrlH7pF75B69g9E7GL2D0TsYvYPROxi9g9E7GLlGrpFr5Bq5Rq6Ra+Q62b3J7k12" +
				"b3JfJ/d1Kj9/X2CJFdbYYIsd9jjgiFMx8ZzMeDLjyYwnM57MeDLjyYwn93Zyb6fqc/aMC6644Y4HnnjhDXXxm/hNZjuZ7WS2k9lOZjuZ" +
				"bZKPST4m+ZjkY5KPST4m+ZjkY5KPST4m+ZjkY5KPST4mdze5u8ndTXY0cU6cE+fEOXFOnBPnxDnJxyQfk3xM8jHJxyQfk3xM8jHJxyQf" +
				"k3xMnBPnxDlxTpwT58Q5cU6cE+fEOcnHJB+TfMzzCQkZX/jGD37xN8t2Lqs7qzurO6s7qzurO6s7u4vZt332bZ9922ff9lndWd1Z3Vnd" +
				"Wd1Z3dmssllls8pmlc0qqzurO6s7qzurO6s7u5PZncy+7bNv++zbPqs7m002m2w2/wON0JGA"],
			&"weapon": [784,
				"eNoV0Ety2zAQBNAVNllEh+IwQgOw8/8nTmJLlu9/gjwuuohiYaZR77w9tvP2JJd2LudyLufdeXfeL61vb1737Sz9Vd/iO2TKkju5l7fy" +
				"Tt6780E+On+Sz/JFvso3+S4/5Kf8kt/y4P4f37/yTx51PsnRfW299Jf+0l/6S3/pL/2lv/SX/tJf+kt/6S/9pb/0l/7SX/pLf+kv/aW/" +
				"9Jf+0l/6OXQOnUMv/Sw6i35Y7NcWHuERHuERHuERHuERHuERHuERHuERHuERHuERHuERHuERHuERHuERHuERHuERHtmO/me5tXAJl3AJ" +
				"l3AJl3AJl3AJl3AJl3AJl3AJl3AJl3AJl3AJl3AJl3AJl3AJl3AJl3AJl5R3lHfwCZ/wyeGz+7/f2vDm4c3Dm4c3j+3499KGHcOOYcew" +
				"Y9gxyn87hh3DjmHHOHbsL23aMe2Ydkw7ph3T/DQ/zc+6nab5aXaanWan2Wl2mVlmlplVz6ela7m73FnuLHfu/L+vi1xP/wGb/Lkf"],
		},
	},
	&"Bronze_Guardian": {
		"palette": ["242731", "3c4947", "3e302e", "5d4338", "677568", "6e5d47", "8acbc0", "99dac1", "9f7a4d", "a68757", "a7dfca", "c6a674", "d0ad70", "d1e8c9", "d7f0cc"],
		"parts": {
			&"left_leg": [1176,
				"eNoV0zmS20AQRcHAsVgbuuFqGUlD8P5HUcIoC8/4GYF+zY/jNT/dL/fbfbk/7q/7577d293H69Se2lN7ak/tqT21p/bUntpTu7RLu7RL" +
				"u7RLu7RLu7RbszVbszVbszVbszX7+wj7wr6wL+wL+8K+sC/si3mat7vd5wj7wr6wL+wL+8K+sC/sC/vCvji19oV9YV/YF/aFfWFf2BdL" +
				"u7RLa2fYGXaGnWFn2Bl2xrNza7d2ay/dpbt0l+7SXbrr+0iWZEmWZEmWZEmWnOf7293ucyRLsiRLsiRLsiRLsiRLsiRLsiRLsiRLsiRL" +
				"siRLsiRLsiRLsiRLsiRLsiRLsiRLsiRLXlqe5Eme5Eme5MnHc72PYiqmYiqmYiqmYiqmmqe53ecopmIqpmIqpmIqpmIqpmIqpmIqpmIq" +
				"pmIqpmIqpmIqpmIqpmIqpmIqpmIqpmIqpmIqpmIqpmIqpmIqpmIqpmJq/11zNVdzNVdzNVdzNVfP093uczRXczVXczVXczVXczVXczVX" +
				"czVXczVXczVXczVXczVXczVXczVXczVXczVXczVXczVXMzVTMzVTMzVTMw3P8AzP8AzP8AzP8Mw8zdvdx3jnwzM8wzM8wzM8wzM8wzM8" +
				"450Pz/AMz/AMz/AMz/AMz/CM9z48wzM8wzM8wzM8wzM8w/MfGALrMA=="],
			&"left_boot": [1316,
				"eNoV0Elu40AQRcEF4UUDvpArBw5FSZR0//t0cPGBspGAGO+v9+WvD5vL3+q9eq/em/fmvXnv3rv37n14H96H9/Se3nMuozfb7bD779Me" +
				"9rSXXfa2zzJWt35r+K3ht8bqdnW7ul3drm5Xt+t9+13G5t73DN8zfM/Y3G/uN/eb+8395n5zv7nf3fvm4ZuHbx67+9397n53v7vf3e/u" +
				"d/eHe67BNbjGcf2M4/0zpv8zDsZxG89jCc7gjL7f00572NNedtnbPvZdgjVYgzVYgzVYgzVYgzVYgzVYgzVYgzVYgzVYgzVYgzVYgzVY" +
				"gzVYgzVYgzVYgzVYgzVYgzVYgzVYgzVYgzVYgzVYgzVY4/TmTd7kzb7f00572NNedtnbPvZdkjd5kzd5kzd5kzd5kzd5kzd5kzd5kzd5" +
				"kzd5kzd5kzd5kzd5kzd5kzd5kzd5kzd5kzd5kzd5kzd58zj+5THttIc97WWXve3zLzVIDXK6nW6n2+l2up1up9vpdrrVJ/UpfUqf6vs9" +
				"7bSHPe1ll73ts5Q2pU1pU9qUNqVNaVPalDalTa337XcpbUqb0qa0KW1Km9KmtCltSpvSprQpbUqb0qa0KW1Km9KmtCltSpvSprQpbUqb" +
				"0qa0KW1Km9KmtCltSpvSprQpbUqb0qa0KW1Km9KmtCltSpu6u5zzt87THva0l132/m29Wq/Wq/VoPXq936c97Gkvu+y9tAatQWvQGrQG" +
				"rUFr0Bq0Bs3d3M3dTM3UTM3UTM3UTM3UTM3UPM3TPM3TPM3TPM3TPM3zH0g7/bM="],
			&"left_arm": [884,
				"eNoVzkFu20AQBMBrCOQ92plemOQyz0giy9b//+DiYQC2eqGux/65PfaX+3Lf2+OQD/mQD/mUT/mUT3nJS17yki/f19c2Pj7dy93f39vY" +
				"//4a+z/33z1lvZ1hZ+x3/97GoT/0h97usDvsDrvj0J+6U8cwGAbDYBinbumWjmfwDJ7BM5bu0l1Pp+Mbt+/S/Xn9Ls7iLM7iLM7iLM7i" +
				"LM7iLM7a7/69FWdxFmdxFmdxFmdxFmdxFmdxFmdxFmdxFmdxFmdxFmdx1uV/WYu1WIu1WIu1WJu1WZu1WZu1WZu1WZu1WZu197t/b314" +
				"w9u8zdu8zdu8zdu8feqZm7mZm7mZm7mZe+m5m7u5m7u5m7u5m7u5m7u5m7u5m7u5wx3ucIc73OEOd7jDHe5wZ7/79xbucIc73OEOd7jD" +
				"He6c3rCHPexhD3vYwx72LG/4wx/+8Ic//OEPf9jDHvawhz3sYZ9sk22yTbbJNJnm8XQ6psk0mSbLZJmnjmWyTJbJMpffbE/b0/a0PW1N" +
				"Wz8uU8Hz"],
			&"left_forearm": [472,
				"eNoV0LttBDEQREFANJXPTo+1JGOQ7p9/HFdrtMM3QAE8zvs4zoc97TWO+fdzzH+7mTa1qc2rvcex9KUvfelLX/rSl771rW9961vf+n6N" +
				"Om92t4c97Xp7j2IWs5g176Yzi1nz6p9R3OIWt5YbbnGLW9xabtjFLnZtN+zaz9+67P0e4Ycffvjhhx9++OGHH3744Wde/TPCDz/88MMP" +
				"P/zwww8//PDDDz/88MNvdrOb3ezmNre57a+b29yeV3PPbGYz2183s5nNbGbzmte89tfNa17zvoNRYSQ="],
			&"right_leg": [1176,
				"eNoV0zmS3DAQRcHgxQigNkfbSNPd9z+KkkZZfMbPCOLcP65z/3S/3G/3x325v+6f+3Yv977O0i7t0i7t0i7t0i7t0i7t0m7t1m7t1m7t" +
				"1m7t1m7t1m7t0R7t0R7t0R7t0R7t0R7teV9hb9gb9oa9YW/YG/aGvWFv2Bv3036usDfsDXvD3rA37A17w96wN+yNpbU37A17w96wN+wN" +
				"e8PesDfsja21N+wNe8PesDfsDXvD3rA3nr1HG7rQhS50oQtdfF/JkizJkizJkizJkvfz/eXe7nMlS7IkS7IkS7IkS7IkS7IkS7IkS7Ik" +
				"S7IkS7IkS7IkS7IkS7IkS7IkS7IkS7IkS7IkS4aWJ3mSJ3mSJ3ny8cTrKqZiKqZiKqZiKqZiqvtp3u5zFVMxFVMxFVMxFVMxFVMxFVMx" +
				"FVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxtf+uuZqruZqruZqruZqr76d7u8/VXM3VXM3VXM3VXM3V" +
				"XM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3UTM3UTM3UTM00PMMzPMMzPMMzPMMz99O83Psa7354hmd4hmd4hmd4" +
				"hmd4hme8++EZnuEZnuEZnuEZnvHeh2M4hmM4hmM4hmM4/gNf5fRM"],
			&"right_boot": [1356,
				"eNoV1DGOIzEQA8BgcMEB9yZ7JLJle/f//7lyQGwvQMBUBbMe61qPLbnW0/10P793ZeTIS97yudatc+vcOrfOrXPr3Dq3zq2zdJbO0tnu" +
				"7d7uuONOrv24ZcmW7/+VkSMvectHfq791LVt27Zt27Zt27Zt27Zt27ZtP7/d32vf+nZuO7ed285t57Zz27nt3HbuW//WX/o2b5u3zXvp" +
				"L/2lv/SX/tJf+kt/63vX3vvv3pHKyJGXvOUjP393dL17Rze60Y1udKMb3ehGt/sKl3DJ43tHKiNHXvKWj/zI7xU2YRM2YRM2YRM2YRM2" +
				"YRM2YRM2YRM2YRM2YRM2YRM2YRM2YRM2YRM2YRM2YRM2YRM2YRM2YRM2YRM2YRM2YRM2YRM2YRM2YRM2YRM2YRM2YRM2YRM2YZPqfX2a" +
				"f2ll5MhL3vL5V3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3Zl" +
				"V3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlV3ZlN3yGzzy+d6QycuQlb/nIzzVshs2wGTbDZtgMm2EzbIbNPL/d32vY" +
				"DJthM2yGzbAZNsNm2AybYTNshs2wGTbDZtgMm2EzbIbNsBk2w2bYDJvxLRnfktnvP7M/f4bDcBjflfFdGe883nge37+5jjccbzjP710Z" +
				"OfKSt3yuY/ex+9h97D52H7uP3cfuY/ex9dh6bD12HDuOHcdvH799/PZ/8V8PgQ=="],
			&"right_arm": [912,
				"eNoV01lq41AQBdDfCHpLLempXdMakjiD97+HPvookOteqAPmPfav7bF/mx/zuz2Oj7fH8WmeRnbIDtkhO2Wn7JSdslN2yk7Zslt2y27Z" +
				"LbvL9/Wzxd8v823u798t9ve32D/Mp3n6LWcIhtjv/LXFocMSLHHosARLsARLHDqnDlMwxanDFEzBFExx6iydpbN0lg5jMAZjMMbSuWTX" +
				"08iY4zZfsn/ff5I92ZM92ZM92ZM92ZM92ZM99zt/bcme7Mme7Mme7Mme7Mme3Mmd3Mmd3Mmd3MmdzMmczMmczMmczMmcl5w7uZM7uZM7" +
				"uZO7uIu7uIu7uIu7uIu7uIu7uGu/89dWzMVczMVczMVczMVcvMVbvMVbvMVbvMVarMVarMVarMVarMVarMVarMVarMXarM3arM3arM3a" +
				"rM3arM3arL3f+Wtr1mZt1mZt1mZt1mZt1mZt1mZt1mZt1mZt1mZt1mZt1mZtzuZszuZszuZszuEYjuEYjmEYhvFWhmEYhmEYxv87DOOt" +
				"DMMwDMMwjLcybo/b4/a4PW6NW/8BLarUVQ=="],
			&"right_forearm": [472,
				"eNoV0DGOAjEQRFFpHe6hsB1MV+e7wAD3Pwdvgkr8W3qSj9tjHLennfYax/z7Oea/3U2b2tTm1d7jWPrSl770pS996Uvf+ta3vvWtb32/" +
				"Rt3u9rCnnXa9vUcxi1nMmg/TmcWsefXPKG5xi1vLDbe4xS1uLTfsYhe7tht27fO3Lnu/R/jhhx9++OGHH3744YcffviZV/+M8MMPP/zw" +
				"ww8//PDDDz/88MMPP/zwm93sZje7uc1tbvvr5ja359XcM5vZzPbXzWxmM5vZvOY1r/1185rXvC9e+miE"],
			&"torso": [3232,
				"eNoV1muO2zgWgFFgAgNOJyuKxfuivIGZ6U69q7L/TfTxDyKKRMri+WyofsXz9Ve8XH/lk+E4HZfjclyO27/9cr2tZ+Px76vxZrxfb/Hb" +
				"eDJcc49buBauxePax/WWrrvvzX1v7ntL18s597+5/839b+VcO9fO+azb47P6cc592n3GuXFunBvn5nHu4/ttPi+3/fL9tl+NN8fv34/1" +
				"/+ux/v7Psf4xfjt+Mp6NF+PVeDPejY/r4dkPz3549sOzH5798OyHZz/icf3T+Loe9nDYw2EPhz0c9nCkeWlempfmpXn2ddjXYV+HfR32" +
				"dZR5ZV6ZV+aVefZ62Othr4e9HvZ62Othr0eb1+a1eWMfYx/z+/sx5nM4OBwcDg4Hh2PM53DM1/djm7/N30+Ony8Hm4PNweZ42OwP4/Pn" +
				"Wv+7Lk6L0+K0OC1Oi9PitDgtTovT4rTW53WxWqwWq8VqsVqsFqvFasVjztd1sVqsFqvFarFarBarxWqxWvmY9+e6eC1ei9fitXgtXovX" +
				"4rV4LV6rzGW2mC1mi9litpgtZovZYraYrbEvbovbGmvm6duaZ8Mabovb4ra4rbGG2+K2uK392/GT8XxZ7Ba7xW6xW+zW/rys8+ln8At+" +
				"wS/4Bb/gF/yCX/ALfsEv+AW/CPMYBsNgGAyDYTAMhsEw4jHv6xppLsfgGByDY3AMjsExOAbHyK9L5J9LlPksg2WwDJbBMlgGy2AZLKPM" +
				"L/PbfJ7BM3gGz+AZPINn8Aye0ea3+UyDaTANpuG7GL6LMS/fYl4N65gG02AaTINpMA2mwTSYBtNgGkyDaTANpnH6//lufFySbbJNtsk2" +
				"2SbbZJtsk22yTbbJNtlm/NewLqwL61gn62SdrJN1sk7WyTpZZzzWfRl/rpnWp/VpfVrPP/kn/+Sf/JN/8k/+yT/5J//kn2V9WV/Wl/V6" +
				"pB6pR+qReqQeqUfqkXqkHqlH6pFtbVvb1mqT2qQ2qU1qk9qkNqlNapPapDapTWqT2qQ2qU3O04/UJn3f0/c95+1bzrthnTY5Xz9Tm9Qm" +
				"92/HT8bzJfeLf1+NN8fv/v0wPi95vhrOne9/5aPP+XkpjUqj0qg0Ko1Ko9KoNCqNSqPSqDQqjUqj0qg0Ko1Ko9KoNCqNSqPSqDQqjUqj" +
				"ise6L+PPtTQqjUqj0qg0Ko1Ko9KoNCqNSqPSqDQqjUqj0qg0Ko1Ko9KoNCqNSqPSqDQqjUqj0qg0Ko1Ko9KoNCqNSqPSqDQqjUqj0qg0" +
				"Ko1Ko9KoNCqNSqPSqDQqjUqj8vspjUqjmtcf5fdTfj81H99qPo2vn6VRaVQalUalUWlUGpVGpVFpVBrV+ffPOv8xXh2//VVa1flhfF5a" +
				"q9aqtWqtWqvWqrVqrVqr1qq1aq1aq9amtWltWpvWprVpbVqb1qbjMe/r2jq0Dq1D69A6tA6tQ+vQOrQOrUPr0Nybe3Nv7s29uTf35t7c" +
				"m3tzb+7Nulk362bdrJt1s27WzbpZN+tm3aybdbNu1s26WTfr9nto1s26/R7a76FZN+tm3aybdbNu1s26WTfrZt2sm3Wzbtbtd9Gs2++i" +
				"WQ/rYT2sh/WwHtbDelgP62E9rIf1sB7Ow3k4D+fhPJyH83CeeMz5ug7jYTyMh/EwHsbDeBgP48nHvD/X4Tt8h+/wHb7Dd/gO3+E73qvj" +
				"vTpsh+2wHbbDdtgO22E7bMd7dbgO1+E6XIfrcB2uw3W4DteZjx/DdbwDhutwHe+A8Q4YruMdMN4Bw3W8A8Y7YLgOy/EOGJab4Wa4GW6G" +
				"m+FmuBluhpvhZrgZbn6b3+a3+W1+m9/mt+Nx/dP4um5+m9/mt/ltfpvf5rf5bX6b32a32W12m91mt9ltdpvdZrfZbW6b2+a2uW1um9vm" +
				"trltbpvbZraZbX/DbWab2Wa2mW1mm9n2Xdz+htvMNrPNbPPavDavzWvz2rw2r+1vkJPHyePkcfI4eZwsThYni5PFyeJkccbj2sf1ZHAy" +
				"OBmcDE4Gp/2e9nva72m/p/2e9nba22lvp72d/TjnPvZ22sc5T4Zr9nHax2kf5zyufTj/eTk99+m5T899eu7Tc5/+7rx7rrvnunuGu2e4" +
				"e4a7z7777LvPvvu8u8+7z8v3+7wab5e778a/OU3Hsw=="],
			&"head": [2848,
				"eNoV1s1uHLsRBtAsJggEOC9kNeuPnHmQa0uWJdl5/12OFrVo8iOHddCD5vf4ePoen+qP+vv0PT2n5/ScnstzeS7P9ffpOX6rd/WhPtUf" +
				"ZTyNp3Hrn61/zj/fnq1/LuNl3D7P9nm2z7N9rvXzdq0X9ap+qTf1W73frvihfj5d8aJe1S/1pn6rd/WhPtUfZa/8oeRTPuVTPuWd6XKm" +
				"y5kuZ7r0dOXfb1f+79tV1pQ1ZU1ZU9aUNc57Oe/lvJfzXs57fZ235Vu+5Vu+5Vu+5Vu+P27XyIzMyIzMyIzMyIzMNrfNbXPb3Da3zZ23" +
				"f63r5bauV/VLvanft7V+qJ/KHKfFaXFa62vuXX3cVvx4WqwWq8VqsVqsFqvFarFarBajxWgxWowWo8VoMVqMFqPFaHFZXBaXxWVxWVwW" +
				"l8VlcVlcFo/FY/FYPBaPxWPxWDwWj8Vj8Vg8Fo/FY/FYPBaPNTJbhsvisrgsLovL4rK2zDF+jB/jx/id1ePtv3H9vAWzYBbMglkwi+v9" +
				"FtyCW3ALbsEtuAW3WF/zH7fgFtyCW3ALbsEtuAW3CJn85ym4BbfgFtyCW3ALbsEtuEV+3qJk2QW7YBfsgl2wC3bBLthFybYsv+AX/IJf" +
				"8At+wS/4RcuOHMNgGAyDYTAMhsEwGMbIMQyGwTAYBsNgGAyDYRxzHINjcAyOccyxjMfbf5JlskyWyTJZJstkmSyTZbJMlskyWSbLXF/z" +
				"H7eMf9SPp+SZPJNn8kyeyTN5ZnzlPm/JNJkm02SaTJNpMk2myTSZJtNkmkyTaTJNpsk0mSbTZJpMk2kyTabJNJkm02SaTJNpMk2m2bJc" +
				"k2tyTa7JNbkm1+SaXJNrck2uyTW5JtfkmlyTa3JNrsk1uSbX5Jpck2txLa7FtbgW1+JaXItrcS2uxbW4FtfiWutr/uNWXItrcS2uxbW4" +
				"FtfiWlwrvnKft+JaXItrcS2uxbW4FtfiWlyLa3EtrsW1uBbX4lpci2txLa7FtbgW1+JaXItrcS2uxbW4FtfiWlyLa3EtrsW1uBbX4lpc" +
				"i2txLa7FtbgW1+JaXItrnZ//rvOiXtUvZY5rcS3//ebaXJtrc22uzbW5Ntfm2lyba3Ntrs2119f8x62ZNtNm2kybaTNtps20mTbP5tk8" +
				"m2fzbJ7Ns3k2z+bZPJtn82yezbN5Ns/m2TybZ/Nsns2zeTbP5tk8m2fzbJ7Ns3k2y2bZLJtls2yWzbJZNstm2SybZbNsls2yWTbLZtne" +
				"0faOtne0vaPNslk2y/aODsfhOByH43AchsNwGA7DYTgMZ33NvauP2zAchsNwGA7DYTgMh+EwHH7Db/gNv+E3/Ibf8JuU4TbchttwG27D" +
				"bbgNtykZXsNreA2v4TW8htfwGt+aYTWshtWwGlbDalgNq/GtGVbDalgNq2E1rIbVsBpOw2k4DadhNIw2i81is9gsNovNYrPY7iqbw+aw" +
				"OWwOm8PmsDls39/t+7tZbBabxWaxWWwWm8Vmsb1L2/d389g8No/NY/PYPDaPzWN7j7bv72aymWwmm8lmsplsJpvJZrKZbCabyWaymWwm" +
				"m8lmsllsFpvFZrFZbBbbfeTE6+3o5ejl6OXo5ejl6OW4dx33rpMvt6OXo5ejl6OXo5ejl6OX47513LeO+9bRz9HP0c/Rz9HP0c/Rz9HP" +
				"cc867llHP0c/Rz9HP8e5j3PfneHuDHdnuDvD3RnuznD3m3e/efebd795d++8u3fe7X+3/93+d/vf7X+3/8P6h/UP6x/WP6x7WPdw1od1" +
				"D/mH/EP+If9/YoyZKQ=="],
			&"weapon": [652,
				"eNod0llu20AABNEvCxAg5FJqWZwmlTj7HluLlfvfII/5KIAcEChWYw65bA+54rZ9zBkXXLG+v+6OedkenR//P9930/68mfYXXHHbTHne" +
				"Tr6Z4jzO4zzruW/zdzf2jw9jf8SEgWLGghPe4h2e8B4f8BGf8Blf8BXf8B0/8BO/8Bt/8IwXnDfDvw3/NvzbCHe4wx3ucIc73OEOd7jD" +
				"He5whzvc4Q53uMMd7nCHO9zhDrf+oX/oH/qH/pHVfd+Ntf9we1Mb1Aa1QW1QG9QGtUFtUBvUBrVBbVAb1Aa1QW1QG9QGtUFtUBvUBrVB" +
				"bVAb1Aa1QfdnXHB9qP7qr/7qr/7qr/7qr/7qr/7qr/7qr/7qr/7qr/7qr/7qr/7qr/7qr/6GN7xZvfddtc/OZ3dndndmZ4vnxf1a3K/F" +
				"/Vqcn7yfvJ+8/wP78pYA"],
		},
	},
}
