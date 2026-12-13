import Std

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
武汉市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市建筑节能与新型墙体材料应用管理条例»

/- 原文
第三十三条　建设单位不得要求设计单位和施工单位在设计、施工中使用实心粘土砖或者其他禁止使用的墙体材料。
设计单位不得设计采用实心粘土砖或者其他禁止使用的墙体材料。
施工单位不得违反设计图纸的要求使用实心粘土砖或者其他禁止使用的墙体材料。
监理单位不得同意建筑工程违反设计图纸的要求使用实心粘土砖或者其他禁止使用的墙体材料。
-/

/- 建设设计施工监理的禁用职责。建设不得要求使用，设计不得采用，施工或监理不得违反图纸使用或同意使用禁止材料 -/
def prohibitedWallMaterialsRoles (bannedWallMaterial developerRequires designerSpecifies departsFromDrawings builderUses supervisorApproves : Bool) : Bool :=
  bannedWallMaterial && (developerRequires || designerSpecifies || (departsFromDrawings && (builderUses || supervisorApproves)))

theorem prohibitedWallMaterialsRolesBoundary :
    prohibitedWallMaterialsRoles true true true true true true = true ∧ prohibitedWallMaterialsRoles false true true true true true = false := by decide

example : prohibitedWallMaterialsRoles true true true true true true = true := by decide
example : prohibitedWallMaterialsRoles false true true true true true = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市建筑节能与新型墙体材料应用管理条例»
