bit32 = {};
local N = 32;
local P = 2 ^ N;
bit32.bnot = function(x)
	x = x % P;
	return (P - 1) - x;
end;
bit32.band = function(x, y)
	if (y == 255) then
		return x % 256;
	end
	if (y == 65535) then
		return x % 65536;
	end
	if (y == 4294967295) then
		return x % 4294967296;
	end
	x, y = x % P, y % P;
	local r = 0;
	local p = 1;
	for i = 1, N do
		local a, b = x % 2, y % 2;
		x, y = math.floor(x / 2), math.floor(y / 2);
		if ((a + b) == 2) then
			r = r + p;
		end
		p = 2 * p;
	end
	return r;
end;
bit32.bor = function(x, y)
	if (y == 255) then
		return (x - (x % 256)) + 255;
	end
	if (y == 65535) then
		return (x - (x % 65536)) + 65535;
	end
	if (y == 4294967295) then
		return 4294967295;
	end
	x, y = x % P, y % P;
	local r = 0;
	local p = 1;
	for i = 1, N do
		local a, b = x % 2, y % 2;
		x, y = math.floor(x / 2), math.floor(y / 2);
		if ((a + b) >= 1) then
			r = r + p;
		end
		p = 2 * p;
	end
	return r;
end;
bit32.bxor = function(x, y)
	x, y = x % P, y % P;
	local r = 0;
	local p = 1;
	for i = 1, N do
		local a, b = x % 2, y % 2;
		x, y = math.floor(x / 2), math.floor(y / 2);
		if ((a + b) == 1) then
			r = r + p;
		end
		p = 2 * p;
	end
	return r;
end;
bit32.lshift = function(x, s_amount)
	if (math.abs(s_amount) >= N) then
		return 0;
	end
	x = x % P;
	if (s_amount < 0) then
		return math.floor(x * (2 ^ s_amount));
	else
		return (x * (2 ^ s_amount)) % P;
	end
end;
bit32.rshift = function(x, s_amount)
	if (math.abs(s_amount) >= N) then
		return 0;
	end
	x = x % P;
	if (s_amount > 0) then
		return math.floor(x * (2 ^ -s_amount));
	else
		return (x * (2 ^ -s_amount)) % P;
	end
end;
bit32.arshift = function(x, s_amount)
	if (math.abs(s_amount) >= N) then
		return 0;
	end
	x = x % P;
	if (s_amount > 0) then
		local add = 0;
		if (x >= (P / 2)) then
			add = P - (2 ^ (N - s_amount));
		end
		return math.floor(x * (2 ^ -s_amount)) + add;
	else
		return (x * (2 ^ -s_amount)) % P;
	end
end;
local obf_stringchar = string.char;
local obf_stringbyte = string.byte;
local obf_stringsub = string.sub;
local obf_bitlib = bit32 or bit;
local obf_XOR = obf_bitlib.bxor;
local obf_tableconcat = table.concat;
local obf_tableinsert = table.insert;
local function LUAOBFUSACTOR_DECRYPT_STR_0(LUAOBFUSACTOR_STR, LUAOBFUSACTOR_KEY)
	local result = {};
	for i = 1, #LUAOBFUSACTOR_STR do
		obf_tableinsert(result, obf_stringchar(obf_XOR(obf_stringbyte(obf_stringsub(LUAOBFUSACTOR_STR, i, i + 1)), obf_stringbyte(obf_stringsub(LUAOBFUSACTOR_KEY, 1 + (i % #LUAOBFUSACTOR_KEY), 1 + (i % #LUAOBFUSACTOR_KEY) + 1))) % 256));
	end
	return obf_tableconcat(result);
end
bit32={};local v0=32;local v1=2^v0 ;bit32.bnot=function(v10) v10=v10%v1 ;return (v1-1) -v10 ;end;bit32.band=function(v11,v12) if (v12==255) then return v11%256 ;end if (v12==65535) then return v11%65536 ;end if (v12==4294967295) then return v11%4294967296 ;end v11,v12=v11%v1 ,v12%v1 ;local v13=0;local v14=1;for v29=1,v0 do local v30,v31=v11%2 ,v12%2 ;v11,v12=math.floor(v11/2 ),math.floor(v12/2 );if ((v30 + v31)==2) then v13=v13 + v14 ;end v14=2 * v14 ;end return v13;end;bit32.bor=function(v15,v16) if (v16==255) then return (v15-(v15%256)) + 255 ;end if (v16==65535) then return (v15-(v15%65536)) + 65535 ;end if (v16==4294967295) then return 4294967295;end v15,v16=v15%v1 ,v16%v1 ;local v17=0;local v18=1;for v32=1,v0 do local v33,v34=v15%2 ,v16%2 ;v15,v16=math.floor(v15/2 ),math.floor(v16/2 );if ((v33 + v34)>=1) then v17=v17 + v18 ;end v18=2 * v18 ;end return v17;end;bit32.bxor=function(v19,v20) v19,v20=v19%v1 ,v20%v1 ;local v21=0;local v22=1;for v35=1,v0 do local v36,v37=v19%2 ,v20%2 ;v19,v20=math.floor(v19/2 ),math.floor(v20/2 );if ((v36 + v37)==1) then v21=v21 + v22 ;end v22=2 * v22 ;end return v21;end;bit32.lshift=function(v23,v24) if (math.abs(v24)>=v0) then return 0;end v23=v23%v1 ;if (v24<0) then return math.floor(v23 * (2^v24) );else return (v23 * (2^v24))%v1 ;end end;bit32.rshift=function(v25,v26) if (math.abs(v26)>=v0) then return 0;end v25=v25%v1 ;if (v26>0) then return math.floor(v25 * (2^ -v26) );else return (v25 * (2^ -v26))%v1 ;end end;bit32.arshift=function(v27,v28) if (math.abs(v28)>=v0) then return 0;end v27=v27%v1 ;if (v28>0) then local v45=0;if (v27>=(v1/2)) then v45=v1-(2^(v0-v28)) ;end return math.floor(v27 * (2^ -v28) ) + v45 ;else return (v27 * (2^ -v28))%v1 ;end end;local v9={};
local plr = game[LUAOBFUSACTOR_DECRYPT_STR_0("\159\199\192\215\170\217\210", "\174\207\171\161")][LUAOBFUSACTOR_DECRYPT_STR_0("\193\241\14\242\244\231\225\255\20\246\234", "\183\141\158\109\147\152")];local char = plr[LUAOBFUSACTOR_DECRYPT_STR_0("\15\1\231\30\45\10\242\9\62", "\108\76\105\134")];local hrp = char[LUAOBFUSACTOR_DECRYPT_STR_0("\195\208\188\224\192\228\204\181\211\193\228\209\129\224\220\255", "\174\139\165\209\129")];hrp[LUAOBFUSACTOR_DECRYPT_STR_0("\128\149\240\192\203\6", "\24\195\211\130\161\166\99\16")] = CFrame.new(-157.49581909179688, 136.7017364501953, 123.78034210205078);
