import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第三十七条（节选）　符合下列条件之一的树木可以纳入名木范畴：（一）国家领袖人物、国内外著名政治人物、历史文化名人所植的树木；（二）分布在名胜古迹、历史园林、宗教场所、名人故居等，与著名历史文化名人或者重大历史事件有关的树木；（三）列入世界自然遗产或者世界文化遗产保护内涵的标志性树木；（四）树木分类中作为模式标本来源的具有重要科学价值的树木；（五）其他具有重要历史、文化、观赏和科学价值或者具有重要纪念意义的树木。
择一事由和适用性核对
-/
def check_95a3f9332520_37 : Rule :=
  ⟨"符合下列条件之一的树木可以纳入名木范畴：", .trigger, "国家领袖人物、国内外著名政治人物、历史文化名人所植的树木", "分布在名胜古迹、历史园林、宗教场所、名人故居等，与著名历史文化名人或者重大历史事件有关的树木", ["列入世界自然遗产或者世界文化遗产保护内涵的标志性树木",
   "树木分类中作为模式标本来源的具有重要科学价值的树木",
   "其他具有重要历史、文化、观赏和科学价值或者具有重要纪念意义的树木"]⟩
theorem rule_95a3f9332520_37 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_95a3f9332520_37 s xs = hit check_95a3f9332520_37.mode ↔
      s = .yes ∧ xs.length = count check_95a3f9332520_37 ∧ witness check_95a3f9332520_37.mode ∈ xs :=
  hit_iff check_95a3f9332520_37 s xs
example : tests check_95a3f9332520_37 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
