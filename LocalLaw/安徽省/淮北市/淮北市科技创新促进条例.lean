import Std

/- 《淮北市科技创新促进条例》
淮北市人民代表大会常务委员会 · 索引公布日 2026-01-05，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
-/

namespace LocalLaw.«安徽省».«淮北市».«淮北市科技创新促进条例»

/- 原文
第三十条　利用财政性资金资助的探索性强、风险性高的创新项目，原始记录证明承担项目的单位和科技人员已经履行勤勉尽责义务仍不能完成的，经项目主管部门组织专家论证后，可以允许该项目结题。承担该项目的单位和科技人员继续申请利用财政性资金的创新项目不受影响。
科学技术人员在承担探索性强、风险度高的科技创新活动中依法履职、勤勉尽责，但是由于客观原因未达到预期目标的，可以按照规定免除相关责任。
-/

/- 第一款的结题许可。财政资助、探索性强、风险性高、原始记录证明勤勉尽责、仍不能完成且主管部门已组织专家论证时，可以允许结题。 -/
def meetsClosureConditions
    (publicFunding exploratory highRisk recordsShowDiligence unableToFinish reviewed : Bool) : Bool :=
  publicFunding && exploratory && highRisk && recordsShowDiligence && unableToFinish && reviewed

theorem closure_conditions_require_expert_review
    (publicFunding exploratory highRisk recordsShowDiligence unableToFinish : Bool) :
    meetsClosureConditions publicFunding exploratory highRisk recordsShowDiligence unableToFinish
      false = false := by
  simp [meetsClosureConditions]

example : meetsClosureConditions true true true true true true = true := by decide
example : meetsClosureConditions true true true false true true = false := by decide

end LocalLaw.«安徽省».«淮北市».«淮北市科技创新促进条例»
