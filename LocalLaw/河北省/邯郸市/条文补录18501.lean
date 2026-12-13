import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第六十九条（节选）　城乡规划主管部门在监督检查和查处违反城乡规划管理的行为时，发现国家机关工作人员依法应当给予行政处分的，应当向其任免机关或者监察机关提出处分建议。
按条内指引核对完整前件与应办分支
-/
def check_9bed9089730c_69 : Rule :=
  ⟨"城乡规划主管部门在监督检查和查处违反城乡规划管理的行为时，发现国家机关工作人员依法应当给予行政处分的", "应当向其任免机关或者监察机关提出处分建议", .duty⟩
theorem rule_9bed9089730c_69 (e : Evidence) :
    applyRule check_9bed9089730c_69 e = result check_9bed9089730c_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9bed9089730c_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9bed9089730c_69.response = .yes :=
  triggered_iff check_9bed9089730c_69 e
example : tests check_9bed9089730c_69 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第五十五条（节选）　任何人有下列行为之一，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；
按条内指引核对完整前件与指定办理分支
-/
def check_ff77a28c0f33_55 : Rule :=
  ⟨"任何人有下列行为之一，构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .assignment⟩
theorem rule_ff77a28c0f33_55 (e : Evidence) :
    applyRule check_ff77a28c0f33_55 e = result check_ff77a28c0f33_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ff77a28c0f33_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ff77a28c0f33_55.response = .yes :=
  triggered_iff check_ff77a28c0f33_55 e
example : tests check_ff77a28c0f33_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
