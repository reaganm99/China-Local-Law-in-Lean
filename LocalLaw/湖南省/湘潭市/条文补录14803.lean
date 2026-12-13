import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第四十条（节选）　不能按期完成计划任务的，应当向常务委员会提出书面报告。
完整前件与应办分支
-/
def check_465b776b4f52_40 : Rule :=
  ⟨"不能按期完成计划任务的", "应当向常务委员会提出书面报告", .duty⟩
theorem rule_465b776b4f52_40 (e : Evidence) :
    applyRule check_465b776b4f52_40 e = result check_465b776b4f52_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_465b776b4f52_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_465b776b4f52_40.response = .yes :=
  triggered_iff check_465b776b4f52_40 e
example : tests check_465b776b4f52_40 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第三十二条（节选）　积极参加志愿服务活动的，有困难时可以依照有关规定优先获得志愿服务。
完整前件与可选分支
-/
def check_d06fbeb054ee_32 : Rule :=
  ⟨"积极参加志愿服务活动的", "有困难时可以依照有关规定优先获得志愿服务", .option⟩
theorem rule_d06fbeb054ee_32 (e : Evidence) :
    applyRule check_d06fbeb054ee_32 e = result check_d06fbeb054ee_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d06fbeb054ee_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d06fbeb054ee_32.response = .yes :=
  triggered_iff check_d06fbeb054ee_32 e
example : tests check_d06fbeb054ee_32 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
