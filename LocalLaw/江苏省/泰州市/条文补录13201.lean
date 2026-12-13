import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第二条（节选）　被认定为文物保护单位、划定为永久基本农田或者列入湿地保护名录的垛田区域，文物保护、土地管理、湿地保护有关法律、法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_3da8cfe813da_2 : Rule :=
  ⟨"被认定为文物保护单位、划定为永久基本农田或者列入湿地保护名录的垛田区域，文物保护、土地管理、湿地保护有关法律、法规另有规定的", "从其规定", .referral⟩
theorem rule_3da8cfe813da_2 (e : Evidence) :
    applyRule check_3da8cfe813da_2 e = result check_3da8cfe813da_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3da8cfe813da_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3da8cfe813da_2.response = .yes :=
  triggered_iff check_3da8cfe813da_2 e
example : tests check_3da8cfe813da_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第五十二条（节选）　有关主管部门及其工作人员在文明行为规范与倡导工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行、不正确履行职责行为的，由所在单位或者上级机关、监察机关依法处理。
完整前件与指定办理分支
-/
def check_d81e3b84bb66_52 : Rule :=
  ⟨"有关主管部门及其工作人员在文明行为规范与倡导工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行、不正确履行职责行为的", "由所在单位或者上级机关、监察机关依法处理", .assignment⟩
theorem rule_d81e3b84bb66_52 (e : Evidence) :
    applyRule check_d81e3b84bb66_52 e = result check_d81e3b84bb66_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d81e3b84bb66_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d81e3b84bb66_52.response = .yes :=
  triggered_iff check_d81e3b84bb66_52 e
example : tests check_d81e3b84bb66_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
