import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第十三条（节选）　居家和社区养老服务主要包括下列内容：（一）助餐、助浴、助行、助洁、助购、助医等生活照料服务；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a71f237d9f2d_13 : Rule :=
  ⟨"居家和社区养老服务主要包括下列内容", .includeItem, ["助餐、助浴、助行、助洁、助购、助医等生活照料服务"]⟩
theorem rule_a71f237d9f2d_13 (e : Evidence) :
    review check_a71f237d9f2d_13 1 e = positive check_a71f237d9f2d_13.mode ↔
    e.scope check_a71f237d9f2d_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a71f237d9f2d_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a71f237d9f2d_13 1 e
set_option maxRecDepth 4096 in
example : tests check_a71f237d9f2d_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a71f237d9f2d_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
