import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第二十六条（节选）　危险犬只目录由市公安机关会同市农业农村主管部门确定，并向社会公布。
事项与原文指定办理方
-/
def check_e46247ea50f9_26 : Rule :=
  ⟨"危险犬只目录", "由市公安机关会同市农业农村主管部门确定，并向社会公布", .assignment⟩
theorem rule_e46247ea50f9_26 (e : Evidence) :
    applyRule check_e46247ea50f9_26 e = result check_e46247ea50f9_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e46247ea50f9_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e46247ea50f9_26.response = .yes :=
  triggered_iff check_e46247ea50f9_26 e
example : tests check_e46247ea50f9_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
