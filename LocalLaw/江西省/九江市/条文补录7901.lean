import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第三十九条（节选）　行人在城市道路上通行应当遵守下列规定：（一）不得在车行道上兜售物品或者发放物品、索要财物;（二）不得跨越、倚坐城市道路交通安全设施;（三）不得在机动车道内拦乘机动车，等候城市公交车不得超越公交站点安全区域；（四）不得在城市道路上使用滑板、轮滑、平衡车等滑行工具；（五）通过有人行横道的路口或者横过有过街设施的城市道路，应当走人行横道或者过街设施;（六）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_b8255bb92e67_39 : Rule :=
  ⟨"行人在城市道路上通行应当遵守下列规定：", .joint, "不得在车行道上兜售物品或者发放物品、索要财物", "不得跨越、倚坐城市道路交通安全设施", ["不得在机动车道内拦乘机动车，等候城市公交车不得超越公交站点安全区域",
   "不得在城市道路上使用滑板、轮滑、平衡车等滑行工具",
   "通过有人行横道的路口或者横过有过街设施的城市道路，应当走人行横道或者过街设施",
   "法律、法规的其他规定"]⟩
theorem rule_b8255bb92e67_39 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b8255bb92e67_39 s xs = hit check_b8255bb92e67_39.mode ↔
      s = .yes ∧ xs.length = count check_b8255bb92e67_39 ∧ witness check_b8255bb92e67_39.mode ∈ xs :=
  hit_iff check_b8255bb92e67_39 s xs
example : tests check_b8255bb92e67_39 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第四十七条（节选）　地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_ea03e2b1a720_47 : Rule :=
  ⟨"地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_ea03e2b1a720_47 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ea03e2b1a720_47 s xs = hit check_ea03e2b1a720_47.mode ↔
      s = .yes ∧ xs.length = count check_ea03e2b1a720_47 ∧ witness check_ea03e2b1a720_47.mode ∈ xs :=
  hit_iff check_ea03e2b1a720_47 s xs
example : tests check_ea03e2b1a720_47 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
