import Std

/- 《合肥市工会劳动法律监督条例》
合肥市人民代表大会常务委员会 · 施行日 2011-03-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市工会劳动法律监督条例»

/- 原文
第十四条　工会劳动法律监督员接受工会劳动法律监督委员会、工会劳动法律监督小组的委派，对用人单位执行劳动法律、法规的情况进行调查，并提出处理意见或者建议。
-/

/- 工会劳动法律监督员受委派后的职责。监督员接受监督委员会或监督小组委派，调查用人单位执行劳动法律法规的情况，并提出处理意见或建议。 -/
inductive Delegator where
  | supervisionCommittee | supervisionGroup | other
  deriving DecidableEq

def unionSupervisorDutiesMet (delegator : Delegator)
    (investigated gaveOpinion gaveSuggestion : Bool) : Bool :=
  (delegator == .supervisionCommittee || delegator == .supervisionGroup) &&
    investigated && (gaveOpinion || gaveSuggestion)

theorem investigationAloneInsufficient (delegator : Delegator) :
    unionSupervisorDutiesMet delegator true false false = false := by
  simp [unionSupervisorDutiesMet]

example : unionSupervisorDutiesMet .supervisionGroup true false true = true := rfl
example : unionSupervisorDutiesMet .supervisionCommittee false true false = false := rfl
example : unionSupervisorDutiesMet .other true true false = false := rfl

end LocalLaw.«安徽省».«合肥市».«合肥市工会劳动法律监督条例»
