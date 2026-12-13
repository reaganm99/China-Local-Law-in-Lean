import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第二十六条（节选）　企业发生轻微偶发的失信行为，但已及时纠正或者采取补救措施，没有造成社会危害后果和较大风险的，可以免于失信惩戒。
分句明示条件·完整前件与可选分支
-/
def check_80f3ed62bca2_26 : Rule :=
  ⟨"企业发生轻微偶发的失信行为，但已及时纠正或者采取补救措施，没有造成社会危害后果和较大风险的", "可以免于失信惩戒", .option⟩
theorem rule_80f3ed62bca2_26 (e : Evidence) :
    applyRule check_80f3ed62bca2_26 e = result check_80f3ed62bca2_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_80f3ed62bca2_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_80f3ed62bca2_26.response = .yes :=
  triggered_iff check_80f3ed62bca2_26 e
example : tests check_80f3ed62bca2_26 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文节选
第三十六条（节选）　违反本条例规定实施不文明行为，行为人主动消除或者减轻违法行为危害后果的，应当依法从轻或者减轻行政处罚；
分句明示条件·完整前件与应办分支
-/
def check_91b5f1221b2f_36 : Rule :=
  ⟨"违反本条例规定实施不文明行为，行为人主动消除或者减轻违法行为危害后果的", "应当依法从轻或者减轻行政处罚", .duty⟩
theorem rule_91b5f1221b2f_36 (e : Evidence) :
    applyRule check_91b5f1221b2f_36 e = result check_91b5f1221b2f_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_91b5f1221b2f_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_91b5f1221b2f_36.response = .yes :=
  triggered_iff check_91b5f1221b2f_36 e
example : tests check_91b5f1221b2f_36 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
