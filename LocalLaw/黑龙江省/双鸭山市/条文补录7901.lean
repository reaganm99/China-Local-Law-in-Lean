import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第十七条（节选）　从事车辆清洗经营活动，应当符合下列规定:（一）不得占用道路、绿地、公共场所等场地；（二）采取措施处置污水、污泥、油污等污染物、废弃物；（三）不得堵塞排水管道或者损害市政设施。
逐项履行和适用性核对
-/
def check_b51ae05c5074_17 : Rule :=
  ⟨"从事车辆清洗经营活动，应当符合下列规定:", .joint, "不得占用道路、绿地、公共场所等场地", "采取措施处置污水、污泥、油污等污染物、废弃物", ["不得堵塞排水管道或者损害市政设施"]⟩
theorem rule_b51ae05c5074_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b51ae05c5074_17 s xs = hit check_b51ae05c5074_17.mode ↔
      s = .yes ∧ xs.length = count check_b51ae05c5074_17 ∧ witness check_b51ae05c5074_17.mode ∈ xs :=
  hit_iff check_b51ae05c5074_17 s xs
example : tests check_b51ae05c5074_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第六十六条（节选）　市人民代表大会及其常务委员会制定的地方性法规，有以下情况之一的，由常务委员会负责解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_51f6c3c38542_66 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，有以下情况之一的，由常务委员会负责解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_51f6c3c38542_66 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_51f6c3c38542_66 s xs = hit check_51f6c3c38542_66.mode ↔
      s = .yes ∧ xs.length = count check_51f6c3c38542_66 ∧ witness check_51f6c3c38542_66.mode ∈ xs :=
  hit_iff check_51f6c3c38542_66 s xs
example : tests check_51f6c3c38542_66 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
