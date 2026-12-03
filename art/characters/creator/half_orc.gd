extends RefCounted

# Generated from build_meridian_pixels.py. Each part stores x, y, z and palette index.
const MODELS := {
	&"Fighter": {
		"rig": Vector3i(44, 8, 4),
		"palette": ["242731", "333c36", "3e302e", "44454e", "485862", "556d53", "5d4338", "7c8790", "7e9668", "88604a", "914d44", "a3adb0", "a68757", "a7ae77", "b87754", "bcb4a2", "d0ad70", "dfcba2"],
		"parts": {
			&"left_leg": [1264,
				"eNoV0zmu21AQRcGAq1KPJFPP9pf2vxQXg450gXcKEF/z7XjNd/fD/XS/3G/3x/11/9yXex+vtV3btV3btV3btV3btV3bfbaf43Xan/an" +
				"/Wl/2p/2p/1pf9qf9qf9aX/ZX/aX/WV/2V/2l/1lf9lf9tf7CN2hO3SH7tAdukN36A7doTvm2X6O0B26Q3foDt2hO3SH7tAdukN3aA7N" +
				"oTk0h+bQHJpDc2gOzaE59Ibe0Bt6Q2/oDb2hN/TG03vZ3na33W132912t93970iWZEmWZEmWZEmWnOf3L/d2nyNZkiVZkiVZkiVZkiVZ" +
				"kiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZ8rblSZ7kSZ7kSZ58PPfXUUzFVEzFVEzFVEzFVPNs3u5zFFMxFVMxFVMx" +
				"FVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxtf9dczVXczVXczVXczVXz7N7u8/RXM3V" +
				"XM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3UTM3UTM3UTM00PMMzPMMzPMMzPMMz82y+3PsY3//w" +
				"DM/wDM/wDM/wDM/wzD7bzzG+/2EapmEapmEapmEapmEapmEa3/9wDddwDddwDddwDddwDddqWA2rYTWshtWwGtZ767313npvvbfeW+/9" +
				"B1zh/4U="],
			&"left_boot": [1336,
				"eNoVz7et5FAQRUGPwIb0W1GOzj+fLRoH7Edcp/5mX/7m0KlLDz310luf5W/dZLfarXar3Wq32q12q916777L32a72W62m+1mu9lutpvt" +
				"ZrvZbra77W672+62u+1uu9vutrvtbnvYHXaH3WF3uk/3eS4xm3Ydut+XHnrqpbc++i7BERzBERzBERzBERzBERyx3tvfEizBEizBEizB" +
				"EizBEizBEiyx2fMET/AET/AET/AET/AET+z2uz1XcAVXcMXx/hfH51+c/jMGY9zGy30dS7Ima859n7r00FMvvfXRV78leZM3eZM3eZM3" +
				"eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZO3eIu35r5PXXroqZfe+uir" +
				"31K8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xdu8zdtz" +
				"36cuPfTUS2999F2atVmbtVmbtVmbtVmbtVl7vbe/pVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmb" +
				"tVmbtVmbdThn7u+pSw899dJbn2UYh3EYh3EYh3EYh3EYZ71332X4hm/4hm/4hm/4hm/4hm/4hm3Yhm3Yhm3Yhm3Yhm3YhmmYhmmYhmM4" +
				"huM/6vwC7w=="],
			&"left_arm": [964,
				"eNoV01mq20AURdFPgTMe3w4ilZRZpPFrPP85ZOmjQGYXZh2Envvfx3P/57ycj+25fzpfzvf2PLRDO7RDO7RDO7SlLW1pS1va0pZ2aqd2" +
				"aqd2aqd2apfn62uLnx/Op3M/f2+x/3kES7DE/vJbZwmW2O/+3oIneOLQeYIneIInDp0nlsYTPMETPLE0njg1nuAJnuCJU7u06+VofHH7" +
				"Lu3X54/kTM7kTM7kTM7kTM7kTM7kzP3u7y05kzM5kzM5kzM5kzM5kzM5kzM5kzM5kzM5kzM5kzM5kzMv/8uarMmarMmarMlarMVarMVa" +
				"rMVarMVarMVarLXf/b0Va7EWa7EWa7EWa7GW91y8xVu8xVu8xVu85V0XczEXczEXczEXczEXczEXczEXczEXczM3czM3czM3czM3czM3" +
				"czP3fvf31sfvRx/usTd7szd7szd7szd7L/eWeza0DW1D29A2tA1tQ9vQpzt2tB1tR9vRdrQdbUfb0Ta0DW1D29A2tA1tw/AO7/iGhnd4" +
				"h3d4h3M4h3N8R8M5nMM5nMM3fMM3vqXhG77hG77hGq7xLQ3XcA3XcA3HcPwHQHvReA=="],
			&"left_forearm": [1064,
				"eNoV1MmK40AQRVHohQ1eNP6VqrIiIuVFSQJ5V5MHeej6/+/o48XDRi9I3QsZepmP25f5JOfNy3zxu2xf52/5kePmdT7JWS6yyNXz2/Zt" +
				"/pQv+d68zT9ylJOc5SKLXOUmd3OP7W7+kM/Nbv6Sb/mRo5zWu/ksF/8XucpN7vLY7A76w3ndvS+r7v0qN7nLQ/6tuuH8pxsusoh+0A/6" +
				"QT/oR/2oH/WjftSP+lE/6if9pJ/0k37ST/pJP+nnj02Hu8Pd4e5wd/Nx3eHucHfzRRbPrnKTuzw23cEM9u7JfrisA3/gD/yBP/AH/sAf" +
				"+AN/DFfR4w/8MTz731VwCA7BIUYzHIJDcAgOMZrhETyCR0xmeMR0/xs8gkfwCB7BI3gEj+ARPIJH8AgewSN4BI/gETyCR/AIHskjeSSP" +
				"5JE8kkfySB7JI3kkj+SRPHJ49r+r5JE8kkfySB7JI3kkj+SRPJJH8kgeySN5JI/kkTySR/JIHskj3aPkkTzSPUoeySN5JI/kkRySQ+Ev" +
				"/IW/8Bf+wl/4C3/hL/eo8Bf+wl/4C3thL+zlHhX2wl7YC3vhLtyFu9yjwl24C3fhLve/cBfuwl24C3fZm7I3hbtwF+7CXbgLd8PSsDQs" +
				"zXub9zbvbXaw2cHmrOas5qzmrOas5qzmrOas5qxmB5sd7O12b7d7s73Z3mxvtjfb2+3ebu99E/a+CXvd3jdh75vwH7ig3xs="],
			&"right_leg": [1320,
				"eNoV0zmS20AQBEAD/yJm+oIhrfYi+f+nKGG0NRVRlRHAOj+Odf5zn+7Lfbsf93us5W15W96Wt+VteVu/x378cX/dh/vnPt2X+3Y/7s48" +
				"3evYp+wpq2vr2rq2rq1r69q69il73tn3sZf8kte/9W/9W//Wv/Xvu3/JL/klv+W3/Jbf8lt+y2/5Lb/lt/x+HWF32B12h91hd9gddofd" +
				"YXfYHY87+z7C7rA77A67w+6wO+wOu8PusDvsDpvD5rA5bA6bw+awOWwOm8PmsDnsDXvD3rA37A17w96wN+yNe++WDbmQC7mQC7mQi98j" +
				"WZIlWZIlWZIlWfJxvz/dy72PZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZMmQ5Ume5Eme5Eme" +
				"vD3xPIqpmIqpmIqpmIqpmOpxZ17ufRRTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVT" +
				"MRVTMRVTMbXvrrmaq7maq7maq7maqx937uXeR3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1" +
				"UzM1UzM1UzM10/AMz/AMz/AMz/AMzzzuzNO9jvH/D8/wDM/wDM/wDM/wDM+cd/Z9jP9/mIZpmIZpmIZpmIZpmIZpmMb/P1zDNVzDNVzD" +
				"NVzDNVzDddlw2XDZcNlw2XDZcNlw6bv0XfoufZe+S9+l7z/42BT3"],
			&"right_boot": [1336,
				"eNoVz0uupFAMRMEZUm+qAKft+rz976eDwRG+KCdxv+7jfpWi1mj11kff4z4v2Z12p91pd9qddqfdaXc+u99xX7aX7WV72V62l+1le9le" +
				"tpftZXvb3ra37W172962t+1te9vetmVXdmVXdnHHnRz1unSr9Lxbo9VbH331O4qjOIqjOIqjOIqjOIqjOOp8tn9HsRRLsRRLsRRLsRRL" +
				"sRRLsdRlz1M8xVM8xVM8xVM8xVM8ddvf9lzFVVzFVfX5V/X9V/GfsRjrMba76whrWPN67qg1Wr310Vc//R3hDW94wxve8IY3vOENb3jD" +
				"G97whje84Q1veMMb3vCGN7zhDW94wxve8IY3vOENb3jDG97whje84Q1veMMb3vCGN7zN27z9eu6oNVq99dFXP/0dzdu8zdu8zdu8zdu8" +
				"zdu8zdu8zdu8zdu8zdu8zdu8zdu8zdu8zdu8zdu8zdu8zdu8zdu8zdu8zdu8zdu8zdu8zdu8zdu8zdu8wzu883ruqDVavfXRV79jWId1" +
				"WId1WId1WId1WId1zmf7dwzrsA7rsA7rsA7rsA7rsA7rsA7rsA7rsA7rsA7rsA7rsA7rsA7rsA7rsA7rsA7rsA7rsA7rsC7nvp5v1Bqt" +
				"3vroeyzjMi7jMi7jMi7jMi7jns/udyzf8i3f8i3f8i3f8i3f8i3fsi3bsi3bsi3bsi3bsi3bMi3TMi3TcizHcvwHPcANXw=="],
			&"right_arm": [964,
				"eNoV01lq3FAQQNFPQWdN0RRU0xLspN12738POfp4IHELdArxrvXv41r/OU/na7nWl/Pt/CzX9vm4Nn3TN33TN33TN33Xd33Xd33Xd33X" +
				"d/3QDu3QDu3QDu3QTs/n9xK/v5yXcz//LLF+PoIpmGJ9eteZginWu7+X2D4ewRZswRabObZgC7Zgi83cbo4xGIMxdnOMwRiMwRi7ucMM" +
				"a7DGYYY1WIM1WOMwc2rn09HY47af2p/Xr7RD2iHtkHZIO6Qd0g5ph7RD2iHtkOvd30uyJ3uyJ3uyJ3uyJ3syJ3MyJ3MyJ3MyJ3PyJm/y" +
				"Jm/yJm/yJm+eOnMyJ3MyJ3MyJ3MxF3MxF3MxF3MxF3MxF3Mx13r391LMxVzMxVzMxVzMxVy8xVu8xVu8xVu8xVqsxVqsxVqsxVqsxVqs" +
				"xVqsxVqsxdqszdqszdqszdqszdqszdqsvd79vTRrszZrszZrszZrszZrszZrszZrszZrszZrszZrszZrszZnczZnczZnczbnMA3TuEvD" +
				"NEzDNEzDMzzjHg3P8AzP8Ix/PTzjDg3P8AzP8Iz/PDzjDg3P8AzP8Izvj+//B1Bb4Gc="],
			&"right_forearm": [544,
				"eNoV0DtuxDAMRVEghcpsKZKKMR/dJvPJZP/ryHFBwMaVeADd5mPc5tO8xm35Xr7Xaxxfd/MwT3P9/5r3OOb3xzF/zN3o7h7uHlOf+tKX" +
				"vnT7DvuOa9/Sl771rW9961vf+tb3exS3uMUtbnGLW9ziFrfmw+jc4ta8+t8odrGLXcsZdrGLXexazvCLX/zazvBrvz6LX/zwww8//PDD" +
				"Dz/88MMPP/zwM6/+N8IPP/zwww8//PDDDz/88MMPP/zww29+85vf/OY3v/nNb3579+Y3v/nNb3azm93evdnNbnazm9vc5rZ3b25zm9vc" +
				"087TztPO0/3T/dP9f6/HeiE="],
			&"torso": [3448,
				"eNoV1mtuGzsSgFFg4JsAfYEg20maj6oilQXMTG78tjz7X8Sc/kFYsovu5vlkWT/G8/FjPlpPx498Pn6OP9aj9WRdz1+On9P3zPw083P6" +
				"Xngenofn4Xl6np6n59fvyJfj7L+tf6xH68l6tq7vv1pv1vtxutbpWqdrna51utY5/Hz4+bh+/nGcrn269unap2uf08w0M81MM/OauR+n" +
				"ezrd0+meTvd0hrkwF+bCXJgLc+71dK+nez3d63nda5pLc2kuzeX961lmykyZKTNlpsyUmfp4ONfz13O9WK8ev/n6/rX1/x6t//5X6/9Y" +
				"fzx+tJ6sZ+vFerXerHfr42jO35y/OX9z/ub8zfmb8zfnb+OauR+NQWPQGDQGjUFj0Bg0Bo1BY9AYNAaNQWPQGDQGjUFj0Bg0Bo1BY9AY" +
				"NAaNQWPQGDQGjUFLc+Us5Sxlnkfj0Xg0Ho1H49F4tDJf969tmV/m1x+PH62nh8apcWqcGqd2Oa2Ph7Y/vvf+n6Mz68w6s86sM+vMOrPO" +
				"rDPrzDqzzqwz68w6s86sM+vMOrPOrI9r5n50Zp1ZZ9aZdWadWWfWmXVmfV5zn0fn1rl1bp1b59a5dW6dW+fWufUwy66z6+w6u86us+vs" +
				"OrvOrrPr5Vz8Or/Or9fjl15Plj38Or/Or/Pr/Dq/zq/z6/w6v86v8+v8Or/Or/Pr/Pp+/D74DX6D3+A3+A1+g9/gN/gNfoPf4Df4jWGO" +
				"4WA4GA6Gg+FgOBgOhmNcc3fr8xgcB8fBcXAcHAfHwXFwHBzHvP815qf1v78Gy8FysBwsB8vBcrAcLAfLEebDfJhP98N0MB1MB9PBdDAd" +
				"TAfTwXSkPWlP2sN2sB1sB9vhtTm8Nkc9fxn1YtnLdrAdbAfbwXawHWwH28F2sB1sB9vBdrAdbCfXyXVynVwn18l1cp1cJ9fJdXKdXCfX" +
				"Of5t2TfsG/Zxnpwn58l5cp6cJ+fJeXKe49p3tz6POe2b9k37mE/mk/lkPplP5pP5ZD6ZT+aT+WQ+w96wN+zlP/lP/pP/5D/5T/6T/+Q/" +
				"+U/+k/9M95z2p/1aTC2mFlOLqcXUYmoxtZhaTC2mFlOLqcXUYmoxtZhazHr8NrWYXufT63zW65dZb5a9Wsy6/z21mFrM9cfjR+vpYa5n" +
				"X1+sV4/ffH23Ph5Ci9AitAgtQovQIrQILUKL0CK0CC1Ci9AitAgtQovQIrQILUKL0CK0CC1Ci9AixrXvbn0eoUVoEVqEFqFFaBFahBah" +
				"RWgRWoQWoUVoEVqEFqFFaBFahBahRWgRWoQWoUVoEVqEFqFFaBFahBahRWgRWoQWoUVoEVqEFqFFaBFahBahRWgRWoQWoUVoEf4uQovQ" +
				"IurlW/i7CH8XUe9foj6s+9+hRWgRWoQWoUVoEVqEFqFFaBFXi/37e+x/vqcmqUlqkpqkJqlJapKapCapSWqSmqQmqUFqkBqkBqlBapAa" +
				"pAapQY5r7m59Hsk9uSf35J7ck3tyT+7JPbkn9+SerJN1sk7WyTpZJ+tknayTdbJO1sk3+Sbf5Jt8k2/yTb7JN/km3+SbfJNv8k2+yTf5" +
				"Jt/km17ryTf5ptd6eq0n3+SbfJNv8k2+yTf5Jt/km3yTb/JNvsW3+Bbf4lt8i2/xLb7Ft/gW3+JbfIttsS22xbbYFttiW2xrXDP3o7gW" +
				"1+JaXItrcS2uxbW41rzmPo9iWkyLaTEtpsW0mBbTYlr+L5b/i8WyWBbLYlksi2WxLJbFsvxfLIbFsBgWw2JYDIthMSyGxbDq/VsxLO/d" +
				"xbAYlvfu8t5dDMt7d3nvLoblvbu8dxfDxW1xW9wWt8VtcVvcFrfFbXFb3Ba3xW1xW9wWt8VtcVvcFrc1rpn7sbgtbovb4ra4LW6L2+K2" +
				"uC1ui9litpgtZovZYraYLWaL2WK2eC1ei9fitXgtXovX4rV4LV6L1WK1WC1Wi9VitVgtVovV8npbrBarxWqxWqwWq8VqsVqsFqvFarFa" +
				"l5XPENvn9O1z+ua0OW1Om9PmtDltTpvRZrQZbUab0Wa0Ge1x/fzj2Hw2n81n89l8Np/NZ/PZ85q5H5vP5rP5bD6bz+az+Ww+m8/ms/ls" +
				"PpvP5rP5bD6bz+az+Wyf03f9scxx2Vw2l81lc9lcts/qm8PmsDlsDpvD5rA57PXx/eZ8N+e7Od/N+W7Od3Oem/PcnOfmPDf3fXPfN/d9" +
				"c98393dzfzf3d8vruT31/PVWL9brw63efH23Ph5u6/71l9/7y+/75ff9Mv9/ijL8fg=="],
			&"head": [1396,
				"eNoV1Elu20AQQNFwIYCbIMh5rK6pdZNEU3z/fZ4WDYldJPGfLfKrHudXPc/reh/X9e+4xuO8huN4+W4vPnvfxzXv5zXN0izN0izN0qzM" +
				"3Of6uU+ZlVmZlVnbb/v9suz3v2Otx7nW03pZb8efve9jxd9zxd0y17A0LA1Lw9Kw0lzH0rF0LB1Lx9KxdKwy17K0LC1Ly9KytCwtq83b" +
				"XNPStDQtTevT1OZjf56XNa8z1t16WE/rc/w+QmfoDJ2hM3SGzghznaEzdEb+OUNraA2toTXSOVpDa2iNco7e0Bt6Q2+Uc/SG3tAb7RzN" +
				"oTk0h+bQHJpDc2iOMdMdYzavXzHvS4zZ/vs79v13ciRHciRHciRHciRHciRHciRHciRHciRHciRHciRHciRHciRHciRHciRHciRHciRH" +
				"ciRHciRHciRHciRHciRHjvncL8mSLDmvHzlvn+bb3n6exVIstT7fX9b7KJZiKZZiKZZiKZZiKZZiKZZiKZZiKZZiKZZiKZZiKZZiKZZi" +
				"KZZiKZZiKZZiKZZiKZZiKZZiKZZiKZZiKZbyeyqWYqn9uNR+/myWZmmWZmmWZmmWZmmWZmmWZmmWZmmWZmmWZmmWZmmWZmmWZmmWZmmW" +
				"ZmmWZmmWZmmWZmmWZmmWZmmWZmmWZmm/r+ZojvY/aY7mGO2jfbSP9lmfve9jtI/20T7aR/toH+2jfXSP7tE9ukf36B7do3s0j+bRPJpH" +
				"82gezaN59I7e0Tt6R+/0+zJ6R+9oHa3jWRjPwHgGtr6tb2vamrb3yta047P3fWw9W8/Ws71Ttp6tZ+vZeraerWfr2d4pW8/Ws/VsHbuf" +
				"l61j+7ttHTf3v7n/zb1u7nVz7c21N9feXPsf+rxBrQ=="],
			&"weapon": [148,
				"eNodzLcBgDAQwMAOF3isL+AxyQEHwv5jICiulAbZ7PjbzSgeAREJBzIKKhpOXLiNytSpOMxYsGKzykvF9yoBEQkHMgoqGk5c+F5PP9E6" +
				"vOEgIgY="],
		},
	},
	&"Rogue": {
		"rig": Vector3i(44, 8, 4),
		"palette": ["242731", "283b4b", "3e302e", "405969", "444258", "556d53", "5d4338", "78888c", "7c8790", "7e9668", "88604a", "a68757", "a7ae77", "bcb4a2", "d0ad70", "dfcba2"],
		"parts": {
			&"left_leg": [1264,
				"eNoV0zmu21AQRcGEm1KPJFPP9pf2vxQXg450gXcKEF/z7XjNd/fD/XS/3G/3x/11/9yXex+vtV3btV3btV3btV3btV3bfbaf43Xan/an" +
				"/Wl/2p/2p/1pf9qf9qf9aX/ZX/aX/WV/2V/2l/1lf9lf9tf7CN2hO3SH7tAdukN36A7doTvm2X6O0B26Q3foDt2hO3SH7tAdukN3aA7N" +
				"oTk0h+bQHJpDc2gOzaE59Ibe0Bt6Q2/oDb2hN/TG03vZ3na33W132912t93970iWZEmWZEmWZEmWnOf3L/d2nyNZkiVZkiVZkiVZkiVZ" +
				"kiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZ8rblSZ7kSZ7kSZ58PPfXUUzFVEzFVEzFVEzFVPNs3u5zFFMxFVMxFVMx" +
				"FVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxtf9dczVXczVXczVXczVXz7N7u8/RXM3V" +
				"XM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3UTM3UTM3UTM00PMMzPMMzPMMzPMMz82y+3PsY3//w" +
				"DM/wDM/wDM/wDM/wzD7bzzG+/2EapmEapmEapmEapmEapmEa3/9wDddwDddwDddwDddwDddqWA2rYTWshtWwGtZ767313npvvbfeW+/9" +
				"B2fyANA="],
			&"left_boot": [1336,
				"eNoVz7ex5EAQBUENwnn0m4Eu99+fSwgV6EE8Jf9mX/7m0KlLDz310luf5W/dZLfarXar3Wq32q12q916777L32a72W62m+1mu9lutpvt" +
				"ZrvZbra77W672+62u+1uu9vutrvtbnvYHXaH3WF3uk/3eS4xm3Ydut+XHnrqpbc++i7BERzBERzBERzBERzBERyx3tvfEizBEizBEizB" +
				"EizBEizBEiyx2fMET/AET/AET/AET/AET+z2uz1XcAVXcMXx/hfH51+c/jMGY9zGy30dS7Ima859n7r00FMvvfXRV78leZM3eZM3eZM3" +
				"eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZO3eIu35r5PXXroqZfe+uir" +
				"31K8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xdu8zdtz" +
				"36cuPfTUS2999F2atVmbtVmbtVmbtVmbtVl7vbe/pVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmb" +
				"tVmbtVmbdThn7u+pSw899dJbn2UYh3EYh3EYh3EYh3EYZ71332X4hm/4hm/4hm/4hm/4hm/4hm3Yhm3Yhm3Yhm3Yhm3YhmmYhmmYhmM4" +
				"huM//PwC9w=="],
			&"left_arm": [644,
				"eNoV0Ltx5DAQBFADMS3mYxAkw7iTtFzlH4QejDHYqOrXxdfxNV7Ht/tx7/Favpfv5Xvt72e8TtkpO2Wn7JRdskt2yS7Z9Yx5/Hdf7tv9" +
				"uLfb+WdMvVPv1Dv1Tr1zyfVOvVPv1DtPmd6pd+qdu/eS3bJbdr9HcIITnODEsbPHfUZwghOc4AQn1s5/R7CCFaxgBStOOS94wQte8OLW" +
				"wwxmbPN+RnKTm9zkJjePnX9GcpOb3OQmN9fOf0f6f8lOdrKTnexkp/+Y/OQnP/nJT37yk5/85Be/+MUvfvHr2Pln1PrnvNtRdpQdZUfZ" +
				"UXbU6f30bkvZUraULWVL2VKXN1vKlrKlbClbypayo+woO5rf/OY3v5nNbGYze+3sGc1qVrOa1axmNaMZzWhGM/4AAWiILQ=="],
			&"left_forearm": [584,
				"eNoV0T1OgzEQBFCJIiDlPNnZr4ptpeQ3goQA9z8HL8VUY+08yYfjZXc4XuVbbvIjv7vD+Hw4jC+5iH7oh37oh37qp37qp37qp37qp37p" +
				"l37pl37pl37pl/503pftsl22y3bZLttlu2yX7RpX0dsu2zXu/d+u7Jf9sl/TG/tlv+yX/ZreMBRDMdTyhqHW7bEYiqFOz091epFXeZN3" +
				"+ZDzPmxhC1vYwha2sIUtbGELW9jClnHv/3ZhC1vYwha2sIUtbGELW9jCFrawhS1sYQtb2MIWtrCFLWzN1mzN1mzN1mzN1mzN1v6s2Zqt" +
				"2ZqtuZqrudqfNVdzNVdzNVMzNVP7s2ZqpmZqpra9ubu5u7m7ubG5sbnxD5EteLc="],
			&"right_leg": [1320,
				"eNoV0zmS20AQBEAH7yJm+oIhrfYi+f+nKGG0NRVRlRHAOj+Odf5zn+7Lfbsf93us5W15W96Wt+VteVu/x378cX/dh/vnPt2X+3Y/7s48" +
				"3evYp+wpq2vr2rq2rq1r69q69il73tn3sZf8kte/9W/9W//Wv/Xvu3/JL/klv+W3/Jbf8lt+y2/5Lb/lt/x+HWF32B12h91hd9gddofd" +
				"YXfYHY87+z7C7rA77A67w+6wO+wOu8PusDvsDpvD5rA5bA6bw+awOWwOm8PmsDnsDXvD3rA37A17w96wN+yNe++WDbmQC7mQC7mQi98j" +
				"WZIlWZIlWZIlWfJxvz/dy72PZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZMmQ5Ume5Eme5Eme" +
				"vD3xPIqpmIqpmIqpmIqpmOpxZ17ufRRTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVT" +
				"MRVTMRVTMbXvrrmaq7maq7maq7maqx937uXeR3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1" +
				"UzM1UzM1UzM10/AMz/AMz/AMz/AMzzzuzNO9jvH/D8/wDM/wDM/wDM/wDM+cd/Z9jP9/mIZpmIZpmIZpmIZpmIZpmMb/P1zDNVzDNVzD" +
				"NVzDNVzDddlw2XDZcNlw2XDZcNlw6bv0XfoufZe+S9+l7z9KkhZB"],
			&"right_boot": [1336,
				"eNoVzzuypFAMREEPYxbVgEpSf97+9zOJcQJdopy8X/dxv0pRa7R666PvcZ+X7E670+60O+1Ou9PutDuf3e+4L9vL9rK9bC/by/ayvWwv" +
				"28v2sr1tb9vb9ra9bW/b2/a2vW1v27Iru7Iru7jjTo56XbpVet6t0eqtj776HcVRHMVRHMVRHMVRHMVRHHU+27+jWIqlWIqlWIqlWIql" +
				"WIqlWOqy5yme4ime4ime4ime4imeuu1ve67iKq7iqvr8q/r+q/jPWIz1GNvddYQ1rHk9d9Qard766Kuf/o7whje84Q1veMMb3vCGN7zh" +
				"DW94wxve8IY3vOENb3jDG97whje84Q1veMMb3vCGN7zhDW94wxve8IY3vOENb3jDG97mbd5+PXfUGq3e+uirn/6O5m3e5m3e5m3e5m3e" +
				"5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e4R3eeT131Bqt3vroq98xrMM6" +
				"rMM6rMM6rMM6rMM657P9O4Z1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WJdzX883ao1W" +
				"b330PZZxGZdxGZdxGZdxGZdxz2f3O5Zv+ZZv+ZZv+ZZv+ZZv+ZZv2ZZt2ZZt2ZZt2ZZt2ZZtmZZpmZZpOZZjOf4DT8ANZw=="],
			&"right_arm": [644,
				"eNoV0MmN5DAMQNGD8rJlAyUuIUwv5er8g5inAw/+BPgEv47v8Tp+zK95j9f5ZbRTO7Vzt2e8pj71qU996lO/tEu7tEu7nrGOL/Ntfsyv" +
				"eZvdP2Od/4w9YzEWYzEWY5320561WIu1WIu1WGvaX3bMxVzMxVzbvOxu7dbu9whvCG8IbwhviGO3x3xGsIMd7GAHO87d/0Zwgxvc4AY3" +
				"uDHtuMENbnCDG9y4dXawY9v3M5Kf/OQnP/l57P4ZyU9+8pOf/Dx3/xvJTnayk53sZCc3uclNbnKTm9zkJje5xS1ucYtb3Dp2/4ziFre4" +
				"xS1ucYtZzGIWs5jFK17xile8YhWrWM1oRjOa0W632+12n/v7Ge1fttvtdrvdbrd/2G632+12u/0fYwSSHA=="],
			&"right_forearm": [608,
				"eNoV0dtq40AQBFDYB20gH7Uzg7G6WrmTjeMk//8dOX4okCm564DO47Kdx6dct/P0PD3P67b/+5CLfMrt95d8b/t4/7OP//Ihev/d/Xcf" +
				"+qGf+qmfevd29/bbvamf+qVf+qVf+qVf+qVf+tPbfdku22W7bJftsl22y3bZrnERve2yXePW/2xlv+yX/ZresV/2y37Zr+kdhmIohlre" +
				"Yah1/VsMxVCnh7s6PcqTPMuLvMrbfdjCFrawhS1sYQtb2MIWtrCFLePW/2xhC1vYwha2sIUtbGELW9jCFrawhS1sYQtb2MIWtrCFLWzN" +
				"1mzN1mzN1mzN1mzN1r5ZszVbszVbczVXc7Vv1lzN1VzN1UzN1EztmzVTMzVTM7Xtw93D3cPdw43DjcONX9kmiFY="],
			&"torso": [2836,
				"eNoV1luO3DgSQFGghS7/9X5skYwIkukFzIztqsx69v4XMUcfAaRSpMV7UkD5+7gf3+PZvBzf6378GH/Ms3kx1/Xj+BG+s+aHNT/Cd+k6" +
				"XafrdF2uy3W5vv6Nehxn/2V+m2fzYu7m+v7VvJn34/Ss07NOzzo96/Ssc7g/3B/X/Y/j9OzTs0/PPj37DGvCmrAmrIlrzedxOtPpTKcz" +
				"nc50pnVpXVqX1qV1aZ2zns56OuvprOd11rKurCvryrrp/nR/uj/dn+5P9+f70fr/zK+/Wv9t/vj8bF6OpqVpaeP6fDcP82rejH1a2vg8" +
				"mp6mp+lpepqepqfpaXqanqan6Wl6mp6mp+lpepqepqfpaXqanqan6Wl6mp6mp+lpepqeVtZNZ57OPK3X1/Q1fU1f09f0tatvWr+sXb//" +
				"6v2/R9fbtXVtXVvX1rV1bV1b19a1dW1dW9fWtXVtXVvX1rV1bV1bj2vd19H1dX1dX9fX9XV9XV/X1/V1fT2t1dg1do1dY9fYNXaNXWPX" +
				"2DX26aw6u86us8/npz5fjD06u86us+vsOrvOrnPoHDqH33X06/qPz8/m5RjDtf6hf4zr+m4e5tW8mXfzYT7N1zEYDAaDwWAwGAwGg8Fg" +
				"MBiM+Px7xJf59+/BYXAYHAaHwWFwGBwGh8FhpPVpfVpfzsNj8Bg8Bo/BY/AYPAaPwWOUPWVP2cNlcBlcBpfh9x9+/zHvT2M+jL1cBpfB" +
				"ZXAZXIJLcAku0a/rPz4/mxdzNw/zat7Mu/k4YvzH2DfsG/bxC37BL/gFv+AX/IJf8Itx7fs0X0eEfWFf2McyWAbLYBksg2WwDJbBMlgG" +
				"y2AZaW/am/ZyDa7BNbgG1+AaXINrcA2uwTW4Rjlz2V/2Mw7GwTgYB+NgHIyDcTAOxsE4GAfjYByMg3Ewjvn8LRiHdy+8ezFfn2K+GXsZ" +
				"B+NgnIyTcTLOfl3/8fnZvJi7eZhX82bezceRjJNxMk7GyTgZJ+NknIyTcTJOxsk4x7Xv03wdyTgZJ+NknIyTcTJOxsk4GSfjZJyMk3Ey" +
				"TsbJOBkn42ScjJNxMk7GyTgZJ+NknIyTcTJOxsk4GSfjZJyMk3EyTsbJOBkn42ScjJNxMk7GyTgZp/c4GSfjnI9v6T1O73HO96ecH0/J" +
				"OC/j/euf3L//KdbFulgX62JdrIt1sS7WxbpYF+tiXWyLbbEttsW22BbbYltsa1zrPs3XUTyLZ/EsnsWzeBbP4lk8i2fxLJ7FsBgWw2JY" +
				"DIthMSyGxbAYFsNiWNyKW3ErbsWtuBW34lbciltxK27FrbgVt+JW3IpbcStu5d0sbsWtvJvl3Sxuxa24FbfJbXKb3Ca3yW1ym9wmm8lm" +
				"juvz3TzMq3kz7+bDfB6Ty+QyuUwuk8vkMrlMLpPLjGvd1zGZTCaTyWQymUwmk8lkMplMfxumvw2TxWQxWUwWk8VkMVlMFpPF9LdhMpgM" +
				"JoPJYDKYDCaDyWAymAzmfP82GUwGk8HSvTQujUvj0rg0Lo1L49K4NC6NS+PSuDQujUvj0rg0Lo1L49K49C19S9/St/QtfUvf0rf0LX1L" +
				"29K2tC1tS9vStrQtbUvb0rZ0LV1L19K1dC1dS9fStXQtv+3StXQtXdv/z7b/n22/4/Y7bo1b4x7X57t5mFfzZt7Nx7H1bX1b39a39W19" +
				"W9/Wt+Na83lsfVvf1rf1bX1b39a39W19W9/Wt/VtfVvf1rf1bX1b39a39Ww9W8/Ws/VsPVvPzZlvznxz5psz35z55ow3Z7w5480Zb85y" +
				"c5abs9yc5eaZN8+8eeatruvH8dPen/b8tOen7/4PujVjkw=="],
			&"head": [2864,
				"eNoV1kluJDYSQNFOCIJhoA0fSCRjIHmS0qy6/9qvFlxIEZv/IGXGy3x9vMw379378D69L+/78bJen17Wm/fufXif3pf3/fQSZmEWZmEW" +
				"ZmEWZmmWZmmWZmmWZmlWZmVWZmVWZmVWZm3WZm3WZm3WZm22zbbZNttm22yb7e+nMV4fY7x5796H9+l9ed+PMX955hqHxqFxaBwax/wz" +
				"/3mM9etpaB1ah9ahdWgdWofWsX6eRtjRPDQPzUPz0Dw0D80j7KQd7UP70D60D+1D+9A+0k7ZYTAYDAaDwWAwGAwGo+y0HRaDxWAxWAwW" +
				"g8VgMdrOtrNf/xr7zXv3PrxP78v79n6e5vj1mGwmm8lmsplsJpvJZo6fx+Qz+Uw+k8/kM/lMPpPPnH92fj8mo8loMpqMJqPJaDKajCaj" +
				"uX4/TU4zXv+e8ea9ex/ep/flfXv2wh6rmfbSXtpLe2kv7aU9VjPt8Zplr+yVvbJX9spe2eM1yx6z2eb98TzbnNFsv9+//pp/LPbvp8Vj" +
				"8Vg8Fo/FY/FYPBaPxWON34/FZDFZTBaTxWQxWUwWk8VkMVlMFpPFZDFZTBaTxWQxWUwWkxW//l5MFpPFZDFZTBaTxWQxWUxW2mOymCwm" +
				"i8lispgsJovJYrLKHpPFZDFZTBaTxWQxWUwWk9XmTFab9+c/q7+eF5fFZe3Xf9d+8/zMJtgEm2ATbIJNsAk2wSbYBJtgE2yCTbAJNsEm" +
				"2ASbYBNsgk2wCTbBJtgEm2ATbIJNsAk2wSbYBJtgE2yCTbAJNsEm2ASbYBNsgk2wCTbBJtgEm2ATbIJNsAk2wSbYBJtgE2yi7fTbc/AJ" +
				"PtGf/4u203YYBaPYZtuMUTBKRskoGSWjZJSMklEySkbJKBklo2SUjJJRMkpGySgZJaNklIySUTJKRskoGSWjZJSMklEySkbJKBklo2SU" +
				"jJJRMkpGySgZJaNklIySUTJKRskoGSWjZJSMklEySkbJKBklo2SUjJJRMkr/V8koGSWjZJT7/Tn3x/+TUTIqRsWoGBWjYlSMilExKkbF" +
				"qBgVo2JUjIpRMSpGxagYFaNiVIyKUTEqRsWoGBWjYlSMilExKkbFqBgVo2JUjIpRMSpGxagYFaNiVIyKUTEqRsWoGBWjYlSMilExKkbF" +
				"qBgVo/I/VnyKT/kbKj7FptgUk2LSTJpJM2kmzaSZNJNm0kyaSTNpJs2kmTSTZtJMmkkzaSbNpJk0k2bSTJpJM2kmzaSZNI/m0TyaR/No" +
				"Hs2jeTSPZtEsmkWzaBbNolk0i2bRHJpDc2gOzaHr67k5NIfm0AyaQfucaf2tv33GtM+Y5tAcNofNYXPYHDaHzWFz2Bw2h81gM9gMNoPN" +
				"YDPYDDaDPf/s/H5sBpvBZrAZbAabwWawGWwGm8H2fbQZbAabwWawGWz9W//2PbQZbAabwWawGWwGW//Wv30Hbe27Pp639q15a96+c7bW" +
				"rXX7ntk6t86j8Wg8Go/Go/FoPBqPvqPv6Dv6jr6j7+g788/853G0HW1H29F2tB1tR9vRdrQdXcc9ctwjxz1y3CPHPXLcI8c9cvQdbcc9" +
				"ctwjxz1y3CPHPXLcI8c9cvQdbcc9ctwjxz1y3CPHPXLcI8c9crQencc9ctwjxz1y3CPHPXLcI8c9chgc98hxjxz3yHGPHPfIcY8c98hx" +
				"jxw2V/fVfXVf3Vf31X11X71X79V79V69V+/Ve3VenVfn1Xl1Xp1X59V39V19V9/Vd/VdfVfX1XV1XV1X19V1dV09V8/Vc/VcPVfP1XPd" +
				"mteted2a16153ZrXrXndmv8BbSGQ0w=="],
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
		"rig": Vector3i(44, 8, 4),
		"palette": ["242731", "323c5a", "333c36", "3e302e", "3f314d", "465478", "556d53", "5d4338", "6e5d47", "778dab", "7da6a6", "7e9668", "88604a", "8acbc0", "a68757", "a7ae77", "b8a685", "bcb4a2", "d0ad70", "d7f0cc", "dfcba2"],
		"parts": {
			&"left_leg": [1264,
				"eNoV0zmu21AQRcGEm1KPJFPP9pf2vxQXg450gXcKEF/z7XjNd/fD/XS/3G/3x/11/9yXex+vtV3btV3btV3btV3btV3bfbaf43Xan/an" +
				"/Wl/2p/2p/1pf9qf9qf9aX/ZX/aX/WV/2V/2l/1lf9lf9tf7CN2hO3SH7tAdukN36A7doTvm2X6O0B26Q3foDt2hO3SH7tAdukN3aA7N" +
				"oTk0h+bQHJpDc2gOzaE59Ibe0Bt6Q2/oDb2hN/TG03vZ3na33W132912t93970iWZEmWZEmWZEmWnOf3L/d2nyNZkiVZkiVZkiVZkiVZ" +
				"kiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZ8rblSZ7kSZ7kSZ58PPfXUUzFVEzFVEzFVEzFVPNs3u5zFFMxFVMxFVMx" +
				"FVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxtf9dczVXczVXczVXczVXz7N7u8/RXM3V" +
				"XM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3UTM3UTM3UTM00PMMzPMMzPMMzPMMz82y+3PsY3//w" +
				"DM/wDM/wDM/wDM/wzD7bzzG+/2EapmEapmEapmEapmEapmEa3/9wDddwDddwDddwDddwDddqWA2rYTWshtWwGtZ767313npvvbfeW+/9" +
				"B2fyANA="],
			&"left_boot": [1336,
				"eNoVz7ex5EAQBUERyjn0m4Eu99+fSwgV6EE8Jf9mX/7m0KlLDz310luf5W/dZLfarXar3Wq32q12q916777L32a72W62m+1mu9lutpvt" +
				"ZrvZbra77W672+62u+1uu9vutrvtbnvYHXaH3WF3uk/3eS4xm3Ydut+XHnrqpbc++i7BERzBERzBERzBERzBERyx3tvfEizBEizBEizB" +
				"EizBEizBEiyx2fMET/AET/AET/AET/AET+z2uz1XcAVXcMXx/hfH51+c/jMGY9zGy30dS7Ima859n7r00FMvvfXRV78leZM3eZM3eZM3" +
				"eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZO3eIu35r5PXXroqZfe+uir" +
				"31K8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xdu8zdtz" +
				"36cuPfTUS2999F2atVmbtVmbtVmbtVmbtVl7vbe/pVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmb" +
				"tVmbtVmbdThn7u+pSw899dJbn2UYh3EYh3EYh3EYh3EYZ71332X4hm/4hm/4hm/4hm/4hm/4hm3Yhm3Yhm3Yhm3Yhm3YhmmYhmmYhmM4" +
				"huM/dXIETQ=="],
			&"left_arm": [644,
				"eNoV0LlxAzEQBEALhgIi9jHuC0MixaPyD0INY40bVE1P3WN7jsf2cr/uPR6779337ntf3/d4HLJDdsgO2SE7ZafslJ2y8x5z+3FP93K/" +
				"7u1W/hlT79Q79U69U+/c5Xqn3ql36p2HTO/UO/XO1XvKLtklu94jOMEJTnBiW9ntPiM4wQlOcIIT+8r/RrCCFaxgBSsOOS94wQte8OLS" +
				"c72+ghnLvO6R3OQmN7nJzW3ln5Hc5CY3ucnNfeV/I/2/ZCc72clOdrLTf0x+8pOf/OQnP/nJT37yi1/84he/+LWt/DNq/3be7Sg7yo6y" +
				"o+woO+rwfni3pWwpW8qWsqVsqdObLWVL2VK2lC1lS9lRdpQdzW9+85vfzGY2s5m9r+wezWpWs5rVrGY1oxnNaEYz/gGf1Yl7"],
			&"left_forearm": [976,
				"eNoV0jty20AQBNCQZTlR6Szc6dnIAEQilfixZNm6/zn8GHSyjdrqV9jj6/vh+HqRq9wOx9ObODs5Ozk7Pc7uh+PZ+dn52fnZ+dn5+X4Y" +
				"vz7kU/7Il/yVf4ex3H+O5bd8iH7RL/pFv+hX/apf9at+1a/6Vb/qN/2m3/SbftNv+k2/6V/f5F0ucpWb2GP/sH/YP+wf9g/7h/3D/mH/" +
				"sH/YPx7798vL2K/PY7/J/aV4iqd4iqd4iqd4iqd4avkUPU/x1PLovw/FVEzFVKtvmIqpmIqpVt9wFVdx1eYbrtq+fhRXcRVXcRVXcRVX" +
				"cRVXcRVXcRVXcRVXcRVXcRVXcdXubL881X6Vm9yfwha2sIUtbGELW9jCFrawhS1sWR799yFsYQtb2MIWtrCFLWxhC1vYwha2sIUtbGEL" +
				"W9jCFrawhS1sYQtb2MIWtrCFLWxhC1vYsl+e47/Ff8t+f262Zmu2Zmu2Zmu2Zmu29g6brdmardmaq7maq73D5mqu5mquZmqmZmrvsJma" +
				"qZmaqZmaqZmaqZmaqZmaqZmaqZmaqZmaqZmaqZmaqb3D5mme9g6nrdPWaeu0a9o17ZrunO6c7pzunO6a7prumu76D+Z0y/s="],
			&"right_leg": [1320,
				"eNoV0zmS20AQBEAH7yJm+oIhrfYi+f+nKGG0NRVRlRHAOj+Odf5zn+7Lfbsf93us5W15W96Wt+VteVu/x378cX/dh/vnPt2X+3Y/7s48" +
				"3evYp+wpq2vr2rq2rq1r69q69il73tn3sZf8kte/9W/9W//Wv/Xvu3/JL/klv+W3/Jbf8lt+y2/5Lb/lt/x+HWF32B12h91hd9gddofd" +
				"YXfYHY87+z7C7rA77A67w+6wO+wOu8PusDvsDpvD5rA5bA6bw+awOWwOm8PmsDnsDXvD3rA37A17w96wN+yNe++WDbmQC7mQC7mQi98j" +
				"WZIlWZIlWZIlWfJxvz/dy72PZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZMmQ5Ume5Eme5Eme" +
				"vD3xPIqpmIqpmIqpmIqpmOpxZ17ufRRTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVT" +
				"MRVTMRVTMbXvrrmaq7maq7maq7maqx937uXeR3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1" +
				"UzM1UzM1UzM10/AMz/AMz/AMz/AMzzzuzNO9jvH/D8/wDM/wDM/wDM/wDM+cd/Z9jP9/mIZpmIZpmIZpmIZpmIZpmMb/P1zDNVzDNVzD" +
				"NVzDNVzDddlw2XDZcNlw2XDZcNlw6bv0XfoufZe+S9+l7z9KkhZB"],
			&"right_boot": [1336,
				"eNoVzzuypFAMREETZ9bUgEpSf97+9zOJcQJdopy8X/dxv0pRa7R666PvcZ+X7E670+60O+1Ou9PutDuf3e+4L9vL9rK9bC/by/ayvWwv" +
				"28v2sr1tb9vb9ra9bW/b2/a2vW1v27Iru7Iru7jjTo56XbpVet6t0eqtj776HcVRHMVRHMVRHMVRHMVRHHU+27+jWIqlWIqlWIqlWIql" +
				"WIqlWOqy5yme4ime4ime4ime4imeuu1ve67iKq7iqvr8q/r+q/jPWIz1GNvddYQ1rHk9d9Qard766Kuf/o7whje84Q1veMMb3vCGN7zh" +
				"DW94wxve8IY3vOENb3jDG97whje84Q1veMMb3vCGN7zhDW94wxve8IY3vOENb3jDG97mbd5+PXfUGq3e+uirn/6O5m3e5m3e5m3e5m3e" +
				"5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e4R3eeT131Bqt3vroq98xrMM6" +
				"rMM6rMM6rMM6rMM657P9O4Z1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WJdzX883ao1W" +
				"b330PZZxGZdxGZdxGZdxGZdxz2f3O5Zv+ZZv+ZZv+ZZv+ZZv+ZZv2ZZt2ZZt2ZZt2ZZt2ZZtmZZpmZZpOZZjOf4DyCcOvQ=="],
			&"right_arm": [644,
				"eNoV0DFuwzAMQNFJQy9lyQYikjpCmzRO73+IPg0c/AnwCX4cz/Y4XubXvNuj/xita13ru93tMfShD33oQx/6qZ3aqZ3aebd5/JineZlf" +
				"8za7f9rs38aeMRmTMRmTMbv9sGdN1mRN1mRN1hz2px1zMidzMuc2T7tLu7Tr3cIbwhvCG8Ib4tjtNp8W7GAHO9jBjr77XwtucIMb3OAG" +
				"N4YdN7jBDW5wgxuXfr2+gh3bvu6W/OQnP/nJz2P3T0t+8pOf/ORn3/2vJTvZyU52spOd3OQmN7nJTW5yk5vc5Ba3uMUtbnHr2P3Tilvc" +
				"4ha3uMUtZjGLWcxiFq94xSte8YpVrGItxmIsxmIst5fby+3V9/fdln+53F5uL7eX28s/XG4vt5fby+1/ACCTag=="],
			&"right_forearm": [544,
				"eNoV0DtuxDAMRdHSCLKoSCpGfHSbzCeT/a8jxwUBG1fiAXQbj+M2nuZ13Kbv6Xu+jv11Nw/zNNf/r3kfe3x/7vFj7kZ3d7u7hz70qU99" +
				"6vZt+/a1b+pTX/rSl770pS996et9FLe4xS1ucYtb3OIWt8bD6Nzi1rj631HsYhe7pjPsYhe72DWd4Re/+LWc4dd6fRS/+OGHH3744Ycf" +
				"fvjhhx9++OFnXP3vCD/88MMPP/zwww8//PDDDz/88MMPv/nNb37zm9/85je/+e3dm9/85je/2c1udnv3Zje72c1ubnOb2969uc1tbnNP" +
				"O087TztP90/3T/f/AZR7e+c="],
			&"torso": [4224,
				"eNoV19ty3DgSRdFQTFR36GFe+m9aJJCZAFjtuy3bctu6e/7/I2bVwwlVSaBI7n1AgH/3+9Pf8VN+nf6u+9NN/1d+yi+5fH843YTfGXNj" +
				"zE34Xfqevqfv6Xv5Xr6X75f/UY4Z/1zdzEveyNurm+Xz8nn5fPh8vLm+Od5ebe3utLUf8lN+yb08yKM8yfNpc02ba9pc0+aaNte0dX/v" +
				"/t4vf385ba5xc42ba9xc4xbGhDFhTBgTlzGvp821b659c+2ba9/SuDQujUvj0rg0zj1t7mlzT5t72tzTVsaVcWVcGecet/FO3ouxw9hh" +
				"7DB2GDuMHcbisOGw4bBN46fx84N8lE/yWb7I7dW2/rne1ht5K8YuY5exy9hl7DJ2Gbtur/b2/bS3u//s7Yf86/NP+XXa8drx2vvl8708" +
				"yKM8ybO8yOtpx2zHbMdsx2zHbMdsx2zHbMdsx2zHbMdsx2zHbMdsx2zHbMdsx2zHbMdsx2zHbMdsx2zHbMdsx2zHbC/jcNtx23Hbx524" +
				"/uFYDHcMdwx3DHcMdwx3DPfhWBx3HHccdxx3HHccdxz3+el6n5/li9zKV7/7Jt/FOaZz6OCO7a6D+3rn53v5IB+vW/t2ang27Bp2DbuG" +
				"XcOuYdewa9g17Bp2DbuGXcOuYdewa9g17Bp2DbsWl3G/Tw2/hl/Dr+HX8Gv4Nfwafg2/hl9LYzFsGDYMG4YNw4Zhw7Bh2DBs9XrdMGwY" +
				"Ngzb+CDf5U5+/Kdh2cbPP9v4Jf4Hlg3LhmUbz8a8XDUs23xz3ebbU5vv5L18kI/yST7LF7mVr8Z9k+9yJ86x/jl1zDpmXQe7DnYd7DrY" +
				"dbB337HsWPZ++X4vD/IoT/IsL/Iqv08dz45nx7Pj2fHseHY8O54dzx6vf/T4Lf/7o2PaMe2Ydkw7ph3TjmnHtGPa0/g0Po0v14Ntx7Zj" +
				"27Ht2HZsO7Yd245tL8eUY8oxGPfxRt7KO3kvH+SjfJLP8kVu5at8k+9yJ87HQ9fprtN93Pvdgzxe9/Hkp/PpdOeh63TX6a7TXae7Tned" +
				"7jx0HjoPnYc+vwrmE/N5J85x8aDTfb318528lw/y8RT8BD/BT/AT/AQ/wU94zobnbHjOhudseM5GezlF/yqO647rjuMxeAweg8fgMXgM" +
				"HoPH4DH65bhX+X2KcFw4LhzHaXAanAanwWlwGpwGp8FpcBqcBqeRjk3HpmP5DX6D3+A3+A1+g9/gN/gNfoPf4DfKNZfjy/FcB9fBdXAd" +
				"XAfXwXVwHVwH18F1cB1cB9fBdXAdXAfXwXVwHVwH18F1cB1cB9fBdXAdXMf418+f1zF++el85lyMxz9jPInzcR1cB9fBdXAdXAfXwXVY" +
				"B8I6ENaBsA6E51d4foXnV3h+BdfBdXAdXAfXwXVwHRfX65N8li9yKzwuTBYm6+6UupC6kLqQupC6kLqQupC6kLqQupC6kLqQupC6kLqQ" +
				"upC6kLqQupC6kLqQupC6kLqQupC6kP1y3Kv8PqUupC6kLqQupC6kLqQupC6kLqQupC6kLqQupC6kLqQupC6kLqQupC6kLqQupC6kLqQu" +
				"pC6kLqQupC6kLqQupC6kLqQupC6kLqQupC6kLqQupC6kLqQupC6kLqQupC6kLqQupC6kLqQupC6kLqQupC6kLqQupC6kLqQupC6keZ/m" +
				"fZr3qQs5Hq7T8zc9f3M8/zfHy1+pC6kLqQupC6kLqQupC6kLqQupC6kLqQupC6kLqQupC2ktS/uptJalfULaJ6R9QtonpH1C2iekfULa" +
				"J+Ry/HL8cvxy/PrxV9qDpT1Y2oPl8e6q9KP0o/Sj9KP0o/Sj9KP0o/Sj9KP0o/Sj9KP0ofSh9KH0ofSh9KH0ofSh9KH6Zdyr/D6VDpQO" +
				"lA6UDpQOlA6UDpQOlA6UDpQOlA4U78V78V68F+/Fe/FevBfvxXvxXrwX18V1cV1cF9fFdXFdXBfXxXVxXVwX18V1cV1cF9fFdXFdXBfX" +
				"xXVxXVwX18V1cV1cF9dl3pd5X+Z9cV3mfXFdXJd5X+Z9cV1cF9fFdXFdXBfXxXVxXVwX18V1cV1cF9fFdZn3Zd6XeV/mfZn3Zd6XeV/m" +
				"fZn3Zd6XeV/mfZn3Zd6XeV9cD24Ht4Pbwe3gdnA7uB38Df5Gv3y+lwd5lCd5lhd5PQ3uBneDu8Hd4G5wN7gb3A3uRlzG/T4N3gZvg7fB" +
				"2+Bt8DZ4G7wN3ob9zrDfGXwNvgZfg6/B1+Br8DX4GnwNe8bB0+Bn8DP4GRwMDgYHw3wb5tsw34Z1dlhnh3V2WGfHePbT/+BgcDA4GBwM" +
				"DgYHg4NhnR3W2WGdHdbZYZ0d1tlhnR3W2cHB4GBwMDgYHAwOBgeDg4ntxHHiOHGcOE4cJ44Tx4njxHHiOHGcOE4cJ44Tx4njxHHiOHGc" +
				"OE4MJ4YTw4nhxHBiODGcGE4MJ4YTv4nfxG/iN/Gb+E38Jn4Tv2m/OPGb+E38Jm4Tt4nbxG3iNnV36u7U3am70z5x2idO3KZ94rRPnPaJ" +
				"0z5x2idO+8SJ28Rt4jZxm/aJ0z5x2idO+8SJ28Rtecdb3vGWzi2dW1gtrFa/fL6XB3mUJ3mWl9PCaeG0cFo4LZwWTgunhdOKy5jX08Jp" +
				"4bRwWjgtnBZOC6eF08Jp4bRwWjgtnBZOC6eF08Jp4bRwWhgtjBZGC6OFzcJmYbOwWdgsbJZ5vXBZ+rT0aenT0qelT0uflneR5V1keRdZ" +
				"3kWWOb3M6WVOL3N6eXYvXVqe3ct7yPIesryHLO8hBzYHNgc2BzYHNgcWBxYHFgcWh3s+3PPhng/3fLi3w70d7u2oy3fHuJfDvRzu5TBf" +
				"Dtd7uN7D9R6u93C9x7z8/qN8ks/yRW6vDu+gh+s7vIMe1pbD2nJYWw5ry2FtOawth7XlsLacXePZtZ1d29m5z8579jw9e56enfPsnGfn" +
				"PLvns/Xq7J7P1p6zteds7fk/K5SFVA=="],
			&"head": [1396,
				"eNoV1DmO20AQQFGDgRIGhgHfZtS1tW5ia/PcP/dT0JDYRRL/zYj8qsf5Vc/zut7Hdf07rvE4r+E4Xr7bi8/e93HN+3lNszRLszRLszQr" +
				"M/e5fu5TZmVWZmXW9tt+vyz7/e9Y63Gu9bRe1tvxZ+/7WPH3XHG3zDUsDUvD0rA0rDTXsXQsHUvH0rF0LB2rzLUsLUvL0rK0LC1Ly2rz" +
				"Nte0NC1NS9P6NLX52J/nZc3rjHW3HtbT+hy/j9AZOkNn6AydoTPCXGfoDJ2Rf87QGlpDa2iNdI7W0Bpao5yjN/SG3tAb5Ry9oTf0RjtH" +
				"c2gOzaE5NIfm0ByaY8x0x5jN61fM+xJjtv/+jn3/nRzJkRzJkRzJkRzJkRzJkRzJkRzJkRzJkRzJkRzJkRzJkRzJkRzJkRzJkRzJkRzJ" +
				"kRzJkRzJkRzJkRzJkRzJkWM+90uyJEvO60fO26f5trefZ7EUS63P95f1PoqlWIqlWIqlWIqlWIqlWIqlWIqlWIqlWIqlWIqlWIqlWIql" +
				"WIqlWIqlWIqlWIqlWIqlWIqlWIqlWIqlWIql/J6KpVhqPy61nz+bpVmapVmapVmapVmapVmapVmapVmapVmapVmapVmapVmapVmapVma" +
				"pVmapVmapVmapVmapVmapVmapVmapVna76s5mqP9T5qjOUb7aB/to33WZ+/7GO2jfbSP9tE+2kf7aB/do3t0j+7RPbpH9+gezaN5NI/m" +
				"0TyaR/NoHr2jd/SO3tE7/b6M3tE7WkfreBbGMzCega1v69uatqbtvbI17fjsfR9bz9az9WzvlK1n69l6tp6tZ+vZerZ3ytaz9Ww9W8fu" +
				"52Xr2P5uW8fN/W/uf3Ovm3vdXHtz7c21N9f+BxD7RKE="],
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
				"eNod0slu20AARMFrDrYOyiexI4vTorLvzh5bS5T/v6aUQ0PkgBAeCrPJcbXJyc6ruxzsaCe7vv9Zb/O42jrf/n++rOfpcDtPRzvZ+XbO" +
				"w2r2zRzncR7nuZ77Nn/XY9rcjOnOtk/GNPsdVtvZYnt7bi/spW9e2WvPb+ytvbP39sE+2if7bPf2xb7aN/tuP+yn/bLf/ufB76Mdbofm" +
				"oXloHtEUTdEUTdEUTdEUTdEUTdEUTdEUTdEUTdEUTdEUTdEUTdEUTdEUTdEUTdEUTdHEa/AavAavwWvk2nRZj6vXs/PTMiuzMiuzMiuz" +
				"MiuzMiuzMiuzMiuzMiuzMiuzMiuzMiuzMiuzMiuzMiuzMiuzMiuzMut0sKOdbsqrvMqrvMqrvMqrvMqrvMqrvMqrvMqrvMqrvMqrvMqr" +
				"vMqrvMqrvMqrvMqrvMqrvMqr0RM9ufZc1mW1c75zN3fu5s7Z4nlxfxf3d3F/F+d773vve+//ADwts6g="],
		},
	},
	&"Cleric": {
		"rig": Vector3i(44, 8, 4),
		"palette": ["242731", "333c36", "3e302e", "4a574d", "505846", "556d53", "5d4338", "6e5d47", "777d64", "7e9668", "88604a", "a68757", "a7ae77", "abb092", "bcb4a2", "d0ad70", "dfcba2", "f5cb83"],
		"parts": {
			&"left_leg": [1264,
				"eNoV0zmu21AQRcGAq1KPJFPP9pf2vxQXg450gXcKEF/z7XjNd/fD/XS/3G/3x/11/9yXex+vtV3btV3btV3btV3btV3bfbaf43Xan/an" +
				"/Wl/2p/2p/1pf9qf9qf9aX/ZX/aX/WV/2V/2l/1lf9lf9tf7CN2hO3SH7tAdukN36A7doTvm2X6O0B26Q3foDt2hO3SH7tAdukN3aA7N" +
				"oTk0h+bQHJpDc2gOzaE59Ibe0Bt6Q2/oDb2hN/TG03vZ3na33W132912t93970iWZEmWZEmWZEmWnOf3L/d2nyNZkiVZkiVZkiVZkiVZ" +
				"kiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZ8rblSZ7kSZ7kSZ58PPfXUUzFVEzFVEzFVEzFVPNs3u5zFFMxFVMxFVMx" +
				"FVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxtf9dczVXczVXczVXczVXz7N7u8/RXM3V" +
				"XM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3UTM3UTM3UTM00PMMzPMMzPMMzPMMz82y+3PsY3//w" +
				"DM/wDM/wDM/wDM/wzD7bzzG+/2EapmEapmEapmEapmEapmEa3/9wDddwDddwDddwDddwDddqWA2rYTWshtWwGtZ767313npvvbfeW+/9" +
				"B1zh/4U="],
			&"left_boot": [1336,
				"eNoVz7ex5EAQBUENwnn0m4Eu99+fSwgV6EE8Jf9mX/7m0KlLDz310luf5W/dZLfarXar3Wq32q12q916777L32a72W62m+1mu9lutpvt" +
				"ZrvZbra77W672+62u+1uu9vutrvtbnvYHXaH3WF3uk/3eS4xm3Ydut+XHnrqpbc++i7BERzBERzBERzBERzBERyx3tvfEizBEizBEizB" +
				"EizBEizBEiyx2fMET/AET/AET/AET/AET+z2uz1XcAVXcMXx/hfH51+c/jMGY9zGy30dS7Ima859n7r00FMvvfXRV78leZM3eZM3eZM3" +
				"eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZO3eIu35r5PXXroqZfe+uir" +
				"31K8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xdu8zdtz" +
				"36cuPfTUS2999F2atVmbtVmbtVmbtVmbtVl7vbe/pVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmb" +
				"tVmbtVmbdThn7u+pSw899dJbn2UYh3EYh3EYh3EYh3EYZ71332X4hm/4hm/4hm/4hm/4hm/4hm3Yhm3Yhm3Yhm3Yhm3YhmmYhmmYhmM4" +
				"huM//PwC9w=="],
			&"left_arm": [964,
				"eNoV00uK20AYhdFpgwZZjf8XRCopu8jD7W7vfw85GhTIfIU5F6HH/vfjsf9zns7n9thfzpfzvT0O7dAO7dAO7dAObWlLW9rSlra0pZ3a" +
				"qZ3aqZ3aqZ3a5fn62uLnp/Ny7ufvLfY/H8ESLLE//dZZgiX2u7+34AmeOHSe4Ame4IlD54ml8QRP8ARPLI0nTo0neIIneOLULu16Ohpf" +
				"3L5L+/X6kZzJmZzJmZzJmZzJmZzJmZy53/29JWdyJmdyJmdyJmdyJmdyJmdyJmdyJmdyJmdyJmdyJmdy5uV/WZM1WZM1WZM1WYu1WIu1" +
				"WIu1WIu1WIu1WIu19ru/t2It1mIt1mIt1mIt1vKei7d4i7d4i7d4i7e862Iu5mIu5mIu5mIu5mIu5mIu5mIu5mJu5mZu5mZu5mZu5mZu" +
				"5mZu5t7v/t76+P3Rh3vszd7szd7szd7szd7LveWeDW1D29A2tA1tQ9vQNvTpjh1tR9vRdrQdbUfb0Xa0DW1D29A2tA1tQ9swvMM7vqHh" +
				"Hd7hHd7hHM7hHN/RcA7ncA7n8A3f8I1vafiGb/iGb7iGa3xLwzVcwzVcwzEc/wFBNdOG"],
			&"left_forearm": [856,
				"eNoV0j1OHFEUhFHJwRA5YC+8WzUR3S1mCM2PDcaw/3X4ENzk1UjzHanvHn7d3D08uWf34l5v7i7eLt4u3i7eLt6u3q7ert6u3q6vN+v+" +
				"7bTu391f9+H+uc/T2n7/WNsf9+bsm32zb/bNvtt3+27f7bt9t+/23X7YD/thP+yH/bAf9sOueWlempfmpXlpXpqX5qV5aV6al+aleWle" +
				"382PT7fr8dm93I7+0T/6R//oH/2jf/SP/tnenV3/6J/te/86DcMwDMPsfsMwDMMwDLP7DcdwDMccfsMxx8fP4RiO4RiO4RiO4RiO4RiO" +
				"4RiO4RiO4RiO4RiO4RiOcIQjHOEIRzjCEY5whCMc4QhHtu/96xSOcIQjHOEIRzjCEY5whCMc4QhHOMIRjnCEIxzhCEc4whGOcIQjHOEI" +
				"RzjCEY5whKMc5ShHOcpRjnKUoxz1PZWjHOUoRxnKUIb6nspQhjKUofqrv/rre6r+6q/+6q/+6q/+6q/+6q/+6q/+6q/+6q/+6q/+s56z" +
				"nrOes/8++++z//4PwNGxRw=="],
			&"right_leg": [1320,
				"eNoV0zmS20AQBEAD/yJm+oIhrfYi+f+nKGG0NRVRlRHAOj+Odf5zn+7Lfbsf93us5W15W96Wt+VteVu/x378cX/dh/vnPt2X+3Y/7s48" +
				"3evYp+wpq2vr2rq2rq1r69q69il73tn3sZf8kte/9W/9W//Wv/Xvu3/JL/klv+W3/Jbf8lt+y2/5Lb/lt/x+HWF32B12h91hd9gddofd" +
				"YXfYHY87+z7C7rA77A67w+6wO+wOu8PusDvsDpvD5rA5bA6bw+awOWwOm8PmsDnsDXvD3rA37A17w96wN+yNe++WDbmQC7mQC7mQi98j" +
				"WZIlWZIlWZIlWfJxvz/dy72PZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZMmQ5Ume5Eme5Eme" +
				"vD3xPIqpmIqpmIqpmIqpmOpxZ17ufRRTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVT" +
				"MRVTMRVTMbXvrrmaq7maq7maq7maqx937uXeR3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1" +
				"UzM1UzM1UzM10/AMz/AMz/AMz/AMzzzuzNO9jvH/D8/wDM/wDM/wDM/wDM+cd/Z9jP9/mIZpmIZpmIZpmIZpmIZpmMb/P1zDNVzDNVzD" +
				"NVzDNVzDddlw2XDZcNlw2XDZcNlw6bv0XfoufZe+S9+l7z/42BT3"],
			&"right_boot": [1336,
				"eNoVzzuypFAMREEPYxbVgEpSf97+9zOJcQJdopy8X/dxv0pRa7R666PvcZ+X7E670+60O+1Ou9PutDuf3e+4L9vL9rK9bC/by/ayvWwv" +
				"28v2sr1tb9vb9ra9bW/b2/a2vW1v27Iru7Iru7jjTo56XbpVet6t0eqtj776HcVRHMVRHMVRHMVRHMVRHHU+27+jWIqlWIqlWIqlWIql" +
				"WIqlWOqy5yme4ime4ime4ime4imeuu1ve67iKq7iqvr8q/r+q/jPWIz1GNvddYQ1rHk9d9Qard766Kuf/o7whje84Q1veMMb3vCGN7zh" +
				"DW94wxve8IY3vOENb3jDG97whje84Q1veMMb3vCGN7zhDW94wxve8IY3vOENb3jDG97mbd5+PXfUGq3e+uirn/6O5m3e5m3e5m3e5m3e" +
				"5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e4R3eeT131Bqt3vroq98xrMM6" +
				"rMM6rMM6rMM6rMM657P9O4Z1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WJdzX883ao1W" +
				"b330PZZxGZdxGZdxGZdxGZdxz2f3O5Zv+ZZv+ZZv+ZZv+ZZv+ZZv2ZZt2ZZt2ZZt2ZZt2ZZtmZZpmZZpOZZjOf4DT8ANZw=="],
			&"right_arm": [928,
				"eNoV00mK2wAQBdCtQYucqDUF13SEdOL2cP875GlR2OIX/FcI3de/t/v6zzzMz3Jfn+Zl3st9+77dN/km3+SbfJNv8k2+y3f5Lt/lu3yX" +
				"7/JdfsgO2SE7ZIfskB2y0//ztcTXj3ma6/97ifX7FkzBFOvDs5wpmGK98s8S259bsAVbsMVmjy3Ygi3YYrO322MMxmCM3R5jMAZjMMZu" +
				"77DDGqxx2GEN1mAN1jjsnLLzYWTscdlP2e/nr3RDuiHdkG5IN6Qb0g3phnRDuiHdkOuVf5ZkT/ZkT/ZkT/ZkT/ZkTuZkTuZkTuZkTubk" +
				"Td7kTd7kTd7kTd485czJnMzJnMzJnMzFXMzFXMzFXMzFXMzFXMzFXOuVf5ZiLuZiLuZiLuZiLubiLd7iLd7iLd7iLdZiLdZiLdZiLdZi" +
				"LdZiLdZibb7+un5f5r00X/M1X/M1X/M1X69X/lmar/mar/mar/mar/mar/mar/mar/mar/mar/mar/mar/mardmabRiGYXwvs17PT/My" +
				"72X0j/7xrYz+0T/6R/94n6N/fCejf/SP/tE/3uXoH9/J6B/9o3/0/weOYNm/"],
			&"right_forearm": [544,
				"eNoV0DtuxDAMRVEghbqsKZKKMR/dJvPJZP/ryHFBwMaVeADd5mPc5tO8xm35Xr7Xaxxfd/MwT3P9/5r3OOb3xzF/zN3o7h7uHlOf+tKX" +
				"vnT7DvuOa9/Sl771rW9961vf+tb3exS3uMUtbnGLW9ziFrfmw+jc4ta8+t8odrGLXcsZdrGLXexazvCLX/zazvBrvz6LX/zwww8//PDD" +
				"Dz/88MMPP/zwM6/+N8IPP/zwww8//PDDDz/88MMPP/zww29+85vf/OY3v/nNb3579+Y3v/nNb3azm93evdnNbnazm9vc5rZ3b25zm9vc" +
				"087TztPO0/3T/dP9f630eh4="],
			&"torso": [4656,
				"eNoV1+mOGzkSRWFg4GkLMAw/T1skI4JkVnvf3S7X7nn/h5hPPy5KskmJee5JJvX3uDn9Hdfy+/R33Zxej19yLb/l8v729Dr8mzGvjXkd" +
				"/i29T+/T+/S+vC/vy/vLZ5Q5859nr9clb+Tts9fb6+319vrw+vD6ePvs3H+ezv1fuZbfciO3cif38nA6W9PZms7WdLamszWdh/8f/n9c" +
				"/v/xdLbGszWerfFsjecwJowJY8KYuIx5Op2t/WztZ2s/W/s5jUvj0rg0Lo1L41zT2TWdXdPZNZ1d07mMK+PKuDKunl6cXed5vpP3Yvw0" +
				"fho/jZ/GT+On8fPx+RmPMx5nPM7LnGXO+iAf5ZN8li/yVW5enNet3Jl37+/DizOGZwzPGJ63+dv8bf42f5u/zd/m76/PWv9xav3nf1r/" +
				"V355fS2/Tw3LhmUbl9c3cit3ci8P8ihPp4Znw7Ph2fBseDY8G54Nz4Znw7Ph2fBseDY8G54Nz4Znw7Ph2fBseDY8G54Nz4Znw7Ph2fBs" +
				"eLYyDs+GZ8OzzZ9i/dNcbBu2DduGbcO2YduwbdPc+fSi4dvwbfg2fBu+Dd+Gb8O34dvwbfi29U2+yw/xPcv3rF8+41p+P2/4N/wb/g3/" +
				"hn9bj8/b/ufU9ht5K75DB00HTQdtP77q/fupY99x7jh3nDvOHeeOc8e549xx7jh3nDvOHeeOc8e549xx7jh3nHtcxv05daw71h3rjnXH" +
				"umPdse5Yd6w71j2Nxbvj3fHueHe8O94d7453x7vj3fHueHe8+/wgP+Sn/Pufjnuf13/1+Vt8Bu4d9457x73j3nHvuPf15tTXW3kn7+WD" +
				"fJRP8lm+yFf5Zux38T24d9w77h33jnvHvePece+4d9w77h33vq9fDXwHvoPbg9uD24Pbg9tjeI/7wH2My/sbuZU7uZcHeZQn+XMa2A/s" +
				"B/YD+4H9wH5gP7Af2I94+u+IP/K//w78B/4D/4H/wH/gP/Af+A/8RxqfxqfxZT16GHoYehh6GHoYehh6GHoYehhlTplT5uhjzDfyVt7J" +
				"e/kgH+WTfJYv8lW+yXf5IT/F9+lsuFeGe2XMm7/GvBXfp7Ohs6GzobOhs+FeGe6V4V4Z7pXhXhnulaGzobOhs6Gzsb4J7gv39VN8j86G" +
				"zobOhs6GzobOhs6GzobOhs6Ge2W4V8Z+J+/lg3w8hR5Dj6HH0GPoMfQYegzPgPAMCM+A8AwIz4Doj6cY38S8Yd4wT9+h79B36Dv0HfoO" +
				"fYe+Q98xLvOe5M8pwrwwL8zTfeg+dB+6D92H7kP3ofvQfeg+dB+6jzQ3zU1zeRA8CB4ED4IHwYPgQfAgeBA8CB4ED6Ksucwv8zkRnAhO" +
				"BCeCE8GJ4ERwIjgRnAhOBCeCE8GJ4ERwIjgRnAhOBCeCE8GJ4ERwIjgRnAhOBCeCE8GJmNcvgxPhPg73ccy7v2Lei+/jRMynV8GJ4ERw" +
				"IjgRnAhOBCfC/hn2z7B/hv0z3MfhPg73cbiPgxOxfvmMa/n9PNaNv7dy5/W9vw/y+Dw4EZwITgQnghPBibg4sT/JZ/kiX0XfG7uN3f55" +
				"Ss4kZ5IzyZnkTHImOZOcSc4kZ5IzyZnkTHImOZOcSc4kZ5IzyZnkTHImOZOcSc4kZ3Jc5j3Jn1NyJjmTnEnOJGeSM8mZ5ExyJjmTnEnO" +
				"JGeSM8mZ5ExyJjmTnEnOJGeSM8mZ5ExyJjmTnEnOJGeSM8mZ5ExyJjmTnEnOJGeSM8mZ5ExyJjmTnEnOJGeSM8mZ5ExyJjmTnEnOJGeS" +
				"M8mZ5ExyJjmTnEnOJGeSM8mZtI8kZ5IzOW9fpn0k7SM5H/7K+ShPr5IzyZnkTHImOZOcSc4kZ5IzyZnkTHImOZOcSc4kZ5IzyZnkTHIm" +
				"OZOcSc4kZ5Iz6dyTzj3p3JOeubnfv8z9QT7KJ/ksX+SrfJPv8kN+yr+v8vjnZR5v5K28e1k8Kh4Vj4pHxaPiUfGoeFQ8Kh4Vj4pHxaPi" +
				"TfGmeFO8Kd4Ub4o3xZviTY3LuCf5cyquFFeKK8WV4kpxpbhSXCmuFFeKK8WV4kfxo/hR/Ch+FD+KH8WP4kfxo/hR/ChOFCeKE8WJ4kRx" +
				"ojhRnChOFCeKE8WJ4kRxojhRnChOFCeKE8WJ4kRxojhRnChOFCeKE8WJ4kRxojhRnChOlH2kOFGcKPtI2UeKE8WJ4kRxojhRnChOFCeK" +
				"E8WJ4kRxojhRnChOFCeKE8WJ4kRxojhRnChOFCeKE8WJso+UfaTsI2UfKftI2UfKPlL2kbKPlH2k7CNlHyn7SNlHyj5SnJgcmByYHJgc" +
				"mByYHJgcmHqeep7j8vpGbuVO7uVBHuXpNHU8dTx1PHU8dTx1PHU8dTx1POMy7s9p6nfqd+p36nfqd+p36nfqd+p3OrtNZ7ep16nXqdep" +
				"16nXqdep16nXqdfp7Db1OfU49Tj1OHU1dTV1NXU1dTV1NXU1dTV1NXU158PLqavpHDB1NXU1dTV1NXU1dTV1NZ0DpnPAdA6YzgHTOWA6" +
				"B0zngOkcMHU1nQOmc8DU1XQOmM4BU1fTOWA6B0xdTV1NXU1dTV1NXU1dTV0tHSy8F94L74X3wnvhvfBeeC+8F94L74X3wnvhvfBeeC+8" +
				"F94L74X3wnphvbBeWC+sF9YL64X1wnphvXBeOC+cF84L54XzwnnhvHBeOC+cF84L54Xvwnfhu/Bd+C58F74L34Xvci8sfBe+C9/lbLyc" +
				"jZez8XI2Xs7Gy9l44bvwXfgufJd7YbkXlnthuRcWvgvfhe/Cd+G78F34LnwXvgvfhe9yNt5+S2+/pTePN483rhvXPS6vb+RW7uReHuTx" +
				"tDHdmG5MN6Yb043pxnRjuuMy5um0Md2Ybkw3phvTjenGdGO6Md2Ybkw3phvTjenGdGO6Md2Ybky3380b043pxnRjuucv/2YenhvPjefG" +
				"c+O58dx+P28sN1c3VzdXN1c3VzdXt31l21e2fWXbVzaWG8uN5cZyY7gx3BhuDDeGG8ON4V6PrzaGm6Obo9szZvtdt/2u237XHTgeOB44" +
				"HjgeOB64HbgduB24Hfgc+Bz4HPgcOBw4HDgcdXlvjms+XPPhmg/36zFvXhzzVu6eH/Pe3wd5fH64zsN1Hq7zcJ2H6zxc5+E6D9d5uM7D" +
				"dR6u81hPLw7Px8Pz8fB8PKz9sPbD2o/L2rfx2/ht/P767Mr6r6z7yrqvrOvKmq48E648E65875XvvfK9Vz7zymde+cyrw+vD6+Pts/8D" +
				"2TTyLg=="],
			&"head": [1396,
				"eNoV1Elu20AQQNFwoQWBIMh9rK6pdZNEU3z/fZ4WDYldJPGfLfKrHudXPc/reh/X9e+4xuO8huN4+W4vPnvfxzXv5zXN0izN0izN0qzM" +
				"3Of6uU+ZlVmZlVnbb/v9suz3v2Otx7nW03pZb8efve9jxd9zxd0y17A0LA1Lw9Kw0lzH0rF0LB1Lx9KxdKwy17K0LC1Ly9KytCwtq83b" +
				"XNPStDQtTevT1OZjf56XNa8z1t16WE/rc/w+QmfoDJ2hM3SGzghznaEzdEb+OUNraA2toTXSOVpDa2iNco7e0Bt6Q2+Uc/SG3tAb7RzN" +
				"oTk0h+bQHJpDc2iOMdMdYzavXzHvS4zZ/vs79v13ciRHciRHciRHciRHciRHciRHciRHciRHciRHciRHciRHciRHciRHciRHciRHciRH" +
				"ciRHciRHciRHciRHciRHjvncL8mSLDmvHzlvn+bb3n6exVIstT7fX9b7KJZiKZZiKZZiKZZiKZZiKZZiKZZiKZZiKZZiKZZiKZZiKZZi" +
				"KZZiKZZiKZZiKZZiKZZiKZZiKZZiKZZiKZbyeyqWYqn9uNR+/myWZmmWZmmWZmmWZmmWZmmWZmmWZmmWZmmWZmmWZmmWZmmWZmmWZmmW" +
				"ZmmWZmmWZmmWZmmWZmmWZmmWZmmWZmm/r+ZojvY/aY7mGO2jfbSP9lmfve9jtI/20T7aR/toH+2jfXSP7tE9ukf36B7do3s0j+bRPJpH" +
				"82gezaN59I7e0Tt6R+/0+zJ6R+9oHa3jWRjPwHgGtr6tb2vamrb3yta047P3fWw9W8/Ws71Ttp6tZ+vZeraerWfr2d4pW8/Ws/VsHbuf" +
				"l61j+7ttHTf3v7n/zb1u7nVz7c21N9feXPsfErlCbQ=="],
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
				"eNoV0EmO20AQBMCjAfMwfxKLZnclve/L2KPt/19w6JCQ1FBnkrGv52VfL3KV27KX33V52svvuj2N03kZp4tc5baM9UWcuTPcGevj7L6M" +
				"cu7ucHe4Ox53y/nmbPPfzdl2W+bpRc5ykas8zu7L1Dv1Tr1T79Q79U69U+/UO/VOvVPv3Jzrnrqn7vno3u5L62/9rb/1t/7W3+ub173u" +
				"Ml71On22RA55K+/kvXyQj/7zST77/kW+yjf5Lj/kp/yS3/JHnuWv///zad97tPdo79Heo71Hl/2yX/bLftkv+2W/7Jf9sl/2y37ZL/tl" +
				"v+yX/bJf9st+2S/7Zb/sl/2yz6t5Na/m1byaV/NqXs2reTWv5hVWYRVWYRVO4RRO4RRO4RRO4RRO4RRO4RRO4RRO4RRO4RRO4RRO4RRO" +
				"4RRO4RRO4RRO4ZT1se15OIVTOIVTOIVTOIVTOIVTOIVTOIVTOIVTOIVTOIVTOIVTOIVTOIVTOIVTOIVTOIVTGIVRGIXR4RkPz3h4xsMz" +
				"Hu4c7hzuHO78B9DvxQk="],
		},
	},
	&"Ranger": {
		"rig": Vector3i(44, 8, 4),
		"palette": ["242731", "304c42", "3e302e", "436354", "4e4c3a", "556d53", "5d4338", "6e5d47", "739176", "78918a", "7e9668", "88604a", "a7ae77", "ad794c", "b8ad86", "bcb4a2", "d0ad70", "dfcba2"],
		"parts": {
			&"left_leg": [1264,
				"eNoV0zmu21AQRcGEm1KPJFPP9pf2vxQXg450gXcKEF/z7XjNd/fD/XS/3G/3x/11/9yXex+vtV3btV3btV3btV3btV3bfbaf43Xan/an" +
				"/Wl/2p/2p/1pf9qf9qf9aX/ZX/aX/WV/2V/2l/1lf9lf9tf7CN2hO3SH7tAdukN36A7doTvm2X6O0B26Q3foDt2hO3SH7tAdukN3aA7N" +
				"oTk0h+bQHJpDc2gOzaE59Ibe0Bt6Q2/oDb2hN/TG03vZ3na33W132912t93970iWZEmWZEmWZEmWnOf3L/d2nyNZkiVZkiVZkiVZkiVZ" +
				"kiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZkiVZ8rblSZ7kSZ7kSZ58PPfXUUzFVEzFVEzFVEzFVPNs3u5zFFMxFVMxFVMx" +
				"FVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxFVMxtf9dczVXczVXczVXczVXz7N7u8/RXM3V" +
				"XM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3VXM3UTM3UTM3UTM00PMMzPMMzPMMzPMMz82y+3PsY3//w" +
				"DM/wDM/wDM/wDM/wzD7bzzG+/2EapmEapmEapmEapmEapmEa3/9wDddwDddwDddwDddwDddqWA2rYTWshtWwGtZ767313npvvbfeW+/9" +
				"B2fyANA="],
			&"left_boot": [1336,
				"eNoVz7ex5EAQBUENyln0m4Eu99+fSwgV6EE8Jf9mX/7m0KlLDz310luf5W/dZLfarXar3Wq32q12q916777L32a72W62m+1mu9lutpvt" +
				"ZrvZbra77W672+62u+1uu9vutrvtbnvYHXaH3WF3uk/3eS4xm3Ydut+XHnrqpbc++i7BERzBERzBERzBERzBERyx3tvfEizBEizBEizB" +
				"EizBEizBEiyx2fMET/AET/AET/AET/AET+z2uz1XcAVXcMXx/hfH51+c/jMGY9zGy30dS7Ima859n7r00FMvvfXRV78leZM3eZM3eZM3" +
				"eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZM3eZO3eIu35r5PXXroqZfe+uir" +
				"31K8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xVu8xdu8zdtz" +
				"36cuPfTUS2999F2atVmbtVmbtVmbtVmbtVl7vbe/pVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmbtVmb" +
				"tVmbtVmbdThn7u+pSw899dJbn2UYh3EYh3EYh3EYh3EYZ71332X4hm/4hm/4hm/4hm/4hm/4hm3Yhm3Yhm3Yhm3Yhm3YhmmYhmmYhmM4" +
				"huM/DwsC/w=="],
			&"left_arm": [644,
				"eNoV0Ltx5DAQBFADMS3mYxAkw7iTtFzlH4QejDHYqOrXxdfxNV7Ht/tx7/Favpfv5Xvt72e8TtkpO2Wn7JRdskt2yS7Z9Yx5/Hdf7tv9" +
				"uLfb+WdMvVPv1Dv1Tr1zyfVOvVPv1DtPmd6pd+qdu/eS3bJbdr9HcIITnODEsbPHfUZwghOc4AQn1s5/R7CCFaxgBStOOS94wQte8OLW" +
				"wwxmbPN+RnKTm9zkJjePnX9GcpOb3OQmN9fOf0f6f8lOdrKTnexkp/+Y/OQnP/nJT37yk5/85Be/+MUvfvHr2Pln1PrnvNtRdpQdZUfZ" +
				"UXbU6f30bkvZUraULWVL2VKXN1vKlrKlbClbypayo+woO5rf/OY3v5nNbGYze+3sGc1qVrOa1axmNaMZzWhGM/4AAWiILQ=="],
			&"left_forearm": [520,
				"eNoV0DtOBTEUREGJYMSG3u2eCNtr4A/7XwdF0NGxXZIfL+/X4+XDPu3Lvu3neqzXp8d6s3fTl770pS9961vf+ta3vvWtb/3oRz/60Y9+" +
				"9KOfn2u4wx3ucIc73OEOd7izPkznDnfWf/+9hj3sYc92hj3sYQ97tjP84Q9/jjP8OV/Pwx9++OGHH3744Ycffvjhhx9++Fn//fcKP/zw" +
				"ww8//PDDDz/88MMPP/zwww+//PLLL7/88ssvv/z69/LLL7/8sssuu/697LLLLrvccsutfy+33HLLvb15e/P25u3+7f7t/h8jGGuQ"],
			&"right_leg": [1320,
				"eNoV0zmS20AQBEAH7yJm+oIhrfYi+f+nKGG0NRVRlRHAOj+Odf5zn+7Lfbsf93us5W15W96Wt+VteVu/x378cX/dh/vnPt2X+3Y/7s48" +
				"3evYp+wpq2vr2rq2rq1r69q69il73tn3sZf8kte/9W/9W//Wv/Xvu3/JL/klv+W3/Jbf8lt+y2/5Lb/lt/x+HWF32B12h91hd9gddofd" +
				"YXfYHY87+z7C7rA77A67w+6wO+wOu8PusDvsDpvD5rA5bA6bw+awOWwOm8PmsDnsDXvD3rA37A17w96wN+yNe++WDbmQC7mQC7mQi98j" +
				"WZIlWZIlWZIlWfJxvz/dy72PZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZEmWZMmQ5Ume5Eme5Eme" +
				"vD3xPIqpmIqpmIqpmIqpmOpxZ17ufRRTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVTMRVT" +
				"MRVTMRVTMbXvrrmaq7maq7maq7maqx937uXeR3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1V3M1" +
				"UzM1UzM1UzM10/AMz/AMz/AMz/AMzzzuzNO9jvH/D8/wDM/wDM/wDM/wDM+cd/Z9jP9/mIZpmIZpmIZpmIZpmIZpmMb/P1zDNVzDNVzD" +
				"NVzDNVzDddlw2XDZcNlw2XDZcNlw6bv0XfoufZe+S9+l7z9KkhZB"],
			&"right_boot": [1336,
				"eNoVzzuypFAMREEPZ/bUgEpSf97+9zOJcQJdopy8X/dxv0pRa7R666PvcZ+X7E670+60O+1Ou9PutDuf3e+4L9vL9rK9bC/by/ayvWwv" +
				"28v2sr1tb9vb9ra9bW/b2/a2vW1v27Iru7Iru7jjTo56XbpVet6t0eqtj776HcVRHMVRHMVRHMVRHMVRHHU+27+jWIqlWIqlWIqlWIql" +
				"WIqlWOqy5yme4ime4ime4ime4imeuu1ve67iKq7iqvr8q/r+q/jPWIz1GNvddYQ1rHk9d9Qard766Kuf/o7whje84Q1veMMb3vCGN7zh" +
				"DW94wxve8IY3vOENb3jDG97whje84Q1veMMb3vCGN7zhDW94wxve8IY3vOENb3jDG97mbd5+PXfUGq3e+uirn/6O5m3e5m3e5m3e5m3e" +
				"5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e5m3e4R3eeT131Bqt3vroq98xrMM6" +
				"rMM6rMM6rMM6rMM657P9O4Z1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WId1WJdzX883ao1W" +
				"b330PZZxGZdxGZdxGZdxGZdxz2f3O5Zv+ZZv+ZZv+ZZv+ZZv+ZZv2ZZt2ZZt2ZZt2ZZt2ZZtmZZpmZZpOZZjOf4DYcANbw=="],
			&"right_arm": [644,
				"eNoV0MmN5DAMQNGD8rJlAyUuIUwv5er8g5inAw/+BPgEv47v8Tp+zK95j9f5ZbRTO7Vzt2e8pj71qU996lO/tEu7tEu7nrGOL/Ntfsyv" +
				"eZvdP2Od/4w9YzEWYzEWY5320561WIu1WIu1WGvaX3bMxVzMxVzbvOxu7dbu9whvCG8IbwhviGO3x3xGsIMd7GAHO87d/0Zwgxvc4AY3" +
				"uDHtuMENbnCDG9y4dXawY9v3M5Kf/OQnP/l57P4ZyU9+8pOf/Dx3/xvJTnayk53sZCc3uclNbnKTm9zkJje5xS1ucYtb3Dp2/4ziFre4" +
				"xS1ucYtZzGIWs5jFK17xile8YhWrWM1oRjOa0W632+12n/v7Ge1fttvtdrvdbrd/2G632+12u/0fYwSSHA=="],
			&"right_forearm": [544,
				"eNoV0DtuxDAMRVEghZBdRVIx5qPbZD6Z7H8dOS4I2LgSD6DbfIzbfJrXuC3fy/d6jePrbh7maa7/X/Mex/z+OOaPuRvd3cPdY+pTX/rS" +
				"l27fYd9x7Vv60re+9a1vfetb3/p+j+IWt7jFLW5xi1vc4tZ8GJ1b3JpX/xvFLnaxaznDLnaxi13LGX7xi1/bGX7t12fxix9++OGHH374" +
				"4Ycffvjhhx9+5tX/Rvjhhx9++OGHH3744Ycffvjhhx9++M1vfvOb3/zmN7/5zW/v3vzmN7/5zW52s9u7N7vZzW52c5vb3PbuzW1uc5t7" +
				"2nnaedp5un+6f7r/D6TVeg8="],
			&"torso": [3824,
				"eNoV12tyE0kWgNGIVjQ0/3o7qCrzPjKLBcwMYDAPm37sfwlz9CMDyZUl1f2OyjLv59fb+3iyvtze19fbfX62nqwv1uP58+0efmbP3Z57" +
				"+Fl6np6n5+l5eV6el+eP16jn2zE+Wp+sJ+uL9dV6/Pyb9d36cTu81+G9Du91eK/Dex3T8en4fBz/eTu89+G9D+99eO8j7Al7wp6wJx57" +
				"Xm6Hazpc0+GaDtd0pH1pX9qX9qV9aZ9rPVzr4VoP13o8rrXsK/vKvrKvHW/H2/F2vB1vx/vH7by/vjvvv96dh38P/47/3c7x8bdzfLI+" +
				"e/xkfbmdZjvNds7H46/Ws/XN+m55HbOd8+V2mu8032m+03yn+U7zneY7zXea7zTfab7TfKf5TvOd5jvNd5rvNN9pvtN8p/lO853mO813" +
				"mu8032m+03yn+c6yr11zu+a237yneU/znuY9zXua93zM2/Yve9en38b7L2/G+6/Ws/XN+m79eDPuT5Zjd8fujt0duzt2fxz7ab28G7oN" +
				"3cb9r3fjsP+w/7D/sP+w/7D/sP+w/7Bf36HvOOw/PT49Hv+9Db2HtkPboe3Qdmg7tB3aDm2HtkPboe3Qdmg7tB3aDm2HtkPboe2Ix77X" +
				"29B36Dv0HfoOfYe+Q9+h79B36DvSXo2HxkPjofHQeGg8NB4aD42HxqNdq85D56HzaHO3uXUeOg+dh85D56Hz0HnoPN8/vZlaT62n1lPr" +
				"qfXUer7/ab3a88v667d5//xm6j/1n/pP/af+U/+p/9R/6j/1n/pP/afuU/ep+9R96j51n7pP3afuU/ep+dR8aj59xqfP+PQZnz7j02d8" +
				"Ts9ZTBZzPp5/tZ6tb9Z364f103qxXm+Tx+QxeUwek8fkMXlMHpPHjJffZ7xav36fTCaTyWQymUwmk8lkMplMZtqf9qf95XrYTDaTzWQz" +
				"2Uw2k81kM9nMck45p5zDaDKajCaj6V6Y7oXZGrVGjCajyWgymowmo2AUjIJRMApGwSgYBaNgEkyCSTAJJsEkmMT9cfzlXTAJJsEkNA/N" +
				"Q/PQPDQPzUPz0Dw0D83D79HwezT8Hg2/R8Pv0Rg/bzH/YzlvOm86j02wCTbBJtgEm2ATbIJNzMd5L9brLcJ54bxwHqfgFJyCU3AKTsEp" +
				"OAWn4BScglOkc9O56VxmwSyYBbNgFsyCWTALZsEsmAWzKNdczi/n8wt+wS/4Bb/gF/yCX/ALfsEv+AW/4Bf8gl/wi376I/iFeyzcY9G6" +
				"t+78gl/wC37JL/klv+SX/JJf8kt+ySpZ5f3x+OVdskpWySpZJas8vcbpNU6vcXqN02vwS37JL/klv+SX/JJf8kt+yS/5Jb/kl/ySX/JL" +
				"fskv+SW/5Jf8kl/yS37JL+fjvBfr9Zb8kl/yS37JL/klv+SX/JJf8kt+yS/5Jb/kl/ySX/JLfskv+SW/5Jf8kl/yS37JL/klv+SX/JJf" +
				"8kt+yS/5Jb/kl/ySX/JLfskv+SW/5Jf8kl+6/5Jf8st+/iPdf+n+y2bRLPjlw29//DP3pz+LY3EsjsWxOBbH4lgcy31Y7sNyH5b7sNyH" +
				"xbbY1v1x/OVdsS22xbbYFtviWByLY3EsjsWxOBbH4lgci2NxLI7FsbgVt+JW3IpbcStuxa241Xzse7Feb8WqWBWrYlWsilWxKlbFqlgV" +
				"q2JVfIpP8Sk+xaf4FJ/iU3yKT/EpPsWkmBSTYlJMikkxKSbFpJgUk2JSTIpJMSkmxaSYFJNiUu6pYlJMyj1V7qliUkyKSTFpHs2jeTSP" +
				"5tE82vdW+95q31t9//im75+sz9aT5RxGzagZNaNm1IyaUTNqRs2ofX+176/2/dW+v9r3V/v+at9f7furGfbx2Pf32z7+sf592zybZ/Ns" +
				"ns2zeTbP5tnMmlnPx+Ov1rP1zfpu/bB+Wi+35tW8mlfzal7Nq3k1r+bV8dj3emtWzapZNatm1ayaVbNqVu1vivY3RTNqRs2oGTWjZtSM" +
				"mlEzan9TNJtm02yaTbNpNs2m2TSbZtP9449m02yazdJ76b30XnovvZfeS++l99J76b30XvcX6/Xd0nsdzjucdzjP323L321L/6X/0n/p" +
				"v/Rf+q/Defov/ZfOS9Ol6dJ0abo0XZouTZemS9Ol6dJ0abo0XZouTZemS9Ol6dJ0abr0XHouPZeeS8+l59Jz6bn0XHouLZeWS8ul5dJy" +
				"abm0XFouLZeWS8el49Jx6bh0XDouHZeOS8flM750XDouHbeOW8et49Zx67h13DpuHbeOW8et49Zx31/fbL22XluvrdfWa+u19drH69t9" +
				"/LL+sv62/rH+fbv9/2n7/9P2+dw+n1vLreWej8dfrWfrm/Xd+mH9vG0dt45bx63j1nHruHXcOu547Hm5bR23jlvHrePWceu4ddw6bh23" +
				"jlvHrePWceu4ddw6bh23jlvHrdvWbeu2ddu6bd22bpc+lz6XPpc+lz6XPpc+lz6XPpc+l/kv81/mv8x/mf8y72Xey7yXeS/zXua7zHeZ" +
				"7zLfZY7LHJc5LnNcrvdyvZfrverx/Pn2wbkfnPPBOR/87P+FlDrO"],
			&"head": [2864,
				"eNoV1ktqJLgSQNGXGEPTPGh6PZYUH0krKf9d+x/3qYEGdsTkHuzMeJmvj5f55r17H96n9+V9P17W69PLevPevQ/v0/vyvp9ewizMwizM" +
				"wizMwizN0izN0izN0izNyqzMyqzMyqzMyqzN2qzN2qzN2qzNttk222bbbJtts/39NMbrY4w379378D69L+/7MeYvz1zj0Dg0Do1D45h/" +
				"5j+PsX49Da1D69A6tA6tQ+vQOtbP0wg7mofmoXloHpqH5qF5hJ20o31oH9qH9qF9aB/aR9opOwwGg8FgMBgMBoPBYJSdtsNisBgsBovB" +
				"YrAYLEbb2Xb2619jv3nv3of36X15397P0xy/HpPNZDPZTDaTzWQz2czx85h8Jp/JZ/KZfCafyWfymfPPzu/HZDQZTUaT0WQ0GU1Gk9Fk" +
				"NNfvp8lpxuvfM968d+/D+/S+vG/PXthjNdNe2kt7aS/tpb20x2qmPV6z7JW9slf2yl7ZK3u8ZtljNtu8P55nmzOa7ff711/zj8X+/bR4" +
				"LB6Lx+KxeCwei8fisXis8fuxmCwmi8lispgsJovJYrKYLCaLyWKymCwmi8lispgsJovJYrLi19+LyWKymCwmi8lispgsJovJSntMFpPF" +
				"ZDFZTBaTxWQxWUxW2WOymCwmi8lispgsJovJYrLanMlq8/78Z/XX8+KyuKz9+u/ab56f2QSbYBNsgk2wCTbBJtgEm2ATbIJNsAk2wSbY" +
				"BJtgE2yCTbAJNsEm2ASbYBNsgk2wCTbBJtgEm2ATbIJNsAk2wSbYBJtgE2yCTbAJNsEm2ASbYBNsgk2wCTbBJtgEm2ATbIJNtJ1+ew4+" +
				"wSf683/RdtoOo2AU22ybMQpGySgZJaNklIySUTJKRskoGSWjZJSMklEySkbJKBklo2SUjJJRMkpGySgZJaNklIySUTJKRskoGSWjZJSM" +
				"klEySkbJKBklo2SUjJJRMkpGySgZJaNklIySUTJKRskoGSWjZJSMklEySkbp/yoZJaNklIxyvz/n/vh/MkpGxagYFaNiVIyKUTEqRsWo" +
				"GBWjYlSMilExKkbFqBgVo2JUjIpRMSpGxagYFaNiVIyKUTEqRsWoGBWjYlSMilExKkbFqBgVo2JUjIpRMSpGxagYFaNiVIyKUTEqRsWo" +
				"GBWjYlT+x4pP8Sl/Q8Wn2BSbYlJMmkkzaSbNpJk0k2bSTJpJM2kmzaSZNJNm0kyaSTNpJs2kmTSTZtJMmkkzaSbNpJk0k+bRPJpH82ge" +
				"zaN5NI/m0SyaRbNoFs2iWTSLZtEsmkNzaA7NoTl0fT03h+bQHJpBM2ifM62/9bfPmPYZ0xyaw+awOWwOm8PmsDlsDpvD5rAZbAabwWaw" +
				"GWwGm8FmsOefnd+PzWAz2Aw2g81gM9gMNoPNYDPYvo82g81gM9gMNoOtf+vfvoc2g81gM9gMNoPNYOvf+rfvoK1918fz1r41b83bd87W" +
				"urVu3zNb59Z5NB6NR+PReDQejUfj0Xf0HX1H39F39B19Z/6Z/zyOtqPtaDvajraj7Wg72o62o+u4R4575LhHjnvkuEeOe+S4R46+o+24" +
				"R4575LhHjnvkuEeOe+S4R46+o+24R4575LhHjnvkuEeOe+S4R47Wo/O4R4575LhHjnvkuEeOe+S4Rw6D4x457pHjHjnukeMeOe6R4x45" +
				"7pHD5uq+uq/uq/vqvrqv7qv36r16r96r9+q9eq/Oq/PqvDqvzqvz6rz6rr6r7+q7+q6+q+/qurqurqvr6rq6rq6r5+q5eq6eq+fquXqu" +
				"W/O6Na9b87o1r1vzujWvW/M/xdeRnQ=="],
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
				"eNoNw1cRgDAQQEEFhxiqgfulhNBrCAH8O+DtzMY6SqwTZy5cuXHnIYl27DnwpOMlqba09Lwl04aGgY/kWrHmy08KLaNCK9ZsaNjSsmPP" +
				"gSMnzly4cuPOgycdL3reDHz48ot+OIMumw=="],
		},
	},
}
