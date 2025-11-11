
local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("Modifier_Lua_ThanDien_1");
local skin = {
{n = 1 ,Mod = "Mod/Npc/Male/Human/Human.FBX" ,CHName = "[color=#7FFFD4]Human[/color]"},
{n = 2 ,Mod = "Mod/Npc/Male/HauNghe/HauNghe.FBX" ,CHName = "[color=#66CD00]Hậu Nghệ[/color]"},
{n = 3 ,Mod = "Mod/Npc/Male/LuBo/LuBo.FBX" ,CHName = "[color=#66CD00]Lữ Bố[/color]"},
{n = 4 ,Mod = "Mod/Npc/Male/QuanVu/QuanVu.FBX" ,CHName = "[color=#66CD00]Quan Vũ[/color]"},
{n = 5 ,Mod = "Mod/Npc/Male/SunWuKong/SunWuKong.FBX" ,CHName = "[color=#66CD00]Tôn Ngộ Không[/color]"},
{n = 6 ,Mod = "Mod/Npc/Male/Robot/Robot.FBX" ,CHName = "[color=#66CD00]Blitzcrank[/color]"},
{n = 7 ,Mod = "Mod/Npc/Male/UMinh/UMinh.FBX" ,CHName = "[color=#66CD00]U Minh[/color]"},
{n = 8 ,Mod = "Mod/Npc/Male/HuyetMa/HuyetMa.FBX" ,CHName = "[color=#66CD00]Huyết Ma[/color]"},
{n = 9 ,Mod = "Mod/Npc/Male/MaThan/MaThan.FBX" ,CHName = "[color=#66CD00]Ma Thần[/color]"},
{n = 10 ,Mod = "Mod/Npc/Male/DuocLao/DuocLao.FBX" ,CHName = "[color=#66CD00]Dược Lão[/color]"},
{n = 11 ,Mod = "Mod/Npc/Male/TieuViem/TieuViem.FBX" ,CHName = "[color=#66CD00]Tiêu Viêm[/color]"},
{n = 12 ,Mod = "Mod/Npc/Male/mutant/mutant.FBX" ,CHName = "[color=#66CD00]Mutant[/color]"},
{n = 13 ,Mod = "Mod/Npc/Male/M1/M1.FBX" ,CHName = "[color=#66CD00]M1[/color]"},
{n = 14 ,Mod = "Mod/Npc/Male/M2/M2.FBX" ,CHName = "[color=#66CD00]M2[/color]"},
{n = 15 ,Mod = "Mod/Npc/Male/M3/M3.FBX" ,CHName = "[color=#66CD00]M3[/color]"},
{n = 16 ,Mod = "Mod/Npc/Male/M4/M4.FBX" ,CHName = "[color=#66CD00]M4[/color]"},
}



function tbModifier:Enter(modifier, npc)
	local nR = WorldLua:RandomInt(1,#skin+1)
	for k,v in pairs(skin) do 
		if nR == v.n then
			npc:AddNpcModPath(v.Mod)
			world:ShowMsgBox(npc:GetName().." huyễn hóa thành "..v.CHName.." Bộ dáng", "Biến Ảo Ngoại Hình")
			npc:RemoveModifier("Modifier_ThanDien_1")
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




























