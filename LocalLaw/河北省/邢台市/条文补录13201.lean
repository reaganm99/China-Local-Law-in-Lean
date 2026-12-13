import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第二条（节选）　已认定为文物的工业遗产，文物保护法律法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_fe9b8ebaac3c_2 : Rule :=
  ⟨"已认定为文物的工业遗产，文物保护法律法规另有规定的", "从其规定", .referral⟩
theorem rule_fe9b8ebaac3c_2 (e : Evidence) :
    applyRule check_fe9b8ebaac3c_2 e = result check_fe9b8ebaac3c_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fe9b8ebaac3c_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fe9b8ebaac3c_2.response = .yes :=
  triggered_iff check_fe9b8ebaac3c_2 e
example : tests check_fe9b8ebaac3c_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第六条（节选）　所有权人与使用人或者管理人就保护责任有书面合同约定的，从其约定。
完整前件与适用依据分支
-/
def check_fe9b8ebaac3c_6 : Rule :=
  ⟨"所有权人与使用人或者管理人就保护责任有书面合同约定的", "从其约定", .referral⟩
theorem rule_fe9b8ebaac3c_6 (e : Evidence) :
    applyRule check_fe9b8ebaac3c_6 e = result check_fe9b8ebaac3c_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fe9b8ebaac3c_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fe9b8ebaac3c_6.response = .yes :=
  triggered_iff check_fe9b8ebaac3c_6 e
example : tests check_fe9b8ebaac3c_6 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第二十八条（节选）　工业遗产发生权属变更等情形的，变更后的所有权人应当将工业遗产的权属和保护责任人等变更情况书面报告工业和信息化行政主管部门。
完整前件与应办分支
-/
def check_fe9b8ebaac3c_28 : Rule :=
  ⟨"工业遗产发生权属变更等情形的", "变更后的所有权人应当将工业遗产的权属和保护责任人等变更情况书面报告工业和信息化行政主管部门", .duty⟩
theorem rule_fe9b8ebaac3c_28 (e : Evidence) :
    applyRule check_fe9b8ebaac3c_28 e = result check_fe9b8ebaac3c_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fe9b8ebaac3c_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fe9b8ebaac3c_28.response = .yes :=
  triggered_iff check_fe9b8ebaac3c_28 e
example : tests check_fe9b8ebaac3c_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
