import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文节选
第十条（节选）　商品销售场所应当在销售凭证上单独列示消费者购买非超薄塑料购物袋的数量、单价和款项。以出租摊位形式经营的集贸市场对消费者开具销售凭证确有困难的除外。
义务事项明示除外核对
-/
def check_2d1ca9f2a705_10 : Rule :=
  ⟨"商品销售场所", .duty, "在销售凭证上单独列示消费者购买非超薄塑料购物袋的数量、单价和款项", "以出租摊位形式经营的集贸市场对消费者开具销售凭证确有困难的"⟩
theorem rule_2d1ca9f2a705_10 (e : Evidence) :
    (review check_2d1ca9f2a705_10 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_2d1ca9f2a705_10.exception = .yes) ∧
    (review check_2d1ca9f2a705_10 e = ordinary check_2d1ca9f2a705_10.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_2d1ca9f2a705_10.exception = .no ∧ e.happened check_2d1ca9f2a705_10.action = .yes) :=
  ⟨exception_iff check_2d1ca9f2a705_10 e, main_iff check_2d1ca9f2a705_10 e⟩
example : tests check_2d1ca9f2a705_10 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
