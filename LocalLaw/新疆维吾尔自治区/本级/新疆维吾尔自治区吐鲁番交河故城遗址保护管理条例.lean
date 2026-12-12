import Std

/- 《新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 2c90e5ba6a291d8f016d712d373661e5
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例»

/- 原文
第六条　吐鲁番地区行政公署应当加强交河故城遗址的保护，将交河故城遗址的文物保护工作纳入本地区国民经济和社会发展计划，保护经费应当列入财政预算。
-/

/- 吐鲁番地区行政公署的遗址保护计划和预算。文物保护工作纳入地区发展计划，保护经费列入财政预算。 -/
def heritagePlanningCompliant (inDevelopmentPlan inFiscalBudget : Bool) : Bool :=
  inDevelopmentPlan && inFiscalBudget

theorem heritagePlanningRequiresBudget (inDevelopmentPlan : Bool) :
    heritagePlanningCompliant inDevelopmentPlan false = false := by
  cases inDevelopmentPlan <;> rfl

example : heritagePlanningCompliant true true = true := by decide
example : heritagePlanningCompliant false true = false := by decide

/- 原文
第十条　交河故城遗址的保护和管理经费、国内外捐赠的资金和物品以及其他款项，应当按照有关规定管理，专款专用，并接受财政、审计部门的监督检查。
-/

/- 遗址经费、捐赠资金和物品以及其他款项的管理。相关款物应按规定管理、专款专用，并接受财政和审计部门监督检查。 -/
def heritageFundsCompliant
    (managedAsPrescribed earmarked fiscalOversight auditOversight : Bool) : Bool :=
  managedAsPrescribed && earmarked && fiscalOversight && auditOversight

theorem heritageFundsRequireAudit (managedAsPrescribed earmarked fiscalOversight : Bool) :
    heritageFundsCompliant managedAsPrescribed earmarked fiscalOversight false = false := by
  cases managedAsPrescribed <;> cases earmarked <;> cases fiscalOversight <;> rfl

example : heritageFundsCompliant true true true true = true := by decide
example : heritageFundsCompliant true false true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例»
