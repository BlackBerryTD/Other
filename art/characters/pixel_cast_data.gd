extends RefCounted

# Generated from build_meridian_pixels.py. Each part stores x, y, z and palette index.
const MODELS := {
	&"Wanderer": {
		"palette": ["242731", "3d5556", "3e302e", "5d4338", "673930", "78918a", "7c8790", "835d4e", "88604a", "984b3c", "a3adb0", "a68757", "a99d88", "bb8d6a", "c07550", "d0ad70", "d4a778"],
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
			&"left_arm": [584,
				"eNoVzruRxDAMREFbGQkY1pJUFPdf5R/FtQw6A1a9Pl8fx/n69L68b+/H+/X+vPdxTtu0Tdu0zWe7j3PZl33Zl33Zl33bt33bt33bL9tl" +
				"u2zX31GapVmapVmapVmv5/b27qN0S7d0S7d0S7d0S7d0S7d0S7d0S7d0S7d0a9u1S7u062lf76P1W7/1W7/1W7/1+/Xc76OnG0MzNEMz" +
				"NEMz9HLjaI7maI7maI7ebizN0izN0izN0pcbT/M0T/M0T3jCE57whCc84QlPpvt0ZwpTmMIUpsznfh9Z/ix/2MIWtrCFLWxhy/Zn+8MY" +
				"xjCGMYxhDF/4whe+8A3NoTk0h+bQHBpDY2gMjaHxDwUWfzI="],
			&"left_forearm": [544,
				"eNoV0UuOwkAQREFp2HMdKnOD3dxgwHzm/geZYJGr11aF5Mv1cbpcD3vay972OV2235/LdreH6Zu+6Zu+6bu+67u+H6bv+q7v+tKXvvTl" +
				"+6Uvfenrc5rr3R522NNe9rZv+zuN++P+uD/bYd64P+6P+7N5wzAMwzAMwzAMwzAMs3vDMRzDMcsbjuEYjvk6lje313lu73OYwhSmMIUp" +
				"TGEKU5jCFKYwhSlMYQpTmMIUpjCFKUxhClOYwhSmMIUpTGEKU5jCFKYwhak85SlPecpTnrKUpSz1f8pSlrKUpRzlKEc5ylGOcpSjDGUo" +
				"Q/2fMpShDGWo+3X/H3/+b8E="],
			&"right_leg": [1008,
				"eNoV0juu41AMREFoY5LYJKN5f9v738qUA0Z9AdUBdJ8fx31+ui/37X7cr/tzj+O+7Jf9sl/2y37ZL/tlv+23/bbf9tt+22/7bS972cte" +
				"9rKXvez1OOr85z7cp/ty3+7H/bo/937zdK+jWIqlWIqlWIqlWIqlLu8u75iKqZiKqZiKqZiKqW7vbu/Kt/mKr/iKr/iKr/jq7Stvy9t4" +
				"E2/iTbyJN/k7wh72sIc97GHP+d4e7uleR9jDHvawhz3sYQ972MMe9rCHPexhD3vYwx72sIc73OEOd7jDHe5whzvciXfsYQ972MOetz2P" +
				"o/mbv/mbv/mbv/n7fO9P9zqav/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/mbv/nH/zMa" +
				"RsNoGA2jYTSMhjnfb57udYyG0TAaRsNoGA2jYTSMhtEwGkbDaBgNo2E0jIbRMBpGw/h/RsfoGB2jY3SMjtExOkbH6BgNo2E0jIbRMBqW" +
				"fdmXfdmXfdn3fG+PY5mXeZmXeZmXeZmXeVmXdVmXdVmXdbmWa7mWa7mW6z9GxM/x"],
			&"right_boot": [1008,
				"eNoV0sut5DAQA8AFfHlRjSWyPd/889nygVBbICQV4HXuY5051rKue+2xtnmbtznm5NiP9W8/tvWeKyOXPOUlb/nI99jnEl3n7lP31D11" +
				"T91T99Q9dc+7+zv20nf/dv92/176S3/pL/2lv/SX/tLf+t64vXF74976W3/rb/2tv/W3fnQZ9m2Ibt5/O5+/XZ7ar/32yGPJlsj9PXLJ" +
				"U17ylo985XeEMYxhDGMYwxjGMIYxjGEMYxjDGMYwhjGMYQxjGMMYxjCGMYxhDGMYwxjGMIYxjGHM1ucMZzjDGc5wpvY5w5nbOebJUd7y" +
				"9nHPlZFLnvKSt3zkK7+jvOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve" +
				"8pZ3/L/DO497roxc8pSXvOUj32NYh3VYh3VYh3VYh3VYh3XOu/s7hnVYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3U4h3M4" +
				"h3M4h3P8v8M5nMN5ee/lvZd3XOte7bnjcsfljssZlzP+A0H9xzU="],
			&"right_arm": [856,
				"eNoV0cmNXEEMA9BbAxOU+y8tSgrBns2TfxR+PvBSFMAH1Ov5+Xg9v+Rb/srP43W8v72OD9EdukN36A7dqTt1p+7UnbpTd+oub5e3y9vl" +
				"7fp51K9P+ZJv+Svenr/f6vlH3uVD3DAUQzEUQx1uDjcsxVIsxVIsxVIsdbo53TAVUzEVUzEVUzHV5eZyc7m53DAWYzEWY/033rpbd+tu" +
				"3a27dffPI/zhD3/4wx/+8Ic//OEPf/jDH/5whzvc4Q53uMMd3vCGN7zhDW94wxnOcIYznOEMZzjDGc5whjOc4WzO5mzO5mzO5mzO5mzO" +
				"5mzO5mzO5mzGZmzGZmzGZmy+5mu+5mu+5mu2Zmu2Zmu2Zmuu5mqu5mqu5hqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu" +
				"4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Vqba3Ntrs21uf5s7a7dtbt21+7aXX+2ttf22l7ba3ttr921u3bX7tr9B2vAwoY="],
			&"right_forearm": [528,
				"eNoV0TFuwzAQBEAg6v0lkTR0e3VsWXb+/5CMi632iB2Ax/7cjv2Ul1zyls92jN+fYzzkKfqhH/qhH/qpn/qpn6fop37qp37pl37pl/dL" +
				"v/RLvz5b7Q95yikvueQt3+5vK/tlv+zXOMWN/bJf9mu4YSiGYiiGYiiGYiiGmm44iqM4arnhKI7iqK9jublft7q/b2EKU5jCFKYwhSlM" +
				"YQpTmMIUpjCFKUxhClOYwhSmMIUpTGEKU5jCFKYwhSlMYQpTmJqjOZqjOZqjOZqhGZqh/UszNEMzNEPbb/ttv+23/bbf9tt+227bbbv9" +
				"S9tu2227bf8DEDlzcQ=="],
			&"torso": [3016,
				"eNoV1ltuG0kSBVBAgtDgT/d6RFbGK7mCGcuWrJd7/5voUx8BipWRrMp7FCBv6/VyW2/qt3q/3Oqn+nW5tdf2Otbn7XJcv5+O65+n46bs" +
				"Oew57DnsOdaH+rwc4Xq4Hq6H6+F6nNe/LkdaS2s+//D5R3lf3rvP4T5He9/ne3vb3ra37W1758fDMS9K7+j1TMf5TKN39I7e0bv17ZeH" +
				"9fzrcT2/qjf1W72rj8d1/amsXa1drV2tXa1dz7VP9fW0nHM557r++7Ru+m/6b/pv+m/6b/pv+m/6b/pv+mWybvoPr7JZslmyWbJZslmy" +
				"WevrsuSz5LPks+Sz5LPks+Jc+74sGS0ZrbSe1tN6Wk/raV12S3ZLdkt2q/SVvtJX+kpf6ZPpkumS6ZLpkumS6ZLpkumS6Wp9cl1yXXJd" +
				"cl1yXXJdcl1yXXJdcl2jX7brzHbLY78+xvNP9Uudf7+p3+pdfahP9f0Qz3/Uvw9xfXkMmYZM4+ZvuYZcQ64h15BryDXkGnINuYZcQ64h" +
				"1zj0H/oP/Yf+Q/+h/9B/6D/0yj7W/y6x/q9+PMR6UT/9/Uu9qjf1W72rD/Wpvi4RekIPm2ATbIJNsAk2EWfP9yVSX+pjFIyCUTAKRsEo" +
				"8uuvyG/156/gFJyCU3AKTsEpOAWnKL2lt/SyClbBKlgFq2AVrIJVtN7W23rH2ZgFs2AWzIJZMAtmwSyYBbNgFsyCWWyZ7d+PySyZJbNk" +
				"ls/ntXf1oT4f03yk+UjzkeYjzUeajzQfeT3Xv57SfCTLZJksk1EySkbJKBklo2SUjJJRMkpGySgZJaNklIySUTJKRskoGSWjZJSMklGG" +
				"3tDLKlklq2SVrJJVskpWGWfv9yVTf+pnlsySWTJLZsksmSWzZJbMklmWPWUPu2SX7JJdskt2yS7ZJbtkl+yy7Wl7GCbDZJgMk2EyTIbJ" +
				"MBkmw2SY4/wck2NyTI7JMTkmx+SYHJNjckyOyTE55n79O7dM98djsSyWxbJYFstiWc/n2udjmbniWTyLZ/EsnsWzeNb17Pl6Kp7Fs3iW" +
				"uSxzWeayzGWZyzKXZS7LXJa5LHNZzIt58SyexbN4Fs/iWTyLZ/EsnsWzeBbP4lk8i2fxLJ7Fs3gWz+JZPItnxdn7fSmexbN4Fs/iWTyL" +
				"Z/EsnsWzeBbP4lk8i2fxLJ7Fs3gWz+JZPItn8SyexbN4Fs/iWTyLZ/EsnsWzeBbP4lk8i2fxLJ7Fs3gWz+JZPItn8SyexbN4Fs/iWTxr" +
				"y/T+45+6v/zTPJtn82yezbN5Ns/m2SybZbNsls2yWTbLvp7rX0/Nslk2yzabzak5tdlss9lms81mm802m20222y22WyWzbJZNstm2Syb" +
				"ZbNsls2yWTbLZtksm2EzbIbNsBk2w2bYDDvOnu9Ls2t2za7ZNbtm1+yaXbNrds2umTWzZtbMmlkza2bNrJk1s2bWrJpVs2pWzapZNatm" +
				"1ayaVbNqTs2pOTWn5tScmlNzak7NqTk1p+bUnHq//92cmtMwGkbDaBgNo2E0vu/G9934vhsGw2DM05inMU9jnsY8jXka8zTmaczTmKfh" +
				"NJyG0TAaRsNoGA2j4TN8hs/wGT7DZ/gMn+EzfIbP8Bk+w2f4DJ/hM3yGz/AZPsNn+EycPd+X4TN8hs/wGT7DZ/gMn/EbZPwGGTbDZtgM" +
				"m2EzbIbNsBm/QcZvkOEyXIbLcBkuw2W4DJfxG2T8Bhkew2N4DI/hMTyGx/AYHsNjeAyP4bHNwDYD2wxsM7D932+ZbzlvOW85bzlv2W7Z" +
				"bpltmW2ZbZltmW2ZbZltmW2ZbZltmW15bXlteW15bXlteW35bPls+Wz5bDlsOWw5bDls593Ou5139/nePufdzredbzvfdr7tfNv5tvPt" +
				"Odfd1/m2s21nu3uuu+e6e66757p7nrvnubv/3f3v7nt337v73d3v7vPuPu8/N3SPUQ=="],
			&"head": [2812,
				"eNoV1kluZTkSBMBefCAhoKvQ9xHJGEgeRLNS9z9AmxZcRSzCDfp6/jxfH8/zzXv3PrxP78v7fjyv16fn9ea9ex/ep/flfT89h1mYhVmY" +
				"hVmYhVmapVmapVmapVmalVmZlVmZlVmZlVmbtVmbtVmbtVmbbbNtts222TbbZvv7aYzXxxhv3rv34X16X973Y8wXz1zGIeOQccg4ZBzz" +
				"d/73MdbL05B1yDpkHbIOWYesQ9ax/j6NsCPzkHnIPGQeMg+Zh8wj7KQd2YfsQ/Yh+5B9yD5kH2mn7DAYDAaDwWAwGAwGg1F22g6LwWKw" +
				"GCwGi8FisBhtZ9vZr/+O/ea9ex/ep/flfXt/n+Z4eUw2k81kM9lMNpPNZDPH38fkM/lMPpPP5DP5TD6Tz5y/Oz+PyWgymowmo8loMpqM" +
				"JqPJaK6fp8lpxus/M968d+/D+/S+vG/PXthjNdNe2kt7aS/tpb20x2qmPV6z7JW9slf2yl7ZK3u8ZtljNttO22k7bYfTbLP98u/89dg/" +
				"T4vJYrKYLCaLyWKymCwmi8kaP4/FZXFZXBaXxWVxWVwWl8VlcVlcFpfFZXFZXBaXxWVxWVwWlxUv/ywui8visrgsLovL4rK4LC4r7XFZ" +
				"XBaXxWVxWVwWl8VlcVllj8visrgsLovL4rK4LC6Ly2o7XBaXxWX1539Xf/1ZbYfP4rPYLDbBJtgEm2ATbIJNsAk2wSbYBJtgE2yCTbAJ" +
				"NsEm2ASbYBNsgk2wCTbBJtgEm2ATbIJNsAk2wSbYBJtgE2yCTbAJNsEm2ASbYBNsgk2wCTbBJtgEm2ATbIJNsAk2wSbYBJtgE2yi3/4E" +
				"m2AT/fmfaDtsgk2wCTbBJtkkm2STbJJNskk2ySbZJJtkk2ySTbJJNskm2SSbZJNskk2ySTbJJtkkm2STbJJNskk2ySbZJJtkk2ySTbJJ" +
				"Nskm2SSbZJNskk2ySTbJJtkkm2STbJJNskk2ySbZJJtkk2ySTbLJfvfs+D0lm2STbJJN7o//JZ/kU3yKT/EpPsWn+BSf4lN8ik/xKT7F" +
				"p/gUn+JTfIpP8Sk+xaf4FJ/iU3yKT/EpPsWn+BSf4lN8ik/xKT7Fp/gUn+JTfIpP8Sk+xaf4FJ/iU3yKT/EpPsWn+BSf4lN8ik/xKT7F" +
				"p/yuyt9O8Sl/O8Wn+BSf4lNsik2zaTbNptk0m2bTbJpNs2k2zabZNJtm02yaTbNpNs2m2TSbZtNsmk2zaTbNptk0m2bTbJpNs2k2zabZ" +
				"NJtm02yaTbNpNs2m2TSbZtNsmk2zaTbNpbk0l+bSXLq+/jSX5tJcmkkzaSbtf02zaBbNollsFpvFZrFZbBabxWaxWWwWm8PmsDlsDpvD" +
				"5rA5bA57/u78PDaHzWFz2Bw2h81hc9gcNofNYfsmbVm3rNt3Z8uz5dm+Ldvd293b92O7dbt1+15s9273Hrcetx63Hrcetx63Hrcedx53" +
				"Hncedx53Hnced575O//7OG48bjxuPG48bjxuPG48bjxuPO47usXRLY5ucXSLo1sc3eLoFsftx91Htzi6xdEtjm5xdIujWxzd4sh05Dm6" +
				"xdEtjm5xdIujWxzd4ugWR9Yj59Etjm5xdIujWxzd4ugWR7c4DI5ucXSLo1sc3eLoFke3OLrF0S0Omyv3lfvKfeW+cl+5r9xX3ivvlffK" +
				"e+W98l55r5xXzivnlfPKeeW8cl75rnxXvivfle/Kd+W7cl25rlxXrivXlevKdeW58lx5rjxXnivPlefqjVdvvHrj1Ruv3nj1xqs3/h9S" +
				"tYvN"],
			&"cape": [1032,
				"eNoN0rexIzEUBVGHzoREDj4WejxqLfPPYo/RJqpuv8Z6s12tNzvsccARJ5xxWa3nK26444EnXqvNvMUOexxwxAlnXFabcMUNdzzwhHfh" +
				"jc9qXm+neb3DHgccccIZl2neXHHDHQ888cIbH3zxm4L9wf5gf7A/2B/sD/YH+4P9wf5gf7A/2B/sD/MbH3zxW/3N2+lv3mGPA4444YzL" +
				"9BeuuOGOB5544Y0PvvhNkVfkFXlFXpFX5BV5RV6RV+QVeUVekVfkFXlFXpFX5PVvs8UOexxwxAlnXKZ/8xU33PHAEy+88cEXvynplHRK" +
				"OiWdkk5Jp6RT0inplHRKOiWdkk5Jp6RT0imFL36rbE+2J9uT7cn2ZHuyPdmebE+2J9uT7cn2ZHuyPdmebE+2p7hPcZ/iPsV9ivsU9ynu" +
				"U9ynuE9xn+I+xX2K+xT3Ke5T3Ke4T3GfqlfVq+pV9ap6Vb2qXlWvqlfVq+pV9ap6Vb2qXlWvqlfVq/k/zf9p/k/zf5r/0/yf5v80/6f5" +
				"P83/af5P83+a/9P8n+b/NP+n+T/N/+m8Oq/Oq/PqvDqvzqvz6rw6r86r8+q8Oq/Oq/PqvDqvodfQa+g19Bp6Db2GXkOvodfQa+g19Bp6" +
				"Db2GXkOvhc/CZ+Gz8Fn4LHwWPgufhc/CZ+Gz8Fn4LHz+A1hd2To="],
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
		"palette": ["242731", "292936", "332b3e", "393646", "3e302e", "485862", "54445b", "5d4338", "5d5a58", "6a746b", "7b6575", "807267", "835d4e", "88604a", "a3adb0", "a9aa93", "d0ad70", "d2cdb0"],
		"parts": {
			&"left_leg": [976,
				"eNoV0juS40AQQ0GDx1IBRdLd7+xIuv9RNmWU1c9ARvSjP45Hf7pf7rf74/66L/fPfbune7n38Vjtale72tWudrWrXe1qV3tqT+2pPbWn" +
				"9tSe2lN7ak/tqb3suPSX/tJf+kt/6S/9pb/0l/7S37pbd+tu3a27dff3MTzDMzzDMzzDMzzTz/vTvdz7GJ7hGZ7hGZ7hGZ7hGZ7hGZ7h" +
				"GZ7hGZ7hGZ7hGZ7hGZ7hGZZhGZZhGZZhGZZhGZZhGZa5tTzDMzzDMzzDMx/P/TzCFKYwhSlMYQpTmNJP83LvI0xhClOYwhSmMIUpTGEK" +
				"U5jCFKYwhSlMYQpTmMIUpjCFKUxhClOYwhSmMIUpTGEKU5jCFKYwhSlMYaq/V65ylatc5SpXucrVfrqXex/lKle5ylWucpWrXOUqV7nK" +
				"Va5ylatc5SpXucpVrnLV3ytb2cpWtrKVrWxlK1vZylaucpWrXOUqV7mWZVmWZVmWZVmWZe1f+9f+tX/tX/vX/t3P+/NYu9futXvtXrvX" +
				"7rV77V671861c+1cO9fOtXPt/A+0RcaJ"],
			&"left_boot": [968,
				"eNoV0luupDAQRMER/3dFVKVtoN/7388EH6mmrSMgJPbMf3vWtuew0y572NNe9raPfbd9TNMO7dAO7dAO7dAO7dCOu/1t+9RP/dRP/dRP" +
				"/dRP/dRP/dRP/dIv/dIv/dIv/dIv/dIv/dIf2kN7aA/t8f7bj8/ffvKczk/n57lVpi077P5/2cOe9rK3fexrv60Yi7EYi7EYi7EYi7EY" +
				"i7EYi7EYi7EYi7EYi7EYi7EYi7EYi7EYi7EYi7EYi7EYi7EYi7EYa+k5i7M4i7M4i7NO55zFWbfzcn0dW/M2b+e+Pu2yhz3tZW/72Nd+" +
				"W/M2b/M2b/M2b/M2b/M2b/M2b/M2b/M2b/M2b/M2b/M2b/M2b/M2b/M2b/M2b/M2b/M2b/M2b/M2b/M2b/M2b/M2b/M2b/M2b3y/4U3u" +
				"69Mue9jTXva2j323sIY1rGENa1jDGtawhjXjbn9bWMMa1rCGNaxhDWtYwxrWsIY1rGENa1jDGtawhjWsYQ1nOMMZznCGM77fcIYznMP7" +
				"Du87vMeY968zzxieMTxjuMdwj/9B2LkW"],
			&"left_arm": [584,
				"eNoVzruRxDAMREFPMQkY1pJUGPdf5R/EtQw6A1a9Pl8fx/n69L68b+/H+/X+vPdxTtu0Tdu0zWe7j3PZl33Zl33Zl33bt33bt33bL9tl" +
				"u2zX31GapVmapVmapVmv5/b27qN0S7d0S7d0S7d0S7d0S7d0S7d0S7d0S7d0a9u1S7u062lf76P1W7/1W7/1W7/1+/Xc76OnG0MzNEMz" +
				"NEMz9HLjaI7maI7maI7ebizN0izN0izN0pcbT/M0T/M0T3jCE57whCc84QlPpvt0ZwpTmMIUpsznfh9Z/ix/2MIWtrCFLWxhy/Zn+8MY" +
				"xjCGMYxhDF/4whe+8A3NoTk0h+bQHBpDY2gMjaHxD2A1fqA="],
			&"left_forearm": [544,
				"eNoV0UuOwkAQREGJ1UgciMrcYDdXGDCfuf85Jljk6rVVIflyfZwu18Oe9rK3fU6X7ffnst3tYfqmb/qmb/qu7/qu74fpu77ru770pS99" +
				"+X7pS1/6+pzmereHHfa0l73t2/5O4/64P+7Pdpg37o/74/5s3jAMwzAMwzAMwzAMw+zecAzHcMzyhmM4hmO+juXN7XWe2/scpjCFKUxh" +
				"ClOYwhSmMIUpTGEKU5jCFKYwhSlMYQpTmMIUpjCFKUxhClOYwhSmMIUpTGEqT3nKU57ylKcsZSlL/Z+ylKUsZSlHOcpRjnKUoxzlKEMZ" +
				"ylD/pwxlKEMZ6n7d/wdStHFx"],
			&"right_leg": [1100,
				"eNoV0juS40AMREGD9xKJAmDt/Eea+x9lkwasLuNlRF+P9+N6fLhP9+W+3Y/7Pa7zzXk/vZ/eT++n99P7eb8/j+uyuWwum8vmsrlsLpvL" +
				"5rIp7+W9vJf38l7e6/eoxz/35t7dh/t0X+7b/bh783Qv93eUptJUmkpTaSpNpak0laY6bU9bbaWttJW20lbaSltpK2112V62paPstZbW" +
				"0lpaS2tprbu17Mu+7GMXu9jFLnaxy+8RnvCEJzzhCU948rjfn+7l/o7whCc84QlPeMITnvCEJzzhCU94whOe8IQnPOEJT3jCEpawhCUs" +
				"YQlLWMISlrAktjzhCU94whOe3J48j2ZqpmZqpmZqpmZqpn7cm5f7O5qpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqp" +
				"mZqpmZqpmZqpmZqpmZqpmZqpmZqpmZqpmcbfG67hGq7hGq7hGq7hmse9e7m/Y7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iGa7iG" +
				"a/y9YRu2YRu2YRu2YRu2YRu2YRuu4Rqu4Rqu4RquZVmWZVmWZVmWZVn9q3/1r/7Vv/pX/573+/NY3at7da/u1b26V/fqXo2rcTWuxtW4" +
				"Glfjfwkf5bU="],
			&"right_boot": [1008,
				"eNoV0sut5DAQA8CF7y+lsUS255t/Pls+EGoLhKQCvM59rDPHWtZ1rz3WNm/zNsecHPux/u3Htt5zZeSSp7zkLR/5Hvtcouvcfeqeuqfu" +
				"qXvqnrqn7nl3f8de+u7f7t/u30t/6S/9pb/0l/7SX/pb3xu3N25v3Ft/62/9rb/1t/7Wjy7Dvg3Rzftv5/O3y1P7td8eeSzZErm/Ry55" +
				"ykve8pGv/I4whjGMYQxjGMMYxjCGMYxhDGMYwxjGMIYxjGEMYxjDGMYwhjGMYQxjGMMYxjCGMYzZ+pzhDGc4wxnO1D5nOHM7xzw5ylve" +
				"Pu65MnLJU17ylo985XeUt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb" +
				"3vKO/3d453HPlZFLnvKSt3zkewzrsA7rsA7rsA7rsA7rsM55d3/HsA7rsA7rsA7rsA7rsA7rsA7rsA7rsA7rsA7rsA7rsA7rsA7ncA7n" +
				"cA7ncI7/dziHczgv77289/KOa92rPXdc7rjccTnjcsZ/p7/GbQ=="],
			&"right_arm": [624,
				"eNoV0MuV4zAMBMAbw7IomQ0wht352M4/iCkdcAHxuuvxeXyN5/FtfsyveY3ntJt2027azddYj3/mv/ky3+bH/Jr77T3W4f3wLm/JW/KW" +
				"vCVvHff7Z6zpZrqRv+Qv+Uv+uvOnm+nmdHO6Od2cbk43p5vTzenmsr/sL/vL/nqNsIUtbGELW9jyuN/e5jPCFa5whStc4QpXeMITnvCE" +
				"JzzhCUc4whGOcIQjpzeWsIQlLLkt13sUT/EUT/EUT/EUTz3u988olmIplmIplmIpjuIojuIojuIohmIohmIohmIo/aW/9Jf+0t/6W3/r" +
				"b/2tv/W3/tbfult3627dfdy7z2jdrbt1t+7W3bpbd+tu3a27dbfe1tt6W+/2v1vulrvlbrnbv26ZW+aWuWX+ASPljlc="],
			&"right_forearm": [544,
				"eNoV0UuOwkAQREGJ1UgcCrsRlXmAAfOZ+59jgkWuXlsVkm+Xx+l2OexpL3vb53Tbfn9u290epm/6pm/6pu/6ru/6fpi+67u+60tf+tKX" +
				"75e+9KWvz2kud3vYYU972du+7e807o/74/5sh3nj/rg/7s/mDcMwDMMwDMMwDMMwzO4Nx3AMxyxvOIZjOObrWN5cX+e5vs9hClOYwhSm" +
				"MIUpTGEKU5jCFKYwhSlMYQpTmMIUpjCFKUxhClOYwhSmMIUpTGEKU5jCFKbylKc85SlPecpSlrLU/ylLWcpSlnKUoxzlKEc5ylGOMpSh" +
				"DPV/ylCGMpSh7tf9f0kMeOE="],
			&"torso": [3228,
				"eNoV11mO3LgSRmHAaGQBRj/0fiwyJqXneZ7tuvtfxP3y4QfkdIilOAdBUY/Wt8uj9V1+yE/5dXm0v8hX8X/hOlyH63SdrtN1uS7X5bpv" +
				"sUZbY84Hj+Yqj+WJPJVn8lxeyEt5Ja/ljbyVdw+O9fFyrE//HOuzfHH9Vb7Jd/khP+WX/JY/l8MzHp7x8IzHVrPVbDVbzVazbzV/L4fn" +
				"Pzz/4fmPUBfq9HHo49DHkX5Lv+nn0M+hn6P8VrffrFfWK+uV9cp67RnbM7b6Vq/3Q++H3o9W3+pbfavX86HnQ8+Hng89H3o+9Hzcep73" +
				"8kE+yif5/M9aHy4Li4XFWrd/f3H9Vb7Jd/khP+WX/JY/8vey8Fh4LDwWHguPhcfCY+Gx8Fj7Vnd/WZgsTBYmC5OFyQq1oTbUhtpQG2qx" +
				"WlgtrBZWC6uValNtqk21qTbVYrgwXBguDBeGC8OF4cJwYbgwXKUWx4XjwnHhuHBcOC4cF44Lx4XjwnG1e0b9jc98vVvz7W6d52WdV3ks" +
				"T+SpPJPn8kJeyit5LW/krbyT9w/W+UE+yqcHG++N98Z7473x3nhvvDfeG++N98Z7473x3nhvvDfeG++N98Z7473x3nhvvPe+1d1fNt4b" +
				"7433xnvjvfHeeG+8N947/v67417+9+/GfGO+Md+Yb8w35hvzjfnGfKf6VJ/qcd+4b9w37hv3jfvGfeO+cd+lvtSX+tYv/hv/jf/Gf+O/" +
				"8d/4b/w3/hv/jf/Gf88pV3ksT+SpPJPn8kJeyit5LW/krbyT94Lx+JvzSfzN+X6358ddYB/YB/aBfWAf2Af2gX1gH9gH9oF9YB/Yx3bP" +
				"ds92Dw/BQ/AQPAQPwUPwEDwED7Fv99xfItwT7uEj+Ag+go/gI/gIPoKP4CP4CD6Cj0j3pft4CV6Cl+AleAlegpfgJXgJXoKX4CXKc5Z7" +
				"y70cBUfBUXAUHAVHwVFwFBwFR8FRcBSNDU/BU/AUPAVPwVPwFDwFT8FT8BQ8BU/BU/AUPAVPwVPwFDwFT8FT8BQ8BU/BU/AUPAVPwVPw" +
				"FDzFfH0Y8/Mu5tddcpVcJVfJVXKVXCVXyVVylVwlV8lVcpVcJVfJVXKVXCVXyVVylVwlV8lVcpVc5b7dc39JrpKr5Cq5Sq6Sq+QquUqu" +
				"kqvkKrlKrpKr5Cq5Sq6Sq+QquUqukqvkKrlKrpKr5Cq5Sq6Sq+QquUqukqvkKrlKrpKr5Cq5Sq6Sq+QquUqukqvkKrlKrpKr5Cq5Sq6S" +
				"q+QquUqu0p6WOOf8eJjz+y7nz13a19K+lva1tK+lfS3ta2lfS/ta2tfSvpb2tbSvpX0t7Wt5vhfPcXqO85N8/q84K86Ks+KsOCvOirPi" +
				"rDgrzoqz4qw4K86Kp+KpeCqeiqfiqXgqnoqn2re6+0vxU/wUP8VP8VP8FD/FT/FT/BQ/xU/xUrwUL8VL8VK8FC/FS/FSvBQvxUtxUVwU" +
				"F8VFcVFcFBfFRXFRXBQXxUXxUDwUD8VD8VA8FA/FQ/FQPBQPxUPxUGajzEaZjTIbZTbKbJTZKLNRZqPMRpmNMhvFWZ2f/iuMG+PGuDFu" +
				"jBvjxrgxbowb48a4MW6MG+PGuDFujBvjxrgxbowb48a4Me59q7u/NMaNcWPcGDfGjXFj3Bg3xu193d7XjW/j2/g2vo1v49v4Nr6Nb3tf" +
				"t/d1Y9vYNraNbWPb2Da2jW1j297X7X3dmDamjWlj2pg2po1pY9qYNqaNaWPa9qG2D7V9qO1DbR9q+1Bj3Vg31o11Y91YN9aNdWPdWDfW" +
				"jXVj3fP74WA8GA/Gg/FgPBgPxoPxYDwYD8aD8eA7+A6+g+/gO/gOvoPv7FvN38tgO9gOtoPtYDsYDoaD4WA4GA5Wg9VgNVhN3X6zHlaD" +
				"1WA1WA1Og9PgNDgNToPT4DQ4DU6D0+A05n/0N2Z+zPyY+THzY+bHzI+ZHzM/Zn7M/Jj5MfNj5sfMj7PMOMuMs8w4y5x4nHiceJx4nHic" +
				"OJw4nDicej31eur11OOpx1OPp95OvZ16O/sWa3jek8OTw5PDk8OTw5PD07n2dK49nWtP59rTufZ0rj2da0/n2tO59nSuPZ1rT+faq2+C" +
				"q2+Cq2+Cq2+Cq2+Cq2+Cq3Wu1rla52qdq3Wu1rla52qd/wObMLpo"],
			&"head": [2812,
				"eNoV1jlyZTkSBMCZL9CsWmmb8xBALgBOwp2s+8vjFCBlChlun3zxPF8fz/PNe/c+vE/vy/t+PK/Xp+f15r17H96n9+V9Pz2HWZiFWZiF" +
				"WZiFWZqlWZqlWZqlWZqVWZmVWZmVWZmVWZu1WZu1WZu1WZtts222zbbZNttm+/tpjNfHGG/eu/fhfXpf3vdjzBfPXMYh45BxyDhkHPN3" +
				"/vMY6+VpyDpkHbIOWYesQ9Yh61g/TyPsyDxkHjIPmYfMQ+Yh8wg7aUf2IfuQfcg+ZB+yD9lH2ik7DAaDwWAwGAwGg8FglJ22w2KwGCwG" +
				"i8FisBgsRtvZdvbrP2O/ee/eh/fpfXnf3s/THC+PyWaymWwmm8lmspls5vh5TD6Tz+Qz+Uw+k8/kM/nM+bvz9zEZTUaT0WQ0GU1Gk9Fk" +
				"NBnN9fdpcprx+u+MN+/d+/A+vS/v27MX9ljNtJf20l7aS3tpL+2xmmmP1yx7Za/slb2yV/bKHq9Z9pjNttN22k7b4TTbbL/8M3899t+n" +
				"xWQxWUwWk8VkMVlMFpPFZI2/j8VlcVlcFpfFZXFZXBaXxWVxWVwWl8VlcVlcFpfFZXFZXBaXFS//Li6Ly+KyuCwui8visrgsLivtcVlc" +
				"FpfFZXFZXBaXxWVxWWWPy+KyuCwui8visrgsLovLajtcFpfFZfXnf1d//Vlth8/is9gsNsEm2ASbYBNsgk2wCTbBJtgEm2ATbIJNsAk2" +
				"wSbYBJtgE2yCTbAJNsEm2ASbYBNsgk2wCTbBJtgEm2ATbIJNsAk2wSbYBJtgE2yCTbAJNsEm2ASbYBNsgk2wCTbBJtgEm2ATbIJNsAk2" +
				"0Z//ibbDJtgEm2ATbJJNskk2ySbZJJtkk2ySTbJJNskm2SSbZJNskk2ySTbJJtkkm2STbJJNskk2ySbZJJtkk2ySTbJJNskm2SSbZJNs" +
				"kk2ySTbJJtkkm2STbJJNskk2ySbZJJtkk2ySTbJJNskm2SSb7Pc/ySb9PSWbZJNskk3uj/8ln+RTfIpP8Sk+xaf4FJ/iU3yKT/EpPsWn" +
				"+BSf4lN8ik/xKT7Fp/gUn+JTfIpP8Sk+xaf4FJ/iU3yKT/EpPsWn+BSf4lN8ik/xKT7Fp/gUn+JTfIpP8Sk+xaf4FJ/iU3yKT/EpPsWn" +
				"+JTfTvEpv53iU3yKT/EpNsWm2TSbZtNsmk2zaTbNptk0m2bTbJpNs2k2zabZNJtm02yaTbNpNs2m2TSbZtNsmk2zaTbNptk0m2bTbJpN" +
				"s2k2zabZNJtm02yaTbNpNs2m2TSb5tJcmktzaS5dX3+aS3NpLs2kmTST9r+mWTSLZtEsNovNYrPYLDaLzWKz2Cw2i81hc9gcNofNYXPY" +
				"HDaHPX93/j42h81hc9gcNofNYXPYHDaHzWH7Jm1Zt6zbd2fLs+XZvi3b3dvd2/dju3W7dftebPdu9x63Hrcetx63Hrcetx63Hncedx53" +
				"Hncedx53Hnee+Tv/eRw3HjceNx43HjceNx43HjceNx73Hd3i6BZHtzi6xdEtjm5xdIvj9uPuo1sc3eLoFke3OLrF0S2ObnFkOvIc3eLo" +
				"Fke3OLrF0S2ObnF0iyPrkfPoFke3OLrF0S2ObnF0i6NbHAZHtzi6xdEtjm5xdIujWxzd4ugWh82V+8p95b5yX7mv3FfuK++V98p75b3y" +
				"XnmvvFfOK+eV88p55bxyXjmvfFe+K9+V78p35bvyXbmuXFeuK9eV68p15bryXHmuPFeeK8+V58pz9carN1698eqNV2+8euPVG/8PDtKN" +
				"GA=="],
			&"cape": [1628,
				"eNoN00dyIzEUBNGIXvSZhiQEAWgYWnnKkLL3v8S8Ra4RyMq/Wu2m1WqPA444Tav1He7xgEc84RkvOOMVb9Nq844PXHDFJ76m9bqhY2CL" +
				"HfY44IjTtN7c4R4PeMQTnvGCM17xNq3DOz5wwRWf8Eb4xs+0+dfmzb+OgS122OOAI07zZnWHezzgEU94xgvOeMXbvFm/4wMXXPGJL3zj" +
				"B7/4m8OqTWHVMbDFDnsccMRpChwGDgOHgcPAYeAwcBg4DBwGDgOHgcPAYeAwcBg4DJtv/OAXf9PNejvfrHfY44AjTvPN5g73eMAjnvCM" +
				"F5zxirf5JrzjAxdc8YkvfOMHv/ibI5+Rz8hn5DPyGfmMfEY+I5+Rz8hn5DPyGfmMfEY+I5+Rz8hn5DPyGfmMfEY+I5+Rz8hn5DPyebtq" +
				"6BjYYoc9DjjiNN+u73CPBzziCc94wRmveJtvN+/4wAVXfOIL3/jBL/7mpNGk0aTRpNGk0aTRpNGk0aTRpNGk0aTRpNGk0aTRpNGk0aTR" +
				"pNGk0aTRpNGk0aTRpNGk0aTRFH7xN2X/yv6V/Sv7V/av7F/Zv7J/Zf/K/pX9K/tX9q/sX9m/sn9l/8r+lf0r+1f2r+xf2b+yf2X/KvYr" +
				"9iv2K/Yr9iv2K/Yr9iv2K/Yr9iv2K/Yr9iv2K/Yr9iv2K/Yr9iv2K/Yr9iv2K/Yr9iv2K/Yr9lvWDR0DW+ywxwFHnOZFp4tOF50uOl10" +
				"uuh00emi00Wni04XnS46XXS66HTR6aLTRaeLThedLjqtbrC6weoGqxusbrC6weoGqxusbrC6weoGqxusbrC6weoGqxusbrC6weoGqxus" +
				"brC6weoGqxusbrC6weoGqxusbrDx2HhsPDYeG4+Nx8Zj47Hx2HhsPDYeG4+Nx8Zj47Hx2HhsPDYeG4+Nx8Zj47Frsmuya7Jrsmuya7Jr" +
				"smuya7Jrsmuya7Jrsmuya7Jrsmuya7Jrsmuya7Jrsmuya7Jrsmuya3LwN/gb/A3+Bn+Dv8Hf4G/wN/gb/A3+Bn+Dv8Hf4G/wN/gb/A3+" +
				"Bn+Dv8Hf4G/w9x9OQEz8"],
			&"weapon": [448,
				"eNoVjUdywzAQBE84kp/Cwtwk2ZJzlC0m/f8Fbhy6aguYmZ7qtUx1hqVMwi3cwt24G3dbipJRMlr7vRaVr0HlG37gAr/wB+ToK30Vcmwo" +
				"G9o32lqsHger9/AAJzjDIzzBlf8ZFujZDfZi8jyYvMArvME7fMAn0MFn+AyfCR2hg9fwGl7r3sZ724vXu8HrBAoGDgEJB5jJLLDCBr1z" +
				"K47DcTgOx+E4XHjH4Tgch+Pw7mi3EmwEG8FGsBFsBP2gH/RD9jHoB92gG3SDbtBNOkkn6aRsY+JKskkmySSZA+9HWWAd/wGQFWtf"],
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
			&"left_arm": [928,
				"eNoVz1uO2zAQBMDfCMh5zHkgIqm9RR727vr+d0jpYwCNe2BWP87X8Tg/zZf5Ph7TPu3TPu3LvuzLvuzbvu3bvu2X7+vrGL9e5tPc39/H" +
				"OH//GOcf89f8M0+/ufHW8NY475v3MaZsyrw7vDu8O7w7pmzJloxhMAyGwTCWbMu2jGfwDJ7BM7bskl1PI+Mbt++SfXz+DM7gDM7gDM7g" +
				"DM7gDM7gDM7gjPO+eR/BGZzBGZzBGZzBGZzBGZzBGZzBGZzBGZzBGZzBGZzBGZzBGZzBGZzBGZzJmZzJmZzJmZzJmZzJmZzJmZx53jfv" +
				"I6ecNVmTNVmTNVmTNVmTNVmTNVmTNVmTNVmTNVmTNVmTNS//y5u8yZu8yZu8yVu8xVu8xVu8xVu8xVu8xVu8xVvnffM+arqb7riLu7iL" +
				"u7iLu7iLu5a75W6506F0KB1Kh9KhdCgdarvb7rY7fUqf0qf0KX1Kn9KnLjc6lU6lU+lUOpVOpVPp1OzN3ufTvI5mb/Zmb+ZmbuaecuZm" +
				"buZmbtZmbdZectZmbdZmbcZmbMbecsZmbMZmbJZm+Q8z28t0"],
			&"left_forearm": [576,
				"eNoVzrFtw1AQREHADN0Pb1eJ+OkWbMmS1X8dHgUb3cNh9utt2693+7WHPe1v24/vj/34sZvdzf1wP9yP9/217UuzNEuzNEuzNEuzNEtz" +
				"ak7NqTk1p+bUnJrzb5vrj93sbr/2sKe9b69tOIZjOIZjOIZjOIZjOIZjOIZjOIZjOIZjOIZjOIZjOIZjOIZjOObtODVfj8/5en6GKUxh" +
				"ClOYwhSmMIUpTGEKU5jCFKYwhSlMYQpTmMIUpjCFKUxhClOYwhSmMIUpTGEKU5jKU57ylKc85SlLWcpSlrKUpSw93vfXVpaylKUsZSlL" +
				"WcpSlrKUpSxlKUtZylKWcpTj4v/F/4sfFz/+AYFNduc="],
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
			&"right_arm": [968,
				"eNoV00lq6wAUBMCtBbnS1/T9pitkcJz4/ndIafFAuBtUjdF9/bzd1y/3cN/LfX26H/e73LeP232Tb/JNvsk3+Sbf5Lt8l+/yXb7Ld/ku" +
				"3+WH/JAf8kN+yA/5IT/kp+fzZ4l/3+7pruffJdb3W6wf7tN9uYffdNiCLdar81pi02MMxmCMTY8xGIMxGGPT2/VYgzVYY9djDdZgDdbY" +
				"9Q495mAO5jj0mIM5mIM5Dr1T59Q5dc6H07Elri2nzv/nW9qUNqVNaVPalDalTWlT2pQ2pU1pU65X57WkLWlL2pK2pC1pS9qStiR/8id/" +
				"8id/8id/MidzMidzMidzMidv8iZv8iZv8iZv8hZv8RZv8RZv8RZv8RZv8RZv8dZ6dV5LsRZrsRZrsRZrsRZrsRZrsRZrsRZrsRZrsRZr" +
				"sRZrsRZncRZncRZncRZnczZnczZnczZnczZnczZnczZnr1fntTRnczZnczZnczZnczZnczZnczZnczZnczZnczZnczZnczZnczZnczZn" +
				"cw7P8IzvaniGZ3iGZ/zHwzO+qeEZnuEZnmEZ39KwDMuwDMtwjG9oOIZjOIZjvHe89w/b5+D9"],
			&"right_forearm": [592,
				"eNoVzkuOwkAQREFpvJxD4W6EK8vr4WPg/ueY8CJloX6U4ra+ltt6LLfhO45luzzsaS87f7/ts2zr38+23u1hT/Puf9vqfT3fv8s2NEMz" +
				"NEPj5nbeHJqhGZqpmZqpmZqpmZqpmZ+lLnd72NNedtjbzrfvUhzFURzFURzFURzFURzFURzFURzFURzFURzFURzFURzFURzFURx1Oqbm" +
				"evzW9f0bpjCFKUxhClOYwhSmMIUpTGEKU5jCFKYwhSlMYQpTmMIUpjCFKUxhClOYwhSmMIUpTGFqnuZpnuZpnuZplmZplmZplmZpll7P" +
				"9+/SLM3SLM3SLM3SLM3SLM3SLM3SLM3SLM3SLM3RHLv7u/u7G7sb/7ydg2s="],
			&"torso": [3392,
				"eNoV1m1uG7cWgGGggQA58YqiIc8HqQ3c2za2Zcv2/jfRRz+IzjhnZPJ5o05+zz/n3/PFej3/DtfhOlyn6/pzvozHerFerTfrZr1bH9bd" +
				"+jxffMbFZ1x8xmWamWZ81sVnXXzWJfzM513SfbpP94/PLvflvty3+3bf7vtx7zPa72m/p/2e9nvW29Nl3az302V9+O/d+jwd4//nY/xt" +
				"/fPXMf61/rh+sV6tN+tmvVsf1t36PB/2fNjzYc+HPR/2fEwz08w0Mx8zX+fDOQ7nOJzjcI4jzIW5MBfmwlw85r7PhzMezng44+GMR5pN" +
				"s2k2zabZNJtmnf9w/sP5D+c/ymyZLbNltsyW2XamdiY+B5+Dz8Hn4HPwOfgcfA4+R389Hcv8Mr/+uH6xXk8Ht4Pbwe3gdnA7Hm7783mw" +
				"G+wGu8FusBvsBrvBbrAb7Aa7wW6wG+PrPPgNfoPf4Df4DX6D3+A3+I35mPs+D4aD4WA4GA6Gg+FgOBgOhoPhYDgYDoaD4WA4GA6Gg+Fg" +
				"OBgOhoPhYDgYDoaD4WA4GA6Gg+FgOBiOMtvOyHKwHCwHy8FysBwsB8vBcrAcLEd7juVgOViO9fJjrFfrzfXNej8NloPlYDnW19PYL9br" +
				"aVxfnifXyXVynVwn18l1cp1cJ9fJdXKdXCfXyXVOs2wn28l2sp1sJ9vJdrKdbOd8zH6fZ5jnO/lOvpPv5Dv5Tr6T7+Q74+s04/s00zzj" +
				"yXgynown48l4Mp6MJ+OZ5tN8mec8OU/Ok/PkPDlPzpPz5DzLfJlv52Y9WU/Wk/VkPVlP1pP1ZD1ZT9aT9WQ9WU/Wk/X093b6ezvX24+5" +
				"bta76w8/u1ufrr+e5n6zbpY/2x/W/RTMg3kwD+bBPJgH82AezIN5MA/mwTyYx/yf5dnp2elZDUKD0CA0CA1Cg9AgNAgNQoOYj2e/zxGe" +
				"D8+H58PzmoQmoUloEpqEJqFJaBKahCahSWgS6fn0fHo+Pa9RaBQahUahUWgUGoVGoVFoFBqFRlGeL8+X58vzmoVmoVloFpqFZqFZaBaa" +
				"hWahWWgWmoVmoVloFpqFZqFZaBaahWahWWgWmoVmoVloFuvPc6yXX6FZrDfXN+v9R6wP6+7608+/nmO/WLdTaBb7w7Vm259d3V8/fqZ+" +
				"qV/ql/qlfqlf6pf6pX6pX+qX+qV+qV/ql/qlfqlf6pf6pX6pX+qX+qV+qV/ql/rlfDz7fU79Ur/UL/VL/VK/1C/1S/1Sv9Qv9Uv9Ur/U" +
				"L/VL/VK/1C/1S/1Sv9Qv9Uv9Ur/UL/VL/VK/1C/1S/1Sv9Qv9Uv9Ur/UL/VL/VK/1C/1S/1Sv9Qv9Uv9Ur/UL/VL/VK/1C/1S/1Sv9Qv" +
				"9Uv9Ur/UL/VL/XK9WK+n1C/X7Vf6zuX6cH3/kevT+nrO/Y/1r3Wz3n/m1mzfXX+e8nqz7j/z+nkqHUvH0rF0LB1Lx9KxdCwdS8fSsXQs" +
				"HUvH0q10K91Kt9KtdCvdSrfSrXSr+Zj9PpdOpVPpVDqVTqVT6VQ6lU6lU+lUOpUupUvpUrqULqVL6VK6lC6lS+lSupQOpUPpUDqUDqVD" +
				"6VA6lA6lQ+lQOpQOpUPpUDqUDqVD6VA6lA6lQ+lQOpQOpUPpUDqUDqVD6VA6lO9R6VA6lO9R+R6VDqVD6VC+S+W7VDqU71Lp0OybfbNv" +
				"9s2+2Tf7Zt/sm32zb/bNvtk39+be3Jt7c2/uzb25N/eej7nvczNv5s28mTfzZt7Mm3kzb+/z9j5v3s27eTfv5t28m3fzbt7tfd7e5826" +
				"WTfrZt2sm3WzbtbNur3P2/u8OTfn5tycm3Nzbs7NuTk35+bcnJtzc27O7R3T3jHNub3P2/u8Obd3TK/7r+bc3jHNtr1bet+f+no/LbaL" +
				"7WK72C62i+1iu9gutovtYrvYLraL6+K6uC6ui+viurgurms+Zr7Oi+liupgupovpYrqYLqaL6YrH3Pd5MV1MF9PFdDFdTBfTxXQxXUwX" +
				"08V0MV1MF9PFdDFdTBfTxXQxXSwXy8VysVwsF8vFcrFcLBfLxXL5d+ZiuVgulovlYrlYLpaL5WK5vK8Xy+X/+5vVZrVZbVab1Wa1WW1W" +
				"m9VmtVltVpvVZrW5bC6by+aynX07+3b27ezb+bbzbefbzrftf9v/tv/dj3ufYf/b/rf9b/vf9rztedvztudtz9uetz1ve972vP3b+Go/" +
				"V/u52s/VPq72cbWPqz1c/d5rvz39BxjM61E="],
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
			&"weapon": [284,
				"eNoV0EkOwyAMQNEVSGx6KdxgA53nOUnT3P8I/SyeBOgbCToZQydfTCHF0af49Un6kGQAe2n7H+s5aBy80iiNxskrnQpndEqn0s7mYHRG" +
				"Z3RGZ/J0Ji+88UEfjDljzpgzaQ1zy2mR49rluMEWO+xxwBGjz9yZ5eSynHHBFTfc8UAfMvdmad0cSuxciQkKQ0ZBxcoV+sJbC28s9JX/" +
				"qPxH5T/+dNNCpQ=="],
		},
	},
}
