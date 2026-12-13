import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第二十二条（节选）　因畜牧业发展规划、畜禽养殖污染防治规划、国土空间规划调整以及划定、调整畜禽养殖禁止养殖区域，或者因对污染严重的畜禽养殖密集区域进行综合治理，确需关闭或者搬迁现有依法建设的畜禽养殖场所，致使畜禽养殖场、养殖小区和养殖户遭受经济损失的，由市、县（市、区）人民政府依法予以补偿。
分句明示条件·完整前件与指定办理分支
-/
def check_824367abfa9d_22 : Rule :=
  ⟨"因畜牧业发展规划、畜禽养殖污染防治规划、国土空间规划调整以及划定、调整畜禽养殖禁止养殖区域，或者因对污染严重的畜禽养殖密集区域进行综合治理，确需关闭或者搬迁现有依法建设的畜禽养殖场所，致使畜禽养殖场、养殖小区和养殖户遭受经济损失的", "由市、县（市、区）人民政府依法予以补偿", .assignment⟩
theorem rule_824367abfa9d_22 (e : Evidence) :
    applyRule check_824367abfa9d_22 e = result check_824367abfa9d_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_824367abfa9d_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_824367abfa9d_22.response = .yes :=
  triggered_iff check_824367abfa9d_22 e
example : tests check_824367abfa9d_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
