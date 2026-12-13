import Std

/- 《临汾市大气污染防治条例》
临汾市人民代表大会常务委员会 · 索引公布日 2026-08-08，施行日 2026-08-08
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市大气污染防治条例»

/- 原文
第三十九条　生态环境主管部门使用经计量认证的手持移动尾气监测设施、尾气固定遥感监测设施、尾气监测移动走航车等进行监测出具的监测数据可以作为行政执法的依据。
-/

/- 行政执法中的尾气监测数据。对列举监测设施取得的数据，生态环境主管部门使用经计量认证的设施监测出具数据，可以作为行政执法依据。 -/
inductive ExhaustMonitor where
  | handheldMobile | fixedRemote | mobileSurveyVehicle

def qualifiesAsEnforcementEvidence (_ : ExhaustMonitor) (environmentAuthority certified : Bool) : Bool :=
  environmentAuthority && certified

theorem uncertifiedDataFailsArticle39 (device : ExhaustMonitor) (environmentAuthority : Bool) :
    qualifiesAsEnforcementEvidence device environmentAuthority false = false := by
  cases environmentAuthority <;> rfl

example : qualifiesAsEnforcementEvidence .fixedRemote true true = true := by decide
example : qualifiesAsEnforcementEvidence .mobileSurveyVehicle false true = false := by decide

/- 原文
第四十四条　城市建成区范围内的裸露地面，应当由相关责任人组织实施绿化或者透水铺装：
（一）机关、企事业单位院内的裸露地面，由所在单位负责；
（二）市政道路、河道沿线、公共用地的裸露地面，由相关管养部门负责；
（三）储备土地的裸露地面，由土地储备机构负责；
（四）未利用地的裸露地面，由土地使用权人负责；
（五）其他裸露地面，由县（市、区）人民政府确定的相关主体负责。
-/

/- 城市建成区裸露地面。在城市建成区的裸露地面按五种类型确定负责主体，由该主体组织绿化或者透水铺装。 -/
inductive GroundKind where
  | institutionYard | municipalOrPublic | reserveLand | unusedLand | other

inductive GroundOrganizer where
  | premisesUnit | maintenanceDepartment | landReserveInstitution | landUseRightHolder
  | countyGovernmentDesignee
  deriving DecidableEq

def groundOrganizer (inBuiltUpArea exposed : Bool) (kind : GroundKind) :
    Option GroundOrganizer :=
  if inBuiltUpArea && exposed then
    some (match kind with
      | .institutionYard => .premisesUnit
      | .municipalOrPublic => .maintenanceDepartment
      | .reserveLand => .landReserveInstitution
      | .unusedLand => .landUseRightHolder
      | .other => .countyGovernmentDesignee)
  else none

def groundTreatment (greened permeablePaving : Bool) : Bool :=
  greened || permeablePaving

theorem reserveLandTreatment :
    groundOrganizer true true .reserveLand = some .landReserveInstitution ∧
    groundTreatment true false = true ∧ groundTreatment false true = true := by decide

example : groundOrganizer true true .unusedLand = some .landUseRightHolder := by decide
example : groundOrganizer false true .reserveLand = none := by decide
example : groundTreatment false false = false := by decide

end LocalLaw.«山西省».«临汾市».«临汾市大气污染防治条例»
