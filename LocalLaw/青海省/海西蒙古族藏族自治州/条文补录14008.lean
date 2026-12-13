import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第四十七条（节选）　对符合听证条件的，城镇管理主管部门应当组织听证。
完整前件与应办分支
-/
def check_0a398d4df8c8_47 : Rule :=
  ⟨"对符合听证条件的", "城镇管理主管部门应当组织听证", .duty⟩
theorem rule_0a398d4df8c8_47 (e : Evidence) :
    applyRule check_0a398d4df8c8_47 e = result check_0a398d4df8c8_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0a398d4df8c8_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0a398d4df8c8_47.response = .yes :=
  triggered_iff check_0a398d4df8c8_47 e
example : tests check_0a398d4df8c8_47 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第五十条（节选）　城镇管理主管部门调查取证时，需要城镇管理相关部门就专业、技术等问题作出解释或者提供专业意见，认定违法行为的，相关部门应当积极给予协助。
完整前件与应办分支
-/
def check_0a398d4df8c8_50 : Rule :=
  ⟨"城镇管理主管部门调查取证时，需要城镇管理相关部门就专业、技术等问题作出解释或者提供专业意见，认定违法行为的", "相关部门应当积极给予协助", .duty⟩
theorem rule_0a398d4df8c8_50 (e : Evidence) :
    applyRule check_0a398d4df8c8_50 e = result check_0a398d4df8c8_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0a398d4df8c8_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0a398d4df8c8_50.response = .yes :=
  triggered_iff check_0a398d4df8c8_50 e
example : tests check_0a398d4df8c8_50 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第十六条（节选）　餐厨垃圾收集、运输和处置单位需要延续依法取得的服务许可有效期的，应当在该行政许可有效期届满三十日前依法向原发证机关申请办理延续手续。
完整前件与应办分支
-/
def check_bbb4d94bbf9f_16 : Rule :=
  ⟨"餐厨垃圾收集、运输和处置单位需要延续依法取得的服务许可有效期的", "应当在该行政许可有效期届满三十日前依法向原发证机关申请办理延续手续", .duty⟩
theorem rule_bbb4d94bbf9f_16 (e : Evidence) :
    applyRule check_bbb4d94bbf9f_16 e = result check_bbb4d94bbf9f_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bbb4d94bbf9f_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bbb4d94bbf9f_16.response = .yes :=
  triggered_iff check_bbb4d94bbf9f_16 e
example : tests check_bbb4d94bbf9f_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
