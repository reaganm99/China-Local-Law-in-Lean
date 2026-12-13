import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第三条（节选）　招牌设置有下列情形之一的，纳入户外广告管理：（一）设置位置不在本单位入口门檐的；（二）发布本单位名称、字号、商号以外内容的；（三）其他情形。
择一事由和适用性核对
-/
def check_cc817380cd62_3 : Rule :=
  ⟨"招牌设置有下列情形之一的，纳入户外广告管理：", .trigger, "设置位置不在本单位入口门檐的", "发布本单位名称、字号、商号以外内容的", ["其他情形"]⟩
theorem rule_cc817380cd62_3 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_cc817380cd62_3 s xs = hit check_cc817380cd62_3.mode ↔
      s = .yes ∧ xs.length = count check_cc817380cd62_3 ∧ witness check_cc817380cd62_3.mode ∈ xs :=
  hit_iff check_cc817380cd62_3 s xs
example : tests check_cc817380cd62_3 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
