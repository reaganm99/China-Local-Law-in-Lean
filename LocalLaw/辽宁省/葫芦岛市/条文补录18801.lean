import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第十三条（节选）　注册登记不收取费用，所需费用由同级政府财政经费负担。
事项与原文指定办理方
-/
def check_0e10219e9434_13 : Rule :=
  ⟨"注册登记不收取费用，所需费用", "由同级政府财政经费负担", .assignment⟩
theorem rule_0e10219e9434_13 (e : Evidence) :
    applyRule check_0e10219e9434_13 e = result check_0e10219e9434_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0e10219e9434_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0e10219e9434_13.response = .yes :=
  triggered_iff check_0e10219e9434_13 e
example : tests check_0e10219e9434_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
