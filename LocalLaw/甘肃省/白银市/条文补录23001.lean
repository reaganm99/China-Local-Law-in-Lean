import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第二十六条（节选）　在管廊安全保护区内，禁止从事下列危害管廊的活动：（一）排放、倾倒腐蚀性液体、气体、污水、建筑泥浆的；
原列首项的适用要件与按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f63c41f8068a_26 : Rule :=
  ⟨"在管廊安全保护区内，禁止从事下列危害管廊的活动", .ban, ["排放、倾倒腐蚀性液体、气体、污水、建筑泥浆的"]⟩
theorem rule_f63c41f8068a_26 (e : Evidence) :
    review check_f63c41f8068a_26 1 e = positive check_f63c41f8068a_26.mode ↔
    e.scope check_f63c41f8068a_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f63c41f8068a_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f63c41f8068a_26 1 e
set_option maxRecDepth 4096 in
example : tests check_f63c41f8068a_26 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f63c41f8068a_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
