import Std

/- 《吉林市地方立法条例》
吉林市人民代表大会 · 索引公布日 2025-04-15，施行日 2025-04-15
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市地方立法条例»

/- 原文
第十条　年度立法计划的编制，由常务委员会法制工作机构征求其他专门委员会和市人民政府的意见，通过研究论证，提出计划草案，经市人民代表大会常务委员会主任会议讨论通过后，印发市人民代表大会常务委员会会议。
-/

/- 年度立法计划。法制工作机构征求其他专门委员会和市政府意见并研究论证，提出草案经主任会议讨论通过后印发常委会会议 -/
def annualPlanReadyToCirculate (otherCommitteesConsulted cityGovernmentConsulted
    researchedAndEvaluated draftProposed directorsApproved : Bool) : Bool :=
  otherCommitteesConsulted && cityGovernmentConsulted && researchedAndEvaluated &&
    draftProposed && directorsApproved

theorem annualPlanRequiresDirectorsApproval (committees government research draft : Bool) :
    annualPlanReadyToCirculate committees government research draft false = false := by
  simp [annualPlanReadyToCirculate]

example : annualPlanReadyToCirculate true true true true true = true := by decide
example : annualPlanReadyToCirculate true false true true true = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市地方立法条例»
