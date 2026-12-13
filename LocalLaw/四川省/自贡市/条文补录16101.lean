import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第五十二条（节选）　本条例规定的行政处罚已纳入城市管理综合执法范围的，由市、县级人民政府城市管理和综合执法行政主管部门实施。
分句明示条件·完整前件与指定办理分支
-/
def check_336cf44b95eb_52 : Rule :=
  ⟨"本条例规定的行政处罚已纳入城市管理综合执法范围的", "由市、县级人民政府城市管理和综合执法行政主管部门实施", .assignment⟩
theorem rule_336cf44b95eb_52 (e : Evidence) :
    applyRule check_336cf44b95eb_52 e = result check_336cf44b95eb_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_336cf44b95eb_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_336cf44b95eb_52.response = .yes :=
  triggered_iff check_336cf44b95eb_52 e
example : tests check_336cf44b95eb_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第二十三条（节选）　四川省人民政府对畜禽养殖规模标准另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_a80637c54d00_23 : Rule :=
  ⟨"四川省人民政府对畜禽养殖规模标准另有规定的", "适用其规定", .referral⟩
theorem rule_a80637c54d00_23 (e : Evidence) :
    applyRule check_a80637c54d00_23 e = result check_a80637c54d00_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a80637c54d00_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a80637c54d00_23.response = .yes :=
  triggered_iff check_a80637c54d00_23 e
example : tests check_a80637c54d00_23 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
