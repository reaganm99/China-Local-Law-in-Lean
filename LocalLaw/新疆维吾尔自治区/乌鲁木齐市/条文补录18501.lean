import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第十六条（节选）　城市管理行政综合执法机关实施查封、扣押措施的，应当正确适用法律法规，选择适当的方式，遵循当事人权益最小损失的原则，采取其他方式可以达到行政管理目的的，不得实施查封、扣押措施。
按条内指引核对完整前件与禁止分支
-/
def check_bc659efdb77f_16 : Rule :=
  ⟨"城市管理行政综合执法机关实施查封、扣押措施的，应当正确适用法律法规，选择适当的方式，遵循当事人权益最小损失的原则，采取其他方式可以达到行政管理目的的", "不得实施查封、扣押措施", .ban⟩
theorem rule_bc659efdb77f_16 (e : Evidence) :
    applyRule check_bc659efdb77f_16 e = result check_bc659efdb77f_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bc659efdb77f_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bc659efdb77f_16.response = .yes :=
  triggered_iff check_bc659efdb77f_16 e
example : tests check_bc659efdb77f_16 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第二十三条（节选）　城市道路照明设施管理人员有下列行为之一的，由其所在单位或者上级主管机关给予行政处分；
按条内指引核对完整前件与指定办理分支
-/
def check_8486c41c8afe_23 : Rule :=
  ⟨"城市道路照明设施管理人员有下列行为之一的", "由其所在单位或者上级主管机关给予行政处分", .assignment⟩
theorem rule_8486c41c8afe_23 (e : Evidence) :
    applyRule check_8486c41c8afe_23 e = result check_8486c41c8afe_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8486c41c8afe_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8486c41c8afe_23.response = .yes :=
  triggered_iff check_8486c41c8afe_23 e
example : tests check_8486c41c8afe_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
