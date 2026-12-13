import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第三十八条（节选）　养老机构为入住的老年人提供下列养老服务：（一）满足日常生活需求的集中住宿、膳食营养、生活起居照料、洗涤与清洁卫生、室内外活动等生活照护服务；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_dfa819ccc36d_38 : Rule :=
  ⟨"养老机构为入住的老年人提供下列养老服务", .includeItem, ["满足日常生活需求的集中住宿、膳食营养、生活起居照料、洗涤与清洁卫生、室内外活动等生活照护服务"]⟩
theorem rule_dfa819ccc36d_38 (e : Evidence) :
    review check_dfa819ccc36d_38 1 e = positive check_dfa819ccc36d_38.mode ↔
    e.scope check_dfa819ccc36d_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dfa819ccc36d_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_dfa819ccc36d_38 1 e
set_option maxRecDepth 4096 in
example : tests check_dfa819ccc36d_38 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_dfa819ccc36d_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
