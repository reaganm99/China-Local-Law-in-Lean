import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第四十二条（节选）　阻挠犬只管理工作人员执行公务的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_3a41ff4b21d5_42 : Rule :=
  ⟨"阻挠犬只管理工作人员执行公务的", "由公安机关依照《中华人民共和国治安管理处罚法》予以处罚", .assignment⟩
theorem rule_3a41ff4b21d5_42 (e : Evidence) :
    applyRule check_3a41ff4b21d5_42 e = result check_3a41ff4b21d5_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a41ff4b21d5_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a41ff4b21d5_42.response = .yes :=
  triggered_iff check_3a41ff4b21d5_42 e
example : tests check_3a41ff4b21d5_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
