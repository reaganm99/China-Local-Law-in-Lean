import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第十七条（节选）　禁止任何单位和个人有下列损毁古树名木的行为：（一）擅自砍伐；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9f8125b16bc6_17 : Rule :=
  ⟨"禁止任何单位和个人有下列损毁古树名木的行为", .ban, ["擅自砍伐"]⟩
theorem rule_9f8125b16bc6_17 (e : Evidence) :
    review check_9f8125b16bc6_17 1 e = positive check_9f8125b16bc6_17.mode ↔
    e.scope check_9f8125b16bc6_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9f8125b16bc6_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9f8125b16bc6_17 1 e
set_option maxRecDepth 4096 in
example : tests check_9f8125b16bc6_17 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9f8125b16bc6_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第四十条（节选）　本条例中下列用语的含义：（一）高污染燃料，是指原（散）煤、煤矸石、粉煤、煤泥、燃料油（重油和渣油）、各种可燃废物、直接燃用的生物质燃料（树木、秸秆、锯末、稻壳、蔗渣等）以及污染物含量超过国家规定限值的固硫型煤、轻柴油、煤油和人工煤气。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_61235a447140_40 : Rule :=
  ⟨"本条例中下列用语的含义", .includeItem, ["高污染燃料，是指原（散）煤、煤矸石、粉煤、煤泥、燃料油（重油和渣油）、各种可燃废物、直接燃用的生物质燃料（树木、秸秆、锯末、稻壳、蔗渣等）以及污染物含量超过国家规定限值的固硫型煤、轻柴油、煤油和人工煤气"]⟩
theorem rule_61235a447140_40 (e : Evidence) :
    review check_61235a447140_40 1 e = positive check_61235a447140_40.mode ↔
    e.scope check_61235a447140_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_61235a447140_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_61235a447140_40 1 e
set_option maxRecDepth 4096 in
example : tests check_61235a447140_40 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_61235a447140_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
