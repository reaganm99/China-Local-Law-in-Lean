import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文节选
第二十六条（节选）　建设、勘察、设计、施工、监理单位违反本条例规定的，依照国家规定记入本市建筑市场信用监管系统。
完整前件与适用依据分支
-/
def check_018d9e7c0ba6_26 : Rule :=
  ⟨"建设、勘察、设计、施工、监理单位违反本条例规定的", "依照国家规定记入本市建筑市场信用监管系统", .referral⟩
theorem rule_018d9e7c0ba6_26 (e : Evidence) :
    applyRule check_018d9e7c0ba6_26 e = result check_018d9e7c0ba6_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_018d9e7c0ba6_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_018d9e7c0ba6_26.response = .yes :=
  triggered_iff check_018d9e7c0ba6_26 e
example : tests check_018d9e7c0ba6_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
