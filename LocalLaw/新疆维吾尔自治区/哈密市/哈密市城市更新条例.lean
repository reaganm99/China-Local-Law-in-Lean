import Std

/- 《哈密市城市更新条例》
哈密市人民代表大会常务委员会 · 索引公布日 2025-12-12，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
-/

namespace LocalLaw.«新疆维吾尔自治区».«哈密市».«哈密市城市更新条例»

/- 原文
第六条　房屋等建筑物（构筑物）所有权人、土地使用权人以及承担城市公共空间和设施建设管理责任的单位等作为物业权利人，依法开展城市更新活动。
-/

/- 列举的物业权利人。建筑物或构筑物所有权、土地使用权、公共空间和设施建设管理责任均可构成本条列举的主体资格。 -/
def expresslyListedHolder (buildingOwner landUser publicFacilityDuty : Bool) : Bool :=
  buildingOwner || landUser || publicFacilityDuty

theorem landUseHolderListed (buildingOwner publicFacilityDuty : Bool) :
    expresslyListedHolder buildingOwner true publicFacilityDuty = true := by
  cases buildingOwner <;> cases publicFacilityDuty <;> decide

example : expresslyListedHolder false false true = true := by decide
example : expresslyListedHolder false false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«哈密市».«哈密市城市更新条例»
