import Std

/- 《张家口市河道和水库管理条例》
张家口市人民代表大会常务委员会 · 索引公布日 2020-12-08，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市河道和水库管理条例»

/- 原文
第二十三条　河道清淤和加固堤防取土以及按照河道治理规划和防洪规划进行河道整治需要占用的土地，由市、县级人民政府依照相关法律、法规调剂解决。
因修建水库、整治河道所增加的可利用土地，属于国家所有，可以由市、县级人民政府用于移民安置和河道整治工程。
-/

/- 第一款土地调剂。清淤、堤防加固取土，或者同时符合河道治理规划和防洪规划的整治，如需占地，由市、县级人民政府依法调剂 -/
inductive LandUse where
  | dredging
  | embankmentBorrow
  | restoration (riverPlan floodPlan : Bool)
  | other

def needsPublicLandAdjustment (use : LandUse) (requiresLand : Bool) : Bool :=
  requiresLand && (match use with
    | .dredging | .embankmentBorrow => true
    | .restoration riverPlan floodPlan => riverPlan && floodPlan
    | .other => false)

theorem landAdjustmentConditions (requiresLand riverPlan : Bool) :
    needsPublicLandAdjustment (.restoration riverPlan false) requiresLand = false := by
  cases requiresLand <;> cases riverPlan <;> rfl

example : needsPublicLandAdjustment (.restoration true true) true = true := rfl
example : needsPublicLandAdjustment .dredging false = false := rfl

/- 原文
第四十条　市、县级人民政府水行政主管部门应当对依照本条例规定建设的工程设施施工情况进行监督检查。
组织前款工程设施竣工验收应当有水行政主管部门参加。
-/

/- 工程竣工验收。对依条例规定建设的工程设施组织竣工验收时，须有水行政主管部门参加 -/
def requiresWaterAuthorityAttendance (coveredFacility finalAcceptance : Bool) : Bool :=
  coveredFacility && finalAcceptance

theorem acceptanceAttendanceRequiresBoth (coveredFacility finalAcceptance : Bool) :
    requiresWaterAuthorityAttendance coveredFacility finalAcceptance = true ↔
      coveredFacility = true ∧ finalAcceptance = true := by
  cases coveredFacility <;> cases finalAcceptance <;> decide

example : requiresWaterAuthorityAttendance true true = true := rfl
example : requiresWaterAuthorityAttendance true false = false := rfl

end LocalLaw.«河北省».«张家口市».«张家口市河道和水库管理条例»
