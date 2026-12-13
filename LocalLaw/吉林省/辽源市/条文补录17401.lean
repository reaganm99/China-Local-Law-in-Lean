import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第三十一条（节选）　违反本条例规定，饲养烈性犬只或大型犬只的，由公安机关没收犬只。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_3d12b3eb342e_31 : Rule :=
  ⟨"违反本条例规定，饲养烈性犬只或大型犬只的", "由公安机关没收犬只", .assignment⟩
theorem rule_3d12b3eb342e_31 (e : Evidence) :
    applyRule check_3d12b3eb342e_31 e = result check_3d12b3eb342e_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3d12b3eb342e_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3d12b3eb342e_31.response = .yes :=
  triggered_iff check_3d12b3eb342e_31 e
example : tests check_3d12b3eb342e_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
