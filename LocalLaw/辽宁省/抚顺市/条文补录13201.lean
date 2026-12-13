import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第三十七条（节选）　噪声污染防治监督管理人员滥用职权、玩忽职守、徇私舞弊的，由监察机关或者任免机关、单位依法给予处分。
完整前件与指定办理分支
-/
def check_eddb072bf372_37 : Rule :=
  ⟨"噪声污染防治监督管理人员滥用职权、玩忽职守、徇私舞弊的", "由监察机关或者任免机关、单位依法给予处分", .assignment⟩
theorem rule_eddb072bf372_37 (e : Evidence) :
    applyRule check_eddb072bf372_37 e = result check_eddb072bf372_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eddb072bf372_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eddb072bf372_37.response = .yes :=
  triggered_iff check_eddb072bf372_37 e
example : tests check_eddb072bf372_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
