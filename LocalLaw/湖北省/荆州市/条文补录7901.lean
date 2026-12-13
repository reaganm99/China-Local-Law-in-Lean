import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文节选
第十九条（节选）　实施城市道路清扫保洁作业应当达到本市市容环境卫生作业质量标准，并符合下列扬尘污染防治要求：（一）城市主次道路实行机械化吸尘式清扫，其他道路逐步推广机械化吸尘式清扫，道路冲洗后两侧的泥土、泥浆及垃圾及时清理；（二）采用人工方式清扫的，采取洒水措施；（三）道路洒水或者清洗按照规定的作业频次进行并保持作业车辆干净；（四）下水道的清疏污泥在当日清运，不得在道路上堆积。
逐项履行和适用性核对
-/
def check_7c25b2964ba1_19 : Rule :=
  ⟨"实施城市道路清扫保洁作业应当达到本市市容环境卫生作业质量标准，并符合下列扬尘污染防治要求：", .joint, "城市主次道路实行机械化吸尘式清扫，其他道路逐步推广机械化吸尘式清扫，道路冲洗后两侧的泥土、泥浆及垃圾及时清理", "采用人工方式清扫的，采取洒水措施", ["道路洒水或者清洗按照规定的作业频次进行并保持作业车辆干净",
   "下水道的清疏污泥在当日清运，不得在道路上堆积"]⟩
theorem rule_7c25b2964ba1_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7c25b2964ba1_19 s xs = hit check_7c25b2964ba1_19.mode ↔
      s = .yes ∧ xs.length = count check_7c25b2964ba1_19 ∧ witness check_7c25b2964ba1_19.mode ∈ xs :=
  hit_iff check_7c25b2964ba1_19 s xs
example : tests check_7c25b2964ba1_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
