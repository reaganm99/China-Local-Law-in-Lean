import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第十四条（节选）　在河道、湖泊管理范围内，禁止下列活动：（一）修建围堤、围墙、阻水道路、房屋等妨碍行洪的建筑物、构筑物；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e15fc4cfeab0_14 : Rule :=
  ⟨"在河道、湖泊管理范围内，禁止下列活动", .includeItem, ["修建围堤、围墙、阻水道路、房屋等妨碍行洪的建筑物、构筑物"]⟩
theorem rule_e15fc4cfeab0_14 (e : Evidence) :
    review check_e15fc4cfeab0_14 1 e = positive check_e15fc4cfeab0_14.mode ↔
    e.scope check_e15fc4cfeab0_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e15fc4cfeab0_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e15fc4cfeab0_14 1 e
set_option maxRecDepth 4096 in
example : tests check_e15fc4cfeab0_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e15fc4cfeab0_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
