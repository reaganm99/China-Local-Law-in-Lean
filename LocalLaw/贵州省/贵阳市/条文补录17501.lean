import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第三十一条（节选）　本条例所称的重点项目是指：（一）城市道路工程直接费用，政府投资超过5000万元的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_de214a59729b_31 : Rule :=
  ⟨"本条例所称的重点项目是指", .includeItem, ["城市道路工程直接费用，政府投资超过5000万元的"]⟩
theorem rule_de214a59729b_31 (e : Evidence) :
    review check_de214a59729b_31 1 e = positive check_de214a59729b_31.mode ↔
    e.scope check_de214a59729b_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_de214a59729b_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_de214a59729b_31 1 e
set_option maxRecDepth 4096 in
example : tests check_de214a59729b_31 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_de214a59729b_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第二十条（节选）　水库保护范围内禁止以下行为：（一）损毁水库工程设施、建筑物及附属设施设备；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b13b2f2ff1ec_20 : Rule :=
  ⟨"水库保护范围内禁止以下行为", .ban, ["损毁水库工程设施、建筑物及附属设施设备"]⟩
theorem rule_b13b2f2ff1ec_20 (e : Evidence) :
    review check_b13b2f2ff1ec_20 1 e = positive check_b13b2f2ff1ec_20.mode ↔
    e.scope check_b13b2f2ff1ec_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b13b2f2ff1ec_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b13b2f2ff1ec_20 1 e
set_option maxRecDepth 4096 in
example : tests check_b13b2f2ff1ec_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b13b2f2ff1ec_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第十二条（节选）　在燃气设施保护范围内，不得从事下列活动：（一）修建建筑物、构筑物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2daf069caf0e_12 : Rule :=
  ⟨"在燃气设施保护范围内，不得从事下列活动", .ban, ["修建建筑物、构筑物"]⟩
theorem rule_2daf069caf0e_12 (e : Evidence) :
    review check_2daf069caf0e_12 1 e = positive check_2daf069caf0e_12.mode ↔
    e.scope check_2daf069caf0e_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2daf069caf0e_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2daf069caf0e_12 1 e
set_option maxRecDepth 4096 in
example : tests check_2daf069caf0e_12 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2daf069caf0e_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
