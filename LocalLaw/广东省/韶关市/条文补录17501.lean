import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文节选
第十四条（节选）　在燃气设施保护范围内，不得从事下列危及燃气设施安全的活动：（一）建设占压地下燃气管线的建筑物、构筑物或者其他设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_696130ab9e2d_14 : Rule :=
  ⟨"在燃气设施保护范围内，不得从事下列危及燃气设施安全的活动", .ban, ["建设占压地下燃气管线的建筑物、构筑物或者其他设施"]⟩
theorem rule_696130ab9e2d_14 (e : Evidence) :
    review check_696130ab9e2d_14 1 e = positive check_696130ab9e2d_14.mode ↔
    e.scope check_696130ab9e2d_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_696130ab9e2d_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_696130ab9e2d_14 1 e
set_option maxRecDepth 4096 in
example : tests check_696130ab9e2d_14 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_696130ab9e2d_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《韶关市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
原文节选
第十一条（节选）　城镇居住区内禁止下列野外用火行为:（一）焚烧树木、残枝落叶、杂草等；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3abda6679910_11 : Rule :=
  ⟨"城镇居住区内禁止下列野外用火行为", .ban, ["焚烧树木、残枝落叶、杂草等"]⟩
theorem rule_3abda6679910_11 (e : Evidence) :
    review check_3abda6679910_11 1 e = positive check_3abda6679910_11.mode ↔
    e.scope check_3abda6679910_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3abda6679910_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3abda6679910_11 1 e
set_option maxRecDepth 4096 in
example : tests check_3abda6679910_11 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3abda6679910_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
