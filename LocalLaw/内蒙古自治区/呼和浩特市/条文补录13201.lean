import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第十七条（节选）　已按照规定缴纳新菜地开发建设基金的，不再缴纳耕地开垦费。
完整前件与排除分支
-/
def check_e87c20c9ba9e_17 : Rule :=
  ⟨"已按照规定缴纳新菜地开发建设基金的", "不再缴纳耕地开垦费", .exclusion⟩
theorem rule_e87c20c9ba9e_17 (e : Evidence) :
    applyRule check_e87c20c9ba9e_17 e = result check_e87c20c9ba9e_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e87c20c9ba9e_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e87c20c9ba9e_17.response = .yes :=
  triggered_iff check_e87c20c9ba9e_17 e
example : tests check_e87c20c9ba9e_17 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第十六条（节选）　死者生前约定丧事承办人的，从其约定。
完整前件与适用依据分支
-/
def check_8804e5c6d0ff_16 : Rule :=
  ⟨"死者生前约定丧事承办人的", "从其约定", .referral⟩
theorem rule_8804e5c6d0ff_16 (e : Evidence) :
    applyRule check_8804e5c6d0ff_16 e = result check_8804e5c6d0ff_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8804e5c6d0ff_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8804e5c6d0ff_16.response = .yes :=
  triggered_iff check_8804e5c6d0ff_16 e
example : tests check_8804e5c6d0ff_16 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
