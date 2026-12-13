import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第三十四条（节选）　采取威胁、侮辱、殴打等方式打击报复劝阻人、举报人、投诉人的，由公安机关按照《中华人民共和国治安管理处罚法》的有关规定予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_7e89b130f6b0_34 : Rule :=
  ⟨"采取威胁、侮辱、殴打等方式打击报复劝阻人、举报人、投诉人的", "由公安机关按照《中华人民共和国治安管理处罚法》的有关规定予以处罚", .assignment⟩
theorem rule_7e89b130f6b0_34 (e : Evidence) :
    applyRule check_7e89b130f6b0_34 e = result check_7e89b130f6b0_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7e89b130f6b0_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7e89b130f6b0_34.response = .yes :=
  triggered_iff check_7e89b130f6b0_34 e
example : tests check_7e89b130f6b0_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
