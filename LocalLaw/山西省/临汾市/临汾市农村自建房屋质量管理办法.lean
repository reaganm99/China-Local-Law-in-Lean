import Std

/- 《临汾市农村自建房屋质量管理办法》
临汾市人民代表大会常务委员会 · 索引公布日 2020-12-12，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市农村自建房屋质量管理办法»

/- 原文
第十条　建房人对自建房屋的质量负责。
建房人应当选用符合国家规定标准和质量要求的建筑材料和建筑构件，依法申请宅基地审批、申报开工登记、签订建房合同、组织竣工验收。
-/

/- 建房人选材和建房手续。材料及构件须符合标准和质量要求，同时应履行四项建房手续。 -/
def builderDutiesMet (materialsAndComponentsQualified landApprovalApplied
    commencementRegistered contractSigned acceptanceOrganized : Bool) : Bool :=
  materialsAndComponentsQualified && landApprovalApplied &&
    commencementRegistered && contractSigned && acceptanceOrganized

theorem missingCommencementRegistration (materials land contract acceptance : Bool) :
    builderDutiesMet materials land false contract acceptance = false := by
  simp [builderDutiesMet]

example : builderDutiesMet true true true true true = true := rfl
example : builderDutiesMet true true false true true = false := rfl

/- 原文
第十八条　建房人应当按照农村自建房屋竣工验收管理办法组织验收，经验收合格，由建房人将验收信息报村民委员会，由村民委员会报乡（镇）人民政府备案。
未经验收或者验收不合格，不得投入使用。
-/

/- 投入使用的验收前提与备案。未验收或验收不合格不得使用。验收合格后，建房人向村委会报送验收信息，村委会向乡镇政府报备案。 -/
inductive HouseAcceptance where
  | pending
  | failed
  | passed

def passesUseAcceptancePrerequisite : HouseAcceptance → Bool
  | .passed => true
  | .pending | .failed => false

def acceptanceReportingComplete (status : HouseAcceptance)
    (ownerReportedToVillage villageFiledWithTownship : Bool) : Bool :=
  match status with
  | .passed => ownerReportedToVillage && villageFiledWithTownship
  | .pending | .failed => false

theorem failsUsePrerequisite (status : HouseAcceptance)
    (notPassed : status ≠ .passed) : passesUseAcceptancePrerequisite status = false := by
  cases status <;> simp_all [passesUseAcceptancePrerequisite]

example : passesUseAcceptancePrerequisite .passed = true := rfl
example : passesUseAcceptancePrerequisite .pending = false := rfl
example : acceptanceReportingComplete .passed true true = true := rfl
example : acceptanceReportingComplete .passed true false = false := rfl

end LocalLaw.«山西省».«临汾市».«临汾市农村自建房屋质量管理办法»
