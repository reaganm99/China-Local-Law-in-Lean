import Std

/- 《汕头市河长制条例》
汕头市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-10-08
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市河长制条例»

/- 原文
第八条　市、区（县）、镇（街道）级河长制工作机构为本级总河长、河长的办事机构，承担河长制工作日常事务。市、区（县）级河长制工作机构设在同级人民政府水行政主管部门。
-/

/- 河长制工作机构设置及分工。三类层级工作机构为同级总河长、河长的办事机构并承担日常事务，市和区县工作机构设在同级政府水行政主管部门。 -/
inductive RiverChiefLevel
  | city | districtCounty | townSubdistrict
  deriving DecidableEq

def riverChiefOfficeScope (level chiefLevel : RiverChiefLevel) (routineAffairs : Bool) : Bool :=
  decide (level = chiefLevel) && routineAffairs

def requiresSameLevelWaterDepartment : RiverChiefLevel → Bool
  | .city | .districtCounty => true
  | .townSubdistrict => false

theorem waterDepartmentPlacementAtCityAndCounty :
    requiresSameLevelWaterDepartment .city = true ∧
      requiresSameLevelWaterDepartment .districtCounty = true := by decide

example : riverChiefOfficeScope .townSubdistrict .townSubdistrict true = true := rfl
example : riverChiefOfficeScope .city .districtCounty true = false := rfl

end LocalLaw.«广东省».«汕头市».«汕头市河长制条例»
