import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第十二条（节选）　公民应当积极参与爱国卫生运动，爱护公共环境卫生，自觉遵守下列行为规范：（一）爱护市容环境，维护市容整洁，严格遵守垃圾分类规定，在指定的地点分类投放垃圾，不乱扔垃圾、杂物，不随地吐痰、便溺；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e4ea37d0610d_12 : Rule :=
  ⟨"公民应当积极参与爱国卫生运动，爱护公共环境卫生，自觉遵守下列行为规范", .duty, ["爱护市容环境，维护市容整洁，严格遵守垃圾分类规定，在指定的地点分类投放垃圾，不乱扔垃圾、杂物，不随地吐痰、便溺"]⟩
theorem rule_e4ea37d0610d_12 (e : Evidence) :
    review check_e4ea37d0610d_12 1 e = positive check_e4ea37d0610d_12.mode ↔
    e.scope check_e4ea37d0610d_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e4ea37d0610d_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e4ea37d0610d_12 1 e
set_option maxRecDepth 4096 in
example : tests check_e4ea37d0610d_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e4ea37d0610d_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第十六条（节选）　公民应当文明就医，自觉遵守下列行为规范：（一）尊重医务人员和医学规律，遵守医疗秩序，保持诊疗场所的整洁和安静；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e4ea37d0610d_16 : Rule :=
  ⟨"公民应当文明就医，自觉遵守下列行为规范", .duty, ["尊重医务人员和医学规律，遵守医疗秩序，保持诊疗场所的整洁和安静"]⟩
theorem rule_e4ea37d0610d_16 (e : Evidence) :
    review check_e4ea37d0610d_16 1 e = positive check_e4ea37d0610d_16.mode ↔
    e.scope check_e4ea37d0610d_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e4ea37d0610d_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e4ea37d0610d_16 1 e
set_option maxRecDepth 4096 in
example : tests check_e4ea37d0610d_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e4ea37d0610d_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第二十条（节选）　本市鼓励实施下列文明行为：（一）见义勇为、救死扶伤、紧急救助；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e4ea37d0610d_20 : Rule :=
  ⟨"本市鼓励实施下列文明行为", .support, ["见义勇为、救死扶伤、紧急救助"]⟩
theorem rule_e4ea37d0610d_20 (e : Evidence) :
    review check_e4ea37d0610d_20 1 e = positive check_e4ea37d0610d_20.mode ↔
    e.scope check_e4ea37d0610d_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e4ea37d0610d_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e4ea37d0610d_20 1 e
set_option maxRecDepth 4096 in
example : tests check_e4ea37d0610d_20 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e4ea37d0610d_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
