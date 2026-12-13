import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文节选
第十四条（节选）　场内经营者应当守法经营、文明经营，保证公平交易，服从市场管理，遵守下列规定：（一）不得超出店（摊）范围扩摊经营、占道经营、流动经营；（二）不得乱扔垃圾和杂物、乱倒污水；（三）不得缺斤少两，不得使用未经检定、超过检定周期或者经检定不合格的计量器具；（四）不得销售不符合食品安全标准的食用农产品；（五）法律、法规禁止的其他行为。
逐项履行和适用性核对
-/
def check_a2056ca709d1_14 : Rule :=
  ⟨"场内经营者应当守法经营、文明经营，保证公平交易，服从市场管理，遵守下列规定：", .joint, "不得超出店（摊）范围扩摊经营、占道经营、流动经营", "不得乱扔垃圾和杂物、乱倒污水", ["不得缺斤少两，不得使用未经检定、超过检定周期或者经检定不合格的计量器具",
   "不得销售不符合食品安全标准的食用农产品",
   "法律、法规禁止的其他行为"]⟩
theorem rule_a2056ca709d1_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a2056ca709d1_14 s xs = hit check_a2056ca709d1_14.mode ↔
      s = .yes ∧ xs.length = count check_a2056ca709d1_14 ∧ witness check_a2056ca709d1_14.mode ∈ xs :=
  hit_iff check_a2056ca709d1_14 s xs
example : tests check_a2056ca709d1_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
