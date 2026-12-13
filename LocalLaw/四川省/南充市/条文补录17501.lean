import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第三十五条（节选）　江河景观风貌保护范围内，未经依法批准，任何单位或者个人不得从事下列行为：（一）修建建（构）筑物和其他设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_cff42ec3936d_35 : Rule :=
  ⟨"江河景观风貌保护范围内，未经依法批准，任何单位或者个人不得从事下列行为", .ban, ["修建建（构）筑物和其他设施"]⟩
theorem rule_cff42ec3936d_35 (e : Evidence) :
    review check_cff42ec3936d_35 1 e = positive check_cff42ec3936d_35.mode ↔
    e.scope check_cff42ec3936d_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cff42ec3936d_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_cff42ec3936d_35 1 e
set_option maxRecDepth 4096 in
example : tests check_cff42ec3936d_35 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_cff42ec3936d_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
