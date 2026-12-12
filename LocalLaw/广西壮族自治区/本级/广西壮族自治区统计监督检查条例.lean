import Std

/- 《广西壮族自治区统计监督检查条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-11-30，施行日 2016-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区统计监督检查条例»

/- 原文
第十二条　统计检查员持《统计检查证》在规定的职权范围内执行统计检查任务。需要查询问题时，有权发出《统计检查查询书》。被检查的单位和有关人员应当在接到《统计检查查询书》之日起十五日内据实答复。逾期不答复的，按拒报论处。
-/

/- 统计检查查询书答复期限。收到统计检查查询书之日起十五日内应据实答复，逾期不答复按拒报论处。 -/
def inquiryReplyCompliant (daysSinceReceipt : Nat) (truthful : Bool) : Bool :=
  decide (daysSinceReceipt ≤ 15) && truthful

def treatedAsRefusalForNonresponse (daysSinceReceipt : Nat) (unanswered : Bool) : Bool :=
  decide (15 < daysSinceReceipt) && unanswered

theorem noRefusalByNonresponseThroughDayFifteen (days : Nat) (unanswered : Bool)
    (withinDeadline : days ≤ 15) : treatedAsRefusalForNonresponse days unanswered = false := by
  simp [treatedAsRefusalForNonresponse, Nat.not_lt_of_ge withinDeadline]

example : inquiryReplyCompliant 15 true = true := by decide
example : inquiryReplyCompliant 16 true = false := by decide
example : treatedAsRefusalForNonresponse 16 true = true := by decide

/- 原文
第十四条　各级人民政府统计机构应当建立统计监督检查工作制度。对统计违法案件，应当自立案之日起三个月内结案并写出结案报告报上一级统计检查机构备案。
逾期未能结案，需要延长办案期限的，应当报上一级人民政府统计机构同意。
-/

/- 统计违法案件结案和延长期限程序。立案之日起三个月内结案，制作结案报告并报上一级统计检查机构备案。逾期未能结案且需延长的，报上一级人民政府统计机构同意。 -/
def caseClosureRequirementsMet
    (closedWithinThreeMonths extensionConsent closureReport filedWithSuperiorInspectionBody : Bool) : Bool :=
  (closedWithinThreeMonths || extensionConsent) && closureReport && filedWithSuperiorInspectionBody

theorem lateClosureRequiresExtensionConsent (report filed : Bool) :
    caseClosureRequirementsMet false false report filed = false := by
  simp [caseClosureRequirementsMet]

example : caseClosureRequirementsMet true false true true = true := by decide
example : caseClosureRequirementsMet false true true true = true := by decide
example : caseClosureRequirementsMet false true true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区统计监督检查条例»
