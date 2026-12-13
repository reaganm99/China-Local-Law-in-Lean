import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文节选
第二十四条（节选）　违反本条例第八条第二款规定，养犬人在重点管理区内饲养大型犬、烈性犬的，由公安机关责令其在十日内妥善处置；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c80d78761488_24 : Rule :=
  ⟨"违反本条例第八条第二款规定，养犬人在重点管理区内饲养大型犬、烈性犬的", "由公安机关责令其在十日内妥善处置", .assignment⟩
theorem rule_c80d78761488_24 (e : Evidence) :
    applyRule check_c80d78761488_24 e = result check_c80d78761488_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c80d78761488_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c80d78761488_24.response = .yes :=
  triggered_iff check_c80d78761488_24 e
example : tests check_c80d78761488_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
