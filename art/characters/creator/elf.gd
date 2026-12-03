extends RefCounted

# Generated from build_meridian_pixels.py. Each part stores x, y, z and palette index.
const MODELS := {
	&"Fighter": {
		"rig": Vector3i(46, 5, 3),
		"palette": ["242731", "3e302e", "44454e", "485862", "5d4338", "7c8790", "88604a", "914d44", "9a786e", "a3adb0", "a68757", "b87754", "bcb4a2", "d0ad70", "d3ccb1", "d7b69a", "ead0ae"],
		"parts": {
			&"left_leg": [864,
				"eNoV0kuO4zAQREFA13JlktR6/t2273+TCS9qpQT4AtCjP65Hf7pf7rf74/66f+7Lfbune7n39Vi2y3bZLttlu2yX7bJdtst22W7bbbtt" +
				"t+223bbbdttu2217NBzbY3tsj+2xPbbH9tge22N7+377fvt++35/XaN/9I/+0T/6R//08+3bPd3Lva/RP/pH/+gf/aN/9I/+0T/6R//o" +
				"H/2jf/SP/tE/+kf/6B/9s231j/7RP/pH/+gf/aN/9I/+Oba37W3LMizDMizzsdy29/MKU5jCFKYwhSlMYUo/m5d7X2EKU5jCFKYwhSlM" +
				"YQpTmMIUpjCFKUxhClOYwhSmMIUpTGEKU5jCFKYwhSlMYQpTmMIUpjCFKUxhClP9a+UqV7nKVa5ylatc7Wf3cu+rXOUqV7nKVa5ylatc" +
				"5SpXucpVrnKVq1zlKle5ylWu+t/KVrayla1sZStb2cpWtrKVqUxlKlOZlqalaWlampam5e3l7eXt5e3l7f+4ma+Z"],
			&"left_boot": [992,
				"eNoV0kuOpEAQRMFZoL4UEZ6ZUP+q+59njMWTAIUvTGLP/LdnbXsOnbrproeeeumtj77bPqbcD/fD/XA/3A/3w/1wP9wP9+O6/237tJk2" +
				"02baTJtpM22mzbSZNtNm2kybZbNsls2yWTbLZtksm2WzbJbNsjncH+4P94f74/23H5+//eQ7fT99P8+tMrV06Hq/6a6HnnrprY+++m3F" +
				"XMzFXMzFXMzFXMzFXMzFXMzFXMzFXMzFXMzFXMzFXMzFXMzFXMzFXMzFXMzFXMzFXMzFXMzFXMy1bLiLu7iLu7iLu07fuYu7LvfN8+3Y" +
				"mr/5O9fzqZvueuipl9766Kvf1vzN3/zN3/zN3/zN3/zN3/zN3/zN3/zN3/zN3/zN3/zN3/zN3/zN3/zN3/zN3/zN3/zN3/zN3/zN3/zN" +
				"3/zN3/zN3/zN3/zN3/zN3/zxv4c/uZ5P3XTXQ0+99NZH3y3sYQ972MMe9rCHPexhD3vGdf/bwh72sIc97GEPe9jDHvawhz3sYQ972MMe" +
				"9rCHPexhD3vYwx7ucIc73OEOd/zv4Q53uP8Drai/uQ=="],
			&"left_arm": [832,
				"eNoVzkFu3EAMBMCTsMiPdtgcjaR8w0nstff/X0jpQGCoFtj13L+25/4y3+Zney77si/7sh/2w37YD/tpP+2n/bRf3tf3NuaXeZn7/bON" +
				"/e9j7P/Mp7dMx9Ax9jt7b2PJl3zJdQ6dQ+fQOZb8kB0y/UP/0D/0j0N2yk4Zy2AZLINlnLLLN6Zxmy7ffr9+FVuxFVux1f7nUXzFV3zF" +
				"V3zFV/udv7fiK77iK77iK77iK77iK77iK77iK77iK77iK77iK77iK7663L3k16eRsxZrsRZrWMMa1rCGNaxhDWtYwxrW7Hf+3rI+Hln+" +
				"Yw5zmMMc5jCHOcw55NzhDne4wx3ucOeUs4c97GEPe9jDHvawhz3sYQ972MPe7M3e7M3e3M3d3M3d3M3d+529t2Zu5mZu5mZu5mZu5mbu" +
				"wz/czd3czd3czd3czd3czd3czd3czd3czd2szdqszdqsk2fyTJ7JM3VP3VP31D31TD1Tz9Qz3Z3uTnenu9O96d5/2ye3GQ=="],
			&"left_forearm": [872,
				"eNoV001u6kAQRWE9CeTBE7tJgruqTWxLZpg/wNiQZP/LyMfgCNR1C90jup+m0+5pOuPSPE2zz+vuefrEF07N83TGBTOuWJyvu5fpHR/4" +
				"bF6mL5xwxgUzrliw4iZ33+2nN7w3++kDn/jCCeftfrpg9v2KBStuuDf7o/nxsm2nt6a139pv7bf22+nk/IzHfMbV2YIVN9yb9ijjN9rH" +
				"bxznbXldNuV1xQ13fONnU/r5X+mvWLDCvDfvzfvH/HdTBplBZpAZZAaZQWaQGWQGmVFmlBllRplRZrz/L6PMKMOj8Cg8Co/Co/AoPAqP" +
				"wqPwKDwKj8Kj8Cg8Co/Co/AIHsEjeASP4BE8gkfwCB7BI3gEj+AR/WP+uwkewSN4BI/gETyCR/AIHsEjeASP4BE8gkfwCB7BI3gEj+AR" +
				"PML/GTyCR/g/g0fwCB7BI3gEh+CQeqfeqWv2i88VzvrH2Td+Nqlj6piDmY6pY+qYOqY+qU+6V6lH6pF6pB6pR7qP6T6mHqlH6pF6pB6p" +
				"R3WHqztc7VQ71U61U+1UO9VOtVPtVHe4usOdt9F5G51sJ9vJdrKdbOdtdN7GwZs6eFMHs4M3dfCm/gApcbkv"],
			&"right_leg": [904,
				"eNoV0kuO4zAQREFAB7PIzNJuZvrjbvv+N5nQojbUA4sBaJ0fxzo/zZf5Ns9jLWfL2XK2nK3nsR9/zF/zz3yYT/Nlvs39/cf8mpd5H/vU" +
				"nlr3b/dv92/3b/fvU3tqT+2pXdqltXfbu+3d9u5779Iu7dIu7faOrd/6rd/6rd/6rd/6rd/6rY8mmmiiyfMIRzjCEY5whCOP+9uP+TUv" +
				"8z7CEY5whCMc4QhHOMIRjnCEIxzhCEc4whGOcIQjHOEIQxjCEIYwhCEMYQhDGMKQaKNlCUtYwpLbEm1+jzKVqUxlKlOZylSmPu7mZd5H" +
				"mcpUpjKVqUxlKlOZylSmMpWpTGUqU5nKVKYylalMZSpTmcpUpjKVqUxlKlOZylSmMpWpTGUqU5nKNP654Rqu4Rqu4Rqu4Rquedzdy7yP" +
				"4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rr/23AN13AN13AN13AN13AN17AMy7AMy7Bc3nJ5y+Utl7dc3nLZedl52XnZedn5" +
				"H83dvNw="],
			&"right_boot": [992,
				"eNoV0kuOpEAQRMFZoD4WZLpH/ev+5xmrxZMAhS9MYp/r3z73sc+oGt1010NPvfTW59jXkvvL/eX+cn+5v9xf7i/3l/vL/fW7/x572Syb" +
				"ZbNsls2yWTbLZtksm2WzbJbNttk222bbbJtts222zbbZNttm28R93Md93Of1t/P+2+Wr7/W9PXIubUW/99FNdz301EtvffQ9whzmMIc5" +
				"zGEOc5jDHOYwhznMYQ5zmMMc5jCHOcxhDnOYwxzmMIc5zGEOc5jDHOYwhznMYc624Q53uMMd7nCnvnOHOz/3eJ4c5S9/z99zNbrproee" +
				"eumtj75H+ctf/vKXv/zlL3/5y1/+8pe//OUvf/nLX/7yl7/85S9/+ctf/vKXv/zlL3/5y1/+8pe//OUvf/nLX/7yl7/85S9/+ctf/vG/" +
				"D/+cv+dqdNNdDz310lufY9iHfdiHfdiHfdiHfdiHfdjn+t1/j2Ef9mEf9mEf9mEf9mEf9mEf9mEf9mEf9mEf9mEf9mEf9mEf9mEf7uEe" +
				"7uEe7uEe//twD/dw/wf87cWJ"],
			&"right_arm": [832,
				"eNoVzsttHEEMBNDTYOGgPD8W2UlYtrTS5p+C3x4IDKeIrnfvX9u9P823+dnuw37YD/thP+2n/bSf9st+2S/7Zb99399b/f4yT/P+/tlq" +
				"//uo/Z/59C3TUTpqf2evrY6PRx1uDjeHG72lt/SW3jrcnG5ON6eb0w1LsRRLsdTp5pJf8kvOVmzFVmx1yW//GOttvP2r56+whjWsYc3+" +
				"8QhveMMb3vCGN/s7f205/jzCHOYwhznMYQ5zmMMc3vCGN7zhDW94wxve8IY3vOENb3jDm1t+y+9PI2cPe9jD3uzN3uzN3uzN3uzN3uzN" +
				"3uy9v/PX1szN3MzN3MzN3MzN3LzN27zN27zN27zN2qzN2qzN2qzN2qzN2qzN2qzN2qzNOqzDOqzDOpzDOZzDOZzDOfs7e23DOZzDOZzD" +
				"OZzDOZzDOZzDOZzDOZzDOZzDOZzDOZzDOZzDNmzDNmzDtvQv/Uv/0r/0LX1L39K3dCwdS8fSsby7vLu8u7y7vLe89x/scr8p"],
			&"right_forearm": [400,
				"eNoV0FtqxDAQBEAW9JdDrSQ8PTdIvM/7HyPlj8ZY3ahAx/05jvtrHPPvdszT9yHO5nX2ls84lm6dolu6pVu6pdv+92vU/ZSHPOX6f8tn" +
				"1Py9lbtrnvIQvbvL3TWv/jtq2TCKUcuGUYxiFKOWzbbZNttm23Brv35q2+zPCD/88MMPP/zwww8//PDDDz/z6r8j/PDDDz/88MMPP/zw" +
				"ww8//PDDDz/85ja3We0d2zs2q+d19hYbRjPaOzajGc1oRruv3fcPdg5Y1A=="],
			&"torso": [2656,
				"eNoV1ltOW0kUQFG1wHKiiBHhOq8yI+juhDeYdOY/hV7+KGFdV11z1sbG9/FyvI/X430+He/n9eZ+3g73+3I4rZ9/ndYv6/l4Wi/Wq/Vm" +
				"vVsfx1M8Wk+W593j5B6n8Hy67l6ndD1dT9fLtXKtXCvXyrV2rV1r19q1vl5zfrzueN15PJzm6eY0nh/Pj+fn+rzXH68/n4fTtnfbu589" +
				"frFeb077zc9368Pjy91a/x6XWZZZ1nr0+Ml6tl6sV+vNerc+rM/jMtcy1zLXMtcy1zLXCnvCnrDHjMuMy4zLjMuMK+1Je9KetMfMy8zL" +
				"zMvMy8yr7Cl7yp6yh8FisBgsBovBYrDanran7eGxeCwea55u1zxb9vJYPBaPxWPNde/lsJgsJms/3Swui8visrgsLovL2p+HdX66i/XP" +
				"MfgEn+ATfIJP8Ak+wSf4BJ/gE3xiXY7BKBgFo2AUjIJRMApGwSjiuu/rGKyCVbAKVsEqWAWrYBWsIu3Nr2+Rv63/vgW7YBfsgl2wC3bB" +
				"LtgFuyhnyplyppxhGSyDZbAMlsEyWAbLYBntTDvTzvT1zJ9vMeZnHIxj3GPcw99czMttzKvlHoyDcTCOcY/5ugnOwTn24yFYB+tgHayD" +
				"dbAO1sE6vJ+SdbJO1sk6WSfrZJ2sk3WyTtbJOlkn64y/LWfD2XA2nOWf/JN/8k/+yT/5J//kn3E9+2X9PmY6n86n8+m8JqlJapKapCap" +
				"SWqSmqQmqUlqkpqkJlnuUe5R7lHuoVFqlBqlRqlRapQapUapUWqUGqVGqVG2e7R7tHu0e2iWmqVmqVlqlpqlZqlZapaapWapWWqWeqVe" +
				"qVfqlXqlXuk9kd4TOW+3Oe+W83qlXqlX6pV65X78nnrlfvbzxXr1+M3Pd+vD408/L99Lr9Kr9Cq9Sq/Sq/QqvUqv0qv0Kr1Kr9Kr9Cq9" +
				"Sq/Sq/QqvUqv0qv0Kr1Kr9Kr9Cq9Kq5nv6zfx9Kr9Cq9Sq/Sq/QqvUqv0qv0Kr1Kr9Kr9Cq9Sq/Sq/QqvUqv0qv0Kr1Kr9Kr9Cq9Sq/S" +
				"q/QqvUqv0qv0Kr1Kr9Kr9Cq9Sq/Sq/QqvUqv0qv0Kr1Kr9Kr9Cq9Sq/Sq/QqvUqv0qvm5UfpVd5f5f1V83Fb82k5r1fpVXqVXqVX6VV6" +
				"lV6lV+lVepVede11/nlX5193rVvr1rq1bq1b69a6tW6tW+vWurVurVvr1hq1Rq1Ra9QatUatUWvUGnVc930dW4/Wo/VoPVqP1qP1aD1a" +
				"j9aj9Wg9Wo/m3/ybf/Nv/s2/+Tf/5t/8m3/zb/7Nu3k37+bdvJt3827ezbt5N+/m3X098+dbM2/mzbyZN/Nm3t4jzbyZ97z/aO+R9h7p" +
				"udw282bezJt5M2/mzbyZN/Nm3sybeTNv5s18eA/v4T28h/fwHt7De3gP7+E9vIf1sB7Ww3pYD+thPayH9TAexsN4GA/jYTyMh/EwHqbD" +
				"dJgO02E6TIfpMB2mw3AYDsNhOAyH4TAchsNwWA2r8T92WA2rYTWshtX4+xxWM9e9l8NwGk7DaHzuj8/9YTQ+98fn/jAan/ubyWayWWwW" +
				"m8VmsVlsFpvD5rA5bA6bw+awzb7Nvs2+zb7Nvs26zbrNus26zbrNts22zbbNtvt6zXnzbPNs82zfobZ5tnm2efZcn/f65tm+Q22zbLPs" +
				"/XS3zbLNss2yzbLNss1y9rud/W5nv9PZd8Sz74hn//fO/q+dz5e7B2cenHlw5sGZB2cezP/g+f8BDPpJcw=="],
			&"head": [1420,
				"eNoV1Et2q0gQRdFqqvEW1HgsMuMDaCb1bCFp/t3abuQyEBE3zrENX3GtX/Fy3utXuk7X6bpcl+t6r/d4Opfzctyne713vXe993Jf1+2u" +
				"/65/m9eyzdeyxc+6md3MbmY3s1t6Zn4zv5nfzG/lmYzNzk3GJmOM1zLG2/ksY36vY/44T+dyrzbVplr8XUeo2zXsGnYNu0aoh3qqp7q9" +
				"w95h77B3pHqql5r9o563Yf+wf5RafZY5vtc5fpynczkvz96O2vy7TlwT18Q1pzquiWvimvHfOrFNbBPbxDaxzdCDbWKbqQffxDfxTXwT" +
				"30w9+Ca+WeoYJ8bpdzQxzlLHOH8ZW63VWq2vP7Nft9nvJbAH9sAe2AN7jN/nnyWwB/bAHtgDe2AP7IE9sAf2wB7YA3tgD+yBPbAH9sAe" +
				"2AN7YA/sgT2wB/YoPfgDf+AP/IE/8Af+wB+t3t+34BAcoq9/ol9+qu+e7c81uSSXHL/Xl/NakktySS7JJbkkl+SSXJJLckkuySW5JJfk" +
				"klySS3JJLskluSSX5JJckktySS7JJbkkl+SSXJJLckkuySW5JJfkklySS7Y6l+SS+88t9+e/xaW4FJfiUlyKS3EpLsWluBSX4lJciktx" +
				"KS7FpbgUl+JSXIpLcSkuxaW4FJfiUlyKS3EpLsWleBSP4lE8ikfxKB7Fo/xPFYfiUP4exaE4NNYevz8/S+NsnI2zcTbOxtk4G2NjbIyN" +
				"sTE2xsbYGBtf42t8ja/xNb7G1/gaW2NrbF3Xn67XrbE1tt37v9u1y95l77J37/sue5e3y9vl7d7xXcbuvd757d7rvc31ZzlkHDIOGYeM" +
				"Q8Yh4/B9OmQcMg4Zh4zD9+mQc2A55BxyDt+n09xp7jR3mjvNnGZOM6eZU//pm3jqP/U/9D70PvQ+9D30PfQ9ZD70PPT8D8X+V0c="],
			&"weapon": [148,
				"eNodzEsSQDAQANGNLORcw1Dlnwj54P630CzesruR1ba/zbTi4LEj4MCJiISMggu3URkqlRETZixYrfJScbWKx46AAyciEjIKLnyvp+5o" +
				"e7y1xCFy"],
		},
	},
	&"Rogue": {
		"rig": Vector3i(46, 5, 3),
		"palette": ["242731", "283b4b", "3e302e", "405969", "444258", "5d4338", "78888c", "7c8790", "88604a", "9a786e", "a68757", "bcb4a2", "d0ad70", "d7b69a", "ead0ae"],
		"parts": {
			&"left_leg": [864,
				"eNoV0kuO4zAQRMGNbuXKJKn1/Ltt3/8mE17USgnwBaBHf1yP/nS/3G/3x/11/9yX+3ZP93Lv67Fsl+2yXbbLdtku22W7bJftst2223bb" +
				"btttu2237bbdttv2aDi2x/bYHttje2yP7bE9tsf29v32/fb99v3+ukb/6B/9o3/0j/7p59u3e7qXe1+jf/SP/tE/+kf/6B/9o3/0j/7R" +
				"P/pH/+gf/aN/9I/+0T/6Z9vqH/2jf/SP/tE/+kf/6B/9c2xv29uWZViGZVjmY7lt7+cVpjCFKUxhClOYwpR+Ni/3vsIUpjCFKUxhClOY" +
				"whSmMIUpTGEKU5jCFKYwhSlMYQpTmMIUpjCFKUxhClOYwhSmMIUpTGEKU5jCFKb618pVrnKVq1zlKle52s/u5d5XucpVrnKVq1zlKle5" +
				"ylWucpWrXOUqV7nKVa5ylatc9b+VrWxlK1vZyla2spWtbGUrU5nKVKYyLU1L09K0NC1Ny9vL28vby9vL2/8BkBaxSQ=="],
			&"left_boot": [992,
				"eNoV0kuOpEAQRMHZIPWdiPDMhPpX3f88YyyeBCh8YRJ75r89a9tz6NRNdz301EtvffTd9jHlfrgf7of74X64H+6H++F+uB/X/W/bp820" +
				"mTbTZtpMm2kzbabNtJk202baLJtls2yWzbJZNstm2SybZbNsls3h/nB/uD/cH++//fj87Sff6fvp+3lulamlQ9f7TXc99NRLb3301W8r" +
				"5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mKuZcNd3MVd3MVd3HX6zl3cdblvnm/H" +
				"1vzN37meT91010NPvfTWR1/9tuZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv" +
				"/uZv/uZv/uZv/uZv/uZv/uaP/z38yfV86qa7Hnrqpbc++m5hD3vYwx72sIc97GEPe9gzrvvfFvawhz3sYQ972MMe9rCHPexhD3vYwx72" +
				"sIc97GEPe9jDHvZwhzvc4Q53uON/D3e4w/0fkdLAtQ=="],
			&"left_arm": [432,
				"eNoVzruRw0AMBFFjoyIGxV0yjjv9qPxj0KMBp1E13dv+GNv+dC/3dp+xTWxiE5vYvNk1toUtbGELW9iBHdiBHZ9R+797uKd7ube7+TXK" +
				"btktu2W37Na8+XeU7bJdtst22a6F2y/7Zb/u/QM/7Zz4iZ/4+RnhDW94wxve7De/Ruaf8+cPf/jDH/7M+/8dWX4aoiEaoiEaoiGHn47o" +
				"iI7oiI7oiI7oiI7oaA2toTW0htbQ3M3d3M3d3D1vfo1eftzN3dzN3dzN3bzN27zN27w/8d1dfw=="],
			&"left_forearm": [392,
				"eNoVzklqxDAUBFAIOIE+UVR/0ZLwNmNDYqeH+x8jz4vCoF+43ut6ObXztrTzLn9ylZvcl9Z/nlr/lU12ce/u3b0f98fShs7QGTpDZ+gM" +
				"naEzdIbO1Jk6U2fqTJ15fW5TZ+qsby9tfZcP+ZQv+ZbLKWxhC1vYwha2sIUtbGELW9jCln7cH0vYwha2sIUtbGELW9jCFrawhS1sYQtb" +
				"2MIWtrCFLWxhC1sxFVNxVN98d/HWj7eb3JeyX/ZruNkv+2W/7JetslX+9Q9l2lKw"],
			&"right_leg": [904,
				"eNoV0juS4zAQREGH5xKBqqa3u/PRjHT/m2zSaAd8gUZGcJ0fxzo/zZf5Ns9jLWfL2XK2nK3nsR9/zF/zz3yYT/Nlvs39/cf8mpd5H/vU" +
				"nlr3b/dv92/3b/fvU3tqT+2pXdqltXfbu+3d9u5779Iu7dIu7faOrd/6rd/6rd/6rd/6rd/6rY8mmmiiyfMIRzjCEY5whCOP+9uP+TUv" +
				"8z7CEY5whCMc4QhHOMIRjnCEIxzhCEc4whGOcIQjHOEIQxjCEIYwhCEMYQhDGMKQaKNlCUtYwpLbEm1+jzKVqUxlKlOZylSmPu7mZd5H" +
				"mcpUpjKVqUxlKlOZylSmMpWpTGUqU5nKVKYylalMZSpTmcpUpjKVqUxlKlOZylSmMpWpTGUqU5nKNP654Rqu4Rqu4Rqu4Rquedzdy7yP" +
				"4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rr/23AN13AN13AN13AN13AN17AMy7AMy7Bc3nJ5y+Utl7dc3nLZedl52XnZedn5" +
				"H+pWvqA="],
			&"right_boot": [992,
				"eNoV0kuOpEAQRMHZIPWpINM96l/3P89YLZ4EKHxhEvtc//a5j31G1eimux566qW3Pse+ltxf7i/3l/vL/eX+cn+5v9xf7q/f/ffYy2bZ" +
				"LJtls2yWzbJZNstm2SybZbNsts222TbbZttsm22zbbbNttk22ybu4z7u4z6vv5333y5ffa/v7ZFzaSv6vY9uuuuhp15666PvEeYwhznM" +
				"YQ5zmMMc5jCHOcxhDnOYwxzmMIc5zGEOc5jDHOYwhznMYQ5zmMMc5jCHOcxhDnO2DXe4wx3ucIc79Z073Pm5x/PkKH/5e/6eq9FNdz30" +
				"1EtvffQ9yl/+8pe//OUvf/nLX/7yl7/85S9/+ctf/vKXv/zlL3/5y1/+8pe//OUvf/nLX/7yl7/85S9/+ctf/vKXv/zlL3/5y1/+8o//" +
				"ffjn/D1Xo5vueuipl976HMM+7MM+7MM+7MM+7MM+7MM+1+/+ewz7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7cA/3" +
				"cA/3cA/3+N+He7iH+z/hF8aF"],
			&"right_arm": [432,
				"eNoVzruBhEAMREFj8mIGUCuK2y+bfwxXGHJeG6Vze45ze7m3+7jvOOfD6VOf+tTn3a9xLtuyLduyLduyLduu7/qu7/r+HbU93NO93Nt9" +
				"3N2vUfPP2VnFKlaxilXz3n+jWMUqVrGKVaxaNl7xile8ur3dduiHfuiHfnxH/BF/xB/xR/yR7e7XCD/88MMPP/PuvxF22GGHHXbY4YYb" +
				"brjhhhtuuOGG28xmNrOZzWxe85rXvJ53u0azmtWsZjWrOc1pTnP+AWd5Yac="],
			&"right_forearm": [464,
				"eNoV0VlqxDAQBFAIOIG51FjCXf2VdSCZ/f7HyPNHYaxuVA+0Ha/Ldrwt2/r3sq1n34s4W/ezuzyWbZiNs5gNs2E2zIbZ9D/9b6dDHc9L" +
				"HS9ylZvc5bHU+vtS7q/1LBcxd3+5v9Z9/lxq2NFTemrY0VN6Sk/pqWFn2pl2pp1pR3fN22tNO9PO9v5W24d8ypd8y4+cDmELW9jCFraw" +
				"hS1sYQtb2MIWtqz7/LmELWxhC1vYwha2sIUtbGELW9jCFrawhS1sYQtb2MIWtrA1UzM1R3uD9gbN0et+dpfH0vpbf3uD1t/6W3/rb12t" +
				"q931D7OgZ0A="],
			&"torso": [2192,
				"eNoV1W1OW0kQRmEpV0RCmh2Frq9mBzOTAAYbnMn+tzDP/fFKvkVXu+qci/wjLsePeD9+5OvxtH5+e1q/5M3ny/EUL6IenuN8fpeP4ynV" +
				"z/OpnuqpXmqlVmqlVmqt1mqt1mp91vSP7xnfM+qjPupz1q9yO562v+9f39b691hmWuZY5ljmWOZY5ljmWHGVm3zKl9yPZbZltmW2ZbZl" +
				"tpXOprPpbDqbzqazZl5mXmZeZl5mXuVsOVvOlrPlbDlrl2WXZZdll2WXZZfVzraz7Ww7287ab9lvzevDmjdx3o7LjsuOy45rnLfnsmes" +
				"f46wa9g11vn84vOrvMnlCPuH/cP+Eefzu3zIVW7yKV9yP8L+Yf+wf9g/7B/2D/uH/cP+Yf/I+2Pkb/nvMXAIHAKHwCFwCBwCh8AhcAgc" +
				"ovSUntKDR+AReAQegUfgEXgEHoFH4BGtp/X02fPnMcae+AQ+Me4Yd3gPYi4PMe/iDowCo8Aoxh04BU6JU+KUOOU6n198fpU3uci7fMhV" +
				"bvIpX0fG36I39Ibe0ItpYpqYJqaJaWKamCamiWnG2XuX30em/tSf+lM/zolz4pw4J86Jc+KcOCfOiXPinDgnzlnuKHeUO8oduCfuiXvi" +
				"nrgn7ol74p64J+6Je+KeuGe7o93R7mh38JA8JA/JQ/KQPCQPyUPykDwkD8lD8pAcJAfJQXKQHCQH6T1N72nOx0POVfRzkBwkB8lBcVAc" +
				"FAe1zucXn1/lTS7yLh9ylZt8ytdRHBQHxUFxUBwUB8VBcVAcFAfFQXFQHBQHFWfvXX4fxUFxUBwUB8VBcVAcFAfFQXFQHBQHxUFxUBwU" +
				"B8VBcVAcFAfFQXFQHBQHxUFxUBwUB8VBcVAcFAfFQXFQHBQHxUFxUBwUB8VBcVAcFAfFQXFQHBQHxUFxUBwUB8VBcVAcFAfFQc3le3FQ" +
				"/g/K/0HN7aHmU/RzUKeD559/1fOvv5qL5qK5aC6ai+aiuWgumovmorloLpqL5qJxb9wb98a9cW/cG/fGvXHvOM/dj8a4MW6MG+PGuDFu" +
				"jBvjxrgxbowb48a4MW1MG9PGtDFtTBvTxrQxbUwb08a0MW0MG8PGsDFsDBvDxrAxbAwbw8awMew+e/48No6NY+PYODaOjWN7lxvHxrHn" +
				"+r29y+1d7vl6aBwbx8axcRwMB8PBcDAcDAfDwXCwGqwGq4nz+V0+5Co3+ZQvuR+D1WA1WA1Wg9VgNVgNVoPVYDV+ewajwWgwGowGo8Fo" +
				"MBqMBqPBaPz2DDaDzWAz2Aw2g81gM9gMNoPN+O0ZLAaLwWFwGBwGh8FhvE+Dw+AwGAwG297bjtuO247bjtuO247bPts+2z7bPts+29zb" +
				"3Nvc29zb3Nt823zbfNt8u8+afrNss2xzbHNsc+w561e5HdsM2wzPvvPZdz77rv8BjrXcBw=="],
			&"head": [2864,
				"eNoV1suKXLkSQNGbFDSYxveDbEnxkFR/YtfT/v9hrxoIDoQme+VJTvyI9+8/4sP5/P4jPafn9Fyey3N9fv85fz9+zhfn1Xlz3p0P5/Px" +
				"c/1++rlenFfnzXl3PpzPp59hFmZhFmZhFmZhlmZplmZplmZplmZlVmZlVmZlVmZl1mZt1mZt1mZt1mbbbJtts222zbbZ/nwa4/djjBfn" +
				"1Xlz3p0P5/Mx5i/HXOPQODQOjUPjmF/zP4+xfj0NrUPr0Dq0Dq1D69A61p+nEe5oHpqH5qF5aB6ah+YR7qQ72of2oX1oH9qH9qF9pDvl" +
				"DoPBYDAYDAaDwWAwGOVOu8NisBgsBovBYrAYLEa7s93Zv/8Z+8V5dd6cd+fD+XT+PM3x6zHZTDaTzWQz2Uw2k80cfx6Tz+Qz+Uw+k8/k" +
				"M/lMPnN+3fn7mIwmo8loMpqMJqPJaDKajOb6+zQ5zfj9fcaL8+q8Oe/Oh/PpuBfusZrpXrqX7qV73tHpHZ3e0clqpnu8ZrlT7tTbt+nd" +
				"nd7dyWmWOavJY7bn/euf+dW9/z4t7Uv70r60L+1L+9K+tC/ta/x9LP1L/9K/9C/9S//Sv/Qv/Uv/0r/0L/1L/9K/9C/9S//Sv/Sv+PV9" +
				"6V/6l/6lf+lf+pf+pX/pX+me/qV/6V/6l/6lf+lf+pf+Ve7oX/pXuaN/6V/+u4vBYrDavM3bvN//Xf3xbTFZTBaPxSN4BI/gETyCR/AI" +
				"HsEjeASP4BE8gkfwCB7BI3gEj+ARPIJH8AgewSN4BI/gETyCR/AIHsEjeASP4BE8gkfwCB7BI3gEj+ARPIJH8AgewSN4BI8o95gEk2AS" +
				"TIJJMAkmwSSYRLvTL9+CS3CJfv9ftDvtDptgE9tsmzEKRskoGSWjZJSMklEySkbJKBklo2SUjJJRMkpGySgZJaNklIySUTJKRskoGSWj" +
				"ZJSMklEySkbJKBklo2SUjJJRMkpGySgZJaNklIySUTJKRskoGSWjZJSMklEySkbJKBklo2SUjJJRMkpG2e4wSkbJKBnlfv2W++3/ySgZ" +
				"FaNiVIyKUTEqRsWoGBWjYlSMilExKkbFqBgVo2JUjIpRMSpGxagYFaNiVIyKUTEqRsWoGBWjYlSMilExKkbFqBgVo2JUjIpRMSpGxagY" +
				"FaNiVHyKT/EpPsWn+BSf4lN8yv+q2BSb8v4Um+JSXIpH8WgezaN5NI/m0TyaR/NoHs2jeTSP5tE8mkfzaB7No3k0j+bRPJpH82gezaN5" +
				"NI/m0TyaRbNoFs2iWTSLZtEsmkVzaA7NoTk0h+bQHJpDc2gGzaAZdL3/2/XxrfW3/tbaWltra91at9atdWvdWrfWrXVr3Vq3zq1z69w6" +
				"t86tc+vcOvf8uvP3sXVunVvn1rl1bp1b59a5dW6d2/dka9wat8atcevb+rZvyNa2tW1tW9vWtXVt342ta/tmbL/t9ttuXVvX9s3Y2ra2" +
				"7Zux9W19R9vRdrQdbUfb0Xa0HV1H19F1dB1dR9fRdebX/M/jaDqajqaj6Wg6mo6mo+loOnqOPeLYI4494tgjjj3i2COOPeJoO7qOPeLY" +
				"I4494tgjjj3i2COOPeJoPPqOPeLYI4494tgjjj3i2COOPeJoPTqPPeLYI4494tgjjj3i2COOPeIwOPaIY4849ohjjzj2iGOPOPaIY484" +
				"bK7uq/vqvrqv7qv76r56r96r9+q9eq/eq/fqvDqvzqvz6rw6r86r7+q7+q6+q+/qu/qurqvr6rq6rq6r6+q6eq6eq+fquXqunqvn2hGv" +
				"HfHaEa8d8doRrx3x2hGfvTvP3p1n/49n78qzd+XZ/+DZu/Hs3Xj2v/8Ps4uZSA=="],
			&"cape": [2240,
				"eNoV1kmS4yAURdFweFUWAgFCaJq9+7b2v4c6HtxJJRX/8vQf4d3wsdkNn/jCN37wiz/sccBxswsf2134xBe+8YNf/GGPA444OXvGBVfc" +
				"cN/sxtN2N55x2Q67j82w+8QXvjfD8LEdhk984Rs//u0Xf9jjgCNOOOOCK26bgcfAY+Ax8Bh4DDyGcMIZ5oUrbrg7/8BzE8wMZgYzg5lh" +
				"+MEv/rDHAcdtcO/g3sG9g3sH84J5wbxgXjAvhPe5E8644Iob7njgiRf+bYMcghyCHMLo3Ojc6Nzo3PjcjuFjM4ZPfOEbP/jFH/Y44IgT" +
				"zptx/NiO4ye+8I0f/OIPexxwxAlnXPyfK26444EnXvi3GeNlO8YrbrjjAV7xhX/bKI8ojyiPKI8ojyiPKI/IJXKJXCKXyCVyieP7b3sc" +
				"cMQJZ1xwxQ13PPDEaxuj89H56Hx0PjrPLXKL3CK3yC1yi/F9nlv6t038Er/EL/FL/BK/xC/5Xsn3Sr5X8r2S75U4J86Jc+KcOCfOiXPi" +
				"nDgnzolzGt/nL7jihjseeOIF8zkmjolj4pg4Jo6JY+I42bvJ3k32brJ3k72b7N1k7yZ7N9m7yd5N7jG5x+Qek3tM7jG5x+Qek3tM7jGF" +
				"97kTzrjgihvueOCJF8zlP/Gf+E/8J/4T/4n/xH/iP/HPupl1M+tm1s3MN/PNfDPfrJtZN7NuZt3Mupl1M+tm1s2sm1k3s25mzplz5pw5" +
				"Z86Zc+acOWfOmXPmnHUz62bWzRxe+LfJ/DK/zC/zy/wKn8Kn8Cl8ivyK/Ir8ivyK/Ir8ivyK/Ir8ivwKl8KlcClcCpcS3udOOOOCK264" +
				"44EnXjBXfkV+RX5FfkV+hV/hV/gVfoVfNbeaW82t5lZzq7nV3GpuNbeaW82t5lb7V+1ftX/V/lX7V+1ftX/V/lX7V+1fNb+O7/MXXHHD" +
				"HQ888YL59q/av2r/qv2r9q/av2r/qv2b+c38Zn4zv5nfzG/mN3OZucxcZi4zl5nLPL7/tscBR5xwxgVX3HDHA0+8trP+zvo76++sv7P+" +
				"ztxmbjO3mdvMbeY2x/d5bvrbvH/N+9e8f83717x/zfvXvH/N+9e8f83717x/zfvXODfOjXPj3Dg3zo1z49w4N86Nc+PcvH/N+9e8f837" +
				"17x/zfvXvH/N+9c4No6NY+PYODaOjWPjuNi/xf4t9m+xf4v9W+zfYv8W+7fYv8X+LXJe5LzIeZHzIudFzoucF3uw2IMlvM+dcMYFV9xw" +
				"xwNPvGAu/4X/IvNF5ovMF5kvMl9k3vW2623X2663nWfn2Xl2nl1vu952ve162/W2623X2663XW+73na97Vw71861c+1cO9fOtXPtXDvX" +
				"zrXrbdfbrrer3xKr3xKr3xKr3xKrmauZq5mrmauZq5mrbFbZrLJZZbOat5q3mreat5q3mrf6xqtvvPotsfotsfotsZq3ymKVxSqL/9lC" +
				"1eg="],
		},
	},
	&"Wizard": {
		"rig": Vector3i(46, 5, 3),
		"palette": ["242731", "323c5a", "3e302e", "3f314d", "465478", "5d4338", "6e5d47", "778dab", "7da6a6", "88604a", "8acbc0", "9a786e", "a68757", "b8a685", "bcb4a2", "d0ad70", "d3ccb1", "d7b69a", "d7f0cc", "ead0ae"],
		"parts": {
			&"left_leg": [864,
				"eNoV0kuO4zAQRMGFjuXKJKn1/Ltt3/8mE17USgnwBaBHf1yP/nS/3G/3x/11/9yX+3ZP93Lv67Fsl+2yXbbLdtku22W7bJftst2223bb" +
				"btttu2237bbdttv2aDi2x/bYHttje2yP7bE9tsf29v32/fb99v3+ukb/6B/9o3/0j/7p59u3e7qXe1+jf/SP/tE/+kf/6B/9o3/0j/7R" +
				"P/pH/+gf/aN/9I/+0T/6Z9vqH/2jf/SP/tE/+kf/6B/9c2xv29uWZViGZVjmY7lt7+cVpjCFKUxhClOYwpR+Ni/3vsIUpjCFKUxhClOY" +
				"whSmMIUpTGEKU5jCFKYwhSlMYQpTmMIUpjCFKUxhClOYwhSmMIUpTGEKU5jCFKb618pVrnKVq1zlKle52s/u5d5XucpVrnKVq1zlKle5" +
				"ylWucpWrXOUqV7nKVa5ylatc9b+VrWxlK1vZyla2spWtbGUrU5nKVKYyLU1L09K0NC1Ny9vL28vby9vL2/8BJF+wcQ=="],
			&"left_boot": [992,
				"eNoV0juupEAQRNFxMN6ayIyqgv537389czCuBCjDOBJ75r89a9tz6NRNdz301EtvffTd9jHlfrgf7of74X64H+6H++F+uB/X/W/bp820" +
				"mTbTZtpMm2kzbabNtJk202baLJtls2yWzbJZNstm2SybZbNsls3h/nB/uD/cH++//fj87Sff6fvp+3lulamlQ9f7TXc99NRLb3301W8r" +
				"5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mKuZcNd3MVd3MVd3HX6zl3cdblvnm/H" +
				"1vzN37meT91010NPvfTWR1/9tuZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv" +
				"/uZv/uZv/uZv/uZv/uZv/uaP/z38yfV86qa7Hnrqpbc++m5hD3vYwx72sIc97GEPe9gzrvvfFvawhz3sYQ972MMe9rCHPexhD3vYwx72" +
				"sIc97GEPe9jDHvZwhzvc4Q53uON/D3e4w/0fnirAvQ=="],
			&"left_arm": [432,
				"eNoVzsttxEAMBNHLABuT2IRmpDhs70ebfwx+OvBSBLpq2//Gtj/dy73dZ2wTm9jEJjZvdo1tYQtb2MIWdmAHdmDHZ9T+6/7c073c2938" +
				"GmW37Jbdslt2a978O8p22S7bZbts18Ltl/2yX/f+gZ92zuejTvzEz88Ib3jDG97wZr/5NTJ/nD9/+MMf/vBn3v/vyPLTEA3REA3REA05" +
				"/HRER3RER3RER3RER3RER2toDa2hNbSG5m7u5m7u5u5582v08uNu7uZu7uZu7ubt4/lo3uZt3n9Q7V30"],
			&"left_forearm": [784,
				"eNoV0ktO3FAQBdCRFSYIZTX96pYlbNPtMfQngfDZ/zJyenCFVK5XukfN4eVtOryc5SLX6XB8FbOj2dHseJ/dpsPJ/GR+Mj+Zn8xPt2m8" +
				"vMqbnOUiVzF3Z7gz3BnuDHeGO8Od4c5wZ7gz3Bn3O/v5aeyXx7Ff5fZUz+9TPX/IP/mUL/meavnzu5a/8i4f4vvi++L7cv/+M9VqZ7Wz" +
				"2lntrHZWO6ud1c5qZ7Oz2dnsbHY2O9vnr9rsbHa4iqu4iqu4iqu4iqu4iqu4iqu4iqu4iqu4iqt2s/38UPtFrnJ7CFvYwha2sIUtbGEL" +
				"W9jCFrawZbl//5nCFrawhS1sYQtb2MIWtrCFLWxhC1vYwha2sIUtbGELW9jCFrawhS1sYQtb2MIWtrCFLfv5MX63+N2y3x6bqZmao5d3" +
				"fz/EbLnPvuR7av1b/15907/1b/1b/9a1dW0dW8fWsXVsHVvH1rF1bB1bx9axdWwdW8fWsXVsHVvH9n/V+rV+7f9q9nb2dvZ29nb2ZvZm" +
				"9mb25j9Y86Zf"],
			&"right_leg": [904,
				"eNoV0juS4zAQREGD9xKBqqa3u/PRjHT/m2zSaAd8gUZGcJ0fxzo/zZf5Ns9jLWfL2XK2nK3nsR9/zF/zz3yYT/Nlvs39/cf8mpd5H/vU" +
				"nlr3b/dv92/3b/fvU3tqT+2pXdqltXfbu+3d9u5779Iu7dIu7faOrd/6rd/6rd/6rd/6rd/6rY8mmmiiyfMIRzjCEY5whCOP+9uP+TUv" +
				"8z7CEY5whCMc4QhHOMIRjnCEIxzhCEc4whGOcIQjHOEIQxjCEIYwhCEMYQhDGMKQaKNlCUtYwpLbEm1+jzKVqUxlKlOZylSmPu7mZd5H" +
				"mcpUpjKVqUxlKlOZylSmMpWpTGUqU5nKVKYylalMZSpTmcpUpjKVqUxlKlOZylSmMpWpTGUqU5nKNP654Rqu4Rqu4Rqu4Rquedzdy7yP" +
				"4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rr/23AN13AN13AN13AN13AN17AMy7AMy7Bc3nJ5y+Utl7dc3nLZedl52XnZedn5" +
				"H1whvb4="],
			&"right_boot": [992,
				"eNoV0juupFAQRMFxMN6m4N7M6n/vfz0TbRwJUKUREvtc//a5j31G1eimux566qW3Pse+ltxf7i/3l/vL/eX+cn+5v9xf7q/f/ffYy2bZ" +
				"LJtls2yWzbJZNstm2SybZbNsts222TbbZttsm22zbbbNttk22ybu4z7u4z6vv5333y5ffa/v7ZFzaSv6vY9uuuuhp15666PvEeYwhznM" +
				"YQ5zmMMc5jCHOcxhDnOYwxzmMIc5zGEOc5jDHOYwhznMYQ5zmMMc5jCHOcxhDnO2DXe4wx3ucIc79Z073Pm5x/PkKH/5e/6eq9FNdz30" +
				"1EtvffQ9yl/+8pe//OUvf/nLX/7yl7/85S9/+ctf/vKXv/zlL3/5y1/+8pe//OUvf/nLX/7yl7/85S9/+ctf/vKXv/zlL3/5y1/+8o//" +
				"ffjn/D1Xo5vueuipl976HMM+7MM+7MM+7MM+7MM+7MM+1+/+ewz7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7cA/3" +
				"cA/3cA/3+N+He7iH+z/tb8aN"],
			&"right_arm": [432,
				"eNoVzruRw0AMREFnq5QVlx8MojiJkqj8Y7imAeeN0TiW1ziW073dx33HMZ9On/rUpz7vfo1jta221bbaVttqW22bvumbvunbd9TydC93" +
				"urf7uLtfo+afs7OKVaxiFavmvf9GsYpVrGIVq1i12njFK17x6vY2267v56N2fdf374g/4o/4I/6IP7Lc/Rrhhx9++OFn3v03wg477LDD" +
				"DjvccMMNN9xwww033HCb2cxmNrOZzWte85rX827XaFazmtWsZvV2PprTnOb8A8XqYhw="],
			&"right_forearm": [400,
				"eNoV0MttxDAQA9CTkPNWtJLg4XSQeL/9l5HnA2FYJPQAHffnOO6vccy/2zFP34c4m9fZWz7jWLp1im7plm7plm77369R91Me8pTr/y2f" +
				"UfP3Vu6uecpD9O4ud9e8+u+oZcMoRi0bRjGKUYxaNttm22ybbcOt/fqpbbM/I/zwww8//PDDDz/88MMPP/zMq/+O8MMPP/zwww8//PDD" +
				"Dz/88MMPP/zwm9vcZrV3bO/YrJ7X2VtsGM1o79iMZjSjGe2+dt8/GINa6w=="],
			&"torso": [3720,
				"eNoV19ly3DgWhOHQRDkUMb7o93EVcRaA5X231V60WOrp93+F+eoiwyYFgDiZPw9RL/rl1Yt+Ra/pzdWL6Xq6nq6n6+V6uV6ul+vd9f7q" +
				"+sXuen9zdRy/D8dxezjGz8PRWkdrHfstvaP39OHqaM2jNY/WPFrzOP19+vv093n5+8er43p5fVyv6DW9IWOWMcuYZcz6eHXabv5z2v6m" +
				"X4fT9vtwGj/oJ7kel+tbujucwn37OYX74X64n+6le+leupfulXvlXrlX7tXlnvnqOKnjpI6TOk59Q57bxrVxbVxfxt3Tw+GkvpP6Tuo7" +
				"qe+kvpP6Tuo7qe80P16f5if6TF/oq3vf6DtZe1qbzyf1n/h84vNpvfX/d/SePlxv2/fDpv5NzZuaNzVvat7UvKl5G/f0QH/okZ4OGx82" +
				"Pmx82Piw8WELY8PYMDaMDWPDWP5s/Nn4s/Fn48+WxqaxaWwam8amsXzb+LbxbePbxreNb1sZW8aWsfV4tdXT1cbLjZcbLzdebrzceLn1" +
				"z2db/yLz+bnxc+Pn1g/+/ud64+nG022+PmzzDb2ld/SePtBH+kSf6Qt9Necbfacb8oz18rDxdGzfDoN/g38DP2P74f8/6Rf9PgyeDp4O" +
				"no5xub6lO7qnB/pDj/R0GDwdPB08HTwdPB08HTwdPB08HTwd8fR8xD/0v+eDt4O3g7eDt4O3g7eDt4O3g7eDtyPNSXPSHB4PHg8eDx4P" +
				"Hg8eDx4PHg8ejzKnzClz6jLn3+eD34Pfg9+D38M7OLyDo7/Rd7ohHrT12/qYHv3bvdvr0Xf+vSfrt/Xb+nIYchjYHtge2B7YHtge2B5y" +
				"GHIYchhyGPMr8Xvye96QZ8lhXHJYr/37ht7SO3pPHw4hn5BPyCfkE/IJ+YR8Qj6x3dId3dMD/aHHQ4yvZO4wd5g7zJVlyDJkGbIMWYYs" +
				"Q5Yhy5BljMvcJ/rnEGF+mB/mh/nyDfmGfEO+Id+Qb8g35BvyDfmGfEO+Id9Ia6Q10hppDXmHvEPeIe+Qd8g75B3yDnmHvEPeIe+Qd5Q1" +
				"yhpljbKG/EP+If+Qf8g/5B/yD/mH/EP+If+Qf8g/ZB+yD7089PLAQGAgMBAYiP5In+gzfaGv9I2+0w15bv+4jv7p/7/Ic72b0XfPou/J" +
				"c3ERuAhcBC4CF4GLwEXgInARuAg9PaZnTc+anqXnhZ4Xel7oeYGLwEXgInARuAhcBC4CF3HhYn2kT/SZvpC8F58Wn9bNIXGTuEncJG4S" +
				"N4mbxE3iJnGTuEncJG4SN4mbxE3iJnGTuEncJG4SN4mbxE3iJnGTuEncJG5yXOY+0T+HxE3iJnGTuEncJG4SN4mbxE3iJnGTuEncJG4S" +
				"N4mbxE3iJnGTuEncJG4SN4mbxE3iJnGTuEncJG4SN4mbxE3iJnGTuEncJG4SN4mbxE3iJnGTuEncJG4SN4mbxE3iJnGTuEncJG4SN4mb" +
				"xE3iJnGTuEncJG4SN4mbxE3iJnGTuEn9JPWT1E+yf18nblJPTz09++FZ9p//Zj/+lbhJ3CRuEjeJm8RN4iZxk7hJ3CRuEjeJm8RN4iZx" +
				"k7hJ38p0JknfyvStTGeFdFZIZ4V0VkhnhVzWWNZY1ljWWNZY1ljWWH//lc4x6RyTzjHpHJP726vCU+Gp8FR4KjwVngpPhafCU+Gp8FR4" +
				"KjwVngo7hZ3CTmGnsFPYKewUdgo7NS7jng6Fk8JJ4aRwUjgpnBROCieFk8JJ4aRwUjgpXBQuCheFi8JF4aJwUbgoXBQuCheFi8JF4aBw" +
				"UDgoHBQOCgeFg8JB4aBwUDgoHFRd5vz7vLBQWCgMFAYKA4WBknfJu+Rd8i59ovSJ0idKnyh5l7yr7923vj5R/fis5F3yLnmXvEveJe+S" +
				"d8m75F3yLnmXvEveJe+Sd8m75F36ROkTpU+UPlH6ROkTpU+UPlH6ROkTpU+UPlH6ROkTpU+UPlHybrm2XFuuLdeWa8u15drya/m1/Hpc" +
				"rm/pju7pgf7QIz0dWn4tv5Zfy6/l1/Jr+bX8Wn4tv3amarm13FpuLbeWW8ut5dZya7m13NqZquXV8mp5tbxaXi2vllfLq+XV8uoyVkYt" +
				"o5ZRy6hl0jJp7197/9r3vH3P2/e8fc9bHi2PlkXLomXRsmhZtCxaFi2L9i1v3/L2LW/f8vYtb9/y9i1v3/KWRcuiZdGyaFm0LFoWLYuW" +
				"xeTx5Ofk5+Tn5Ofk5+Tn5N3k3eTd5N3k3eTR5NHk0eTR5NHkxeTF5MXkxazLPfPVPdU91T3VPdU91T3VPDE4MTj7Mu6eHq6meqd6pzPk" +
				"dIaczpDTGXI6Q05nyKneqd6p3qne6Qw5nSGnM+R0hpzqneqd6l3qWOpY9r/sY9nHso9lH8s7srwjyzuyvCPLvpZnL89evF68XrxevF68" +
				"XrxefhMsvwmW3wTLb4KF+4X7hfuF+6XHrctz9bilxy2/B5bfA8vvgeX3wG4Puz3sevauZ+/2stvLbi+7vex69q5n73r2rmfv9rPbz24/" +
				"u/3s9rPbz24/u/3s3sPde7h7D3fv4e732O75u99ju99jux6767G7Hrvrsbseu+uxux6767Fn+znbz9l+zvZz9ryz55097+x5Z/Wc9eyz" +
				"es7qOeu/Z/33rP+e9d//A32PF4E="],
			&"head": [1420,
				"eNoV1E1yq0gQReGeK+IFRO/Goip/AO2kny0k7X/anwcVBjLz5jm24Suu9Steznv9StfpOl2X63Jd7/UeT+dyXo77dK/3rveu917u67rd" +
				"9d/1b/NatvlatvhZN7Ob2c3sZnZLz8xv5jfzm/mtPJOx2bnJ2GSM8VrGeDufZczvdcwf5+lc7tWm2lSLv+sIdbuGXcOuYdcI9VBP9VS3" +
				"d9g77B32jlRP9VKzf9TzNuwf9o9Sq88yx/c6x4/zdC7n5dnbUZt/14lr4pq45lTHNXFNXDP+Wye2iW1im9gmthl6sE1sM/Xgm/gmvolv" +
				"4pupB9/EN0sd48Q4/Y4mxlnqGOcvY6u1Wqv19Wf26zb7vQT2wB7YA3tgj/H7/LME9sAe2AN7YA/sgT2wB/bAHtgDe2AP7IE9sAf2wB7Y" +
				"A3tgD+yBPbAH9sAepQd/4A/8gT/wB/7AH/ij1fv7FhyCQ/T1T/TLT/Xds/25JpfkkuP3+nJeS3JJLskluSSX5JJckktySS7JJbkkl+SS" +
				"XJJLckkuySW5JJfkklySS3JJLskluSSX5JJckktySS7JJbkkl+SSXJJLcslW55Jccv+55f78t7gUl+JSXIpLcSkuxaW4FJfiUlyKS3Ep" +
				"LsWluBSX4lJciktxKS7FpbgUl+JSXIpLcSkuxaW4FI/iUTyKR/EoHsWjeJT/qeJQHMrfozgUh8ba4/fnZ2mcjbNxNs7G2TgbZ2NsjI2x" +
				"MTbGxtgYG2Pja3yNr/E1vsbX+BpfY2tsja3r+tP1ujW2xrZ7/3e7dtm77F327n3fZe/ydnm7vN07vsvYvdc7v917vbe5/iyHjEPGIeOQ" +
				"ccg4ZBy+T4eMQ8Yh45Bx+D4dcg4sh5xDzuH7dJo7zZ3mTnOnmdPMaeY0c+o/fRNP/af+h96H3ofeh76Hvoe+h8yHnoee/wGEwloT"],
			&"cape": [2240,
				"eNoV1kmS4yAURdFwhDdlIRAghKbZu29r/3uo48GdVFLxL0//Ed4NH5vd8IkvfOMHv/jDHgccN7vwsd2FT3zhGz/4xR/2OOCIk7NnXHDF" +
				"DffNbjxtd+MZl+2w+9gMu0984XszDB/bYfjEF77x499+8Yc9DjjihDMuuOK2GXgMPAYeA4+Bx8BjCCecYV644oa78w88N8HMYGYwM5gZ" +
				"hh/84g97HHDcBvcO7h3cO7h3MC+YF8wL5gXzQnifO+GMC6644Y4Hnnjh3zbIIcghyCGMzo3Ojc6Nzo3P7Rg+NmP4xBe+8YNf/GGPA444" +
				"4bwZx4/tOH7iC9/4wS/+sMcBR5xwxsX/ueKGOx544oV/mzFetmO84oY7HuAVX/i3jfKI8ojyiPKI8ojyiPKIXCKXyCVyiVwilzi+/7bH" +
				"AUeccMYFV9xwxwNPvLYxOh+dj85H56Pz3CK3yC1yi9witxjf57mlf9vEL/FL/BK/xC/xS/yS75V8r+R7Jd8r+V6Jc+KcOCfOiXPinDgn" +
				"zolz4pw4p/F9/oIrbrjjgSdeMJ9j4pg4Jo6JY+KYOCaOk72b7N1k7yZ7N9m7yd5N9m6yd5O9m+zd5B6Te0zuMbnH5B6Te0zuMbnH5B5T" +
				"eJ874YwLrrjhjgeeeMFc/hP/if/Ef+I/8Z/4T/wn/hP/rJtZN7NuZt3MfDPfzDfzzbqZdTPrZtbNrJtZN7NuZt3Mupl1M+tm5pw5Z86Z" +
				"c+acOWfOmXPmnDlnzlk3s25m3czhhX+bzC/zy/wyv8yv8Cl8Cp/Cp8ivyK/Ir8ivyK/Ir8ivyK/Ir8ivcClcCpfCpXAp4X3uhDMuuOKG" +
				"Ox544gVz5VfkV+RX5FfkV/gVfoVf4Vf4VXOrudXcam41t5pbza3mVnOrudXcam61f9X+VftX7V+1f9X+VftX7V+1f9X+VfPr+D5/wRU3" +
				"3PHAEy+Yb/+q/av2r9q/av+q/av2r9q/md/Mb+Y385v5zfxmfjOXmcvMZeYyc5m5zOP7b3sccMQJZ1xwxQ13PPDEazvr76y/s/7O+jvr" +
				"78xt5jZzm7nN3GZuc3yf56a/zfvXvH/N+9e8f83717x/zfvXvH/N+9e8f83717x/jXPj3Dg3zo1z49w4N86Nc+PcODfOzfvXvH/N+9e8" +
				"f83717x/zfvXvH+NY+PYODaOjWPj2Dg2jov9W+zfYv8W+7fYv8X+LfZvsX+L/Vvs3yLnRc6LnBc5L3Je5LzIebEHiz1YwvvcCWdccMUN" +
				"dzzwxAvm8l/4LzJfZL7IfJH5IvNF5l1vu952ve1623l2np1n59n1tutt19uut11vu952ve162/W2623X2861c+1cO9fOtXPtXDvXzrVz" +
				"7Vy73na97Xq7+i2x+i2x+i2x+i2xmrmauZq5mrmauZq5ymaVzSqbVTareat5q3mreat5q3mrb7z6xqvfEqvfEqvfEqt5qyxWWayy+A8y" +
				"tteY"],
			&"weapon": [780,
				"eNod0seKG1EARNGdYYRA4F/qUr9SyzmHcQ4zCpb/f+cjLwp1PxpxObwpx/WUk53XycGOdrLr+5/NNvfrrfPt/+fLZp4Oq3k62snOqzl3" +
				"69k3c5zHeZzneu7b/N2Mab4Z07A+GNPO72J7e2SP7Yk9tWf23F747qW98vza3thbe2fv7YN9tFv7ZJ/ti321b/bdfthP+2W//ded33s7" +
				"rIb2oX1oH9EWbdEWbdEWbdEWbdEWbdEWbdEWbdEWbdEWbdEWbdEWbdEWbdEWbdEWbdEWbdEWbdHGb/Ab/Aa/wW/k2nbZjKvf9vywDMuw" +
				"DMuwDMuwDMuwDMuwDMuwDMuwDMuwDMuwDMuwDMuwDMuwDMuwDMuwDMuwDMuwDMuwDDsd7Ginm/Irv/Irv/Irv/Irv/Irv/Irv/Irv/Ir" +
				"v/Irv/Irv/Irv/Irv/Irv/Irv/Irv/Irv/Irv/JrdEVXrl2XTdntnO/c3Z27u3O2eF7c78X9Xtzvxfne+9773vs/jzG3ug=="],
		},
	},
	&"Cleric": {
		"rig": Vector3i(46, 5, 3),
		"palette": ["242731", "3e302e", "4a574d", "505846", "5d4338", "6e5d47", "777d64", "88604a", "9a786e", "a68757", "abb092", "bcb4a2", "d0ad70", "d3ccb1", "d7b69a", "ead0ae", "f5cb83"],
		"parts": {
			&"left_leg": [864,
				"eNoV0kuO4zAQREFA13JlktR6/t2273+TCS9qpQT4AtCjP65Hf7pf7rf74/66f+7Lfbune7n39Vi2y3bZLttlu2yX7bJdtst22W7bbbtt" +
				"t+223bbbdttu2217NBzbY3tsj+2xPbbH9tge22N7+377fvt++35/XaN/9I/+0T/6R//08+3bPd3Lva/RP/pH/+gf/aN/9I/+0T/6R//o" +
				"H/2jf/SP/tE/+kf/6B/9s231j/7RP/pH/+gf/aN/9I/+Oba37W3LMizDMizzsdy29/MKU5jCFKYwhSlMYUo/m5d7X2EKU5jCFKYwhSlM" +
				"YQpTmMIUpjCFKUxhClOYwhSmMIUpTGEKU5jCFKYwhSlMYQpTmMIUpjCFKUxhClP9a+UqV7nKVa5ylatc7Wf3cu+rXOUqV7nKVa5ylatc" +
				"5SpXucpVrnKVq1zlKle5ylWu+t/KVrayla1sZStb2cpWtrKVqUxlKlOZlqalaWlampam5e3l7eXt5e3l7f+4ma+Z"],
			&"left_boot": [992,
				"eNoV0kuOpEAQRMFZIPWhiPDMhPpX3f88YyyeBCh8YRJ75r89a9tz6NRNdz301EtvffTd9jHlfrgf7of74X64H+6H++F+uB/X/W/bp820" +
				"mTbTZtpMm2kzbabNtJk202baLJtls2yWzbJZNstm2SybZbNsls3h/nB/uD/cH++//fj87Sff6fvp+3lulamlQ9f7TXc99NRLb3301W8r" +
				"5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mKuZcNd3MVd3MVd3HX6zl3cdblvnm/H" +
				"1vzN37meT91010NPvfTWR1/9tuZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv" +
				"/uZv/uZv/uZv/uZv/uZv/uaP/z38yfV86qa7Hnrqpbc++m5hD3vYwx72sIc97GEPe9gzrvvfFvawhz3sYQ972MMe9rCHPexhD3vYwx72" +
				"sIc97GEPe9jDHvZwhzvc4Q53uON/D3e4w/0fugC/wQ=="],
			&"left_arm": [816,
				"eNoVzkFu3EAMBMDbAgLyoB02RyMp33ASe+39/xdSOhAYqgV2Pfev7bm/zLf52Z7LvuzLvuyH/bAf9sN+2k/7aT/tl/f1vY35ZV7mfv9s" +
				"Y//7GPs/8+kt0zF0jP3O3ttY8iVfcp1D59A5dI4lP2SHTP/QP/QP/eOQnbJTxjJYBstgGafs8o1p3KbLt9+vX8VWbMVWbLX/eRRf8RVf" +
				"8RVf8dV+5++t+Iqv+Iqv+Iqv+Iqv+Iqv+Iqv+Iqv+Iqv+Iqv+Iqv+IqvLncv+fVp5KzFWqzFGtawhjWsYQ1rWMMa1rCGNfudv7esj0eW" +
				"/5jDHOYwhznMYQ5zDjl3uMMd7nCHO9w55exhD3vYwx72sIc97GEPe9jDHvawN2+zNmuzNmuzNmvvd/bemrM5m7M5m7M5m7M5m7MP/7A2" +
				"a7M2a7M2a7M2a7M2a7M2a7M2a7M2a/M1X/M1X/NNnskzWabeqXfqnXqnjqlj6pg6ppvTzenmdHO6Nd36D2rptfo="],
			&"left_forearm": [664,
				"eNoVz0tu40AMBFAEkDezym3cLC6iFiJlO/lgxs7H9z9GnhdEA+wiUO/8/Pd0fn41b+bdfJzOu91ut9vtdrvdYXfYHXaH3fFxGm6H2+F2" +
				"uB1uh9vhdrgdbofb4Xa4HW6H23G/fXl9HC9v5v2xni5LPV3Np/ky3+ZnqfXfQ63/zcVcjf/V/+p/vf/flpoyU2bKTJkpM2WmzJSZMpvM" +
				"JrPJbDKbzPb1pzaZTYajOIqjOIqjOIqjOIqjOIqjOIqjOIqjOIqjOMIRjnCEIxzhCEc4whGOcIQjHFnv/7clHOEIRzjCEY5whCMc4QhH" +
				"OMIRjnCEIxzhCEc4whGOcIQjHOEIRzjCEY5whCMc4QhH69/6t869XrxXY7fed9/mZ2ldW9ee/nRtXVvX1rX1ar1an9an9Wl9Wp/Wp/Vp" +
				"fVqf1qf1aX1an9an9fkFlE+LbA=="],
			&"right_leg": [904,
				"eNoV0kuO4zAQREFAB7PIzNJuZvrjbvv+N5nQojbUA4sBaJ0fxzo/zZf5Ns9jLWfL2XK2nK3nsR9/zF/zz3yYT/Nlvs39/cf8mpd5H/vU" +
				"nlr3b/dv92/3b/fvU3tqT+2pXdqltXfbu+3d9u5779Iu7dIu7faOrd/6rd/6rd/6rd/6rd/6rY8mmmiiyfMIRzjCEY5whCOP+9uP+TUv" +
				"8z7CEY5whCMc4QhHOMIRjnCEIxzhCEc4whGOcIQjHOEIQxjCEIYwhCEMYQhDGMKQaKNlCUtYwpLbEm1+jzKVqUxlKlOZylSmPu7mZd5H" +
				"mcpUpjKVqUxlKlOZylSmMpWpTGUqU5nKVKYylalMZSpTmcpUpjKVqUxlKlOZylSmMpWpTGUqU5nKNP654Rqu4Rqu4Rqu4Rquedzdy7yP" +
				"4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rr/23AN13AN13AN13AN13AN17AMy7AMy7Bc3nJ5y+Utl7dc3nLZedl52XnZedn5" +
				"H83dvNw="],
			&"right_boot": [992,
				"eNoV0kuOpEAQRMFZIPWtINM96l/3P89YLZ4EKHxhEvtc//a5j31G1eimux566qW3Pse+ltxf7i/3l/vL/eX+cn+5v9xf7q/f/ffYy2bZ" +
				"LJtls2yWzbJZNstm2SybZbNsts222TbbZttsm22zbbbNttk22ybu4z7u4z6vv5333y5ffa/v7ZFzaSv6vY9uuuuhp15666PvEeYwhznM" +
				"YQ5zmMMc5jCHOcxhDnOYwxzmMIc5zGEOc5jDHOYwhznMYQ5zmMMc5jCHOcxhDnO2DXe4wx3ucIc79Z073Pm5x/PkKH/5e/6eq9FNdz30" +
				"1EtvffQ9yl/+8pe//OUvf/nLX/7yl7/85S9/+ctf/vKXv/zlL3/5y1/+8pe//OUvf/nLX/7yl7/85S9/+ctf/vKXv/zlL3/5y1/+8o//" +
				"ffjn/D1Xo5vueuipl976HMM+7MM+7MM+7MM+7MM+7MM+1+/+ewz7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7cA/3" +
				"cA/3cA/3+N+He7iH+z8JVMWR"],
			&"right_arm": [768,
				"eNoVz0uO4zAMBcBdAAFzpVi2RFKXmP7Ece5/hS4viJh6BFkZ26uN7VRvdbXR9V3f9V2/63f9rt/1h/7QH/pDP3yPd5vPq83t+zG3H/Xr" +
				"+6VOdb9/2uxfj9nlXd7l7kx3pjvTndnN7GZ2M7uZ3Yzb0+3p9nR77mYO+SE/5CyTZbJMlnnIhzemeZuGt3n+C7bYvh7BF3zBF3zBF/53" +
				"bHf+adH/P4IzOIMzOIMzOIMzOIMzGIMxGIMxGIMxGIMxGIMxGIMxGIMxGIMxhnzIx6+S8wZv8AZvPl8tn6d6q6sle7Ine7Ine7Ine253" +
				"/mnJnMzJnMzJnMzJnMzJm7zJm7zJm7zJm6zJmqzJmqzJmqzJmqzJmqzJWnz1vH/f6mrFVmzFVmzFVmy13dmnFVuxFVuxFVuxFVuxFVux" +
				"FVuxFVuxFVuxFVuxFVuxFVuxFc/a7jrVW11t2b/sX/Yv+5edy85l57Jz2bPsWfYse/4AXbaykg=="],
			&"right_forearm": [400,
				"eNoV0FtqxDAQBEAW9JVLrSQ8PTdIvM/7HyPlj8ZY3ahAx/05jvtrHPPvdszT9yHO5nX2ls84lm6dolu6pVu6pdv+92vU/ZSHPOX6f8tn" +
				"1Py9lbtrnvIQvbvL3TWv/jtq2TCKUcuGUYxiFKOWzbbZNttm23Brv35q2+zPCD/88MMPP/zwww8//PDDDz/z6r8j/PDDDz/88MMPP/zw" +
				"ww8//PDDDz/85ja3We0d2zs2q+d19hYbRjPaOzajGc1oRruv3fcPdOtY0Q=="],
			&"torso": [4068,
				"eNoV1+mS27gShNG4YVvhdvQTWQSqCgDl8b73uN27Z+b9X+Ee/ciQyADAQuYHEHw93jx7Pf6it/Tu2evperqerqfr5Xq5Xq6X69317np3" +
				"vb97duw3h2O/PRzj+nA01tFYx/GePtBH+kS3L47j7uJo7KOxj8Y+Gvs4tZvaTe2mdvMzfaGv9I2eLo6ef/T8o+cfPf+49Fn6LH2WPuvz" +
				"s61d/W9rf9Pvw9ZuDlv/Rdfkup+vb+nusIX76tzC/XA/3E/30r10L91L98q9cq/cK/fqfE9/89vMbzO/zfy2cUWeO35dbOP6xTa0H9oP" +
				"7ce5/T090OPFZu6buW/mvpn7Zu6buW/mvpn7Zu6buW/mvpn7Nr/TD/pJnjM9Z/42zg3dvtjmnd97evD/6XJbbw7b+ove0jsyPp82Pm18" +
				"au3nofGp8abxpvGm8abxpvGm9Xt6oMdD41PjU+NT41PjUwttQpvQJrThW+Nb41vjW+NbS21Sm9QmteFj42PjY+Nj42PjYyttSpvShqeN" +
				"p42njaeNp42njadtXD9v4zfpy9PG08bTxtM2zn2fLhpfG1/bfHto8x29pw/0kT7RZ/pCX+kbfdf2B/0kz+Jrm9cvGm8bbxtvG28bbxtv" +
				"23y8aLxtvG3r+rK3H4fOy87Ljrnefvl/Tb/p5tD52/nb+dv7+fqW7uieHuiRnujPofO587nzufO587nzufO587nzuYe28edlj3/o35ed" +
				"753vne+d753vne+d753vne899Ul9Up/URw5dDl0OXQ5dDl0OXQ5dDl0OvfQpfUqfOvf572WXTZdNl02XTbeeu/Xcxw/6SVfEg2H8YXz8" +
				"93HzvI9bMr6suqy6rPow/vjzosury6tbB9066NZBtw66ddCtgy6vLq8ury6vPr8TzyfP5xV53vx10WXWZdZl1mXWZdZl1mXWZdbtHV1u" +
				"XW7dmujWRF/v6QN9pE+HkGXIMmQZsgxZhixDliHLaLd0R/f0QI/0dIj+nfTt+nZ9u75yD7mH3EPuIfeQe8g95B5yj37u+4f+OUToH/qH" +
				"/qE/FgILgYXAQmAhsBBYCCwEFgILgYXAQmAh0hhpjDRGGgMbgY3ARmAjsBHYCGwENgIbgY3ARmAjsBFljDJGGaOMgZXASmAlsBJYCawE" +
				"VgIrgZXASmAlsBJYCZwETsI7JLxDAi+Bl8BL4CXGZ/pCX+kbfacf9JOuyHMxFBgKDIX1HtZ7jLvnMe7JczEUGAoMBYYCQ4GhwFBgKDAU" +
				"GAoMhb007KVhLw17aVjzYc2HNR/WfGAo5q/LwFDM335v6Nb/O7/39OD/o9+ny8BQYCgwFBgKDAWGAkNxZmh9pi/0lb4RNhZPF0/X1SEx" +
				"lhhLjCXGEmOJscRYYiwxlhhLjCXGEmOJscRYYiwxlhhLjCXGEmOJscRYYiwxlhhLjCXGsp/7/qF/DomxxFhiLDGWGEuMJcYSY4mxxFhi" +
				"LDGWGEuMJcYSY4mxxFhiLDGWGEuMJcYSY4mxxFhiLDGWGEuMJcYSY4mxxFhiLDGWGEuMJcYSY4mxxFhiLDGWGEuMJcYSY4mxxFhiLDGW" +
				"GEuMJcYSY4mxxFhiLDGWGEuMJcYSY4mxxFhiLDGWGEuMJcZy3LxKjKV9Ku1TOR6e53gkz8VYYiwxlhhLjCXGEmOJscRYYiwxlhhLjCXG" +
				"EmOJscRYYiwxlhhLjCXGEmOJscRYYiwxlhhLZ5x0xklnnHTGSe/uXB9e5fpIn+gzfaGv9I2+0w/6SVf092Xub17l/he9pXf0/lVhr7BX" +
				"2CvsFfYKe4W9wl5hr7BX2CvsFfYKe4WzwlnhrHBWOCucFc4KZ4Wz6ud2fw6FqcJUYaowVZgqTBWmClOFqcJUYaowVZgqDBWGCkOFocJQ" +
				"YagwVBgqDBWGCkOFocJQYaYwU5gpzBRmCjOFmcJMYaYwU5gpzFSd+/z3snBTuCm8FF4KL4WXwkZho7BR2ChsFDYKG2X/KWwUNmrcvyr7" +
				"T9l/ajw9L2wUNgobhY3CRmGjsFHYKGwUNgobhY3CRmGjsFHYKGwUNgobhY3CRmGjsFHYKGwUNgobhY2y/5T9p+w/Zf8p+0/Zf8r+U/af" +
				"sv+U/afsP2X/KftP2X/K/lP2n8LGwMDAwMDAwMDAwMDAwMCQ9ZD1kPXo5+tbuqN7eqDHw5DxkPGQ8ZDxkPGQ8ZDxkPGQ8ZDpkOmQ6ZDp" +
				"kOmQ6ZDpkOmQ6ZDhkOGQ4ZDhkOGQ4ZDhkOGQ4ZDXkNeQ15DXkM+Qz3AeHPIZ8hnyGfIZ8hnW7pDPGOe+TxdDNkM2QzZDNkM2QzZDNkM2" +
				"w/liOF8M54vhfDGcL4bzxXC+GM4XQzZDLsPZYjhbDLkMZ4vhbDHkMpwthkyGTIZMhkyGTIZMhkyGTCavJ18nXydfJ18nXydfJy8nLycv" +
				"Jy8nLyfvJu8m7ybvJu8mryavJq8mr2ad7+nPn8mfyZ/Jn8mfyZ/Jn+kbZPJn8mfyZ45z+3t6oMeLyZvJm+msPJ2Vp7PydFaezsrTWXny" +
				"ZvJm8mbyZuJ24nbiduJ28mbO68vJm8mbyZvJm8mbyZvJl8mXZb7LfJd5LvUu9S71LvUu629Zf8v6W9bfUv/yfbh8Hy71LfUt2S3ZLdkt" +
				"2S3ZLdkt62pZV8u6WtbVUt9S31LfUt9yLlzOfUsd61yHfJZ8lv10+RZavoWWb6G1ni53de3q2r1Pdu+TXX27+nb17erbvU9275Pd+2T3" +
				"PtnVtqttV9uutl1tu9p2te1q29W2q21X2z7P7W8udv7s/Nn5s/Nnx86uvt1+v9vvd/v9br/f1berb1ffrr7dN+2+jLWMtb49O6n1pNaT" +
				"Wk9qPanlpJaTWk5qORnvZLyT8U7GO/lGP/lGP/lGP/lG/z8Lu2uz"],
			&"head": [1420,
				"eNoV1E1yq0gQReEeKuIF9H4sqvIH0E762ULS/qf9eVBhIDNvnmMbvuJav+LlvNevdJ2u03W5Ltf1Xu/xdC7n5bhP93rveu967+W+rttd" +
				"/13/Nq9lm69li591M7uZ3cxuZrf0zPxmfjO/md/KMxmbnZuMTcYYr2WMt/NZxvxex/xxns7lXm2qTbX4u45Qt2vYNewado1QD/VUT3V7" +
				"h73D3mHvSPVULzX7Rz1vw/5h/yi1+ixzfK9z/DhP53Jenr0dtfl3nbgmrolrTnVcE9fENeO/dWKb2Ca2iW1im6EH28Q2Uw++iW/im/gm" +
				"vpl68E18s9QxTozT72hinKWOcf4ytlqrtVpff2a/brPfS2AP7IE9sAf2GL/PP0tgD+yBPbAH9sAe2AN7YA/sgT2wB/bAHtgDe2AP7IE9" +
				"sAf2wB7YA3tgD+xRevAH/sAf+AN/4A/8gT9avb9vwSE4RF//RL/8VN89259rckkuOX6vL+e1JJfkklySS3JJLskluSSX5JJckktySS7J" +
				"Jbkkl+SSXJJLckkuySW5JJfkklySS3JJLskluSSX5JJckktySS7JJbkkl2x1Lskl959b7s9/i0txKS7FpbgUl+JSXIpLcSkuxaW4FJfi" +
				"UlyKS3EpLsWluBSX4lJciktxKS7FpbgUl+JSXIpL8SgexaN4FI/iUTyKR/mfKg7Fofw9ikNxaKw9fn9+lsbZOBtn42ycjbNxNsbG2Bgb" +
				"Y2NsjI2xMTa+xtf4Gl/ja3yNr/E1tsbW2LquP12vW2NrbLv3f7drl73L3mXv3vdd9i5vl7fL273ju4zde73z273Xe5vrz3LIOGQcMg4Z" +
				"h4xDxuH7dMg4ZBwyDhmH79Mh58ByyDnkHL5Pp7nT3GnuNHeaOc2cZk4zp/7TN/HUf+p/6H3ofeh96Hvoe+h7yHzoeej5HwmZVe8="],
			&"cape": [2240,
				"eNoV1kmS4yAURdGBI7wnC4EAITTN3n1b+99DHQ/upJKKf3n6j/Bu+Njshk984Rs/+MUf9jjguNmFj+0ufOIL3/jBL/6wxwFHnJw944Ir" +
				"brhvduNpuxvPuGyH3cdm2H3iC9+bYfjYDsMnvvCNH//2iz/sccARJ5xxwRW3zcBj4DHwGHgMPAYeQzjhDPPCFTfcnX/guQlmBjODmcHM" +
				"MPzgF3/Y44DjNrh3cO/g3sG9g3nBvGBeMC+YF8L73AlnXHDFDXc88MQL/7ZBDkEOQQ5hdG50bnRudG58bsfwsRnDJ77wjR/84g97HHDE" +
				"CefNOH5sx/ETX/jGD37xhz0OOOKEMy7+zxU33PHAEy/824zxsh3jFTfc8QCv+MK/bZRHlEeUR5RHlEeUR5RH5BK5RC6RS+QSucTx/bc9" +
				"DjjihDMuuOKGOx544rWN0fnofHQ+Oh+d5xa5RW6RW+QWucX4Ps8t/dsmfolf4pf4JX6JX+KXfK/keyXfK/leyfdKnBPnxDlxTpwT58Q5" +
				"cU6cE+fEOY3v8xdcccMdDzzxgvkcE8fEMXFMHBPHxDFxnOzdZO8mezfZu8neTfZusneTvZvs3WTvJveY3GNyj8k9JveY3GNyj8k9JveY" +
				"wvvcCWdccMUNdzzwxAvm8p/4T/wn/hP/if/Ef+I/8Z/4Z93Mupl1M+tm5pv5Zr6Zb9bNrJtZN7NuZt3Mupl1M+tm1s2sm1k3M+fMOXPO" +
				"nDPnzDlzzpwz58w5c866mXUz62YOL/zbZH6ZX+aX+WV+hU/hU/gUPkV+RX5FfkV+RX5FfkV+RX5FfkV+hUvhUrgULoVLCe9zJ5xxwRU3" +
				"3PHAEy+YK78ivyK/Ir8iv8Kv8Cv8Cr/Cr5pbza3mVnOrudXcam41t5pbza3mVnOr/av2r9q/av+q/av2r9q/av+q/av2r5pfx/f5C664" +
				"4Y4HnnjBfPtX7V+1f9X+VftX7V+1f9X+zfxmfjO/md/Mb+Y385u5zFxmLjOXmcvMZR7ff9vjgCNOOOOCK26444EnXttZf2f9nfV31t9Z" +
				"f2duM7eZ28xt5jZzm+P7PDf9bd6/5v1r3r/m/Wvev+b9a96/5v1r3r/m/Wvev+b9a5wb58a5cW6cG+fGuXFunBvnxrlxbt6/5v1r3r/m" +
				"/Wvev+b9a96/5v1rHBvHxrFxbBwbx8axcVzs32L/Fvu32L/F/i32b7F/i/1b7N9i/xY5L3Je5LzIeZHzIudFzos9WOzBEt7nTjjjgitu" +
				"uOOBJ14wl//Cf5H5IvNF5ovMF5kvMu962/W2623X286z8+w8O8+ut11vu952ve162/W2623X2663XW+73naunWvn2rl2rp1r59q5dq6d" +
				"a+fa9bbrbdfb1W+J1W+J1W+J1W+J1czVzNXM1czVzNXMVTarbFbZrLJZzVvNW81bzVvNW81bfePVN179llj9llj9lljNW2WxymKVxX9T" +
				"c9v4"],
			&"weapon": [864,
				"eNoV0FeOGzEQBNAvwxhgT6VpsovOOa/DKt3/Bn7zUZBEiIXiq/281X6Rq9y2Kr/r8lDld90exum8jdNFrnLbxv4kztwZ7oz9OLtvo5y7" +
				"O9wd7o7jbjkfzob/Dmfjts3Tk5zlIlc5zu7b1Dv1Tr1T79Q79U69U+/UO/VOvVPvHM51T91T9zy6x31r/a2/9bf+1t/6e5/Pe2/Js96X" +
				"zxfyUl7Ja3kjb+WdvJcP/vdRPvn+Wb7IV/km3+WH/JRf8ii/5Y/8deefTzu8p72nvae9p72ny46yo+woO8qOsqPsKDvKjrKj7Cg7yo6y" +
				"o+woO8qOsqPsKDvKjrKj7Cg7yo6yo+woO/g1v+bX/Jpf82t+za/5Nb/m1/zCLuzCLuzCLdzCLdzCLdzCLdzCLdzCLdzCLdzCLdzCLdzC" +
				"LdzCLdzCLdzCLdzCLdzCLdzCLdyyHxvs4hZu4RZu4RZu4RZu4RZu4RZu4RZu4RZu4RZu4RZu4RZu4RZu4RZu4RZu4RZu4RZu4RZuYRZm" +
				"YRZmy9Zl67J12brcWe4sd5Y7/wEPu8j5"],
		},
	},
	&"Ranger": {
		"rig": Vector3i(46, 5, 3),
		"palette": ["242731", "304c42", "3e302e", "436354", "4e4c3a", "5d4338", "6e5d47", "739176", "78918a", "88604a", "9a786e", "ad794c", "b8ad86", "bcb4a2", "d0ad70", "d7b69a", "ead0ae"],
		"parts": {
			&"left_leg": [864,
				"eNoV0kuO4zAQRMGNbuXKJKn1/Ltt3/8mE17USgnwBaBHf1yP/nS/3G/3x/11/9yX+3ZP93Lv67Fsl+2yXbbLdtku22W7bJftst2223bb" +
				"btttu2237bbdttv2aDi2x/bYHttje2yP7bE9tsf29v32/fb99v3+ukb/6B/9o3/0j/7p59u3e7qXe1+jf/SP/tE/+kf/6B/9o3/0j/7R" +
				"P/pH/+gf/aN/9I/+0T/6Z9vqH/2jf/SP/tE/+kf/6B/9c2xv29uWZViGZVjmY7lt7+cVpjCFKUxhClOYwpR+Ni/3vsIUpjCFKUxhClOY" +
				"whSmMIUpTGEKU5jCFKYwhSlMYQpTmMIUpjCFKUxhClOYwhSmMIUpTGEKU5jCFKb618pVrnKVq1zlKle52s/u5d5XucpVrnKVq1zlKle5" +
				"ylWucpWrXOUqV7nKVa5ylatc9b+VrWxlK1vZyla2spWtbGUrU5nKVKYyLU1L09K0NC1Ny9vL28vby9vL2/8BkBaxSQ=="],
			&"left_boot": [992,
				"eNoV0juupEAQRNFxMN6ayIyqgv537389czCuBCjDOBJ75r89a9tz6NRNdz301EtvffTd9jHlfrgf7of74X64H+6H++F+uB/X/W/bp820" +
				"mTbTZtpMm2kzbabNtJk202baLJtls2yWzbJZNstm2SybZbNsls3h/nB/uD/cH++//fj87Sff6fvp+3lulamlQ9f7TXc99NRLb3301W8r" +
				"5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mIu5mKuZcNd3MVd3MVd3HX6zl3cdblvnm/H" +
				"1vzN37meT91010NPvfTWR1/9tuZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv/uZv" +
				"/uZv/uZv/uZv/uZv/uZv/uaP/z38yfV86qa7Hnrqpbc++m5hD3vYwx72sIc97GEPe9gzrvvfFvawhz3sYQ972MMe9rCHPexhD3vYwx72" +
				"sIc97GEPe9jDHvZwhzvc4Q53uON/D3e4w/0fnirAvQ=="],
			&"left_arm": [432,
				"eNoVzruRw0AMBFFjoyIGxV0yjjv9qPxj0KMBp1E13dv+GNv+dC/3dp+xTWxiE5vYvNk1toUtbGELW9iBHdiBHZ9R+797uKd7ube7+TXK" +
				"btktu2W37Na8+XeU7bJdtst22a6F2y/7Zb/u/QM/7Zz4iZ/4+RnhDW94wxve7De/Ruaf8+cPf/jDH/7M+/8dWX4aoiEaoiEaoiGHn47o" +
				"iI7oiI7oiI7oiI7oaA2toTW0htbQ3M3d3M3d3D1vfo1eftzN3dzN3dzN3bzN27zN27w/8d1dfw=="],
			&"left_forearm": [328,
				"eNoVzUuqwzAQRUEIiKxJtwdRaxEvdn77X8YrDy4G90E1H8eYj9Ne9raPfcdcf7e5nnbYae7Lfbmv6/4bszWtaU1rWtOa1rSmNVuzNVuz" +
				"NVuz3/e5Nfs7wg8//PDDDz/88MMPP/zww8+67r8Rfvjhhx9++OGHH3744Ycffvjhhx9+cYtbrFqH72n+revfxzSMYlS7MYpRjGKU98p7" +
				"/34gRVk="],
			&"right_leg": [904,
				"eNoV0juS4zAQREGH5xKBqqa3u/PRjHT/m2zSaAd8gUZGcJ0fxzo/zZf5Ns9jLWfL2XK2nK3nsR9/zF/zz3yYT/Nlvs39/cf8mpd5H/vU" +
				"nlr3b/dv92/3b/fvU3tqT+2pXdqltXfbu+3d9u5779Iu7dIu7faOrd/6rd/6rd/6rd/6rd/6rY8mmmiiyfMIRzjCEY5whCOP+9uP+TUv" +
				"8z7CEY5whCMc4QhHOMIRjnCEIxzhCEc4whGOcIQjHOEIQxjCEIYwhCEMYQhDGMKQaKNlCUtYwpLbEm1+jzKVqUxlKlOZylSmPu7mZd5H" +
				"mcpUpjKVqUxlKlOZylSmMpWpTGUqU5nKVKYylalMZSpTmcpUpjKVqUxlKlOZylSmMpWpTGUqU5nKNP654Rqu4Rqu4Rqu4Rquedzdy7yP" +
				"4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rqu4Rr/23AN13AN13AN13AN13AN17AMy7AMy7Bc3nJ5y+Utl7dc3nLZedl52XnZedn5" +
				"H+pWvqA="],
			&"right_boot": [992,
				"eNoV0juupFAQRMFxMN6m4N7M6n/vfz0TbRwJUKUREvtc//a5j31G1eimux566qW3Pse+ltxf7i/3l/vL/eX+cn+5v9xf7q/f/ffYy2bZ" +
				"LJtls2yWzbJZNstm2SybZbNsts222TbbZttsm22zbbbNttk22ybu4z7u4z6vv5333y5ffa/v7ZFzaSv6vY9uuuuhp15666PvEeYwhznM" +
				"YQ5zmMMc5jCHOcxhDnOYwxzmMIc5zGEOc5jDHOYwhznMYQ5zmMMc5jCHOcxhDnO2DXe4wx3ucIc79Z073Pm5x/PkKH/5e/6eq9FNdz30" +
				"1EtvffQ9yl/+8pe//OUvf/nLX/7yl7/85S9/+ctf/vKXv/zlL3/5y1/+8pe//OUvf/nLX/7yl7/85S9/+ctf/vKXv/zlL3/5y1/+8o//" +
				"ffjn/D1Xo5vueuipl976HMM+7MM+7MM+7MM+7MM+7MM+1+/+ewz7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7sA/7cA/3" +
				"cA/3cA/3+N+He7iH+z/tb8aN"],
			&"right_arm": [432,
				"eNoVzruBhEAMREFj8mIGUCuK2y+bfwxXGHJeG6Vze45ze7m3+7jvOOfD6VOf+tTn3a9xLtuyLduyLduyLduu7/qu7/r+HbU93NO93Nt9" +
				"3N2vUfPP2VnFKlaxilXz3n+jWMUqVrGKVaxaNl7xile8ur3dduiHfuiHfnxH/BF/xB/xR/yR7e7XCD/88MMPP/PuvxF22GGHHXbY4YYb" +
				"brjhhhtuuOGG28xmNrOZzWxe85rXvJ53u0azmtWsZjWrOc1pTnP+AWd5Yac="],
			&"right_forearm": [400,
				"eNoV0FtqxDAQBEBYEDnWSsLTc4PE+7z/MVL+aIzVjQp03J/juL/GMf9uxzx9H+JsXmdv+Yxj6dYpuqVbuqVbuu1/v0bdT3nIU67/t3xG" +
				"zd9bubvmKQ/Ru7vcXfPqv6OWDaMYtWwYxShGMWrZbJtts222Dbf266e2zf6M8MMPP/zwww8//PDDDz/88DOv/jvCDz/88MMPP/zwww8/" +
				"/PDDDz/88MNvbnOb1d6xvWOzel5nb7FhNKO9YzOa0YxmtPvaff++G1kp"],
			&"torso": [3192,
				"eNoV1ltuG0kSBVCgCbkFf/R+TDLjlcUVzIzflizJ7u79r2AOPwIisyKzEPeoULzEt9Mlvp8u+eV0Pb89Xs+/Hq8Xfy/+ro9/XNcn9fV0" +
				"Xd9O1/is9IXvcf/+Xf04XdP6fX9aT+tpvayVtbJW1spaW2trba2t9X3N/nGfcZ+xPtbH+tzXn9Tz6bpd35/+WB++PawP39UP9aSe1c+H" +
				"df6qXDu7dnbt7NrZtfP92ot6fVxmW2Zb59+P66L/ov+i/6L/ov+i/6L/ov+iXwZLBuui/+rz1ef1v9OSyZLDksOSw5LDksOSw4on9ax+" +
				"qhf1elqyWbJZslmyWbJZqTf1pt7Um3pTr8yWzJbMlsyWzFbpLb2lt/SW3tIryyXLJcslyyXLJcvVeltv6229rVe+S75rvjysMbuMl4yX" +
				"jJeMl4zX6JfzknN8+PoQsg5Zh6xD1iHrkHV8eFFven6p33/E+ctDyD/kH/IP+Yf8Q/4h/5B/yD/kH/IP+YfcQ+4h95B7yD3kHnIPuYfc" +
				"Q+4h81j/PYXcQ+7hfzHWZ5+/qK/q2ylYBItgEXH//l39UE/qWf1UL+r1FCyCRbAIFsEiWASLYBEsgkXk6/vIN/XrfTAJJsEkmASTYBJM" +
				"gkkwCSZR9pQ9ZQ+bYBNsgk2wCTbBJtgEm2ATbU/b0/c9v9/HmJNVsIpxxjjDMxEj25EZr+AVvIJXjDOYBbNklsySWTJLZsksmSWzZJSM" +
				"klEySkbJKBnl+X799TEZJaNklAySQTJIBskgGSSDZJAMkkEyyPVd/VBP6ln9VC+njP8oe8PesDfs5ZW8klfySl7JK3klr+SVcd/7qt5O" +
				"mfan/Wl/2s8wGSbDZJgMk2EyTIbJMBkmw2SYDLOcUc4oZ5QzmCbTZJpMk2kyTabJNJkm02SaTJNptjPaGe2MdgbjZJyMk3EyTsbJOBkn" +
				"42ScjJNxMk6+yTf5Jt/km3zT85iexxwuw4Vv8k2+yTf5Ft/iW3yLb/EtvsW3+BbLYlnn++fXx2JZLItlsSyWdXXG1RlXZ1ydcXUG3+Jb" +
				"fItv8S2+xbf4Ft/iW3yLb/EtvsW3+Bbf4lt8i2/xLb7Ft/gW3+JbfItv8a24731Vb6fiW3yLb/EtvsW3+Bbf4lt8i2/xLb7Ft/gW3+Jb" +
				"fItv8S2+xbf4Ft/iW3yLb/EtvsW3+Bbf4lt8i2/xLb7Ft/gW3+JbfItv8S2+xbf4Ft/iW3yLb/EtvsW3+Bbf4lvz7c/iW57f8vzWsBpW" +
				"fItv3X2Pj3/V8emv5tycm3Nzbs7NuTk35/Yct+e4PcftOW7PcbNv9n2+X399bPbNvtk3+2bfnJtzc27Ozbk5N+fm3Jybc3Nuzs25OTfn" +
				"ZtpMm2kzbabNtJk202bace97PTW/5tf8ml/za37Nr/k1v+bX/Jpf82tezat5Na/m1byaV/NqXs2reTWv5tV8mk/zaT7Np/k0n+bTfJpP" +
				"82k+3fc9v983o2bUjJpRM2pG7RlsRs2o5+nP9gy2Z7BHpoyaUTNqRsNn+Ayf4TN8hs94L4734ngvzvnjw5w/qc/qi/qq7OM23IbbcBtu" +
				"w224DbfhNtzGO3K8I8c7crwjxztyvCPHO3K8I4frXO59f7+byz/q33fDePgO3+E7fIfv8B2+w3E4DseJ+/fv6od6Us/qp3pRr6fhOByH" +
				"43AcjsNxOA7H4Tgcx++W4Tf8ht/wG37Db/gNv+E3/MbvluE23IbbcBtuw224DbfhNtzG75bhNJyG0TAaRsNoGI3naBgNo+EzfLbMt8y3" +
				"zLfMt8y3zLfMt8y3zLfMt8y3zPf5Vb09bpnvi30X+y72+X24/T7cDDaDzWAz2Aw2g32xj8FmsGW95brluuW65brluuW6ZbhluGW4Zbhl" +
				"uGW1ZbVltWW1ZbVlsmWyZbJlsvu+Zr/5t/m32bfZt9n33Nef1PNpm3ub+zD3Ye7D3Ie5D3Mf5j7MfZj7MPdh7sPch7kPcx/nt4fDfIf5" +
				"DvMd5jvMd5jvMN9xeXt3XH6p3+pv9Y/6991hvsN8h7lu7nNzn5v73Nzn5j4397m5z819bu5zc5+bc27OuTnn5pybc/4PIWu27A=="],
			&"head": [2864,
				"eNoV1suKHbkSQNF7qEGDofH9HltSPCTVn9j1tP9/2KsGgoTQZK+Th4wf8f79R3w4n99/pOf0nJ7Lc3muz+8/5+/Hz/nivDpvzrvz4Xw+" +
				"fq7fTz/Xi/PqvDnvzofz+fQzzMIszMIszMIszNIszdIszdIszdKszMqszMqszMqszNqszdqszdqszdpsm22zbbbNttk2259PY/x+jPHi" +
				"vDpvzrvz4Xw+xvzlmGscGofGoXFoHPNr/ucx1q+noXVoHVqH1qF1aB1ax/rzNMIdzUPz0Dw0D81D89A8wp10R/vQPrQP7UP70D60j3Sn" +
				"3GEwGAwGg8FgMBgMBqPcaXdYDBaDxWAxWAwWg8Vod7Y7+/c/Y784r86b8+58OJ/On6c5fj0mm8lmsplsJpvJZrKZ489j8pl8Jp/JZ/KZ" +
				"fCafyWfOrzt/H5PRZDQZTUaT0WQ0GU1Gk9Fcf58mpxm/v894cV6dN+fd+XA+HffCPVYz3Uv30r10zzs6vaPTOzpZzXSP1yx3yp16+za9" +
				"u9O7OznNMmc1ecz2vH/9M7+699+npX1pX9qX9qV9aV/al/alfY2/j6V/6V/6l/6lf+lf+pf+pX/pX/qX/qV/6V/6l/6lf+lf+pf+Fb++" +
				"L/1L/9K/9C/9S//Sv/Qv/Svd07/0L/1L/9K/9C/9S//Sv8od/Uv/Knf0L/3Lf3cxWAxWm7d5m/f7v6s/vi0mi8nisXgEj+ARPIJH8Age" +
				"wSN4BI/gETyCR/AIHsEjeASP4BE8gkfwCB7BI3gEj+ARPIJH8AgewSN4BI/gETyCR/AIHsEjeASP4BE8gkfwCB7BI3gEj+AR5R6TYBJM" +
				"gkkwCSbBJJgEk2h3+uVbcAku0e//i3an3WETbGKbbTNGwSgZJaNklIySUTJKRskoGSWjZJSMklEySkbJKBklo2SUjJJRMkpGySgZJaNk" +
				"lIySUTJKRskoGSWjZJSMklEySkbJKBklo2SUjJJRMkpGySgZJaNklIySUTJKRskoGSWjZJSMklEySkbJKNsdRskoGSWj3K/fcr/9Pxkl" +
				"o2JUjIpRMSpGxagYFaNiVIyKUTEqRsWoGBWjYlSMilExKkbFqBgVo2JUjIpRMSpGxagYFaNiVIyKUTEqRsWoGBWjYlSMilExKkbFqBgV" +
				"o2JUjIpP8Sk+xaf4FJ/iU3yKT/lfFZtiU96fYlNcikvxKB7No3k0j+bRPJpH82gezaN5NI/m0TyaR/NoHs2jeTSP5tE8mkfzaB7No3k0" +
				"j+bRPJpHs2gWzaJZNItm0SyaRbNoDs2hOTSH5tAcmkNzaA7NoBk0g673f7s+vrX+1t9aW2trba1b69a6tW6tW+vWurVurVvr1rl1bp1b" +
				"59a5dW6dW+eeX3f+PrbOrXPr3Dq3zq1z69w6t86tc/uebI1b49a4NW59W9/2DdnatratbWvburau7buxdW3fjO233X7brWvr2r4ZW9vW" +
				"tn0ztr6t72g72o62o+1oO9qOtqPr6Dq6jq6j6+g6us78mv95HE1H09F0NB1NR9PRdDQdTUfPsUcce8SxRxx7xLFHHHvEsUccbUfXsUcc" +
				"e8SxRxx7xLFHHHvEsUccjUffsUcce8SxRxx7xLFHHHvEsUccrUfnsUcce8SxRxx7xLFHHHvEsUccBscecewRxx5x7BHHHnHsEccecewR" +
				"h83VfXVf3Vf31X11X91X79V79V69V+/Ve/VenVfn1Xl1Xp1X59V59V19V9/Vd/VdfVff1XV1XV1X19V1dV1dV8/Vc/VcPVfP1XP1XDvi" +
				"tSNeO+K1I1474rUjXjvis3fn2bvz7P/x7F159q48+x88ezeevRvP/vf/AQ3Tmsk="],
			&"cape": [2240,
				"eNoV1kmS4yAURdFweFUWAgFCaJq9+7b2v4c6HtxJJRX/8vQf4d3wsdkNn/jCN37wiz/sccBxswsf2134xBe+8YNf/GGPA444OXvGBVfc" +
				"cN/sxtN2N55x2Q67j82w+8QXvjfD8LEdhk984Rs//u0Xf9jjgCNOOOOCK26bgcfAY+Ax8Bh4DDyGcMIZ5oUrbrg7/8BzE8wMZgYzg5lh" +
				"+MEv/rDHAcdtcO/g3sG9g3sH84J5wbxgXjAvhPe5E8644Iob7njgiRf+bYMcghyCHMLo3Ojc6Nzo3PjcjuFjM4ZPfOEbP/jFH/Y44IgT" +
				"zptx/NiO4ye+8I0f/OIPexxwxAlnXPyfK26444EnXvi3GeNlO8YrbrjjAV7xhX/bKI8ojyiPKI8ojyiPKI/IJXKJXCKXyCVyieP7b3sc" +
				"cMQJZ1xwxQ13PPDEaxuj89H56Hx0PjrPLXKL3CK3yC1yi/F9nlv6t038Er/EL/FL/BK/xC/5Xsn3Sr5X8r2S75U4J86Jc+KcOCfOiXPi" +
				"nDgnzolzGt/nL7jihjseeOIF8zkmjolj4pg4Jo6JY+I42bvJ3k32brJ3k72b7N1k7yZ7N9m7yd5N7jG5x+Qek3tM7jG5x+Qek3tM7jGF" +
				"97kTzrjgihvueOCJF8zlP/Gf+E/8J/4T/4n/xH/iP/HPupl1M+tm1s3MN/PNfDPfrJtZN7NuZt3Mupl1M+tm1s2sm1k3s25mzplz5pw5" +
				"Z86Zc+acOWfOmXPmnHUz62bWzRxe+LfJ/DK/zC/zy/wKn8Kn8Cl8ivyK/Ir8ivyK/Ir8ivyK/Ir8ivwKl8KlcClcCpcS3udOOOOCK264" +
				"44EnXjBXfkV+RX5FfkV+hV/hV/gVfoVfNbeaW82t5lZzq7nV3GpuNbeaW82t5lb7V+1ftX/V/lX7V+1ftX/V/lX7V+1fNb+O7/MXXHHD" +
				"HQ888YL59q/av2r/qv2r9q/av2r/qv2b+c38Zn4zv5nfzG/mN3OZucxcZi4zl5nLPL7/tscBR5xwxgVX3HDHA0+8trP+zvo76++sv7P+" +
				"ztxmbjO3mdvMbeY2x/d5bvrbvH/N+9e8f83717x/zfvXvH/N+9e8f83717x/zfvXODfOjXPj3Dg3zo1z49w4N86Nc+PcvH/N+9e8f837" +
				"17x/zfvXvH/N+9c4No6NY+PYODaOjWPjuNi/xf4t9m+xf4v9W+zfYv8W+7fYv8X+LXJe5LzIeZHzIudFzoucF3uw2IMlvM+dcMYFV9xw" +
				"xwNPvGAu/4X/IvNF5ovMF5kvMl9k3vW2623X2663nWfn2Xl2nl1vu952ve162/W2623X2663XW+73na97Vw71861c+1cO9fOtXPtXDvX" +
				"zrXrbdfbrrer3xKr3xKr3xKr3xKrmauZq5mrmauZq5mrbFbZrLJZZbOat5q3mreat5q3mrf6xqtvvPotsfotsfotsZq3ymKVxSqL/9lC" +
				"1eg="],
			&"weapon": [220,
				"eNoNw7cRgDAQAMECnnaw8cd4JDwSnv4b4HZmQ+0l1IEjJ85cuHKjk0g7Glp67jwk1oYtT16SaMWaNx9JtWDJl59kmgeZFixZsWbDlh0N" +
				"LXsOHDlx5sKVGx09dx48efHmw5df8APsDTDl"],
		},
	},
}
