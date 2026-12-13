import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第十五条（节选）　符合下列条件之一的山体，应当列入重点保护名录：（一）位于旅游景区、风景名胜区、自然保护区、饮用水水源保护区内的；（二）国有林场、森林公园、Ⅰ级保护林地以及一级国家公益林地所在的；（三）崩塌、滑坡危险区和泥石流易发区等水土流失严重、生态脆弱区域所在的；（四）文物保护单位、不可移动文物、地质公园、地质遗迹和历史文化遗产保护区所在的；（五）位于高速公路、国道、铁路沿线两侧五百米内的；（六）位于城市规划区内的。
择一事由和适用性核对
-/
def check_5feb71f4ca71_15 : Rule :=
  ⟨"符合下列条件之一的山体，应当列入重点保护名录：", .trigger, "位于旅游景区、风景名胜区、自然保护区、饮用水水源保护区内的", "国有林场、森林公园、Ⅰ级保护林地以及一级国家公益林地所在的", ["崩塌、滑坡危险区和泥石流易发区等水土流失严重、生态脆弱区域所在的",
   "文物保护单位、不可移动文物、地质公园、地质遗迹和历史文化遗产保护区所在的",
   "位于高速公路、国道、铁路沿线两侧五百米内的",
   "位于城市规划区内的"]⟩
theorem rule_5feb71f4ca71_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5feb71f4ca71_15 s xs = hit check_5feb71f4ca71_15.mode ↔
      s = .yes ∧ xs.length = count check_5feb71f4ca71_15 ∧ witness check_5feb71f4ca71_15.mode ∈ xs :=
  hit_iff check_5feb71f4ca71_15 s xs
example : tests check_5feb71f4ca71_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
