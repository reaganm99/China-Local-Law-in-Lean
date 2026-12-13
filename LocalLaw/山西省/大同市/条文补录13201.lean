import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第三十二条（节选）　建设、勘察、设计、施工、监理等单位在海绵城市建设中有违反本条例规定行为的，依照有关规定记入建筑市场信用监管系统或者房地产市场信用监管系统。
完整前件与适用依据分支
-/
def check_f1fbfd5b9a98_32 : Rule :=
  ⟨"建设、勘察、设计、施工、监理等单位在海绵城市建设中有违反本条例规定行为的", "依照有关规定记入建筑市场信用监管系统或者房地产市场信用监管系统", .referral⟩
theorem rule_f1fbfd5b9a98_32 (e : Evidence) :
    applyRule check_f1fbfd5b9a98_32 e = result check_f1fbfd5b9a98_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f1fbfd5b9a98_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f1fbfd5b9a98_32.response = .yes :=
  triggered_iff check_f1fbfd5b9a98_32 e
example : tests check_f1fbfd5b9a98_32 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
