import Std

/-
《北京市人民防空条例》 · 2002年3月29日通过，2002年5月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
-/

namespace LocalLaw.«北京市».«人民防空»

/- 原文
第四条 市和区、县人民政府应当将负担的人民防空经费列入同级财政预算。

有关单位应当按照国家和本市的规定负担人民防空费用。
-/

-- 仅建模市和区、县人民政府将自身负担的经费列入同级财政预算的要求。
@[reducible]
def meetsBudgetDuty (governmentBearsExpense inSameLevelBudget : Bool) : Prop :=
  governmentBearsExpense = true → inSameLevelBudget = true

theorem requiredExpenseNeedsSameLevelBudget (budgeted : Bool) :
    meetsBudgetDuty true budgeted ↔ budgeted = true := by
  simp [meetsBudgetDuty]

example : meetsBudgetDuty true true := by decide
example : ¬ meetsBudgetDuty true false := by decide
example : meetsBudgetDuty false false := by decide

end LocalLaw.«北京市».«人民防空»


/- 《北京市人民防空条例》
北京市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161280dd4aa4e42
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
-/

namespace LocalLaw.«北京市».«本级».«北京市人民防空条例».Extra25

/- 原文
第二十五条　人民防空主管部门依法收取的人民防空工程易地建设、维护等费用应当纳入财政预算，专款专用，不得挪用和挤占，并接受同级财政、审计部门的监督、检查。
-/

/- 依法收取的工程相关费用财政管理。纳入财政预算、专用、不得挪用挤占并接受同级财政和审计监督检查 -/
def civilDefenseFeesFiscalCompliance (budgeted earmarked noDiversion noEncroachment fiscalOversight auditOversight : Bool) : Bool :=
  budgeted && earmarked && noDiversion && noEncroachment && fiscalOversight && auditOversight

theorem civilDefenseFeesFiscalComplianceRequiresAuditOversight (budgeted earmarked noDiversion noEncroachment fiscalOversight : Bool) :
    civilDefenseFeesFiscalCompliance budgeted earmarked noDiversion noEncroachment fiscalOversight false = false := by
  simp [civilDefenseFeesFiscalCompliance]

example : civilDefenseFeesFiscalCompliance true true true true true true = true := by decide
example : civilDefenseFeesFiscalCompliance true true true true true false = false := by decide

/- 原文
第四十九条　人民防空主管部门的工作人员有下列行为之一，构成犯罪的，依法追究刑事责任；尚未构成犯罪的，依法给予行政处分；有违法所得的，没收违法所得：
（一）贪污、挪用、挤占人民防空工程易地建设、维护等费用的；
（二）不按规定履行审批和监督管理职责，致使人民防空工程、人民防空通信和警报设施出现重大损毁，丧失防空效能的；
（三）其他玩忽职守、滥用职权、徇私舞弊的。
-/

/- 第一项和第三项的责任分流。在已确定实施第一项或第三项所列行为时，依是否构成犯罪区分处理，有违法所得须没收 -/
inductive StaffMisconductResponse where
  | criminalLiability
  | administrativeDiscipline
  deriving DecidableEq

def staffMisconductResponse (crime unlawfulProceeds : Bool) : StaffMisconductResponse × Bool :=
  (if crime then .criminalLiability else .administrativeDiscipline, unlawfulProceeds)

theorem unlawfulProceedsConfiscated (crime : Bool) :
    (staffMisconductResponse crime true).2 = true := rfl

example : staffMisconductResponse true false = (.criminalLiability, false) := by decide
example : staffMisconductResponse false true = (.administrativeDiscipline, true) := by decide

end LocalLaw.«北京市».«本级».«北京市人民防空条例».Extra25


/- 《北京市人民防空条例》
北京市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161280dd4aa4e42
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
-/

namespace LocalLaw.«北京市».«本级».«北京市人民防空条例».Extra9

/- 原文
第九条　本市是人民防空重点城市。以下地区和目标是人民防空防护重点：
（一）市区和其他人口密集区；
（二）重要的工矿企业、科研基地、桥梁、交通枢纽、通信枢纽、仓库、储罐、发电厂、配电站、水库和供水、供热、供气设施等重要经济目标；
（三）重要文物保护单位；
（四）广播电视台站等重要目标。
具体防护重点由市人民政府和北京卫戍区确定。
-/

/- 具体保护重点的行政确定机关。具体重点由北京市人民政府与北京卫戍区确定 -/
def civilDefensePriorityDesignationAuthorized
    (specificDesignation municipalGovernmentParticipates beijingGarrisonParticipates : Bool) : Bool :=
  specificDesignation && municipalGovernmentParticipates && beijingGarrisonParticipates

theorem priorityDesignationRequiresBothAuthorities (city : Bool) :
    civilDefensePriorityDesignationAuthorized true city false = false := by
  simp [civilDefensePriorityDesignationAuthorized]

example : civilDefensePriorityDesignationAuthorized true true true = true := by decide
example : civilDefensePriorityDesignationAuthorized true false true = false := by decide

/- 原文
第二十一条　鼓励平时利用人民防空工程为经济建设和人民生活服务。平时利用人民防空工程，不得影响其防空效能。
-/

/- 依法平时利用的倡导及效能约束。鼓励平时将人防工程用于经济建设或人民生活服务，平时利用不得影响依法应保有的效能 -/
inductive PeacetimePublicUse where
  | economicDevelopment | communityLife | other

def peacetimeCivilDefenseUseEncouraged (civilDefenseProject peacetime preservesLegalFunction : Bool)
    (purpose : PeacetimePublicUse) : Bool :=
  civilDefenseProject && peacetime && preservesLegalFunction &&
    match purpose with
    | .economicDevelopment | .communityLife => true
    | .other => false

theorem peacetimeCivilDefenseUseCondition :
    peacetimeCivilDefenseUseEncouraged true true true .economicDevelopment = true ∧
    peacetimeCivilDefenseUseEncouraged true true true .communityLife = true := by decide

example : peacetimeCivilDefenseUseEncouraged true true true .communityLife = true := by decide
example : peacetimeCivilDefenseUseEncouraged true true false .economicDevelopment = false := by decide

end LocalLaw.«北京市».«本级».«北京市人民防空条例».Extra9
