import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第四十二条（节选）　对制止、劝阻不文明行为的公民进行威胁、公然侮辱的，由公安机关按照《中华人民共和国治安管理处罚法》的有关规定予以处理。
分句明示条件·完整前件与指定办理分支
-/
def check_7a374cbff06e_42 : Rule :=
  ⟨"对制止、劝阻不文明行为的公民进行威胁、公然侮辱的", "由公安机关按照《中华人民共和国治安管理处罚法》的有关规定予以处理", .assignment⟩
theorem rule_7a374cbff06e_42 (e : Evidence) :
    applyRule check_7a374cbff06e_42 e = result check_7a374cbff06e_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7a374cbff06e_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7a374cbff06e_42.response = .yes :=
  triggered_iff check_7a374cbff06e_42 e
example : tests check_7a374cbff06e_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
