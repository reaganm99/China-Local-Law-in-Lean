import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第四十四条（节选）　违反本条例第三十三条规定的，轨道交通运营单位有权对行为人进行劝阻和制止；
分句明示条件·完整前件与行权分支
-/
def check_f0df844969d1_44 : Rule :=
  ⟨"违反本条例第三十三条规定的", "轨道交通运营单位有权对行为人进行劝阻和制止", .right⟩
theorem rule_f0df844969d1_44 (e : Evidence) :
    applyRule check_f0df844969d1_44 e = result check_f0df844969d1_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f0df844969d1_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f0df844969d1_44.response = .yes :=
  triggered_iff check_f0df844969d1_44 e
example : tests check_f0df844969d1_44 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
