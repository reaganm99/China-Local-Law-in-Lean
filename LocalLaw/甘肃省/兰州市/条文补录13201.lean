import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第五十八条（节选）　本市行政区域内供用水及其相关活动的监督管理，涉及节约用水的，依照节约用水有关法律、法规执行。
完整前件与适用依据分支
-/
def check_e6bc8387b3b0_58 : Rule :=
  ⟨"本市行政区域内供用水及其相关活动的监督管理，涉及节约用水的", "依照节约用水有关法律、法规执行", .referral⟩
theorem rule_e6bc8387b3b0_58 (e : Evidence) :
    applyRule check_e6bc8387b3b0_58 e = result check_e6bc8387b3b0_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e6bc8387b3b0_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e6bc8387b3b0_58.response = .yes :=
  triggered_iff check_e6bc8387b3b0_58 e
example : tests check_e6bc8387b3b0_58 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第五十条（节选）　违反本条例，市、县（区）人民政府未安排或者未按照规定投入科学技术经费的，依法应当对直接负责的主管人员和其他直接责任人进行问责。
完整前件与应办分支
-/
def check_7e245bdd920b_50 : Rule :=
  ⟨"违反本条例，市、县（区）人民政府未安排或者未按照规定投入科学技术经费的", "依法应当对直接负责的主管人员和其他直接责任人进行问责", .duty⟩
theorem rule_7e245bdd920b_50 (e : Evidence) :
    applyRule check_7e245bdd920b_50 e = result check_7e245bdd920b_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7e245bdd920b_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7e245bdd920b_50.response = .yes :=
  triggered_iff check_7e245bdd920b_50 e
example : tests check_7e245bdd920b_50 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
