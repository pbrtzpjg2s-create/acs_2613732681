--送客十八手
local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("HappyTreat_Magic");

function tbMagic:Init()
end

function tbMagic:EnableCheck(npc)
	return true;
end

function tbMagic:TargetCheck(key, t)	
	if t:HasSpecialFlag(g_emNpcSpecailFlag.FLAG_ISVISTOR) then
		self:SetCheckMsg(XT("让这位贵客得到最好的招待"))
		return true;
	end
	self:SetCheckMsg(XT("请选择一位贵客"))
	return false;
end

function tbMagic:MagicEnter(IDs, IsThing)
	self.TargetID = IDs[0];
end

function tbMagic:MagicStep(dt, duration)--返回值  0继续 1成功并结束 -1失败并结束
	self:SetProgress(duration/self.magic.Param1);
	if duration >= self.magic.Param1 then	
		return 1;	
	end
	return 0;
end

function tbMagic:MagicLeave(success)	
	if success == true then
		local tnpc = ThingMgr:FindThingByID(self.TargetID)
		local me = self.bind.LuaHelper
		if tnpc.GongKind ~= g_emGongKind.Body then
			if tnpc.bDaNeng == true then
				--获得秘籍
				me:DropEsotericCustomize(XT("上古秘术-"), world:RandomInt(0,6), 0, world:RandomFloat(0.75,1.5), 9, 4, XT("巨量的"));
			else
				--获得功法
				local gname = tnpc.LuaHelper:GetGongName();
				if gname ~= nil then
					me:UnLockGong(gname);
				end
			end
		else
			--获得功法
			local gname = tnpc.LuaHelper:GetGongName();
			if gname ~= nil then
				me:UnLockGong(gname);
			end
		end
		if tnpc ~= nil then
			tnpc:AddMood("HappyTreat");
			tnpc.Equip:UnEquipAll();
			tnpc:RemoveModifier("SysVistorModifier");
		end
	end
end

function tbMagic:OnGetSaveData()
	return {};	
end

function tbMagic:OnLoadData(tbData,IDs, IsThing)	
	self.TargetID = IDs[0]
end
