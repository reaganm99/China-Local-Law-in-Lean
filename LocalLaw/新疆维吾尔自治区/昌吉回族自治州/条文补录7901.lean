import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第十二条（节选）　自治州地方性法规规定的事项，有下列情形之一的，应当由自治州人民代表大会制定：（一）涉及自治州人民代表大会职权和本行政区域特别重大的事项；（二）自治州人民代表大会认为应当由其制定地方性法规的事项。
择一事由和适用性核对
-/
def check_5618bb46c001_12 : Rule :=
  ⟨"自治州地方性法规规定的事项，有下列情形之一的，应当由自治州人民代表大会制定：", .trigger, "涉及自治州人民代表大会职权和本行政区域特别重大的事项", "自治州人民代表大会认为应当由其制定地方性法规的事项", []⟩
theorem rule_5618bb46c001_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5618bb46c001_12 s xs = hit check_5618bb46c001_12.mode ↔
      s = .yes ∧ xs.length = count check_5618bb46c001_12 ∧ witness check_5618bb46c001_12.mode ∈ xs :=
  hit_iff check_5618bb46c001_12 s xs
example : tests check_5618bb46c001_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
