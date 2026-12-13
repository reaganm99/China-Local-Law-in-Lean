import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第二条（节选）　已认定为文物的工业遗产，文物保护法律法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_3914d4ff0e53_2 : Rule :=
  ⟨"已认定为文物的工业遗产，文物保护法律法规另有规定的", "从其规定", .referral⟩
theorem rule_3914d4ff0e53_2 (e : Evidence) :
    applyRule check_3914d4ff0e53_2 e = result check_3914d4ff0e53_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3914d4ff0e53_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3914d4ff0e53_2.response = .yes :=
  triggered_iff check_3914d4ff0e53_2 e
example : tests check_3914d4ff0e53_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第八条（节选）　所有权人与使用权人就保护责任有书面合同约定的，从其约定。
完整前件与适用依据分支
-/
def check_3914d4ff0e53_8 : Rule :=
  ⟨"所有权人与使用权人就保护责任有书面合同约定的", "从其约定", .referral⟩
theorem rule_3914d4ff0e53_8 (e : Evidence) :
    applyRule check_3914d4ff0e53_8 e = result check_3914d4ff0e53_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3914d4ff0e53_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3914d4ff0e53_8.response = .yes :=
  triggered_iff check_3914d4ff0e53_8 e
example : tests check_3914d4ff0e53_8 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第十五条（节选）　工业遗产名录需要调整的，按原认定程序进行。
完整前件与适用依据分支
-/
def check_3914d4ff0e53_15 : Rule :=
  ⟨"工业遗产名录需要调整的", "按原认定程序进行", .referral⟩
theorem rule_3914d4ff0e53_15 (e : Evidence) :
    applyRule check_3914d4ff0e53_15 e = result check_3914d4ff0e53_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3914d4ff0e53_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3914d4ff0e53_15.response = .yes :=
  triggered_iff check_3914d4ff0e53_15 e
example : tests check_3914d4ff0e53_15 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《株洲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f
原文节选
第十四条（节选）　有关单位及其工作人员在文明行为促进工作中不履行职责或者不正确履行职责的，由其所在单位、主管部门、上级机关或者监察机关依法依规处理。
完整前件与指定办理分支
-/
def check_f4e8343e0238_14 : Rule :=
  ⟨"有关单位及其工作人员在文明行为促进工作中不履行职责或者不正确履行职责的", "由其所在单位、主管部门、上级机关或者监察机关依法依规处理", .assignment⟩
theorem rule_f4e8343e0238_14 (e : Evidence) :
    applyRule check_f4e8343e0238_14 e = result check_f4e8343e0238_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f4e8343e0238_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f4e8343e0238_14.response = .yes :=
  triggered_iff check_f4e8343e0238_14 e
example : tests check_f4e8343e0238_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《株洲市电力设施保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e
原文节选
第十八条（节选）　违反本规定，危害电力设施安全或者造成电力设施损坏的，依照《中华人民共和国电力法》、国务院《电力设施保护条例》、《湖南省电力设施保护和供用电秩序维护条例》等相关法律法规的规定处理。
完整前件与适用依据分支
-/
def check_c4140f9d5dbf_18 : Rule :=
  ⟨"违反本规定，危害电力设施安全或者造成电力设施损坏的", "依照《中华人民共和国电力法》、国务院《电力设施保护条例》、《湖南省电力设施保护和供用电秩序维护条例》等相关法律法规的规定处理", .referral⟩
theorem rule_c4140f9d5dbf_18 (e : Evidence) :
    applyRule check_c4140f9d5dbf_18 e = result check_c4140f9d5dbf_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4140f9d5dbf_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4140f9d5dbf_18.response = .yes :=
  triggered_iff check_c4140f9d5dbf_18 e
example : tests check_c4140f9d5dbf_18 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
