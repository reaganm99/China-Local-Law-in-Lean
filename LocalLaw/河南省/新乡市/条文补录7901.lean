import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第十一条（节选）　经营者应当文明经商，自觉遵守下列规定：（一）诚信经营，明码标价，不在标价之外加价出售商品，不捏造、散布涨价信息，哄抬价格；（二）不欺骗、诱导消费者过度消费；（三）不违反规定占道经营、店外经营，不在中小学校、幼儿园门前及其两侧五十米范围内摆摊设点；（四）不在营业场所外违反规定悬挂、摆放广告灯箱、条幅、宣传展板；（五）遵守市容环境卫生责任区制度，保持营业场所内外整洁卫生；（六）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_7455332e5ef5_11 : Rule :=
  ⟨"经营者应当文明经商，自觉遵守下列规定：", .joint, "诚信经营，明码标价，不在标价之外加价出售商品，不捏造、散布涨价信息，哄抬价格", "不欺骗、诱导消费者过度消费", ["不违反规定占道经营、店外经营，不在中小学校、幼儿园门前及其两侧五十米范围内摆摊设点",
   "不在营业场所外违反规定悬挂、摆放广告灯箱、条幅、宣传展板",
   "遵守市容环境卫生责任区制度，保持营业场所内外整洁卫生",
   "法律、法规的其他规定"]⟩
theorem rule_7455332e5ef5_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7455332e5ef5_11 s xs = hit check_7455332e5ef5_11.mode ↔
      s = .yes ∧ xs.length = count check_7455332e5ef5_11 ∧ witness check_7455332e5ef5_11.mode ∈ xs :=
  hit_iff check_7455332e5ef5_11 s xs
example : tests check_7455332e5ef5_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
