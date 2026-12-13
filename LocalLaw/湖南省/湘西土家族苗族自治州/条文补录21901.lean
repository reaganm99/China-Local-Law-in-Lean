import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第十三条（节选）　禁止下列破坏生态环境的不文明行为：（一）向河流、水库、湖泊、湿地等水体排放污水、倾倒垃圾或其他废弃物；
原列首项的适用要件与按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_41ac4967feaa_13 : Rule :=
  ⟨"禁止下列破坏生态环境的不文明行为", .ban, ["向河流、水库、湖泊、湿地等水体排放污水、倾倒垃圾或其他废弃物"]⟩
theorem rule_41ac4967feaa_13 (e : Evidence) :
    review check_41ac4967feaa_13 1 e = positive check_41ac4967feaa_13.mode ↔
    e.scope check_41ac4967feaa_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_41ac4967feaa_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_41ac4967feaa_13 1 e
set_option maxRecDepth 4096 in
example : tests check_41ac4967feaa_13 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_41ac4967feaa_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
