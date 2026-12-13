import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第九条（节选）　所有权人不明确的，由所在地的乡（镇）人民政府、街道办事处负责申报。
完整前件与指定办理分支
-/
def check_7f35c026810a_9 : Rule :=
  ⟨"所有权人不明确的", "由所在地的乡（镇）人民政府、街道办事处负责申报", .assignment⟩
theorem rule_7f35c026810a_9 (e : Evidence) :
    applyRule check_7f35c026810a_9 e = result check_7f35c026810a_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7f35c026810a_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7f35c026810a_9.response = .yes :=
  triggered_iff check_7f35c026810a_9 e
example : tests check_7f35c026810a_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第四十九条（节选）　违反本条例第三十六条第二款、第三十八条第一款规定，挪用、侵占物业共有部分经营收益的，由住房和城乡建设主管部门追回挪用、侵占的物业共有部分经营收益，归还业主。
完整前件与指定办理分支
-/
def check_5bcb7bb5ae93_49 : Rule :=
  ⟨"违反本条例第三十六条第二款、第三十八条第一款规定，挪用、侵占物业共有部分经营收益的", "由住房和城乡建设主管部门追回挪用、侵占的物业共有部分经营收益，归还业主", .assignment⟩
theorem rule_5bcb7bb5ae93_49 (e : Evidence) :
    applyRule check_5bcb7bb5ae93_49 e = result check_5bcb7bb5ae93_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5bcb7bb5ae93_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5bcb7bb5ae93_49.response = .yes :=
  triggered_iff check_5bcb7bb5ae93_49 e
example : tests check_5bcb7bb5ae93_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
