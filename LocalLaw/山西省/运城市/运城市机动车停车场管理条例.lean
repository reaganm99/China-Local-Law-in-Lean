import Std

/- 《运城市机动车停车场管理条例》
运城市人民代表大会常务委员会 · 索引公布日 2021-11-29，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
-/

namespace LocalLaw.«山西省».«运城市».«运城市机动车停车场管理条例»

/- 原文
第十条　在城市道路范围内不影响行人、车辆通行的情况下，公安机关交通管理部门可以施划临时停车泊位。
公安机关交通管理部门应当根据道路交通状况和车辆停放需求，在老旧住宅小区、学校和公共厕所附近等必要路段施划夜间临时停车泊位或者限时临时停车泊位，并向社会公示。
-/

/- 城市道路临时停车泊位及施划公示。允许在不影响行人和车辆通行的城市道路内施划临时泊位；必要路段施划夜间或限时泊位，并向社会公示。 -/
def mayMarkTemporarySpaces (urbanRoad blocksPedestrians blocksVehicles : Bool) : Bool :=
  urbanRoad && !blocksPedestrians && !blocksVehicles

def satisfiesRequiredForm (night timeLimited published : Bool) : Bool :=
  (night || timeLimited) && published

theorem publishedTimeLimitedSpacesSatisfyRequiredForm (night : Bool) :
    satisfiesRequiredForm night true true = true := by cases night <;> decide

example : mayMarkTemporarySpaces true false false = true := by decide
example : mayMarkTemporarySpaces true true false = false := by decide
example : satisfiesRequiredForm true false false = false := by decide

/- 原文
第十四条　市、县（市、区）人民政府投资建设的公共停车场，所得收入应当用于公共停车场的建设和管理。
社会资本投资建设的公共停车场，按照"谁投资、谁受益"的原则，自主经营和管理。
-/

/- 政府投资建设公共停车场的收入用途。政府投资建设的公共停车场所得收入用于公共停车场建设和管理。 -/
inductive RevenueUse where
  | construction | management | other
  deriving DecidableEq

def meetsRevenueRestriction (governmentBuiltPublicLot : Bool) (use : RevenueUse) : Bool :=
  !governmentBuiltPublicLot || decide (use = .construction ∨ use = .management)

theorem governmentRevenueCannotFundOtherPurposes :
    meetsRevenueRestriction true .other = false := by decide

example : meetsRevenueRestriction true .construction = true := by decide
example : meetsRevenueRestriction true .other = false := by decide
example : meetsRevenueRestriction true .management = true := by decide

end LocalLaw.«山西省».«运城市».«运城市机动车停车场管理条例»
