import Std

/- 《浙江省矿产资源管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2013-12-19
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
-/

namespace LocalLaw.«浙江省».«本级».«浙江省矿产资源管理条例»

/- 原文
第三十条　采矿许可证有效期内，采矿权人需要变更采矿许可证核定事项的，应当向原登记发证机关申请变更登记，并提交下列资料：
（一）变更登记申请书；
（二）采矿许可证和营业执照；
（三）矿产资源开发利用方案；
（四）国务院地质矿产主管部门规定应当提交的其他有关资料。
-/

/- 变更登记义务与材料。采矿许可证在有效期内且采矿权人需要变更核定事项时，应向原登记发证机关申请，并提交规定材料 -/
def requiresChangeFiling (licenseValid needsChange : Bool) : Bool :=
  licenseValid && needsChange

def meetsChangeFilingRequirements
    (toOriginalIssuer application miningLicense businessLicense developmentPlan otherRequired : Bool) : Bool :=
  toOriginalIssuer && application && miningLicense && businessLicense &&
    developmentPlan && otherRequired

theorem changeFilingRequiresBusinessLicense
    (issuer application miningLicense developmentPlan otherRequired : Bool) :
    meetsChangeFilingRequirements issuer application miningLicense false developmentPlan otherRequired =
      false := by
  simp [meetsChangeFilingRequirements]

example : requiresChangeFiling true true = true := by decide
example : requiresChangeFiling false true = false := by decide
example : meetsChangeFilingRequirements true true true true true true = true := by decide
example : meetsChangeFilingRequirements true true true false true true = false := by decide

/- 原文
第三十五条　根据社会公共利益的需要，经原登记发证机关所在地人民政府同意，可以依法提前收回探矿权、采矿权，但原登记发证机关所在地人民政府应当对探矿权人、采矿权人给予补偿。
-/

/- 提前收回条件与补偿。因社会公共利益需要并经原登记发证机关所在地人民政府同意，可以依法提前收回探矿权或采矿权；收回时该政府应给予权利人补偿 -/
def mayRecoverEarly (publicInterest localGovernmentConsent lawful : Bool) : Bool :=
  publicInterest && localGovernmentConsent && lawful

def compensationRequired (rightRecoveredEarly : Bool) : Bool := rightRecoveredEarly

theorem earlyRecoveryRequiresLocalGovernmentConsent (publicInterest lawful : Bool) :
    mayRecoverEarly publicInterest false lawful = false := by
  simp [mayRecoverEarly]

example : mayRecoverEarly true true true = true := by decide
example : mayRecoverEarly true false true = false := by decide
example : compensationRequired true = true := by decide
example : compensationRequired false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省矿产资源管理条例»
