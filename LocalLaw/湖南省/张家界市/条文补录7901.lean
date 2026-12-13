import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第十七条（节选）　环境卫生清扫保洁单位实施城市道路保洁作业时，应当达到本市市容环境卫生作业质量标准，并符合下列扬尘污染防治要求：（一）城市主次道路、高架道路应当实行机械化吸尘式清扫，其他道路逐步推广机械化吸尘式清扫，并对道路冲洗后两侧的泥土、泥浆及垃圾及时清理；（二）采用人工方式清扫的，应当采取洒水等有效的抑尘措施；（三）下水道的清疏污泥应当在当日清运，不得在道路上堆积。
逐项履行和适用性核对
-/
def check_9cc4ad6b4b80_17 : Rule :=
  ⟨"环境卫生清扫保洁单位实施城市道路保洁作业时，应当达到本市市容环境卫生作业质量标准，并符合下列扬尘污染防治要求：", .joint, "城市主次道路、高架道路应当实行机械化吸尘式清扫，其他道路逐步推广机械化吸尘式清扫，并对道路冲洗后两侧的泥土、泥浆及垃圾及时清理", "采用人工方式清扫的，应当采取洒水等有效的抑尘措施", ["下水道的清疏污泥应当在当日清运，不得在道路上堆积"]⟩
theorem rule_9cc4ad6b4b80_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9cc4ad6b4b80_17 s xs = hit check_9cc4ad6b4b80_17.mode ↔
      s = .yes ∧ xs.length = count check_9cc4ad6b4b80_17 ∧ witness check_9cc4ad6b4b80_17.mode ∈ xs :=
  hit_iff check_9cc4ad6b4b80_17 s xs
example : tests check_9cc4ad6b4b80_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
