
local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("Modifier_Lua_ThanDien_2");
local skin = {
{n = 1 ,Mod = "Mod/Npc/Female/BichDao/BichDao.FBX" ,CHName = "[color=#7FFFD4]Bích Dao[/color]"},
{n = 2 ,Mod = "Mod/Npc/Female/DieuThuyen/DieuThuyen.FBX" ,CHName = "[color=#66CD00]Điêu Thuyền[/color]"},
{n = 3 ,Mod = "Mod/Npc/Female/LucTuyetKy/LucTuyetKy.FBX" ,CHName = "[color=#66CD00]Lục Tuyết Kỳ[/color]"},
{n = 4 ,Mod = "Mod/Npc/Female/NguCo/NguCo.FBX" ,CHName = "[color=#66CD00]Ngu Cơ[/color]"},
{n = 5 ,Mod = "Mod/Npc/Female/TuHa/TuHa.FBX" ,CHName = "[color=#66CD00]Tử Hà[/color]"},
{n = 6 ,Mod = "Mod/Npc/Female/MyDoToa/MyDoToa.FBX" ,CHName = "[color=#66CD00]Mỹ Đỗ Toa[/color]"},
{n = 7 ,Mod = "Mod/Npc/Female/TieuYTien/TieuYTien.FBX" ,CHName = "[color=#66CD00]Tiểu Y Tiên[/color]"},
{n = 8 ,Mod = "Mod/Npc/Female/VanVan/VanVan.FBX" ,CHName = "[color=#66CD00]Vân Vận[/color]"},
{n = 9 ,Mod = "Mod/Npc/Female/F1/F1.FBX" ,CHName = "[color=#66CD00]F1[/color]"},
{n = 10 ,Mod = "Mod/Npc/Female/F2/F2.FBX" ,CHName = "[color=#66CD00]F2[/color]"},
}



function tbModifier:Enter(modifier, npc)
	local nR = WorldLua:RandomInt(1,#skin+1)
	for k,v in pairs(skin) do 
		if nR == v.n then
			npc:AddNpcModPath(v.Mod)
			world:ShowMsgBox(npc:GetName().." huyễn hóa thành "..v.CHName.." Bộ dáng", "Biến Ảo Ngoại Hình")
			npc:RemoveModifier("Modifier_ThanDien_2")
		end
	end
	if npc.view ~= nil then
		npc.view.needUpdateMod = true;
	end
end





--function tbModifier:UpdateStack(modifier, npc, add)
--end





--function tbModifier:Leave(modifier, npc)
--end






--function tbModifier:OnGetSaveData()
--end





--function tbModifier:OnLoadData(modifier, npc, tbData)
--end




























