import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第三十条（节选）　入廊管线权属单位负责入廊管线的维护和日常管理，履行下列责任：（一）按照要求交纳入廊费和日常维护费；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d8dcdb765c55_30 : Rule :=
  ⟨"入廊管线权属单位负责入廊管线的维护和日常管理，履行下列责任", .includeItem, ["按照要求交纳入廊费和日常维护费"]⟩
theorem rule_d8dcdb765c55_30 (e : Evidence) :
    review check_d8dcdb765c55_30 1 e = positive check_d8dcdb765c55_30.mode ↔
    e.scope check_d8dcdb765c55_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d8dcdb765c55_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d8dcdb765c55_30 1 e
set_option maxRecDepth 4096 in
example : tests check_d8dcdb765c55_30 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d8dcdb765c55_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
