import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《通辽市蒙药保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019661914c6b1e34
原文节选
第三条（节选）　蒙药非物质文化遗产的保护对象包括：（一）蒙药单方、复方；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_18d7ca693cf3_3 : Rule :=
  ⟨"蒙药非物质文化遗产的保护对象包括", .includeItem, ["蒙药单方、复方"]⟩
theorem rule_18d7ca693cf3_3 (e : Evidence) :
    review check_18d7ca693cf3_3 1 e = positive check_18d7ca693cf3_3.mode ↔
    e.scope check_18d7ca693cf3_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_18d7ca693cf3_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_18d7ca693cf3_3 1 e
set_option maxRecDepth 4096 in
example : tests check_18d7ca693cf3_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_18d7ca693cf3_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
