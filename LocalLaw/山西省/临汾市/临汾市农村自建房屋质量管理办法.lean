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


/- 《临汾市农村自建房屋质量管理办法》
临汾市人民代表大会常务委员会 · 索引公布日 2020-12-12，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市农村自建房屋质量管理办法».Extra4

/- 原文
第四条　农村自建房屋建筑活动应当执行国家、省制定的农村自建房屋建设相关标准、规范和操作规程。
-/

/- 建筑活动合规。农村自建房屋建筑活动应执行国家和省相关标准、规范及操作规程。 -/
def buildingActivityComplies (nationalRequirements provincialRequirements : Bool) : Bool :=
  nationalRequirements && provincialRequirements

theorem provincialComplianceAlsoRequired : buildingActivityComplies true false = false := by decide

example : buildingActivityComplies true true = true := by decide
example : buildingActivityComplies false true = false := by decide

/- 原文
第六条　市人民政府住房和城乡建设主管部门、规划和自然资源部门、农业农村部门、市场监管部门等在各自职责范围内依法做好农村自建房屋质量管理相关工作。
-/

/- 市政府部门职责。列举部门等应在各自职责范围内依法开展质量管理相关工作。 -/
def departmentDuty (qualityManagement withinOwnRemit : Bool) : Bool :=
  qualityManagement && withinOwnRemit

theorem dutyRequiresOwnRemit : departmentDuty true false = false := by decide

example : departmentDuty true true = true := by decide
example : departmentDuty false true = false := by decide

/- 原文
第十一条　农村自建房屋设计、施工、监理、材料供应单位或者个人依法承担相应的建设工程质量责任，并对所承揽的工程质量终身负责。
-/

/- 工程质量责任。设计、施工、监理、材料供应单位或者个人依法承担相应质量责任，对所承揽工程质量终身负责。 -/
inductive WorkRole where
  | design | construction | supervision | materialSupply | other
  deriving DecidableEq

def lifelongQualityResponsibility (role : WorkRole) (contractedProject : Bool) : Bool :=
  contractedProject && !(role == .other)

theorem contractedListedWorkCarriesLifelongResponsibility :
    lifelongQualityResponsibility .design true = true ∧
    lifelongQualityResponsibility .construction true = true ∧
    lifelongQualityResponsibility .supervision true = true ∧
    lifelongQualityResponsibility .materialSupply true = true := by decide

example : lifelongQualityResponsibility .construction false = false := by decide
example : lifelongQualityResponsibility .other true = false := by decide

/- 原文
第十七条　承建方应当严格按照设计图纸、施工技术标准和操作规程施工，不得无图施工或者擅自变更设计图纸施工，不得使用不符合质量要求的建筑材料和建筑构件。
-/

/- 承建方施工合规。施工须严格遵守图纸、技术标准及操作规程，禁止无图、擅改图纸及使用质量不合格的材料或构件。 -/
def contractorComplies (hasDrawings followsDrawings unauthorizedChange meetsTechnicalStandards
    followsProcedures qualifyingMaterials qualifyingComponents : Bool) : Bool :=
  hasDrawings && followsDrawings && !unauthorizedChange && meetsTechnicalStandards &&
    followsProcedures && qualifyingMaterials && qualifyingComponents

theorem drawingsRequiredForConstruction :
    contractorComplies false true false true true true true = false := by decide

example : contractorComplies true true false true true true true = true := by decide
example : contractorComplies true true true true true true true = false := by decide
example : contractorComplies true true false true true true false = false := by decide

end LocalLaw.«山西省».«临汾市».«临汾市农村自建房屋质量管理办法».Extra4
