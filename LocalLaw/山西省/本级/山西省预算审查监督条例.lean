import Std

/- 《山西省预算审查监督条例》
山西省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
-/

namespace LocalLaw.«山西省».«本级».«山西省预算审查监督条例»

/- 原文
第十四条　开展初步审查阶段，县级以上人民代表大会其他专门委员会和常务委员会其他工作机构可以围绕本地区方针政策和决策部署，对相关领域部门预算初步方案、转移支付资金和政策开展专项审查或者研究，提出专项审查意见或者专项研究意见，送有关专门委员会和常务委员会有关工作机构研究处理，必要时作为初步审查意见的附件印发本级人民代表大会会议。
专项审查意见或者专项研究意见中增加相关支出预算的建议，应当与减少其他支出预算的建议同时提出，以保持预算的平衡性、完整性和统一性。
-/

/- 初步审查阶段的专项审查或研究意见。意见建议增加相关支出预算的，应同时提出减少其他支出预算的建议 -/
def jointProposalConforms (proposesIncrease proposesOtherReductionAtSameTime : Bool) : Bool :=
  !proposesIncrease || proposesOtherReductionAtSameTime

theorem increaseAloneDoesNotMeetJointProposalRule
    (proposesIncrease proposesOtherReductionAtSameTime : Bool)
    (conforms : jointProposalConforms proposesIncrease proposesOtherReductionAtSameTime = true)
    (increase : proposesIncrease = true) :
    proposesOtherReductionAtSameTime = true := by
  simpa [jointProposalConforms, increase] using conforms

example : jointProposalConforms true true = true := by decide
example : jointProposalConforms true false = false := by decide
example : jointProposalConforms false false = true := by decide

/- 原文
第三十六条　县级以上人民政府财政部门提交的决算草案应当与预算相对应，按预算数、调整预算数、决算数分别列出，变化较大的应当作出说明，并提供下列材料：
1.  决算草案的报告；
2.  部门决算草案；
3.  政府重大投资项目预算执行情况表；
4.  财政转移支付预算执行情况表；
5.  政府债务规模、变动、结构、余额情况表；
6.  关于决算的其他材料。
一般公共预算支出应当按其功能分类编列到项，按其经济性质分类编列到款；本级政府性基金预算、国有资本经营预算、社会保险基金预算支出，应当按其功能分类编列到项。
-/

/- 县级以上人民政府财政部门提交的决算草案列示及说明。决算草案对应预算并分别列出预算数、调整预算数和决算数，变化较大时须说明 -/
structure FinalAccountsPresentation where
  correspondsToBudget : Bool
  listsBudgetFigures : Bool
  listsAdjustedBudgetFigures : Bool
  listsFinalAccountsFigures : Bool
  substantialVariation : Bool
  providesExplanation : Bool

def finalAccountsPresentationConforms (draft : FinalAccountsPresentation) : Bool :=
  draft.correspondsToBudget && draft.listsBudgetFigures && draft.listsAdjustedBudgetFigures &&
    draft.listsFinalAccountsFigures && (!draft.substantialVariation || draft.providesExplanation)

theorem substantialVariationRequiresExplanation (draft : FinalAccountsPresentation)
    (variation : draft.substantialVariation = true)
    (conforms : finalAccountsPresentationConforms draft = true) :
    draft.providesExplanation = true := by
  simp [finalAccountsPresentationConforms, variation, Bool.and_eq_true] at conforms
  exact conforms.2

example : finalAccountsPresentationConforms ⟨true, true, true, true, true, true⟩ = true := by decide
example : finalAccountsPresentationConforms ⟨true, true, true, true, true, false⟩ = false := by decide
example : finalAccountsPresentationConforms ⟨true, true, true, true, false, false⟩ = true := by decide

end LocalLaw.«山西省».«本级».«山西省预算审查监督条例»
