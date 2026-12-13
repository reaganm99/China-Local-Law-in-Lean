import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第十九条（节选）　确因保护需要，无法按照标准和规范设置的，由消防救援机构会同相关主管部门制定相应的消防安全保障方案。
分句明示条件·完整前件与指定办理分支
-/
def check_6b0a80e7f27c_19 : Rule :=
  ⟨"确因保护需要，无法按照标准和规范设置的", "由消防救援机构会同相关主管部门制定相应的消防安全保障方案", .assignment⟩
theorem rule_6b0a80e7f27c_19 (e : Evidence) :
    applyRule check_6b0a80e7f27c_19 e = result check_6b0a80e7f27c_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6b0a80e7f27c_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6b0a80e7f27c_19.response = .yes :=
  triggered_iff check_6b0a80e7f27c_19 e
example : tests check_6b0a80e7f27c_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
