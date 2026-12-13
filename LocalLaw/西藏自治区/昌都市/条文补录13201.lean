import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第二条（节选）　法律、法规对红色资源保护传承中涉及英雄烈士保护、文物保护、档案管理、历史文化街区和历史建筑保护等另有规定的，还应当依照其规定。
完整前件与应办分支
-/
def check_4524668c2df9_2 : Rule :=
  ⟨"法律、法规对红色资源保护传承中涉及英雄烈士保护、文物保护、档案管理、历史文化街区和历史建筑保护等另有规定的", "还应当依照其规定", .duty⟩
theorem rule_4524668c2df9_2 (e : Evidence) :
    applyRule check_4524668c2df9_2 e = result check_4524668c2df9_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4524668c2df9_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4524668c2df9_2.response = .yes :=
  triggered_iff check_4524668c2df9_2 e
example : tests check_4524668c2df9_2 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
