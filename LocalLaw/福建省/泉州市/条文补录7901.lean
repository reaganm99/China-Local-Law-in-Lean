import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第四十七条（节选）　法规有以下情况之一的，由市人民代表大会常务委员会解释：（一）法规的规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_b81f696610d8_47 : Rule :=
  ⟨"法规有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_b81f696610d8_47 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b81f696610d8_47 s xs = hit check_b81f696610d8_47.mode ↔
      s = .yes ∧ xs.length = count check_b81f696610d8_47 ∧ witness check_b81f696610d8_47.mode ∈ xs :=
  hit_iff check_b81f696610d8_47 s xs
example : tests check_b81f696610d8_47 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第三十一条（节选）　任何个人应当维护环境卫生，不得有下列影响城市环境卫生的行为：（一）随地吐痰和乱扔果皮核、纸屑、烟头、饮料瓶、包装袋（盒）等废弃物；（二）随地便溺；（三）乱倒垃圾、污水、粪便；（四）法律、法规规定的其他影响城市环境卫生的行为。
逐项禁止与行为发生核对
-/
def check_b6387b71898a_31 : Rule :=
  ⟨"任何个人应当维护环境卫生，不得有下列影响城市环境卫生的行为：", .ban, "随地吐痰和乱扔果皮核、纸屑、烟头、饮料瓶、包装袋（盒）等废弃物", "随地便溺", ["乱倒垃圾、污水、粪便",
   "法律、法规规定的其他影响城市环境卫生的行为"]⟩
theorem rule_b6387b71898a_31 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b6387b71898a_31 s xs = hit check_b6387b71898a_31.mode ↔
      s = .yes ∧ xs.length = count check_b6387b71898a_31 ∧ witness check_b6387b71898a_31.mode ∈ xs :=
  hit_iff check_b6387b71898a_31 s xs
example : tests check_b6387b71898a_31 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
