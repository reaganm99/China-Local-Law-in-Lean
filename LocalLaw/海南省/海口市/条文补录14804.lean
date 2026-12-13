import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第二十三条（节选）　自建供水设施、用户共用用水设施需要与城市公共供水设施连接的，建设单位或者设施管理单位应当向城市供水企业提出申请。
完整前件与应办分支
-/
def check_e7d249ff2f7c_23 : Rule :=
  ⟨"自建供水设施、用户共用用水设施需要与城市公共供水设施连接的", "建设单位或者设施管理单位应当向城市供水企业提出申请", .duty⟩
theorem rule_e7d249ff2f7c_23 (e : Evidence) :
    applyRule check_e7d249ff2f7c_23 e = result check_e7d249ff2f7c_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e7d249ff2f7c_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e7d249ff2f7c_23.response = .yes :=
  triggered_iff check_e7d249ff2f7c_23 e
example : tests check_e7d249ff2f7c_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第二十八条（节选）　对房屋安全鉴定单位的鉴定结论有异议的，鉴定委托人或者利害关系人可以委托重新鉴定。
完整前件与可选分支
-/
def check_60382a2061a4_28 : Rule :=
  ⟨"对房屋安全鉴定单位的鉴定结论有异议的", "鉴定委托人或者利害关系人可以委托重新鉴定", .option⟩
theorem rule_60382a2061a4_28 (e : Evidence) :
    applyRule check_60382a2061a4_28 e = result check_60382a2061a4_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_60382a2061a4_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_60382a2061a4_28.response = .yes :=
  triggered_iff check_60382a2061a4_28 e
example : tests check_60382a2061a4_28 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第二十四条（节选）　国家和本省有规定的，从其规定。
完整前件与适用依据分支
-/
def check_c6156c519629_24 : Rule :=
  ⟨"国家和本省有规定的", "从其规定", .referral⟩
theorem rule_c6156c519629_24 (e : Evidence) :
    applyRule check_c6156c519629_24 e = result check_c6156c519629_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c6156c519629_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c6156c519629_24.response = .yes :=
  triggered_iff check_c6156c519629_24 e
example : tests check_c6156c519629_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
