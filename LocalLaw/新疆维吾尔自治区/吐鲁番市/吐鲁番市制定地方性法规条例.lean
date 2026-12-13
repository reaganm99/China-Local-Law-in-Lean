import Std

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
按索引 2024-10-10 公布版本，2024-10-10 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«草案征求意见»

/- 原文 · 第四十三条
第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等，在报纸或者其他媒体上公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«草案征求意见»


/- 《吐鲁番市制定地方性法规条例》
吐鲁番市人民代表大会 · 索引公布日 2024-10-10，施行日 2024-10-10
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
-/

namespace LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市制定地方性法规条例».Extra12

/- 原文
第十二条　立法规划项目分为届内完成制定或修改的地方性法规，条件成熟时制定或修改的地方性法规，以及根据情况和需要适时制定或修改、废止或解释的地方性法规。
-/

/- 全文。届内安排或条件成熟项目限制定修改，按需项目可安排制定修改废止或解释。 -/
def legislativePlanningProject12 (completeThisTerm matureConditions asNeeded enact amend repeal interpret : Bool) : Bool := ((completeThisTerm || matureConditions) && (enact || amend)) || (asNeeded && (enact || amend || repeal || interpret))
theorem legislativePlanningProject12Positive : legislativePlanningProject12 false false true false false true false = true := rfl
example : legislativePlanningProject12 false false true false false true false = true := rfl
example : legislativePlanningProject12 true false false false false true false = false := rfl

/- 原文
第十三条　年度立法计划分为审议、调研论证项目，以及根据需要安排的立法后评估项目和地方性法规清理工作。
-/

/- 全文。年度计划含审议、调研论证及按需安排的立法后评估和法规清理。 -/
def annualPlanCategories13 (deliberation researchAndDemonstration required postLegislationEvaluation cleanup : Bool) : Bool := deliberation || researchAndDemonstration || (required && (postLegislationEvaluation || cleanup))
theorem annualPlanCategories13Positive : annualPlanCategories13 false false true false true = true := rfl
example : annualPlanCategories13 false false true false true = true := rfl
example : annualPlanCategories13 false false false true true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市制定地方性法规条例».Extra12
