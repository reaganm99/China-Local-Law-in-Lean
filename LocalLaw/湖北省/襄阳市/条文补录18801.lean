import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第十三条（节选）　养犬登记、收容等具体管理办法由市人民政府另行制定。
事项与原文指定办理方
-/
def check_67eb48eeb82e_13 : Rule :=
  ⟨"养犬登记、收容等具体管理办法", "由市人民政府另行制定", .assignment⟩
theorem rule_67eb48eeb82e_13 (e : Evidence) :
    applyRule check_67eb48eeb82e_13 e = result check_67eb48eeb82e_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_67eb48eeb82e_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_67eb48eeb82e_13.response = .yes :=
  triggered_iff check_67eb48eeb82e_13 e
example : tests check_67eb48eeb82e_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
