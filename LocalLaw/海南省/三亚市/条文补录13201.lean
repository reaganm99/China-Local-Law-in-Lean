import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《三亚市旅游市场严重失信联合惩戒若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156
原文节选
第八条（节选）　法律、法规和国家有关规定对列入旅游市场严重失信主体名单的旅游经营者从业人员以及在名单信息中标明的对相关失信行为负有责任的法定代表人、主要负责人、实际控制人和其他直接责任人的限制任职有规定的，从其规定。
完整前件与适用依据分支
-/
def check_d585718991e0_8 : Rule :=
  ⟨"法律、法规和国家有关规定对列入旅游市场严重失信主体名单的旅游经营者从业人员以及在名单信息中标明的对相关失信行为负有责任的法定代表人、主要负责人、实际控制人和其他直接责任人的限制任职有规定的", "从其规定", .referral⟩
theorem rule_d585718991e0_8 (e : Evidence) :
    applyRule check_d585718991e0_8 e = result check_d585718991e0_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d585718991e0_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d585718991e0_8.response = .yes :=
  triggered_iff check_d585718991e0_8 e
example : tests check_d585718991e0_8 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
