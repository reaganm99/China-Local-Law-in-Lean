import Std

/- 《辽宁省优化营商环境条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2023-07-31，施行日 2023-07-31
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省优化营商环境条例»

/- 原文
第十六条　积极推进全省公共资源交易平台整合共享。拓展公共资源交易平台覆盖范围，建立交易目录清单，整合公共交易平台，优化见证、场所、信息、档案、专家抽取等服务。精简管理事项和环节，取消没有法律法规依据的投标报名、招标文件审查、原件核对等事项以及能够采用告知承诺制和事中事后监管解决的前置审批或者审核环节。
-/

/- 公共资源交易前置环节。可用告知承诺制及事中事后监管解决的前置审批或者审核环节应取消 -/
def cancelPriorReview (isPriorReview pledge oversight sufficient : Bool) : Bool :=
  isPriorReview && pledge && oversight && sufficient

theorem cancelSubstitutablePriorReview (p o s : Bool) :
    cancelPriorReview true p o s = (p && o && s) := rfl

example : cancelPriorReview true true true true = true := by decide
example : cancelPriorReview true true false true = false := by decide

/- 原文
第三十三条　省、市、县人民政府及其有关部门制定经济决策，起草或者提请制定涉及市场主体重大权益的地方性法规、政府规章以及行政规范性文件，应当充分征求、合理采纳有关市场主体及行业协会商会的意见和建议。
-/

/- 制定经济决策和起草或提请制定文件。相关政府及部门在制定经济决策，或起草、提请制定涉及市场主体重大权益的列举文件时，应当征求并合理采纳意见 -/
def consultationRequired
    (coveredAuthority economicDecision drafting proposing listedInstrument substantialRights : Bool) : Bool :=
  coveredAuthority &&
    (economicDecision || ((drafting || proposing) && listedInstrument && substantialRights))

theorem draftingTriggersConsultation (proposing : Bool) :
    consultationRequired true false true proposing true true = true := by
  cases proposing <;> decide

example : consultationRequired true false false true true true = true := by decide
example : consultationRequired true false true false true false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省优化营商环境条例»
