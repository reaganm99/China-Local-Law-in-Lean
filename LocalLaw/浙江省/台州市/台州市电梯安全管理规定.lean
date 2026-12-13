import Std

/- 《台州市电梯安全管理规定》
台州市人民代表大会常务委员会 · 索引公布日 2017-12-15，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
-/

namespace LocalLaw.«浙江省».«台州市».«台州市电梯安全管理规定»

/- 原文
第二条　本市行政区域内电梯的生产（包括设计、制造、安装、改造、修理）、使用、维护保养、检验、检测、故障应急处置、安全评估和电梯安全的监督管理，适用本规定。
电梯的范围按照国务院批准的特种设备目录确定。
仅供单一家庭自用的电梯可以参照本规定自行管理。改作公共使用的，适用本规定。
-/

/- 全条，所列活动在本市行政区域内的适用方式。国务院批准的特种设备目录内的电梯通常适用本规定，仅供单一家庭自用的电梯可以参照自行管理，改作公共使用的适用本规定 -/
inductive ElevatorUse where
  | singleFamilyPrivate
  | convertedToPublic
  | otherRegulatedUse

inductive RuleApplication where
  | outsideScope
  | optionalReference
  | applies
  deriving DecidableEq

def elevatorRuleApplication (inCity inApprovedCatalogue : Bool)
    (use : ElevatorUse) : RuleApplication :=
  if inCity && inApprovedCatalogue then
    match use with
    | .singleFamilyPrivate => .optionalReference
    | .convertedToPublic | .otherRegulatedUse => .applies
  else .outsideScope

theorem conversionToPublicUseMakesRulesApplicable (inCity inApprovedCatalogue : Bool)
    (privateReference :
      elevatorRuleApplication inCity inApprovedCatalogue .singleFamilyPrivate =
        .optionalReference) :
    elevatorRuleApplication inCity inApprovedCatalogue .convertedToPublic = .applies := by
  cases inCity <;> cases inApprovedCatalogue <;>
    simp [elevatorRuleApplication] at *

example : elevatorRuleApplication true true .singleFamilyPrivate = .optionalReference := rfl
example : elevatorRuleApplication true true .convertedToPublic = .applies := rfl
example : elevatorRuleApplication true false .convertedToPublic ≠ .applies := by decide

/- 原文
第十七条　电梯日常管理、维护保养、一般修理、检验、检测、限速器校验、保险等费用的承担方式应当在物业服务合同中约定。
电梯重大修理、改造、更新费用，有物业专项维修资金的由物业专项维修资金支出，法律、法规以及国家和省有关规定中明确由有关单位和个人承担的除外。
电梯重大修理、改造项目内容按照国家、省有关标准确定。
-/

/- 第二款，电梯重大修理、改造或更新的费用。有物业专项维修资金时由该资金支出，但规范明确由有关单位或者个人承担的除外 -/
def majorExpenseChargedToSpecialFund (hasFund otherPayerRequired : Bool) : Bool :=
  hasFund && !otherPayerRequired

theorem majorExpenseUsesFundIffNoAssignedPayer (otherPayerRequired : Bool) :
    majorExpenseChargedToSpecialFund true otherPayerRequired = true ↔
      otherPayerRequired = false := by
  cases otherPayerRequired <;> decide

example : majorExpenseChargedToSpecialFund true false = true := rfl
example : majorExpenseChargedToSpecialFund true true = false := rfl
example : majorExpenseChargedToSpecialFund false false = false := rfl

end LocalLaw.«浙江省».«台州市».«台州市电梯安全管理规定»


/- 《台州市电梯安全管理规定》
台州市人民代表大会常务委员会 · 索引公布日 2017-12-15，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
-/

namespace LocalLaw.«浙江省».«台州市».«台州市电梯安全管理规定».Extra22

/- 原文
第二十二条　轨道交通站点、人行天桥和人行地下通道等公共场所自动扶梯、自动人行道的维护保养，管理责任人优先选择制造单位或者其委托的依照特种设备安全法取得相应许可的单位进行。
-/

/- 公共场所自动扶梯和自动人行道维护保养单位优先选任。管理责任人应优先选择制造单位，或制造单位委托且依法取得相应许可的单位。 -/
def preferredMaintenanceProvider
    (qualifyingPublicEquipment manufacturer delegatedByManufacturer appropriatelyLicensed : Bool) : Bool :=
  qualifyingPublicEquipment && (manufacturer || (delegatedByManufacturer && appropriatelyLicensed))

theorem delegatedCandidateNeedsLicense (delegatedByManufacturer appropriatelyLicensed : Bool) :
    preferredMaintenanceProvider true false delegatedByManufacturer appropriatelyLicensed = true ↔
      delegatedByManufacturer = true ∧ appropriatelyLicensed = true := by
  simp [preferredMaintenanceProvider, Bool.and_eq_true]

example : preferredMaintenanceProvider true true false false = true := by decide
example : preferredMaintenanceProvider true false true true = true := by decide
example : preferredMaintenanceProvider true false true false = false := by decide

end LocalLaw.«浙江省».«台州市».«台州市电梯安全管理规定».Extra22
