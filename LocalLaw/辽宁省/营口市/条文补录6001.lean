import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第二十九条（节选）　市和县（市）区人民政府、港口、码头应当安排船舶污染物、废弃物接收、转运及处理处置设施建设，不得拒绝接收船舶移送的垃圾、生活污水、含油污水等污染物、废弃物。
同案履行及禁止核对
-/
def check_9fe317f3f6e9_29 : Rule :=
  ⟨"市和县（市）区人民政府、港口、码头应当", "安排船舶污染物、废弃物接收、转运及处理处置设施建设", "不得", "拒绝接收船舶移送的垃圾、生活污水、含油污水等污染物、废弃物", .mustNot⟩
theorem rule_9fe317f3f6e9_29 (e : Evidence) :
    review check_9fe317f3f6e9_29 e = .met ↔ complete check_9fe317f3f6e9_29 e :=
  met_iff check_9fe317f3f6e9_29 e
example : tests check_9fe317f3f6e9_29 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第三条（节选）　辽河老街历史文化街区保护和管理，应当遵循科学规划、政府主导、公众参与、保护优先、规范管理、合理利用的原则，保护历史文化街区的真实性、完整性、可持续性。
并列行动分别核对
-/
def check_02d0249ae2b0_3 : Rule :=
  ⟨"辽河老街历史文化街区保护和管理，应当", "遵循科学规划、政府主导、公众参与、保护优先、规范管理、合理利用的原则", "", "保护历史文化街区的真实性、完整性、可持续性", .must⟩
theorem rule_02d0249ae2b0_3 (e : Evidence) :
    review check_02d0249ae2b0_3 e = .met ↔ complete check_02d0249ae2b0_3 e :=
  met_iff check_02d0249ae2b0_3 e
example : tests check_02d0249ae2b0_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
