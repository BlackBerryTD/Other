extends RefCounted

# Generated from build_meridian_pixels.py. Each part stores x, y, z and palette index.
const MODELS := {
	&"Fighter": {
		"rig": Vector3i(42, 6, 3),
		"palette": ["242731", "3e302e", "44454e", "485862", "503f38", "5d4338", "7c8790", "835d4e", "88604a", "914d44", "a3adb0", "a68757", "b87754", "bb8d6a", "bcb4a2", "d0ad70", "d4a778"],
		"parts": {
			&"left_leg": [896,
				"eNoV0klu41AQREGA11JlFsmt3ZMl3f8qHVrU6ifAeAAf/Toe/Xa/3G/3x/11/9yPe7qXex+PtVu7tVu7tVu7tVu7tVu70+60O+1Ou9Pu" +
				"tDvtTrvT7rS7fPuyvWwv28v2sr1sL9vL9rK9bG+b2+a2uW1um/vnGPZhH/ZhH/Zhn37enu7l3sewD/uwD/uwD/uwD/uwD/uwD/uwD/uw" +
				"D/uwD/uwD/twD/dwD/dwD/dwD/dwD/fcduzDPuzDPuzzsd/PI/zhD3/4wx/+8Kef95d7H+EPf/jDH/7whz/84Q9/+MMf/vCHP/zhD3/4" +
				"wx/+8Ic//OEPf/jDH/7whz/84Q9/+MMf/vDX/1MN1VAN1VAN1VAN7Wfzcu+jGqqhGqqhGqqhGqqhGqqhGqqhGqqhGqqhGqqhGqqh/p/q" +
				"qI7qqI7qqI7qqI7qqI5qqIZqqIZqqIZlX/ZlX/ZlX/bt5+15LPMyL/MyL/MyL/MyL+uyLuuyLuuyLuuyLt/yLd/yLd/yLd/y/QcbKrT1"],
			&"left_boot": [968,
				"eNoV0luupDAQRMH5Qbp7oiptA/3e/34m+Eg1bR0BIbFn/tuztj2HnXbZw572srd97LvtY5p2aId2aId2aId2aId23O1v26d+6qd+6qd+" +
				"6qd+6qd+6qd+6pd+6Zd+6Zd+6Zd+6Zd+6Zf+0B7aQ3toj/fffnz+9pPndH46P8+tMm3ZYff/yx72tJe97WNf+23FWIzFWIzFWIzFWIzF" +
				"WIzFWIzFWIzFWIzFWIzFWIzFWIzFWIzFWIzFWIzFWIzFWIzFWIzFWEvPWZzFWZzFWZx1Oucszrqdl+vr2Jq3eTv39WmXPexpL3vbx772" +
				"25q3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eZu3eeP7DW9y" +
				"X5922cOe9rK3fey7hTWsYQ1rWMMa1rCGNawZd/vbwhrWsIY1rGENa1jDGtawhjWsYQ1rWMMa1rCGNaxhDWs4wxnOcIYznPH9hjOc4Rze" +
				"d3jf4T3GvH+decbwjOEZwz2Ge/wHHUm7oA=="],
			&"left_arm": [840,
				"eNoVzkFu3EAMBMCbgPhDO2xONJL8Cif22vv/T7h0ICCqB+x67F/bY3+ab/OzPZZ92Zd92Q/7YT/sh/20n/bTftov39f3Nv5+mae5v3+2" +
				"sX/8Gfs/89982uV6hp6x3/lrG0u+5Euud+gdeofeseSH7JAxDIbBMBjGITtlp4xn8AyewTNO2eUf17hdl3/vz7fiK77iK77iK77iK77i" +
				"K77iq/3OX1vxFV/xFV/xFV/xFV/xFV/xFV/xFV/xFV/xFV/xFV/xFV9d7l7y69PIWYu1WIs1rGENa1jDGtawhjWsYQ1r9jt/bVne8IY3" +
				"vOENb3jDG94ccuYwhznMYQ5zmHPKucMd7nCHO9zhDne4wx3ucIc73OFu7uZu7uZu7uZu7uZu7uZu7t7v/LU1d3M3d3M3d3M3d3M3dx/e" +
				"sDd7szd7szd7szd7n97wN3/zN3/zN3/zN38zN3MzN3MzT6bJNJkm09Q/9U/9U//UNXVNXVPXdHe6O92d7k73pnu/aHi1uA=="],
			&"left_forearm": [980,
				"eNoV091q6mAQhWH2QQRhgxfT1sxMIiaBeNTuVk386f1fyH48WCgrM/C+8M3bfN69zRe5bt/mxe+6e5+/5UfO2/f5IldZZJWb/r77mL/k" +
				"n3xvP+YfOctFrrLIKje5y8Pcc7efP+Vru5//ybf8yFkum/18lcX/VW5yl4c8t/uT76frpj2uTXu8yV0eTTssoht0g254dc+mHfWjftSP" +
				"+lE/6ifdpJt0k27+3LZ4WjwtnhZPO583LZ4WTzsvsupucpeHPLftyQym9sV0WjZxXJrAFtgCW2CL47OJ4fInhqsssorvOANnDK/vv02M" +
				"ZkYzo5nRDObAHJgDc4xmJjOTmcnMZIZDTPe/wSEmMzyCR/AIHsEjeASP4BE8gkfwCB7BI3gEj+ARPIJH8kgeySN5JI/kkTySR/JIHskj" +
				"eSSPHF7ff5vkkTySR/JIHskjeSSP5JE8kkfySB7JI3kkj+SRPJJH8kgeySO9j+SRPNL7SB7JI3kkj+SRHJJDYS/shb2wF+bCXN5IYS7M" +
				"Nbz6Z1N4C2/hLW+l8Bbewlt4C2fhLG+mcBbOwlnecGEsjIWxMBbG8vbL2y+MhbEwFsbCWBg799K5l85OZ6ez09np7HR2Ojudnc5O5146" +
				"99K7w94d9mZ7s73Z3mxvtneHvTs8uN+D+z34dnC/B/f7H8dHzWs="],
			&"right_leg": [1012,
				"eNoV0juu41AMREFAC5PEJhnN+9ve/1amHDDqC6gOoPv8OO7z0325b/fjft2fexz3Zb/sl/2yX/bLftkv+22/7bf9tt/2237bb3vZy172" +
				"spe97GWvx1HnP/fhPt2X+3Y/7tf9ufebp3sdxVIsxVIsxVIsxVIsdXl3ecdUTMVUTMVUTMVUTHV7d3tXvs1XfMVXfMVXfMVXb195W97G" +
				"m3gTb+JNvMnfEfawhz3sYQ97zvf2cE/3OsIe9rCHPexhD3vYwx72sIc97GEPe9jDHvawhz3c4Q53uMMd7nCHO9zhTrxjD3vYwx72vO15" +
				"HM3f/M3f/M3f/M3f53t/utfR/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M0//p/R" +
				"MBpGw2gYDaNhNMz5fvN0r2M0jIbRMBpGw2gYDaNhNIyG0TAaRsNoGA2jYTSMhtEwGsb/MzpGx+gYHaNjdIyO0TE6RsdoGA2jYTSMhtGw" +
				"7Mu+7Mu+7Mu+53t7HMu8zMu8zMu8zMu8zMu6rMu6rMu6rMu6bMu2bMu2bMv2H3yd0cY="],
			&"right_boot": [1008,
				"eNoV0sut5DAQA8C9GHhRjSWyPd/889nygVBbICQV4HXuY5051rKue+2xtnmbtznm5NiP9W8/tvWeKyOXPOUlb/nI99jnEl3n7lP31D11" +
				"T91T99Q9dc+7+zv20nf/dv92/176S3/pL/2lv/SX/tLf+t64vXF74976W3/rb/2tv/W3fnQZ9m2Ibt5/O5+/XZ7ar/32yGPJlsj9PXLJ" +
				"U17ylo985XeEMYxhDGMYwxjGMIYxjGEMYxjDGMYwhjGMYQxjGMMYxjCGMYxhDGMYwxjGMIYxjGHM1ucMZzjDGc5wpvY5w5nbOebJUd7y" +
				"9nHPlZFLnvKSt3zkK7+jvOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve" +
				"8pZ3/L/DO497roxc8pSXvOUj32NYh3VYh3VYh3VYh3VYh3XOu/s7hnVYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3VYh3U4h3M4" +
				"h3M4h3P8v8M5nMN5ee/lvZd3XOte7bnjcsfljssZlzP+A/bayRU="],
			&"right_arm": [840,
				"eNoVzkFu3EAMBMCbgORP0UjaYXO+YHu99v7/EykdCIhiY7oe+/f22F/mx/xuj2Ef9mEf9sN+2A/7YT/tp/20n/bL9/WzzX/f5mXu799t" +
				"7h9/5v5pvszT7q5n6pn7fX9vc8gMmSEzZHRP3VP31D2HzCFzyBwyhwzP5Jk8k2ceMqfMKXPKnDKMk3EyTsZ5ylz+sc7bevn3eP0t5mIu" +
				"5mIu5mIu5mIu5mIu5trv+3sr5mIu5mIu5mIu5mIu5uIt3uIt3uIt3uIt3mIt1mIt1mIt1mIt1rrcL/frady5i7u4izvc4Q53uMMd7nCH" +
				"O9zhDnf2+/7ewhzmMIc5zGEOc5jDG97whje84Q1vWMMa1rCGNaxhDWtYwxrWsIY1rGFt1mZt1mZt1mZt1mZt1mZt1t7v+3tr1mZt1mZt" +
				"1mZt1mZt1mZt1mZt1mZt1mZt1mZt1mZt1mZtvuZrvuZrvqV/6V/6l/6lb+lb+pa+pWPpWDqWjuXd5d3l3eXd5b3lvf91OL9+"],
			&"right_forearm": [456,
				"eNoV0DuOAzEMREE4ULZ3siRg2Iy9/t//IK4JmPARKIDH9TGO69O8zHsc8/9yzLuxn/bTfp77zzjW7XIsfelLX/rSl770rW1ta1vb2n6P" +
				"ut7NwzzNy5y7z6h5uxSveDUfRucVr+bZv6OYxSxmLTfMYhazmLXcbDfsYtd2w679+qvT3p8Rfvjhhx9++OGHH3744YcffubZvyP88MMP" +
				"P/zwww8//PDDDz/88MMPP/xmN7vZzW5mM9uPm9nMnufeLa95zWs/bl7zmte85jSn/bg5zWnODzicZCM="],
			&"torso": [2460,
				"eNoV1ltuG0cQBVAEgiTQMKAFiV2vHm0gcUQ96Xj/m8jhR2GaqBpO34PGkM9xOT3H2+k5X5V1Wpd1WZd1u7brvN89z8fD83yqr7vz+vXX" +
				"ef2rLqfzelPv6kN9qq/TOV6Vnu8+h17ohV7oedbZs86edU691Eu91PPss2efPftceqVXeqXXevZztp9z67Ve67Xe2M/Yz7zencfMmBkz" +
				"Y2bMzG3m++G8zW1z+2L9pt7vzvvD9VPJtb+f1vrntORb8q31an1Rb+pdfahP9aW+T0vOJeeSc8m55FxyLjlX3PrX05J3ybvkXfIueZe8" +
				"S96VZtKM3EvuJfeSe8m95F5yrzJTZuRf8i/5l/xL/iX/kn+1mTbDYXFYY3Yu92velFkOi8PisMbsXB8Wi8Vi7de7xWPxWDwWj8Vj8Vj7" +
				"+2Edl6dYf5+CS3AJLsEluASX4BJcgktwCS7BJbgEl+ASXIJLcIm49a+n4BJcgktwCS7BJbgEl8jrY+Rv9d9j8Ak+wSf4BJ/gE3yCT5TZ" +
				"MltmOQWn4BScglNwCk7BKdpsm+3b7J/HGLm4BbfgFs5POD8x7/cxH8q93IJbcAtuwS24BbfgFtyCW3ALbsEtmSWzZJbMklkyS2bJLJkl" +
				"s2SWzHJdTxlmwyy/5Jf8kl/yS37JL/ll3GZ/nzLNp3mWyTJZJstkmSyTZbJMlskyWWa5p9zDNJkm02SaTJNpMk2myTSZJtNs97R72Cbb" +
				"ZJtsk22yTbbJNtkm22SbXJNrck2uyTXn7Wc6j+k85nze53wp9408XJNrcs19+ZH7Tb1bf7h+qi/rb9frj2JbbIttsS22xbbYFttiW2yL" +
				"bbEttsW22BbbYltsi22xLbbFtthW3GZ/n4ptsS22xbbYFttiW2yLbbEttsW22BbbYltsi22xLbbFttgW22JbbIttsS22xbbYFttiW2yL" +
				"bbEttsW22BbbYltsi22xLbbFtpzZYltsy5ktZ7bm+77YFttiW2yLbbEttsW22BbbYls32+PXUx3/PjXjZtyMm3EzbsbNuBk342bcjJtx" +
				"c22uzbW5Ntfm2lw7bv3rqVk2y2bZLJtls2yWzbJZNstm2QybYTNshs2wGTbDZtgMm2EzbHbNrtk1u2bX7Jpds2t2za77Nvvnsfk1v+bX" +
				"/Jpf82t+za/n82fza2ez5/qj+TW/5tf8ml/za37Nr/k1v2bX7IbbcBtuw224DbfhNtyG23AbbsNtuA234Tbchttwm7j1r6fhNtyG23Ab" +
				"bsNtuA238RsyvIbX8Bpew2t4Da/hNX5DhtNwGk7DaTgNp+E0nMZvyHAZLsNluAyX4TJcxrkaLsNlvAuHy3AZLuNdON6Fw2W8C8e7cLiM" +
				"d+FmsVlsDpvD5rA5bA6bw2awGWwGm8FmsBlsBlv2LfuWfcu+Zd+yb9m3zFvmLfOWecu8Zd4yb1m3rFvWLeuWdcu6Zd0ybhm3/wtbxi3j" +
				"lnHLuGXcc5uxb/m2fFu2LduWbcu2Zduybb+Nh30f9n3Y52Gfh30e9nXY12FfR7/eHfZx2Mcxl4dj3tT73eH/1OH/1OH/1IvvffG9L773" +
				"Zd8+fz/8D0G1G24="],
			&"head": [1148,
				"eNoV002O2kAURtEMLDGilQVR789sJA0Y2P8GcjwoOc1nVZ+rDrc4tlu8t1t6pmc9r7d6OX6u97bWeT7Od1vxuK54Oi/n8LMtbGHL3+tK" +
				"e9rT7r7lvpX2tJe97O5f7l/uX+f9ZS9729rWr8vqw9PWtv5usR7XWE/n5RzO22cfxxa/1+AKruCKsHMFV3BF/rsGW7AFW7BFeoct2IIt" +
				"yjt8wRd8wRflHb7gC75oO2MwRtsZgzEY4zSObWxjm+Mn5n2J+WzJnuzJnuzJnuv8/Lsle7Ine7Ine7Ine7Ine7Ine7Ine7Ine7Ine7In" +
				"e7Ine7Ine7Ine7Jne4c/+ZM/+ZM/+ZM/+XPs87ikhtSQc/zJeXvad5/tr2tpKS21zn8fznsrLaWltJSW0lJaSktpKS2lpbSUltJSWkpL" +
				"aSktpaW0lJbSUlpKS2kpLaWltJSW0lJaSktpKS2lpbSUltJSWkpLaSktNXYtpaX256X219/W0lpaS2tpLa2ltbSW1tJaWktraS2tpbW0" +
				"ltbSWlpLa2ktraW1tJbW0lpaS2tpLa2ltbSW1tI6WkfraB2to3W0jtbR/k+1htbQ/h6toTUM66zz+d2GcziHcziHcziHcxiHcRiHcRiH" +
				"cRiHcfiGb/iGb/iGb/iGb9iGbdimj5/p92XYhm33/d/9rt33fM/z+dl29+z1uuy+27t79jnPd7t79+7du3fv3r3b7/b/s3sKmw=="],
			&"weapon": [148,
				"eNodzEkWQDAQANGVLLhWP9oskcjE/a+hWPxlVS97N/wOM4iFwwmPgAsRCRkFFbdRmRqVGQtWbNg75aViWxWHEx4BFyISMgoqvtfTjrQT" +
				"XrXpIXI="],
		},
	},
	&"Rogue": {
		"rig": Vector3i(42, 6, 3),
		"palette": ["242731", "283b4b", "3e302e", "405969", "444258", "5d4338", "78888c", "7c8790", "835d4e", "88604a", "a68757", "bb8d6a", "bcb4a2", "d0ad70", "d4a778"],
		"parts": {
			&"left_leg": [896,
				"eNoV0jmO41AQREGHt1JlFkm3e7aWdP+rTMgo6yfAeAAf/Toe/Xa/3G/3x/11/9yPe7qXex+PtVu7tVu7tVu7tVu7tVu70+60O+1Ou9Pu" +
				"tDvtTrvT7rS7fPuyvWwv28v2sr1sL9vL9rK9bG+b2+a2uW1um/vnGPZhH/ZhH/Zhn37enu7l3sewD/uwD/uwD/uwD/uwD/uwD/uwD/uw" +
				"D/uwD/uwD/twD/dwD/dwD/dwD/dwD/fcduzDPuzDPuzzsd/PI/zhD3/4wx/+8Kef95d7H+EPf/jDH/7whz/84Q9/+MMf/vCHP/zhD3/4" +
				"wx/+8Ic//OEPf/jDH/7whz/84Q9/+MMf/vDX/1MN1VAN1VAN1VAN7Wfzcu+jGqqhGqqhGqqhGqqhGqqhGqqhGqqhGqqhGqqhGqqh/p/q" +
				"qI7qqI7qqI7qqI7qqI5qqIZqqIZqqIZlX/ZlX/ZlX/bt5+15LPMyL/MyL/MyL/MyL+uyLuuyLuuyLuuyLt/yLd/yLd/yLd/y/Qcpl7a1"],
			&"left_boot": [968,
				"eNoV0kuupDAQRNGeMHhrIjNsA/Xf/376MAgVZV0BR2LP/LdnbXsOO+2yhz3tZW/72HfbxzTt0A7t0A7t0A7t0A7tuNvftk/91E/91E/9" +
				"1E/91E/91E/91C/90i/90i/90i/90i/90i/9oT20h/bQHu+//fj87SfP6fx0fp5bZdqyw+7/lz3saS9728e+9tuKsRiLsRiLsRiLsRiL" +
				"sRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsZaesziLsziLszjrdM5ZnHU7L9fXsTVv83bu69Mue9jTXva2j33t" +
				"tzVv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv88b3G97k" +
				"vj7tsoc97WVv+9h3C2tYwxrWsIY1rGENa1gz7va3hTWsYQ1rWMMa1rCGNaxhDWtYwxrWsIY1rGENa1jDGtZwhjOc4QxnOOP7DWc4wzm8" +
				"7/C+w3uMef8684zhGcMzhnsM9/gPKiG7qA=="],
			&"left_arm": [440,
				"eNoVzsuNxDAMBNGDkjKbgCU5i/3Zk38U+3zgpQhU9XF+jeP8dj/u1/25exwTm9jEJjZf9oxjYQtb2MIWtrGNbWzfoziLsziLszjrfPkz" +
				"ird4i7d4i7fmyz+juIu7uIu7uGvh/MVf/PX6N37xXPiFX/h1j+hGN7rRjW7Olz8j00872tGOdrQz399nZPnpRz/60Y9+9LP9bIgNsSE2" +
				"xIbYEBtiQ2yIDW1D29A2tA1tQ9vQ+q3f+q3f+j1f/oxefvqt3/qt3/qt39tPv/Vbv/Vb/x8D+V0O"],
			&"left_forearm": [500,
				"eNoV0U1ugjEMBFCp0tdKXAiPNyQRu/7SQinc/yB9LGYzsewnZX+4bPvDr1zlb9uPs+iGbujGo7tt+6mf+qmf+qmf+qVbuqVbuuNpV4fz" +
				"VvaWvWVv2VuH21bj+6nGj5zlIt7dKDdqPN7vW00z08w0M824V+6Ve+VeTTPLzDKzzCwz7te6Ppf7tcwcX1/q+Cbv8iGf8iWnXdjCFraw" +
				"hS1sYQtb2MIWtrCFLePxft/CFrawhS1sYQtb2MIWtrCFLWxhC1vYwha2sIUtbGELW9iaq7maq7map3nafzRP8/R49LetWZqlWdq/NEuz" +
				"NEuzNEMztP9phmZohnbnH9rFZyk="],
			&"right_leg": [1012,
				"eNoV0juu41AMRMFE65LEJhnN+9ve/1amHDDqC6gOoPv8OO7z0325b/fjft2fexz3Zb/sl/2yX/bLftkv+22/7bf9tt/2237bb3vZy172" +
				"spe97GWvx1HnP/fhPt2X+3Y/7tf9ufebp3sdxVIsxVIsxVIsxVIsdXl3ecdUTMVUTMVUTMVUTHV7d3tXvs1XfMVXfMVXfMVXb195W97G" +
				"m3gTb+JNvMnfEfawhz3sYQ97zvf2cE/3OsIe9rCHPexhD3vYwx72sIc97GEPe9jDHvawhz3c4Q53uMMd7nCHO9zhTrxjD3vYwx72vO15" +
				"HM3f/M3f/M3f/M3f53t/utfR/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M0//p/R" +
				"MBpGw2gYDaNhNMz5fvN0r2M0jIbRMBpGw2gYDaNhNIyG0TAaRsNoGA2jYTSMhtEwGsb/MzpGx+gYHaNjdIyO0TE6RsdoGA2jYTSMhtGw" +
				"7Mu+7Mu+7Mu+53t7HMu8zMu8zMu8zMu8zMu6rMu6rMu6rMu6bMu2bMu2bMv2H2MD08A="],
			&"right_boot": [1008,
				"eNoV0juu5DAQA8BNHLxLjSWyPd/732fLAaG2QEgqwOvcxzpzrGVd99pjbfM2b3PMybEf699+bOs9V0YuecpL3vKR77HPJbrO3afuqXvq" +
				"nrqn7ql76p5393fspe/+7f7t/r30l/7SX/pLf+kv/aW/9b1xe+P2xr31t/7W3/pbf+tv/egy7NsQ3bz/dj5/uzy1X/vtkceSLZH7e+SS" +
				"p7zkLR/5yu8IYxjDGMYwhjGMYQxjGMMYxjCGMYxhDGMYwxjGMIYxjGEMYxjDGMYwhjGMYQxjGMOYrc8ZznCGM5zhTO1zhjO3c8yTo7zl" +
				"7eOeKyOXPOUlb/nIV35Hectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre8" +
				"5S3v+H+Hdx73XBm55CkvectHvsewDuuwDuuwDuuwDuuwDuucd/d3DOuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDutwDudw" +
				"DudwDuf4f4dzOIfz8t7Ley/vuNa92nPH5Y7LHZczLmf8BwPByR0="],
			&"right_arm": [440,
				"eNoVzrmVxDAMREGDeYmUntCIYS9p8o9iiwac/kbhPr7GfXy7H/fr/twz7mmf9mmf9mmfe3/HvbSlLW1pS1va0k7t1E7t1E7tfEZxilOc" +
				"4hSnjr2/o1jFKlaxilWsmrt9RrGKVaxiFatYtTRWsYpVrNrWqV32y37ZL/v1jPghfogf4of4Icfe3xF++OGHH37m3j8j7LDDDjvssMMN" +
				"N9xwww033HDDDbe5zW1uc5vb3GY2s5nN7Lm3dzSvec1rXvOa1axmNesfWE1iJA=="],
			&"right_forearm": [520,
				"eNoV0UlqQzEQBFAw/AR8KUvCv6sho53Ruf9B8ryojaqhHmg/fW376Vt+5Hfbx8dhH5/ifXgf3sf9/bbt83rYp37qp37qp37qp37plm7p" +
				"lm7plu58OdbpcytbZatsla063bYa10PZLJs1vkRvs2zWuPd/W9ktu2W3phu7Zbfslt2abpYb+2W/lhv7tX4eyn4tN+enxzo/y4u8ypu8" +
				"y+UYtrCFLWxhC1vYwha2sIUtbGHLuPd/W9jCFrawhS1sYQtb2MIWtrCFLWxhC1vYwha2sIUtbGELW3M1V3M1V/M0T/uf5mmeHvf329Ys" +
				"zdIs7X+apVmapVmaoRna/zRDMzRD2/kHGpFyQQ=="],
			&"torso": [2008,
				"eNoV1Ftu20gQBVAghAP/ZEVW16u1gpnEli1bnux/E3P4URAlFsV7jwi9xNvxErfjJV+N43RcjstxOW6vfTsu6/ePy/pj3o5LvJrz1efx" +
				"bj7M3Xyar+Piuy6+6+K7Lul8Op/Op/N5nn8cF/e4uMfFPS5lp+yUnbJTdspO23H/y3n/ttN22k7baTsj08g0dsbO2Bk7Y2fsbOf3nx9L" +
				"3iXvknfJu+Rd8i55l7wrHseSecm8ZF4yL5mXzEvmJfOSecm8ZF4yL5mXzEvmJfOSecm8ZF4yL5mXzEvmJfOSecm82o7cS+41duftac3N" +
				"2JV9yb5kX2NX/iV/rH+OWP+a347P96+O347QK+J8vZl382Hu5tN8mccReoVeoVfoFXqFXqFX6BX5eI78Nv89h36hX+gX+oV+oV/oF/pF" +
				"2S27ZVfP0DP0DD1Dz9Az9Aw9o+223T53/z7HyK936B16h98s/GYx708xH8a1eofeoXfonXqn3ql3rvP9q+M3czPv5sPczaf5Mo8jw27Y" +
				"ZZNskk2ySTbJJtkkm4xz9/vItJ/2OSWn5JScklNySk7JKTklp+SU5ZpyDa/klbySV/JKXskreSWv5JW8sl3TruGW3JJbcktuyS25Jbfk" +
				"ltySWzJLZsksmSWznNvP9KykZyXn/pTzaVw3+nBLbsWtuBW3Wuf7V8dv5mbezYe5m0/zZR5HcStuxa24FbfiVtyKW3ErbhXn7vdR3Ipb" +
				"cStuxa24FbfiVtyKW3ErbsWtuBW34lbciltxK27FrbgVt+JW3IpbcStuxa24FbfiVtyKW3ErbsWtuBW34lbciltxK27lWStuxa08a+VZ" +
				"q/l6Km7FrU636+9fdf3zq/k1v+bX/Jpf82t+za/5Nb/m1/yaWTNrZs2smTWzZtZxnn8czak5Nafm1JyaU3NqTs2pOTWn5tN8mk/zaT7N" +
				"p/k0n+bTfJpPc2kuzaW5NJfm0lyaS3NpLt3n7t/nZtNsmk2zaTbNptk0m577z2bTnqnm0lyaS3MZJsNkmAyTYTK6T5yvN/NuPszdfJov" +
				"8zhG99F9dB/dR/fRfXQf3cd/6+g8Oo/Oo/PoPDqPzqPz+G8dXUfX0XV0HV1H19F1dB3/raPb6Da6jW6j2+g2uo3ffXQb3Ua30W3Lv+Xf" +
				"8m/5t/xb/i3/ln/LvmXfsm/Zt+xb9i37zvP849iyb9m37Fv2LfuWfcu+Zd+yb9m37Fv2LfuWfcu+Zd+yb7m33FvmLfOWecu8Zd4yb3m3" +
				"vFdZr7Je5brKdZXr6v5X97+6/9U9ru7xPy3Ir1A="],
			&"head": [2748,
				"eNoV1ltqZTcQQNFcDMGQkAm1pHpIGkj77Z7/ALL8ITCUPrQX15z6NV8ev+ar8+a8Ox/Op/P1+LVenn6tV+fNeXc+nE/n6+lXmIVZmIVZ" +
				"mIVZmKVZmqVZmqVZmqVZmZVZmZVZmZVZmbVZm7VZm7VZm7XZNttm22ybbbNttr+exnh5jPHqvDnvzofz6Xw9xvztmGscGofGoXFoHPNn" +
				"/v0Y6/fT0Dq0Dq1D69A6tA6tY30/jXBH89A8NA/NQ/PQPDSPcCfd0T60D+1D+9A+tA/tI90pdxgMBoPBYDAYDAaDwSh32h0Wg8VgMVgM" +
				"FoPFYDHane3Ofvl77FfnzXl3PpxP58v5fprj92OymWwmm8lmsplsJps5vh+Tz+Qz+Uw+k8/kM/lMPnP+3PnzmIwmo8loMpqMJqPJaDKa" +
				"jOb68zQ5zXj5Z8ar8+a8Ox/Op/PluBfusZrpXrqX7qV76V66l+6xmuker1nulDv1/jzLnXKH0yxzVpPHbH/v33/Pn+7952lpX9qX9qV9" +
				"aV/al/alfWlf489j6V/6l/6lf+lf+pf+pX/pX/qX/qV/6V/6l/6lf+lf+pf+pX/F73+W/qV/6V/6l/6lf+lf+pf+le7pX/qX/qV/6V/6" +
				"l/6lf+lf5Y7+pX+VO/qX/lXuMFgMVpu3eZv3x7+rP58Xk8Vk8Vg8gkfwCB7BI3gEj+ARPIJH8AgewSN4BI/gETyCR/AIHsEjeASP4BE8" +
				"gkfwCB7BI3gEj+ARPIJH8AgewSN4BI/gETyCR/AIHsEjeASP4BE8gkfwiHKPSTAJJsEkmASTYBJMgkm0O/36HFyCS/THX9HutDtsgk1s" +
				"s23GKBglo2SUjJJRMkpGySgZJaNklIySUTJKRskoGSWjZJSMklEySkbJKBklo2SUjJJRMkpGySgZJaNklIySUTJKRskoGSWjZJSMklEy" +
				"SkbJKBklo2SUjJJRMkpGySgZJaNklIySUTJKRskoGWW7wygZJaNklPvtOff7f8koGRWjYlSMilExKkbFqBgVo2JUjIpRMSpGxagYFaNi" +
				"VIyKUTEqRsWoGBWjYlSMilExKkbFqBgVo2JUjIpRMSpGxagYFaNiVIyKUTEqRsWoGBWjYlR8ik/xKT7Fp/gUn+JTfMr/VbEpNuX3U2yK" +
				"S3EpHsWjeTSP5tE8mkfzaB7No3k0j+bRPJpH82gezaN5NI/m0TyaR/NoHs2jeTSP5tE8mkfzaBbNolk0i2bRLJpFs2gWzaE5NIfm0Bya" +
				"Q3NoDs2hGTSDZtD18W/X53Prb/2ttbW21ta6tW6tW+vWurVurVvr1rq1bp1b59a5dW6dW+fWuXXu+XPnz2Pr3Dq3zq1z69w6t86tc+vc" +
				"Orfvydaz9WzfjO3d27u378L2zu2d2zdg9/vz9t7tvdt3YHvz9ubjvcd7j/ce7z3ee7z3eO/x1uOtx1uPtx5vPd56vPXMn/n343jn8c7j" +
				"ncc7j3ce7zzeebzzeOfxxmM3OHaDYzc4doNjNzh2g2M3ON5/vP3YDY7d4NgNjt3g2A2O3eDYDY6uo+nYDY7d4NgNjt3g2A2O3eDYDY7e" +
				"o/XYDY7d4NgNjt3g2A2O3eDYDQ6DYzc4doNjNzh2g2M3OHaDYzc4doPD5uq+uq/uq/vqvrqv7qv36r16r96r9+q9eq/Oq/PqvDqvzqvz" +
				"6rz6rr6r7+q7+q6+q+/qurqurqvr6rq6rq6r5+q5eq6eq+fquXquve/a+66979r7rr3v2vuuve9/5xFxNg=="],
			&"cape": [2000,
				"eNoV1VmO6yAQRmFFXlWMwRhj/NZTJjvT3f8u7peHI7U6iP9QVOFj/3U49t/4wS/+cMIZl8MxfHXH8I0f/OIPJ5xxwdWaGzbsuONxOA7X" +
				"7jjcsHX98evQH78Pff/V9f03fvz9iz+ccMYFV9ywYcf90Mvt5fZye7m93F5uH664wf5hxx0P6594HYKsICv0P/jFH04449IF5wrOFewf" +
				"7B/sH+wf7B/C5/crbtiw444HnnjhjX9dcM7gnME5w2DdYN1g3WDd8OqG8HUYwjd+8Is/nHDGBVfcDsPw1Q3DN37wiz+ccMYFV9ywWbvj" +
				"jgeeeOGNf4chbt0Qd9zxwBM84hv/uujc0bmjc0fnjs4dZUfZUXaUHYfP/04444Irbtiw444Hnnjh3cVofbQ+Wh+tj9ZziVwil8glcolc" +
				"Yvys55L+dYlP4pP4JD6JT3IPyT0k95DcQ3IPiWPimDgmjolj4pg4Jo6JYxo+6zbsuOOBJ154Qx6nxClxSpwSp8QpcUqcRn0z6ptR34z6" +
				"ZtQ3o74Z9c2ob0a+I9+R78h35DvyHfmO4fP7FTds2HHHA0+88IYcviPfke/Id+Q78h35jnxHviPfbHay2cm8Mq9sdrLZyWYnm51sdrLZ" +
				"yWYnm51sdrLZyWYnc8wcM8fMMXPMHDPHzDFzzBwzx2x2stnJZieHN/4dMp/MJ/PJfDKficfEY1KfSX0m9ZnUZ1KfSX0m9ZnUZ5I9yZ5k" +
				"T7In2VP4/H7FDRt23PHAEy+8IUd9JvWZ1GdSn0l9Jj4Tn4nPxGfiU+QVeUVekVfkFXlFXpFX5BV5Rf8U/VP0T9E/Rf8U/VP0T9E/RV4Z" +
				"Pus27LjjgSdeeEOe/in6p+ifon+K/in6p+ifon9mPjOfmc/MZ+Yzy55lz7Jn2fPw+d8JZ1xwxQ0bdtzxwBMvvLvZfM3mazZfs/mazdfM" +
				"ZeYyc5m5zFxmLnP8rOdivqr3p3p/qvenen+q96d6f6r3p3p/qvenen8qx8qxcqwcK8fKsXKsHCvHyrF6f6r3p3p/qvenen+q96d6f6r3" +
				"p3KqnCqnyqlyqpwqp8pp0T+L/ln0z6J/Fv2z6J9F/yz6Z1G/Rf0W9VvUb1G/xX0u7nMJn9+vuGHDjjseeOKFN+TwXfguarqo6aKmi5ou" +
				"arqoaTNXzVw1Po1PM1fNXDVz1cxVM1fNXDVz1cxVM1fNXDVz1bg1bo1b49a4NW6NW+PWuDVujVszV81cNXO1+tauvrWrrFXWKmuVtcpa" +
				"Za3Ovjr7av/V/qv9V/uv9l/tv7qr1V2tvrWrb+3qW7vaf3XW1VlXZ/0Pwmad4A=="],
		},
	},
	&"Wizard": {
		"rig": Vector3i(42, 6, 3),
		"palette": ["242731", "323c5a", "3e302e", "3f314d", "465478", "503f38", "5d4338", "6e5d47", "778dab", "7da6a6", "835d4e", "88604a", "8acbc0", "a68757", "b8a685", "bb8d6a", "bcb4a2", "d0ad70", "d4a778", "d7f0cc"],
		"parts": {
			&"left_leg": [896,
				"eNoV0jmO41AQREGDx1JlFkm3e7aWdP+rTMgo6yfAeAAf/Toe/Xa/3G/3x/11/9yPe7qXex+PtVu7tVu7tVu7tVu7tVu70+60O+1Ou9Pu" +
				"tDvtTrvT7rS7fPuyvWwv28v2sr1sL9vL9rK9bG+b2+a2uW1um/vnGPZhH/ZhH/Zhn37enu7l3sewD/uwD/uwD/uwD/uwD/uwD/uwD/uw" +
				"D/uwD/uwD/twD/dwD/dwD/dwD/dwD/fcduzDPuzDPuzzsd/PI/zhD3/4wx/+8Kef95d7H+EPf/jDH/7whz/84Q9/+MMf/vCHP/zhD3/4" +
				"wx/+8Ic//OEPf/jDH/7whz/84Q9/+MMf/vDX/1MN1VAN1VAN1VAN7Wfzcu+jGqqhGqqhGqqhGqqhGqqhGqqhGqqhGqqhGqqhGqqh/p/q" +
				"qI7qqI7qqI7qqI7qqI5qqIZqqIZqqIZlX/ZlX/ZlX/bt5+15LPMyL/MyL/MyL/MyL+uyLuuyLuuyLuuyLt/yLd/yLd/yLd/y/QeiWbXV"],
			&"left_boot": [968,
				"eNoV0kuupDAQRNEeMXlLIjNsA/Xf/376MAgVZV0BR2LP/LdnbXsOO+2yhz3tZW/72HfbxzTt0A7t0A7t0A7t0A7tuNvftk/91E/91E/9" +
				"1E/91E/91E/91C/90i/90i/90i/90i/90i/9oT20h/bQHu+//fj87SfP6fx0fp5bZdqyw+7/lz3saS9728e+9tuKsRiLsRiLsRiLsRiL" +
				"sRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsZaesziLsziLszjrdM5ZnHU7L9fXsTVv83bu69Mue9jTXva2j33t" +
				"tzVv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv88b3G97k" +
				"vj7tsoc97WVv+9h3C2tYwxrWsIY1rGENa1gz7va3hTWsYQ1rWMMa1rCGNaxhDWtYwxrWsIY1rGENa1jDGtZwhjOc4QxnOOP7DWc4wzm8" +
				"7/C+w3uMef8684zhGcMzhnsM9/gP96q8ng=="],
			&"left_arm": [440,
				"eNoVzrFtxEAMBdFkA5ckfgLaXXVhn326/qvwU8BkCMz84/wex/njXu7X/bn3OCY2sYlNbD7sHsfCFrawhS1sYxvb2H6P4izO4izO4qzz" +
				"4fco3uIt3uIt3poP/4ziLu7iLu7iroXzF3/x1+Pf+MVzvb7qwi/8eo/oRje60Y1uzoffI9NPO9rRjna0M5/fZ2T56Uc/+tGPfvSz/WyI" +
				"DbEhNsSG2BAbYkNsiA1tQ9vQNrQNbUPb0Pqt3/qt3/o9H36PXn76rd/6rd/6rd/bT7/366v1W7/1/wFn/12I"],
			&"left_forearm": [892,
				"eNoV0jtS41AQBdBMNSSeYjN+fVsBkrAVgj8wDOx/IRwHnVx1l+8pv+Pr+3R8vZiruU3H05uRnWQn2emR3afjWX6Wn+Vn+Vl+vk/j5dP8" +
				"M1/m/zSWDyNbZItseWTf01jlq3yVr/JVvso32SbbZJvs9c28m4u5mpvxO3oNvYZeQ6+h19Br6DX0GnoNvYZe49FrvzyP/XoY+83cn+vl" +
				"YypdS9fStXStl++pltvfWu7mw3wa3/UuvWt5fP+ZarWz2lntrHYYiqEYiqFWO5udzc5mZ7PDVNvXn2KqzQ5XcRVXcRVXcRVXcRVXcRVX" +
				"cRVXcRVXcRVXcdUu2y9PtV/Nzdyfwha2sIUtbGELW9jCFrawhS1sWR7ff6awhS1sYQtb2MIWtrCFLWxhC1vYwha2sIUtbGELW9jCFraw" +
				"hS1sYQtb2MIWtrCFLWxhy345xP8W/1v2+6G5mqu5mqt5mqe9seZpnl4e+ffULM3SLO2tNUuzNEuzNEMztDfXDM3QDK1/69/6t/6tf+vf" +
				"+rf+rX/r3/q3/q1/69/6t/6tf+vf3lzr3rq3Nze7nd3Obme3s5vZzexmdvML9ry6dA=="],
			&"right_leg": [1012,
				"eNoV0juu41AMRMFA+5LEJhnN+9ve/1amHDDqC6gOoPv8OO7z0325b/fjft2fexz3Zb/sl/2yX/bLftkv+22/7bf9tt/2237bb3vZy172" +
				"spe97GWvx1HnP/fhPt2X+3Y/7tf9ufebp3sdxVIsxVIsxVIsxVIsdXl3ecdUTMVUTMVUTMVUTHV7d3tXvs1XfMVXfMVXfMVXb195W97G" +
				"m3gTb+JNvMnfEfawhz3sYQ97zvf2cE/3OsIe9rCHPexhD3vYwx72sIc97GEPe9jDHvawhz3c4Q53uMMd7nCHO9zhTrxjD3vYwx72vO15" +
				"HM3f/M3f/M3f/M3f53t/utfR/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M0//p/R" +
				"MBpGw2gYDaNhNMz5fvN0r2M0jIbRMBpGw2gYDaNhNIyG0TAaRsNoGA2jYTSMhtEwGsb/MzpGx+gYHaNjdIyO0TE6RsdoGA2jYTSMhtGw" +
				"7Mu+7Mu+7Mu+53t7HMu8zMu8zMu8zMu8zMu6rMu6rMu6rMu6bMu2bMu2bMv2H2/Q0sM="],
			&"right_boot": [1008,
				"eNoV0juu5DAQA8CNnLw7jSWyPd/732fLAaG2QEgqwOvcxzpzrGVd99pjbfM2b3PMybEf699+bOs9V0YuecpL3vKR77HPJbrO3afuqXvq" +
				"nrqn7ql76p5393fspe/+7f7t/r30l/7SX/pLf+kv/aW/9b1xe+P2xr31t/7W3/pbf+tv/egy7NsQ3bz/dj5/uzy1X/vtkceSLZH7e+SS" +
				"p7zkLR/5yu8IYxjDGMYwhjGMYQxjGMMYxjCGMYxhDGMYwxjGMIYxjGEMYxjDGMYwhjGMYQxjGMOYrc8ZznCGM5zhTO1zhjO3c8yTo7zl" +
				"7eOeKyOXPOUlb/nIV35Hectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre8" +
				"5S3v+H+Hdx73XBm55CkvectHvsewDuuwDuuwDuuwDuuwDuucd/d3DOuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDutwDudw" +
				"DudwDuf4f4dzOIfz8t7Ley/vuNa92nPH5Y7LHZczLmf8B/fYyh0="],
			&"right_arm": [440,
				"eNoVzrF1xDAMRMGEgasSST1hUYN99un6r8KjAMn+YHAd3+M6ftzL/bo/9x7XtE/7tE/7tM9nv8e1tKUtbWlLW9rStra1rW1ta/s9ilOc" +
				"4hSnOHU8+z2KVaxiFatYxar5tM8oVrGKVaxiFauWxipWsYpVj7W1036+vuq0n/bzPeKH+CF+iB/ihxzPfo/www8//PAzn/0zwg477LDD" +
				"DjvccMMNN9xwww033HCb29zmNre5zW1mM5vZzJ7Pdo/mNa95zWte79dXs5rVrH+7g2Ke"],
			&"right_forearm": [456,
				"eNoV0DuOAzEMRMFM2MxHsiRg2Iy9/t//IK4JmPARKIDH9TGO69O8zHsc8/9yzLuxn/bTfp77zzjW7XIsfelLX/rSl770rW1ta1vb2n6P" +
				"ut7NwzzNy5y7z6h5uxSveDUfRucVr+bZv6OYxSxmLTfMYhazmLXcbDfsYtd2w679+qvT3p8Rfvjhhx9++OGHH3744YcffubZvyP88MMP" +
				"P/zwww8//PDDDz/88MMPP/xmN7vZzW5mM9uPm9nMnufeLa95zWs/bl7zmte85jSn/bg5zWnOD0gfZnQ="],
			&"torso": [3220,
				"eNoV1tlu3LgWRmG4UWgYwbnp14mL3AMpZ56dxImHdL//S5yvLn5Idm2J1FqcXvarq5f9+urlcl2u23W7Hq7H6+ub+fN0M+9PN/FD3If7" +
				"dJ/u0325lqv33PRbeSfvr26878b7btYb8f/l/+vy/w/yUT7J56ub/er6Zmtnq9vqtrqtbqvbH6/O4+6v8/guP0/n+UMu13v5Jb/lQR7l" +
				"6XTWx7M+nvXxHH4Pv4ffw+9x+f35dNb3s76f9f2calJNqkk1qSbVlBrfdfZd51JTakpNqSk1vvXsW8++9dx3on+tvtW3+lbf6ls9Dmcc" +
				"zjiccTjjcMbhvD5cn9dH+SSf5Yv/fZVv4p3LO7k4Y3Peb+StvJP31wOHgcPAYeAwcBg4DBwGDmM+nwYWA4uBxcBiYDGwGFgMLAYWA4uB" +
				"xcBiYDGwGFgMLAYWA4uBxcBiYDGwGFgMLAYWA4tRz1cDj4HHwGPgMfAY7bn++ffoe/EcJgOTgcnop6uxXp3Gen091hvXt/JO3ssH+Sif" +
				"5LN8UfNVvsmdfP9rjq+nOb7JnfvL3z/c/zxNXOa8XO/ll/yWB3mUJ3k+TVwmLhOXicvEZeIycZm4zHh+MeOP/Pti4jPxmfhMfCY+E5+J" +
				"z8RnptpUm2pxmjhNnCZOE6eJ08Rp4jRLbamtS+1/LyZmE7OJ2TRfZn+TO/E92E3jaRpPs3/53295kMfr2d5lTE1jahpT05iaxtQ0piZ2" +
				"E7uJ3cRuri+C1cJq3Yl371enaUzN/cb1rbyT96fANDANTAPTwDQwjXEvv+S3PMijPMnzKabaqRb3wD1wD9wD98A9cA/cY15q/5wi1Id6" +
				"DoKD4CA4CA6Cg+AgOAgOgoPgINIz6RkugovgIrgILoKL4CK4CC6Ci+AiyjPlGU6Ck+AkOAlOgpPgJDgJToKT4CT4COtg9Bt5K+/kvXyQ" +
				"j/JJPssX+Srf5E600z9cf8r9dRjrYaxHP/wd/Sjaad/PWXAWnAVnwVlwFtbDsB6G9TCsh2EdCOtAWAfCOhCcBWfBWXAWnAVncXG2P8hH" +
				"+SSf5YvwuHncd6fkNDlNTpPT5DQ5TU6T0+Q0OU1Ok9PkNDlNTpPT5DQ5TU6T0+Q0OU1Oc15q/5yS0+Q0OU1Ok9PkNDlNTpPT5DQ5TU6T" +
				"0+Q0OU1Ok9PkNDlNTpPT5DQ5TU6T0+Q0OU1Ok9PkNDlNTpPT5DQ5TU6T0+Q0OU1Ok9PkNDlNTpPT5DQ5TU6T0+Q0OU1Ok9PkNM3BNAfT" +
				"HExOk9O0fmU//i/76Z/kNDlNTpPT5DQ5TU6T0+Q0OU1Ok9PkNDlNTpPTtLanfTbte2nfS/te2vfSvpf2vdye3Z7dnt2e3Z7dnt3f/0l7" +
				"c9qb83hzVRwXx8VxcVwcF8fFcXFcHBfHxXFxXLwWr8Vr8Vq8Fq/Fa83L78+n4rK4LC6Ly+KyuCwui8visrgsLovD4rA4LA6Lw+KwOCwO" +
				"i8PisDgs7oq74q64K+6Ku+KuuCvuiruqS+1/L4q/4q14K96Kn+Kn+Clzrsy5MueKn+Kn+sG9d5lzxU1xU9wUN8VNcVPcFDfFTXFT3BQ3" +
				"xU1xU9yU+VbmW5lvZb6V+VbmW5lvZb6V+VbmW5lvZb6V+VbmW3HTXDQXzUVz0Vw05j0v13v5Jb/lQR7lSZ5PjXlj3pg35o15Y96YN+Zt" +
				"v26sG+vGurFurBvrxrqxbvt1Y9wYN8aNcWPcGDfGjXGXGlwb18a18Ww823hv472N97bntD2n7Tltz2k8G8/Gs/FsPBvPxrPtOW3PaXtO" +
				"23PantP2nLbntD2n8Ww8G8/Gs/FsPBvPhcvCZeGycFm4LFwWLguXhcnCZGGyMFmYLEwWJisuvz+fFiYLk4XJwmRhsjBZmCxMVj5fLUwW" +
				"JguThcnCZGGyMFn1dLXwWHgsPBYeC4+FxcJiGVvL2Frm/jK2lnPLcm5Zzi3LuWU5tyznloXDwmHhsHBYzi3LuWU5tyznloXD9q3bt27f" +
				"tX3X9l1b/7f+b/3f+rj1cevP1p+tP9u438b91q/NweZgc7A52BxsDraz5HaW3M6S21lyG9PbmN7G9Damt7Vm47+dI7dz5HaO3M6Rh3YO" +
				"6+NhfTy0d2jv0N5hfTysj4f18bA+Hto9tHto99Duod1Du4e5dJhLh7l0mEuHs/yhncOadljTDmvaYU07rGmHNe2wph3WtFvt3mr31ntv" +
				"vfdW/26thbfWtVvr2v8BMbOpOQ=="],
			&"head": [1148,
				"eNoV001y2kAURtFMNGGCK+uh35/YSAwI2P8GcjToUsynap9bDrc4tlu8t1t6pmc9r7d6OX6u97bWeT7Od1vxuK54Oi/n8LMtbGHL3+tK" +
				"e9rT7r7lvpX2tJe97O5f7l/uX+f9ZS9729rWr8vqw9PWtv5usR7XWE/n5RzO22cfxxa/1+AKruCKsHMFV3BF/rsGW7AFW7BFeoct2IIt" +
				"yjt8wRd8wRflHb7gC75oO2MwRtsZgzEY4zSObWxjm+Mn5n2J+WzJnuzJnuzJnuv8/Lsle7Ine7Ine7Ine7Ine7Ine7Ine7Ine7Ine7In" +
				"e7Ine7Ine7Ine7Jne4c/+ZM/+ZM/+ZM/+XPs87ikhtSQc/zJeXvad5/tr2tpKS21zn8fznsrLaWltJSW0lJaSktpKS2lpbSUltJSWkpL" +
				"aSktpaW0lJbSUlpKS2kpLaWltJSW0lJaSktpKS2lpbSUltJSWkpLaSktNXYtpaX256X219/W0lpaS2tpLa2ltbSW1tJaWktraS2tpbW0" +
				"ltbSWlpLa2ktraW1tJbW0lpaS2tpLa2ltbSW1tI6WkfraB2to3W0jtbR/k+1htbQ/h6toTUM66zz+d2GcziHcziHcziHcxiHcRiHcRiH" +
				"cRiHcfiGb/iGb/iGb/iGb9iGbdimj5/p92XYhm33/d/9rt33fM/z+dl29+z1uuy+27t79jnPd7t79+7du3fv3r3b7/b/vVsMZw=="],
			&"cape": [2000,
				"eNoV1VmO6yAQRmFF8qZiDMYY47eeMtmZ7v53cb88HKnVQfyHogof+6/Dsf/GD37xhxPOuByO4as7hm/84Bd/OOGMC67W3LBhxx2Pw3G4" +
				"dsfhhq3rj1+H/vh96Puvru+/8ePvX/zhhDMuuOKGDTvuh15uL7eX28vt5fZy+3DFDfYPO+54WP/E6xBkBVmh/8Ev/nDCGZcuOFdwrmD/" +
				"YP9g/2D/YP8QPr9fccOGHXc88MQLb/zrgnMG5wzOGQbrBusG6wbrhlc3hK/DEL7xg1/84YQzLrjidhiGr24YvvGDX/zhhDMuuOKGzdod" +
				"dzzwxAtv/DsMceuGuOOOB57gEd/410Xnjs4dnTs6d3TuKDvKjrKj7Dh8/nfCGRdcccOGHXc88MQL7y5G66P10fpofbSeS+QSuUQukUvk" +
				"EuNnPZf0r0t8Ep/EJ/FJfJJ7SO4huYfkHpJ7SBwTx8QxcUwcE8fEMXFMHNPwWbdhxx0PPPHCG/I4JU6JU+KUOCVOiVPiNOqbUd+M+mbU" +
				"N6O+GfXNqG9GfTPyHfmOfEe+I9+R78h3DJ/fr7hhw447HnjihTfk8B35jnxHviPfke/Id+Q78h35ZrOTzU7mlXlls5PNTjY72exks5PN" +
				"TjY72exks5PNTjY7mWPmmDlmjplj5pg5Zo6ZY+aYOWazk81ONjs5vPHvkPlkPplP5pP5TDwmHpP6TOozqc+kPpP6TOozqc+kPpPsSfYk" +
				"e5I9yZ7C5/crbtiw444HnnjhDTnqM6nPpD6T+kzqM/GZ+Ex8Jj4TnyKvyCvyirwir8gr8oq8Iq/IK/qn6J+if4r+Kfqn6J+if4r+KfLK" +
				"8Fm3YccdDzzxwhvy9E/RP0X/FP1T9E/RP0X/FP0z85n5zHxmPjOfWfYse5Y9y56Hz/9OOOOCK27YsOOOB5544d3N5ms2X7P5ms3XbL5m" +
				"LjOXmcvMZeYyc5njZz0X81W9P9X7U70/1ftTvT/V+1O9P9X7U70/1ftTOVaOlWPlWDlWjpVj5Vg5Vo7V+1O9P9X7U70/1ftTvT/V+1O9" +
				"P5VT5VQ5VU6VU+VUOVVOi/5Z9M+ifxb9s+ifRf8s+mfRP4v6Leq3qN+ifov6Le5zcZ9L+Px+xQ0bdtzxwBMvvCGH78J3UdNFTRc1XdR0" +
				"UdNFTZu5auaq8Wl8mrlq5qqZq2aumrlq5qqZq2aumrlq5qqZq8atcWvcGrfGrXFr3Bq3xq1xa9yauWrmqpmr1bd29a1dZa2yVlmrrFXW" +
				"Kmt19tXZV/uv9l/tv9p/tf9q/9Vdre5q9a1dfWtX39rV/quzrs66Out/nxKfYg=="],
			&"weapon": [716,
				"eNod0smO2lAARNFlFg0LlE9yNX5lk3meh26GkP/f55BFCfuB0NXRS07b5GyX7X2OdrKz3d7/7PZ53O6d7/8/X3fzdNzM08nOdtnMedjO" +
				"fjPHeZzHeW7nfpu/uzHt78Y023gypvpcbLWDPbPn9sJe+v6Vvfb8xt7aO3tvH+yjfbLP9sW+2jf7bj/sp/2y3/7jweejHTdD69A6tI5o" +
				"iZZoiZZoiZZoiZZoiZZoiZZoiZZoiZZoiZZoiZZoiZZoiZZoiZZoiZZo4TP4DD6Dz+Azcmu57sbN5/7ytIzKqIzKqIzKqIzKqIzKqIzK" +
				"qIzKqIzKqIzKqIzKqIzKqIzKqIzKqIzKqIzKqIw6He1k57vyKZ/yKZ/yKZ/yKZ/yKZ/yKZ/yKZ/yKZ/yKZ/yKZ/yKZ/yKZ/yKZ/yKZ/y" +
				"KZ/yaXRER24d113ZLM4Xd29x9xZnq+fV/Vzdz9X9XJ0fvB+8H7z/A2GdqSY="],
		},
	},
	&"Cleric": {
		"rig": Vector3i(42, 6, 3),
		"palette": ["242731", "3e302e", "4a574d", "503f38", "505846", "5d4338", "6e5d47", "777d64", "835d4e", "88604a", "a68757", "abb092", "bb8d6a", "bcb4a2", "d0ad70", "d4a778", "f5cb83"],
		"parts": {
			&"left_leg": [896,
				"eNoV0klu41AQREGA11JlFsmt3ZMl3f8qHVrU6ifAeAAf/Toe/Xa/3G/3x/11/9yPe7qXex+PtVu7tVu7tVu7tVu7tVu70+60O+1Ou9Pu" +
				"tDvtTrvT7rS7fPuyvWwv28v2sr1sL9vL9rK9bG+b2+a2uW1um/vnGPZhH/ZhH/Zhn37enu7l3sewD/uwD/uwD/uwD/uwD/uwD/uwD/uw" +
				"D/uwD/uwD/twD/dwD/dwD/dwD/dwD/fcduzDPuzDPuzzsd/PI/zhD3/4wx/+8Kef95d7H+EPf/jDH/7whz/84Q9/+MMf/vCHP/zhD3/4" +
				"wx/+8Ic//OEPf/jDH/7whz/84Q9/+MMf/vDX/1MN1VAN1VAN1VAN7Wfzcu+jGqqhGqqhGqqhGqqhGqqhGqqhGqqhGqqhGqqhGqqh/p/q" +
				"qI7qqI7qqI7qqI7qqI5qqIZqqIZqqIZlX/ZlX/ZlX/bt5+15LPMyL/MyL/MyL/MyL+uyLuuyLuuyLuuyLt/yLd/yLd/yLd/y/QcbKrT1"],
			&"left_boot": [968,
				"eNoV0kuupDAQRNGeMHhrIjNsA/Xf/376MAgVZV0BR2LP/LdnbXsOO+2yhz3tZW/72HfbxzTt0A7t0A7t0A7t0A7tuNvftk/91E/91E/9" +
				"1E/91E/91E/91C/90i/90i/90i/90i/90i/9oT20h/bQHu+//fj87SfP6fx0fp5bZdqyw+7/lz3saS9728e+9tuKsRiLsRiLsRiLsRiL" +
				"sRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsZaesziLsziLszjrdM5ZnHU7L9fXsTVv83bu69Mue9jTXva2j33t" +
				"tzVv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv88b3G97k" +
				"vj7tsoc97WVv+9h3C2tYwxrWsIY1rGENa1gz7va3hTWsYQ1rWMMa1rCGNaxhDWtYwxrWsIY1rGENa1jDGtZwhjOc4QxnOOP7DWc4wzm8" +
				"7/C+w3uMef8684zhGcMzhnsM9/gPKiG7qA=="],
			&"left_arm": [840,
				"eNoVzkFu3EAMBMCjAR38nR02JxpJfoUTe+39/ydSOhAQ1QN2Pfbv7bE/zY/53R7LvuzLvuyH/bAf9sN+2k/7aT/tl+/rZxt/vs3T3N+/" +
				"29g/38b+1/wzX3a5nqFn7Hf+2saSL/mS6x16h96hdyz5ITtkDINhMAyGcchO2SnjGTyDZ/CMU3b5xzVu1+Xfx/O9+Iqv+Iqv+Iqv+Iqv" +
				"+Iqv+Gq/89dWfMVXfMVXfMVXfMVXfMVXfMVXfMVXfMVXfMVXfMVXfMVXl7uX/PoyctZiLdZiDWtYwxrWsIY1rGENa1jDmv3OX1uWN7zh" +
				"DW94wxve8IY3h5w5zGEOc5jDHOaccu5whzvc4Q53uMMd7nCHO9zhDne4m7u5m7u5m7u5m7u5m7u5m7v3O39tzd3czd3czd3czd3czd2H" +
				"N+zN3uzN3uzN3uzN3qc3/M3f/M3f/M3f/M3fzM3czM3czJNpMk2myTT1T/1T/9Q/dU1dU9fUNd2d7k53p7vTvenefzyIuAQ="],
			&"left_forearm": [772,
				"eNoV0jFS41AQRdGaQE4mYTX+/TqxvgqJbABjYMz+F8Jx8JOnDu6p0vn53+n8/Oq9ee/e9XTebbttt+223XbYDtthO2zH9TQun8u4fHnf" +
				"3v9lrDfPttpW2/rY7suY9mmf9mmf9mnfbJtts202LUPL0DK0DC1Dy9AytAwtQ8vQMrQMLUPLeLS8vD6Nlzfv/akut6W0lbbSVtrqcl9q" +
				"vf6p9cO7eZ+e7zpLZ62P7z9LTTfTzXQz3WguzaW5NNd0s7nZ3GxuNjcMtX3/LYba3HAUR3EUR3EUR3EUR3EUR3EUR3EUR3EUR3EURzjC" +
				"EY5whCMc4QhHOMIRjnCEI+vj+88SjnCEIxzhCEc4whGOcIQjHOEIRzjCEY5whCMc4QhHOMIRjnCEIxzhCEc4whGOcISjGZqhGZqhtbf2" +
				"9q+09tbe62O/L627dbfu9s+07tbdult362297d9pva239bbW1tpaW2trba2ttbW21tbaWltra22trfUXarWflw=="],
			&"right_leg": [1012,
				"eNoV0juu41AMREFAC5PEJhnN+9ve/1amHDDqC6gOoPv8OO7z0325b/fjft2fexz3Zb/sl/2yX/bLftkv+22/7bf9tt/2237bb3vZy172" +
				"spe97GWvx1HnP/fhPt2X+3Y/7tf9ufebp3sdxVIsxVIsxVIsxVIsdXl3ecdUTMVUTMVUTMVUTHV7d3tXvs1XfMVXfMVXfMVXb195W97G" +
				"m3gTb+JNvMnfEfawhz3sYQ97zvf2cE/3OsIe9rCHPexhD3vYwx72sIc97GEPe9jDHvawhz3c4Q53uMMd7nCHO9zhTrxjD3vYwx72vO15" +
				"HM3f/M3f/M3f/M3f53t/utfR/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M0//p/R" +
				"MBpGw2gYDaNhNMz5fvN0r2M0jIbRMBpGw2gYDaNhNIyG0TAaRsNoGA2jYTSMhtEwGsb/MzpGx+gYHaNjdIyO0TE6RsdoGA2jYTSMhtGw" +
				"7Mu+7Mu+7Mu+53t7HMu8zMu8zMu8zMu8zMu6rMu6rMu6rMu6bMu2bMu2bMv2H3yd0cY="],
			&"right_boot": [1008,
				"eNoV0juu5DAQA8BNHLxLjSWyPd/732fLAaG2QEgqwOvcxzpzrGVd99pjbfM2b3PMybEf699+bOs9V0YuecpL3vKR77HPJbrO3afuqXvq" +
				"nrqn7ql76p5393fspe/+7f7t/r30l/7SX/pLf+kv/aW/9b1xe+P2xr31t/7W3/pbf+tv/egy7NsQ3bz/dj5/uzy1X/vtkceSLZH7e+SS" +
				"p7zkLR/5yu8IYxjDGMYwhjGMYQxjGMMYxjCGMYxhDGMYwxjGMIYxjGEMYxjDGMYwhjGMYQxjGMOYrc8ZznCGM5zhTO1zhjO3c8yTo7zl" +
				"7eOeKyOXPOUlb/nIV35Hectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre8" +
				"5S3v+H+Hdx73XBm55CkvectHvsewDuuwDuuwDuuwDuuwDuucd/d3DOuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDutwDudw" +
				"DudwDuf4f4dzOIfz8t7Ley/vuNa92nPH5Y7LHZczLmf8BwPByR0="],
			&"right_arm": [788,
				"eNoVzkGu2zAMBcBlAS16o8iWI5K6Qtsf27n/JTpePMQMH6h5909791Pu9t58b763S8y7eTfv5t08zMM8zMN8+D6uNl93m/3Pr9n/yj/5" +
				"MX/kFPv+7L9tbjqbzqaz6Xhvem96b3pvbjq7zq6z6+w6DJNhMkyGuesMnaEzdIYO1+SaXJNrDp3Df3zz8R3+e5+/4/Vp8TrlkrsFczAH" +
				"czAHczAHc/Rn/23BHMzBHMzBHMzBHMzBHLzBG7zBG7zBG7zBG6zBGqzBGqzBGqzBGof9YX/8iD13cAd3cCd3cid3cid3cid3cid3cid3" +
				"9mf/bcmczMmczMmczMmczMmbvMmbvMmbvMmbrMmarMmarMmarMmarMmarMlafPV6fi+5W/EVX/EVX/EVX/FVf/bfVnzFV3zFV3zFV3zF" +
				"V3zFV3zFV3zFV3zFV3zFV3zFV3zFV0yrPznlkrst95f7y/3l/nJzubncXG4ud5Y7y53lzn/52rWc"],
			&"right_forearm": [456,
				"eNoV0DuOAzEMREE4ULSHsiRg2Iy9/t//IK4JmPARKIDH9TGO69O8zHsc8/9yzLuxn/bTfp77zzjW7XIsfelLX/rSl770rW1ta1vb2n6P" +
				"ut7NwzzNy5y7z6h5uxSveDUfRucVr+bZv6OYxSxmLTfMYhazmLXcbDfsYtd2w679+qvT3p8Rfvjhhx9++OGHH3744YcffubZvyP88MMP" +
				"P/zwww8//PDDDz/88MMPP/xmN7vZzW5mM9uPm9nMnufeLa95zWs/bl7zmte85jSn/bg5zWnODzc9ZCA="],
			&"torso": [3536,
				"eNoV1+tu3LgSRWEM4LgDB/ADxSJZVaScqx078fhu58z7v8T5+seGhFapSa5FitLn+nLyub6efJ6O03E5Lsfdcf96ctEfDhf98XAx7sX5" +
				"cB7Ow3k4T8d09D8X9V1+yE95Or2o57OLepHX0wv/f+H/L+Y3UTfVTXXzSq7ll9ycXGj/QvsXS91St9QtdUvdUrfUrZuTrd39s7V/5eGw" +
				"9Xs5Hh/lSZ7lRV4Pm35v+r3p9zZcG64N14ZrxrEZx2YcW7gWroVr4Vq6ZmybsW3pWrqWrqVrxroZ62asW92JftT96VbqS32pL/Wlvo71" +
				"b2eb8W/Gvxn/Zvyb8W/Gvxn/Zvyb8W/Gv81b+S1/xH9P/z0f3P8oT6fbfHZ8kVfnb+fb+nLY1lfxv3hteG14NUwaJg2ThknDpGHSMGn9" +
				"Td4PDZuGTcOmYdOwadg0bNpQM9Rg1DBqGDWMGkYNo4ZRCzWhBquGVcOqYdWwalg1rFqqSTWYNcwaZg2zhlkr99XDh1aP4j7MGmYNs1bu" +
				"q/ezNr8c2vwq3+S7/JCfciXX8ktu5Pak4dZwa7g13Nq8P23YNewadg27hl3Drs23s7Yeznv7fejtj9z9082n3u6dPxw6fr0fj4/yJM/y" +
				"Iq/yJu+Hjl/Hr+PX8ev4dfw6fh2/Pt4/9vFX/vex49hx7Dh2HDuOHceOY8exh9pQG2rx7Hh2PDueHc+OZ8ez49lTbarNY+1/Hzu2HduO" +
				"bbf2ev2ROzEejLt52c3LXk8fej2L/8K4Y9wx7uZmNze7udnNzW5udnOzY9wx7hh3jPu8FbwmXvNO/D/GHeOOcce4Y9wx7hh3jLv52c3P" +
				"vr7Jd/khPw8D94H7wH3gPnAfuI/2KE/yLC/yKm/yfhhdbVfLzeBmcDO4GdwMbgY3g5vRj7V/D2OoH+p5GjwNngZPg6fB0+Bp8DR4GjwN" +
				"nka4J9zD1+Br8DX4GnwNvgZfg6/B1+Br8DXSPeke3gZvg7fB2+Bt8DZ4G7wN3gZvg7fB2fDcHfVNvssP+SlXci2/5EZu5bf8kTvRDqeD" +
				"01GPn4Z1M6ybUS8fRr2Kdsr4OR2cDk4Hp4PTwenwvBmeN8PzZnjeDOtmWDfDuhnWzeB0cDrmw/mYj/Lk/NnxRV6dvzm+nw9eB6+D18Hr" +
				"4HUcva4ruZZfciO3wvXiet0dgvfgPXgP3oP34D14D96D9+A9eA/eg/fgPXgP3oP34D14D96D9+A9eI9+rP17CN6D9+A9eA/eg/fgPXgP" +
				"3oP34D14D96D9+A9eA/eg/fgPXgP3oP34D14D96D9+A9eA/eg/fgPXgP3oP34D14D96D9+A9eA/eg/fgPXgP3oP34D14D96D9+A9eA/e" +
				"g/fgPXgPazl4D97DWg5rOertQ/AevAfvwXvwHrwH78F78B68B+/Be/AevAfvwXvwHrwH78F78B68B+/Be/Ae9uewP4f9Jtb3T7F+yE+5" +
				"kmv5JTdyK7/lj9zJv+exf/kU+1f59inNgzQP0jxI8yDNgzQP0jxI8yDNgzQP0jxI8yC5T+6T++Q+uU/uk/vsx+vvh+Q7+U6+k+/kO/lO" +
				"vpPv5Dv5Tr6T5+Q5eU6ek+fkOXlOnpPn5Dl5Tn6T3+Q3+U1+k9/kN/lNfpPfzGPtfx+T4+Q2uU1uk8PkMDlMDpPD5DA5TA6zXj4lh2nt" +
				"Zr2fJ4fJYXKYHCaHyWFymBwmh8lhcpgcJofJYXKYHCaHyWFymBwmh8lhcpjWbVq3ad2mdZvWbVq3ad2mdZvWbVq3ad2mdZvWbVq3yV/x" +
				"VXwVX8VX8VW8VD8eH+VJnuVFXuVN3g/FS/FSvBQvxUvxUrwUL+U9o/goPoqP4qP4KD6Kj+KjvGcUD8VD8VA8FA/FQ/FQPJT3jMK+sC/s" +
				"C/PCvDAvzAvzwrwwL+umMC/Myx5YmBfmhXlhXpgX5mUPLHtg2QPLHlj2wLIHlj2w7IGFeWFe9sCyBxbmZQ8se2BhXvbAwrwwL8wL88K8" +
				"MJ/YTewmdhO7id3EbmI3MZuYTcwmZhOzidnEbGI1sZpYTawmVhOridXEaGI0MZoYTYwmRhOjic3EZmIzsZnYTO+tE5uJzcRmYjOxmXWs" +
				"fzub3r+m96/p/Wt6/5rev6b3r4nLxGXiMnGZ5uI0F6e5OM3FicvEZGIyMZmYTEwmJtN71zLuZdzLOJdxLuNcxrWMaxnXyvvTZRzLOJZ+" +
				"L/1e+r2sp2U9Lf1f9XC26lGeTpdvjeVbY/nWWFwuLheXi8vF5eJyWT/L+lnWz7J+lj4vfV76vPR58bR4Wp5ty7v08i69vEvv2t89s3fP" +
				"7F0/dv3Y6/j7lVzLL7k52bW7a3fX7q7dXbu7dnft7trdtbvPY93T6Y7HjseOx26O7J6ru+fqru1d27u292Pbvnt23z27757dd8+lvlzq" +
				"y6W2LrV16b5L9136Xrv0vfZ//n33kQ=="],
			&"head": [1148,
				"eNoV002O2kAURtFInjCglQ1R789sJA0Y2P8GcjwoOc1nVZ+rDrc4tlu8t1t6pmc9r7d6OX6u97bWeT7Od1vxuK54Oi/n8LMtbGHL3+tK" +
				"e9rT7r7lvpX2tJe97O5f7l/uX+f9ZS9729rWr8vqw9PWtv5usR7XWE/n5RzO22cfxxa/1+AKruCKsHMFV3BF/rsGW7AFW7BFeoct2IIt" +
				"yjt8wRd8wRflHb7gC75oO2MwRtsZgzEY4zSObWxjm+Mn5n2J+WzJnuzJnuzJnuv8/Lsle7Ine7Ine7Ine7Ine7Ine7Ine7Ine7Ine7In" +
				"e7Ine7Ine7Ine7Jne4c/+ZM/+ZM/+ZM/+XPs87ikhtSQc/zJeXvad5/tr2tpKS21zn8fznsrLaWltJSW0lJaSktpKS2lpbSUltJSWkpL" +
				"aSktpaW0lJbSUlpKS2kpLaWltJSW0lJaSktpKS2lpbSUltJSWkpLaSktNXYtpaX256X219/W0lpaS2tpLa2ltbSW1tJaWktraS2tpbW0" +
				"ltbSWlpLa2ktraW1tJbW0lpaS2tpLa2ltbSW1tI6WkfraB2to3W0jtbR/k+1htbQ/h6toTUM66zz+d2GcziHcziHcziHcxiHcRiHcRiH" +
				"cRiHcfiGb/iGb/iGb/iGb9iGbdimj5/p92XYhm33/d/9rt33fM/z+dl29+z1uuy+27t79jnPd7t79+7du3fv3r3b7/b/TloJjA=="],
			&"cape": [2000,
				"eNoV1cmO6yAQRuFNJD9TjMEYY7zrKZOd6b7/W9wviyO1Ooj/UFThY/91OPbf+MEv/nDCGZfDMXx1x/CNH/ziDyecccHVmhs27LjjcTgO" +
				"1+443LB1/fHr0B+/D33/1fX9N378/Ys/nHDGBVfcsGHH/dDL7eX2cnu5vdxebh+uuMH+YccdD+ufeB2CrCAr9D/4xR9OOOPSBecKzhXs" +
				"H+wf7B/sH+wfwuf3K27YsOOOB5544Y1/XXDO4JzBOcNg3WDdYN1g3fDqhvB1GMI3fvCLP5xwxgVX3A7D8NUNwzd+8Is/nHDGBVfcsFm7" +
				"444HnnjhjX+HIW7dEHfc8cATPOIb/7ro3NG5o3NH547OHWVH2VF2lB2Hz/9OOOOCK27YsOOOB5544d3FaH20PlofrY/Wc4lcIpfIJXKJ" +
				"XGL8rOeS/nWJT+KT+CQ+iU9yD8k9JPeQ3ENyD4lj4pg4Jo6JY+KYOCaOiWMaPus27LjjgSdeeEMep8QpcUqcEqfEKXFKnEZ9M+qbUd+M" +
				"+mbUN6O+GfXNqG9GviPfke/Id+Q78h35juHz+xU3bNhxxwNPvPCGHL4j35HvyHfkO/Id+Y58R74j32x2stnJvDKvbHay2clmJ5udbHay" +
				"2clmJ5udbHay2clmJ3PMHDPHzDFzzBwzx8wxc8wcM8dsdrLZyWYnhzf+HTKfzCfzyXwyn4nHxGNSn0l9JvWZ1GdSn0l9JvWZ1GeSPcme" +
				"ZE+yJ9lT+Px+xQ0bdtzxwBMvvCFHfSb1mdRnUp9JfSY+E5+Jz8Rn4lPkFXlFXpFX5BV5RV6RV+QVeUX/FP1T9E/RP0X/FP1T9E/RP0Ve" +
				"GT7rNuy444EnXnhDnv4p+qfon6J/iv4p+qfon6J/Zj4zn5nPzGfmM8ueZc+yZ9nz8PnfCWdccMUNG3bc8cATL7y72XzN5ms2X7P5ms3X" +
				"zGXmMnOZucxcZi5z/KznYr6q96d6f6r3p3p/qvenen+q96d6f6r3p3p/KsfKsXKsHCvHyrFyrBwrx8qxen+q96d6f6r3p3p/qvenen+q" +
				"96dyqpwqp8qpcqqcKqfKadE/i/5Z9M+ifxb9s+ifRf8s+mdRv0X9FvVb1G9Rv8V9Lu5zCZ/fr7hhw447HnjihTfk8F34Lmq6qOmipoua" +
				"Lmq6qGkzV81cNT6NTzNXzVw1c9XMVTNXzVw1c9XMVTNXzVw1c9W4NW6NW+PWuDVujVvj1rg1bo1bM1fNXDVztfrWrr61q6xV1iprlbXK" +
				"WmWtzr46+2r/1f6r/Vf7r/Zf7b+6q9Vdrb61q2/t6lu72n911tVZV2f9D33vpT4="],
			&"weapon": [800,
				"eNoV0ElyGzEQBMCbIzwHPYrTALrGm7zv4vb/Pyh5qKAIEVWIHPt5G/tFrnLbRvlel6dRvtftaZ7O2zxd5Cq3be4v4syd6c7cH2f3bZZz" +
				"d6e70935uFvOh7Pht8PZuG3r9CJnuchVHmf3beldepfepXfpXXqX3qV36V16l96ldw3nupfupXs9usd9a/2tv/W3/tbf+nufb3tf0m96" +
				"j89D3sl7+SAf5ZM8+/9n+eLvr/JNvssP+Sm/5Lf8kb/yz2//+7Tr/e397f3t/e39XXbLbtktu2W37Jbdslt2y27ZLbtlt+yW3bJbdstu" +
				"2S27Zbfslt2yy6f5NJ/m03yaT/NpPs2n+TSf5hM2YRM2YRMu4RIu4RIu4RIu4RIu4RIu4RIu4RIu4RIu4RIu4RIu4RIu4RIu4RIu4ZL9" +
				"sekdXMIlXMIlXMIlXMIlXMIlXMIlXMIlXMIlXMIlXMIlXMIlXMIlXMIlXMIlXMIlTMIkTMLk8LbD2w5vO7ztcOdw53DncOcVV9i6LQ=="],
		},
	},
	&"Ranger": {
		"rig": Vector3i(42, 6, 3),
		"palette": ["242731", "304c42", "3e302e", "436354", "4e4c3a", "5d4338", "6e5d47", "739176", "78918a", "835d4e", "88604a", "ad794c", "b8ad86", "bb8d6a", "bcb4a2", "d0ad70", "d4a778"],
		"parts": {
			&"left_leg": [896,
				"eNoV0jmO41AQREGHt1JlFkm3e7aWdP+rTMgo6yfAeAAf/Toe/Xa/3G/3x/11/9yPe7qXex+PtVu7tVu7tVu7tVu7tVu70+60O+1Ou9Pu" +
				"tDvtTrvT7rS7fPuyvWwv28v2sr1sL9vL9rK9bG+b2+a2uW1um/vnGPZhH/ZhH/Zhn37enu7l3sewD/uwD/uwD/uwD/uwD/uwD/uwD/uw" +
				"D/uwD/uwD/twD/dwD/dwD/dwD/dwD/fcduzDPuzDPuzzsd/PI/zhD3/4wx/+8Kef95d7H+EPf/jDH/7whz/84Q9/+MMf/vCHP/zhD3/4" +
				"wx/+8Ic//OEPf/jDH/7whz/84Q9/+MMf/vDX/1MN1VAN1VAN1VAN7Wfzcu+jGqqhGqqhGqqhGqqhGqqhGqqhGqqhGqqhGqqhGqqh/p/q" +
				"qI7qqI7qqI7qqI7qqI5qqIZqqIZqqIZlX/ZlX/ZlX/bt5+15LPMyL/MyL/MyL/MyL+uyLuuyLuuyLuuyLt/yLd/yLd/yLd/y/Qcpl7a1"],
			&"left_boot": [968,
				"eNoV0kuupDAQRNGeMHlbIjNsA/Xf/376MAgVZV0BR2LP/LdnbXsOO+2yhz3tZW/72HfbxzTt0A7t0A7t0A7t0A7tuNvftk/91E/91E/9" +
				"1E/91E/91E/91C/90i/90i/90i/90i/90i/9oT20h/bQHu+//fj87SfP6fx0fp5bZdqyw+7/lz3saS9728e+9tuKsRiLsRiLsRiLsRiL" +
				"sRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsRiLsZaesziLsziLszjrdM5ZnHU7L9fXsTVv83bu69Mue9jTXva2j33t" +
				"tzVv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv8zZv88b3G97k" +
				"vj7tsoc97WVv+9h3C2tYwxrWsIY1rGENa1gz7va3hTWsYQ1rWMMa1rCGNaxhDWtYwxrWsIY1rGENa1jDGtZwhjOc4QxnOOP7DWc4wzm8" +
				"7/C+w3uMef8684zhGcMzhnsM9/gPNvm7sA=="],
			&"left_arm": [440,
				"eNoVzsuNxDAMBNGDkjKbgCU5i/3Zk38U+3zgpQhU9XF+jeP8dj/u1/25exwTm9jEJjZf9oxjYQtb2MIWtrGNbWzfoziLsziLszjrfPkz" +
				"ird4i7d4i7fmyz+juIu7uIu7uGvh/MVf/PX6N37xXPiFX/h1j+hGN7rRjW7Olz8j00872tGOdrQz399nZPnpRz/60Y9+9LP9bIgNsSE2" +
				"xIbYEBtiQ2yIDW1D29A2tA1tQ9vQ+q3f+q3f+j1f/oxefvqt3/qt3/qt39tPv/Vbv/Vb/x8D+V0O"],
			&"left_forearm": [436,
				"eNoV0MFtwzAQBEAgAJGSxL2PSJaQSJbl/gvx6LGfvQUH4Lafbdtfcsm7beMQ3dAN3Xi6u21TP/VTP/VTP/VLt3RLt96t74ec8pJLnu5u" +
				"ffz99PEvh5zi7v3u/T6e+6f1aTNtps20YXVWZ3VWnzbLZtksm2XD7uv67Y+97hZ++OGHH3744Ycffvjhhx9+xnP/tPDDDz/88MMPP/zw" +
				"ww8//PDDDz/88Itd7GIXu5jFLH9azGLWeHpbXvGKV/62eMUrXvGKU5zyx8UpTnG+vzRaAg=="],
			&"right_leg": [1012,
				"eNoV0juu41AMRMFE65LEJhnN+9ve/1amHDDqC6gOoPv8OO7z0325b/fjft2fexz3Zb/sl/2yX/bLftkv+22/7bf9tt/2237bb3vZy172" +
				"spe97GWvx1HnP/fhPt2X+3Y/7tf9ufebp3sdxVIsxVIsxVIsxVIsdXl3ecdUTMVUTMVUTMVUTHV7d3tXvs1XfMVXfMVXfMVXb195W97G" +
				"m3gTb+JNvMnfEfawhz3sYQ97zvf2cE/3OsIe9rCHPexhD3vYwx72sIc97GEPe9jDHvawhz3c4Q53uMMd7nCHO9zhTrxjD3vYwx72vO15" +
				"HM3f/M3f/M3f/M3f53t/utfR/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M3f/M0//p/R" +
				"MBpGw2gYDaNhNMz5fvN0r2M0jIbRMBpGw2gYDaNhNIyG0TAaRsNoGA2jYTSMhtEwGsb/MzpGx+gYHaNjdIyO0TE6RsdoGA2jYTSMhtGw" +
				"7Mu+7Mu+7Mu+53t7HMu8zMu8zMu8zMu8zMu6rMu6rMu6rMu6bMu2bMu2bMv2H2MD08A="],
			&"right_boot": [1008,
				"eNoV0juu5DAQA8BNnLxDjSWyPd/732fLAaG2QEgqwOvcxzpzrGVd99pjbfM2b3PMybEf699+bOs9V0YuecpL3vKR77HPJbrO3afuqXvq" +
				"nrqn7ql76p5393fspe/+7f7t/r30l/7SX/pLf+kv/aW/9b1xe+P2xr31t/7W3/pbf+tv/egy7NsQ3bz/dj5/uzy1X/vtkceSLZH7e+SS" +
				"p7zkLR/5yu8IYxjDGMYwhjGMYQxjGMMYxjCGMYxhDGMYwxjGMIYxjGEMYxjDGMYwhjGMYQxjGMOYrc8ZznCGM5zhTO1zhjO3c8yTo7zl" +
				"7eOeKyOXPOUlb/nIV35Hectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre8" +
				"5S3v+H+Hdx73XBm55CkvectHvsewDuuwDuuwDuuwDuuwDuucd/d3DOuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDuuwDutwDudw" +
				"DudwDuf4f4dzOIfz8t7Ley/vuNa92nPH5Y7LHZczLmf8BxCZySU="],
			&"right_arm": [440,
				"eNoVzrmVxDAMREGDeYmUntCIYS9p8o9iiwac/kbhPr7GfXy7H/fr/twz7mmf9mmf9mmfe3/HvbSlLW1pS1va0k7t1E7t1E7tfEZxilOc" +
				"4hSnjr2/o1jFKlaxilWsmrt9RrGKVaxiFatYtTRWsYpVrNrWqV32y37ZL/v1jPghfogf4of4Icfe3xF++OGHH37m3j8j7LDDDjvssMMN" +
				"N9xwww033HDDDbe5zW1uc5vb3GY2s5nN7Lm3dzSvec1rXvOa1axmNesfWE1iJA=="],
			&"right_forearm": [456,
				"eNoV0EuKQzEMRUEImF5WbMPT1Tid//4XknoDTXQEBTquj3Fcn+Zl3uOY/5dj3o39tJ/289x/xrFul2PpS1/60pe+9KVvbWtb29rW9nvU" +
				"9W4e5mle5tx9Rs3bpXjFq/kwOq94Nc/+HcUsZjFruWEWs5jFrOVmu2EXu7Ybdu3XX532/ozwww8//PDDDz/88MMPP/zwM8/+HeGHH374" +
				"4Ycffvjhhx9++OGHH3744Te72c1udjOb2X7czGb2PPduec1rXvtx85rXvOY1pzntx81pTnN+UxNkOg=="],
			&"torso": [2980,
				"eNoV1ltu21gWQFEggtPOV40nku55XWoC3Xk4cSwnVTX/MfTSx4EE8Egi1zZBX+L76RIvp0t+M96n9+V9eV/et9d+OV3P78/X8+/n68Xr" +
				"xev68uG6vprvp2t8M49Xe/HD/DSv5pd5O11999V3X333NR1Px9PxdDwfx++nq9+8+s2r37yWnbJTdspO2Sk7bcf5XB/n03baTttpO21n" +
				"nNM4p7EzdsbO2Bk7Y2c7vr9+WJ+/P63PL+aH+Wleza+ndf5mHDs7dnbs7NjZsfPj2Ju5Py8Oi8M6/3leF/sX+xf7F/sX+xf7F/sX+xf7" +
				"vBavdbF/9f7qPa/Fa/FavBavxWvxWrxW3E+L2WK2mC1mi9litpgtZovZYraYLWaL2WK2mC1mi9litpgtZovZYraYLWaL2WK22g63xW2N" +
				"3XE943rYLXaL3WK3xi6/xS8+f3sKhsEwGAbDYBgM4/Obebfz2/z5EOevT8E1uAbX4Bpcg2twDa7BNbgG1+AaPINn8AyewTN4Bs/gGTyD" +
				"Z7CM9d9TrP+ZLx/C32Osb95/PwXjiMfri/lhfppX88u8mfspGAfjYByMg3EwDsbBOPL+KfLd/P4UrIN1sA7WwTpYB+tgHWW37JZd5sE8" +
				"mAfzYB7Mg3kwj7bbdvux++dTjPPXIDQIDcLfb/j7jWEwDDQIDUKD0CA0SA1Sg9QgNUgNUoPUIDVI5sk8mSfzZJ7Mk3meH8fvz8k8mSfz" +
				"ZJpMk2kyTabJNJkm02Sa68X8MD/Nq/ll3sz9lGE37HJP7sk9uSf35J7ck3vGY/f9lGk/7WuQGqQGqUFqkBqkBqlBapAapAZZPlM+o0Vq" +
				"kVqkFqlFapFapBapRWqRWmT7TPuMJqlJapKapCapSWqSmqQmqUlqknqkHqlH6pF65Lz8J90T6Z7I4Tgc9chxPZqkJqVJaVKalCalSWlS" +
				"mpQmxb/41/nx/v5c/It/8S/+xb+uvuPqO66+4+o7rr5Dk9KkNClNSpPSpDQpTUqT0qQ0KU1Kk9KkNClNSpPSpDQpTUqT0qQ0KU0qHrvv" +
				"p9KkNClNSpPSpDQpTUqT0qQ0KU1Kk9KkNClNSpPSpDQpTUqT0qQ0KU1Kk9KkNClNSpPSpDQpTUqT0qQ0KU1Kk9KkNClNSpPSpDQpTUqT" +
				"co+UJqVJuUfKPVLDVpPSpB5Nji9/1fH1r9amtWltWpvWprVpbVqbdr+0+6XdL+1+afdL69V69flx/P7cerVerVfr1Xq1Nq1Na9PatDat" +
				"TWvT2rQ2rU1r09q0Nq1H69F6tB6tR+vRenQ8jt9PrUFr0Bq0Bq1Ba9AatAatQWvQGjT7Zt/sm32zb/bNvtk3+2bf7Jt5M2/mzbyZN/Nm" +
				"3sybeTPvfuz++dTcm3tzb+7Nvbk39+be8/qf5t7uhWbezJt5Mx/ew3t4D+/hPbzH82E8H8bzYc5fnsYzYvgP/+E//If/8B/+w3/4D//h" +
				"P/zHM2I8I8YzYjwjxjNiPCPGM2I8I0afuTz2/v44l3/Mvx9Hq9FpdBqdRqfRafSYeLy+mB/mp3k1v8ybuZ9Gj9Fj9Bg9Ro/RY/QYPcbz" +
				"eHQYHUaH0WF0GB1Gh9FhPI+H//Af/sN/+A//4T/8x/N4eA/v4T28h/fwHt7j73x4D+/hPbw3w81wM9wMN8PNcDPcDDfDzXCf7+b9eTPc" +
				"F5+5+Iz/Ybb/YTbPzXPz3Dw3z81zX3yG5+a5OW1Om9PmtDltTpvT5rQZbUab0Wa0GW1Gm9HOx/H7aTPajDajzWgz2ow2o81oM9qMNqPN" +
				"aDPajDajzWgz2nw2n81ms9lsNpvNZrPZXDaXg8vB5eBycDm4HFwOLgeXg8vB5eBynN+fDgYHg4PBweBgcDA4GByX94/H5bf5Y/42/5h/" +
				"Px48Dh6Haz9c++HaD9d4uMbDNR6u43AdN+dwcw4353BzDjfncHMON+dwcw4353BzDje/cfMbN79x8xs3v/F/OfCAfA=="],
			&"head": [2748,
				"eNoV1ktupScQgNFceRB5kCj7aaAewELab/f+F5DjAZKlYsB3dK2/fs2Xx6/56rw5786H8+l8PX6tl6df69V5c96dD+fT+Xr6FWZhFmZh" +
				"FmZhFmZplmZplmZplmZpVmZlVmZlVmZlVmZt1mZt1mZt1mZtts222TbbZttsm+2vpzFeHmO8Om/Ou/PhfDpfjzF/O+Yah8ahcWgcGsf8" +
				"mX8/xvr9NLQOrUPr0Dq0Dq1D61jfTyPc0Tw0D81D89A8NA/NI9xJd7QP7UP70D60D+1D+0h3yh0Gg8FgMBgMBoPBYDDKnXaHxWAxWAwW" +
				"g8VgMViMdme7s1/+HvvVeXPenQ/n0/lyvp/m+P2YbCabyWaymWwmm8lmju/H5DP5TD6Tz+Qz+Uw+k8+cP3f+PCajyWgymowmo8loMpqM" +
				"JqO5/jxNTjNe/pnx6rw5786H8+l8Oe6Fe6xmupfupXvpXrqX7qV7rGa6x2uWO+VOvT/Pcqfc4TTLnNXkMdvf+/ff86d7/3la2pf2pX1p" +
				"X9qX9qV9aV/a1/jzWPqX/qV/6V/6l/6lf+lf+pf+pX/pX/qX/qV/6V/6l/6lf+lf8fufpX/pX/qX/qV/6V/6l/6lf6V7+pf+pX/pX/qX" +
				"/qV/6V/6V7mjf+lf5Y7+pX+VOwwWg9Xmbd7m/fHv6s/nxWQxWTwWj+ARPIJH8AgewSN4BI/gETyCR/AIHsEjeASP4BE8gkfwCB7BI3gE" +
				"j+ARPIJH8AgewSN4BI/gETyCR/AIHsEjeASP4BE8gkfwCB7BI3gEj+ARPKLcYxJMgkkwCSbBJJgEk2AS7U6/PgeX4BL98Ve0O+0Om2AT" +
				"22ybMQpGySgZJaNklIySUTJKRskoGSWjZJSMklEySkbJKBklo2SUjJJRMkpGySgZJaNklIySUTJKRskoGSWjZJSMklEySkbJKBklo2SU" +
				"jJJRMkpGySgZJaNklIySUTJKRskoGSWjZJSMklEySkbZ7jBKRskoGeV+e879/l8ySkbFqBgVo2JUjIpRMSpGxagYFaNiVIyKUTEqRsWo" +
				"GBWjYlSMilExKkbFqBgVo2JUjIpRMSpGxagYFaNiVIyKUTEqRsWoGBWjYlSMilExKkbFqBgVn+JTfIpP8Sk+xaf4FJ/yf1Vsik35/RSb" +
				"4lJcikfxaB7No3k0j+bRPJpH82gezaN5NI/m0TyaR/NoHs2jeTSP5tE8mkfzaB7No3k0j+bRPJpFs2gWzaJZNItm0SyaRXNoDs2hOTSH" +
				"5tAcmkNzaAbNoBl0ffzb9fnc+lt/a22trbW1bq1b69a6tW6tW+vWurVurVvn1rl1bp1b59a5dW6de/7c+fPYOrfOrXPr3Dq3zq1z69w6" +
				"t87te7L1bD3bN2N79/bu7buwvXN75/YN2P3+vL13e+/2HdjevL35eO/x3uO9x3uP9x7vPd57vPV46/HW463HW4+3Hm8982f+/Tjeebzz" +
				"eOfxzuOdxzuPdx7vPN55vPHYDY7d4NgNjt3g2A2O3eDYDY73H28/doNjNzh2g2M3OHaDYzc4doOj62g6doNjNzh2g2M3OHaDYzc4doOj" +
				"92g9doNjNzh2g2M3OHaDYzc4doPD4NgNjt3g2A2O3eDYDY7d4NgNjt3gsLm6r+6r++q+uq/uq/vqvXqv3qv36r16r96r8+q8Oq/Oq/Pq" +
				"vDqvvqvv6rv6rr6r7+q7uq6uq+vqurqurqvr6rl6rp6r5+q5eq6ea++79r5r77v2vmvvu/a+a+/7H+FRcn0="],
			&"cape": [2000,
				"eNoV1VmO6yAQRmFFXlWMwRhj/NZTJjvT3f8u7peHI7U6iP9QVOFj/3U49t/4wS/+cMIZl8MxfHXH8I0f/OIPJ5xxwdWaGzbsuONxOA7X" +
				"7jjcsHX98evQH78Pff/V9f03fvz9iz+ccMYFV9ywYcf90Mvt5fZye7m93F5uH664wf5hxx0P6594HYKsICv0P/jFH04449IF5wrOFewf" +
				"7B/sH+wf7B/C5/crbtiw444HnnjhjX9dcM7gnME5w2DdYN1g3WDd8OqG8HUYwjd+8Is/nHDGBVfcDsPw1Q3DN37wiz+ccMYFV9ywWbvj" +
				"jgeeeOGNf4chbt0Qd9zxwBM84hv/uujc0bmjc0fnjs4dZUfZUXaUHYfP/04444Irbtiw444Hnnjh3cVofbQ+Wh+tj9ZziVwil8glcolc" +
				"Yvys55L+dYlP4pP4JD6JT3IPyT0k95DcQ3IPiWPimDgmjolj4pg4Jo6JYxo+6zbsuOOBJ154Qx6nxClxSpwSp8QpcUqcRn0z6ptR34z6" +
				"ZtQ3o74Z9c2ob0a+I9+R78h35DvyHfmO4fP7FTds2HHHA0+88IYcviPfke/Id+Q78h35jnxHviPfbHay2cm8Mq9sdrLZyWYnm51sdrLZ" +
				"yWYnm51sdrLZyWYnc8wcM8fMMXPMHDPHzDFzzBwzx2x2stnJZieHN/4dMp/MJ/PJfDKficfEY1KfSX0m9ZnUZ1KfSX0m9ZnUZ5I9yZ5k" +
				"T7In2VP4/H7FDRt23PHAEy+8IUd9JvWZ1GdSn0l9Jj4Tn4nPxGfiU+QVeUVekVfkFXlFXpFX5BV5Rf8U/VP0T9E/Rf8U/VP0T9E/RV4Z" +
				"Pus27LjjgSdeeEOe/in6p+ifon+K/in6p+ifon9mPjOfmc/MZ+Yzy55lz7Jn2fPw+d8JZ1xwxQ0bdtzxwBMvvLvZfM3mazZfs/mazdfM" +
				"ZeYyc5m5zFxmLnP8rOdivqr3p3p/qvenen+q96d6f6r3p3p/qvenen8qx8qxcqwcK8fKsXKsHCvHyrF6f6r3p3p/qvenen+q96d6f6r3" +
				"p3KqnCqnyqlyqpwqp8pp0T+L/ln0z6J/Fv2z6J9F/yz6Z1G/Rf0W9VvUb1G/xX0u7nMJn9+vuGHDjjseeOKFN+TwXfguarqo6aKmi5ou" +
				"arqoaTNXzVw1Po1PM1fNXDVz1cxVM1fNXDVz1cxVM1fNXDVz1bg1bo1b49a4NW6NW+PWuDVujVszV81cNXO1+tauvrWrrFXWKmuVtcpa" +
				"Za3Ovjr7av/V/qv9V/uv9l/tv7qr1V2tvrWrb+3qW7vaf3XW1VlXZ/0Pwmad4A=="],
			&"weapon": [204,
				"eNoNw7cRgDAQAMECnnKw+YeA8MggPP23wO3MprpIqistHT0DN8l05MSZkTsPybXnwJOXFGrY8eYjpTZs+fKTSuuk0oYtDTv2HDhy4syF" +
				"Ky0dPQM3Ru48ePLizYcvv+QHshYsjg=="],
		},
	},
}
