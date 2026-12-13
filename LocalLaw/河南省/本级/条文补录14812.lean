import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第二十一条（节选）　未成年人合法权益受到侵害，相关组织和个人没有代为提起诉讼的，人民检察院可以督促、支持其提起诉讼。
完整前件与可选分支
-/
def check_88c8522c2377_21 : Rule :=
  ⟨"未成年人合法权益受到侵害，相关组织和个人没有代为提起诉讼的", "人民检察院可以督促、支持其提起诉讼", .option⟩
theorem rule_88c8522c2377_21 (e : Evidence) :
    applyRule check_88c8522c2377_21 e = result check_88c8522c2377_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88c8522c2377_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88c8522c2377_21.response = .yes :=
  triggered_iff check_88c8522c2377_21 e
example : tests check_88c8522c2377_21 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第十条（节选）　对取得科技成果的，按国家规定给予奖励。
完整前件与适用依据分支
-/
def check_0a94fb1f6351_10 : Rule :=
  ⟨"对取得科技成果的", "按国家规定给予奖励", .referral⟩
theorem rule_0a94fb1f6351_10 (e : Evidence) :
    applyRule check_0a94fb1f6351_10 e = result check_0a94fb1f6351_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0a94fb1f6351_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0a94fb1f6351_10.response = .yes :=
  triggered_iff check_0a94fb1f6351_10 e
example : tests check_0a94fb1f6351_10 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第三十条（节选）　鼓励农村集体经济组织依法以农村集体经营性建设用地使用权入股、联营等形式，与其他单位、个人共同进行旅游开发，涉及改变土地用途的，应当依法办理用地审批手续。
完整前件与应办分支
-/
def check_3a12a0ee0679_30 : Rule :=
  ⟨"鼓励农村集体经济组织依法以农村集体经营性建设用地使用权入股、联营等形式，与其他单位、个人共同进行旅游开发，涉及改变土地用途的", "应当依法办理用地审批手续", .duty⟩
theorem rule_3a12a0ee0679_30 (e : Evidence) :
    applyRule check_3a12a0ee0679_30 e = result check_3a12a0ee0679_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a12a0ee0679_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a12a0ee0679_30.response = .yes :=
  triggered_iff check_3a12a0ee0679_30 e
example : tests check_3a12a0ee0679_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第四十三条（节选）　行政执法监督机关在监督检查或者在受理公民、法人和其他组织的举报中发现行政执法行为违法或者不当的，应当发出《行政执法监督意见书》。
完整前件与应办分支
-/
def check_65b80b004d44_43 : Rule :=
  ⟨"行政执法监督机关在监督检查或者在受理公民、法人和其他组织的举报中发现行政执法行为违法或者不当的", "应当发出《行政执法监督意见书》", .duty⟩
theorem rule_65b80b004d44_43 (e : Evidence) :
    applyRule check_65b80b004d44_43 e = result check_65b80b004d44_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65b80b004d44_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65b80b004d44_43.response = .yes :=
  triggered_iff check_65b80b004d44_43 e
example : tests check_65b80b004d44_43 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第六条（节选）　进口商品、个别科学技术领域中仍需要使用非国家法定计量单位的，必须经省级以上计量行政主管部门批准。
完整前件与应办分支
-/
def check_12406aee531a_6 : Rule :=
  ⟨"进口商品、个别科学技术领域中仍需要使用非国家法定计量单位的", "必须经省级以上计量行政主管部门批准", .duty⟩
theorem rule_12406aee531a_6 (e : Evidence) :
    applyRule check_12406aee531a_6 e = result check_12406aee531a_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_12406aee531a_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_12406aee531a_6.response = .yes :=
  triggered_iff check_12406aee531a_6 e
example : tests check_12406aee531a_6 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
