import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第四十三条（节选）　本市地方性法规有以下情况之一的，由常务委员会负责解释：（一）法规的规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_2653133ec44d_43 : Rule :=
  ⟨"本市地方性法规有以下情况之一的，由常务委员会负责解释：", .trigger, "法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_2653133ec44d_43 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2653133ec44d_43 s xs = hit check_2653133ec44d_43.mode ↔
      s = .yes ∧ xs.length = count check_2653133ec44d_43 ∧ witness check_2653133ec44d_43.mode ∈ xs :=
  hit_iff check_2653133ec44d_43 s xs
example : tests check_2653133ec44d_43 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第十条（节选）　符合下列条件之一的山体，应当列入重点保护名录：（一）城镇规划区内的；（二）生态红线内的；（三）国家公园、自然保护区、森林公园、风景名胜区内的；（四）饮用水水源一级保护区以及重点流域干流一重山范围内的；（五）铁路、高速公路、国道等交通沿线两侧一重山范围内的；（六）重要海岸线一侧一重山范围内的；（七）历史文化名镇、名村、传统村落，以及不可移动文物保护范围内的；（八）对城市整体景观格局有重要影响的；（九）其他需要重点保护的。
择一事由和适用性核对
-/
def check_d4e72af1d765_10 : Rule :=
  ⟨"符合下列条件之一的山体，应当列入重点保护名录：", .trigger, "城镇规划区内的", "生态红线内的", ["国家公园、自然保护区、森林公园、风景名胜区内的",
   "饮用水水源一级保护区以及重点流域干流一重山范围内的",
   "铁路、高速公路、国道等交通沿线两侧一重山范围内的",
   "重要海岸线一侧一重山范围内的",
   "历史文化名镇、名村、传统村落，以及不可移动文物保护范围内的",
   "对城市整体景观格局有重要影响的",
   "其他需要重点保护的"]⟩
theorem rule_d4e72af1d765_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d4e72af1d765_10 s xs = hit check_d4e72af1d765_10.mode ↔
      s = .yes ∧ xs.length = count check_d4e72af1d765_10 ∧ witness check_d4e72af1d765_10.mode ∈ xs :=
  hit_iff check_d4e72af1d765_10 s xs
example : tests check_d4e72af1d765_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
