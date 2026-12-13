import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第二十一条（节选）　在下列场所周边距离五十米内，不得举行集会、游行、示威，经自治区或者拉萨市人民政府批准的除外：（一）国宾下榻处；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4ea976024e74_21 : Rule :=
  ⟨"在下列场所周边距离五十米内，不得举行集会、游行、示威，经自治区或者拉萨市人民政府批准的除外：", .includeItem, ["国宾下榻处；"]⟩
theorem rule_4ea976024e74_21 (e : Evidence) :
    review check_4ea976024e74_21 1 e = positive check_4ea976024e74_21.mode ↔
    e.scope check_4ea976024e74_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4ea976024e74_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4ea976024e74_21 1 e
set_option maxRecDepth 4096 in
example : tests check_4ea976024e74_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4ea976024e74_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
