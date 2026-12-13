import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第十九条（节选）　在维护公共场所秩序方面，重点治理下列行为：（一）从建筑物、构筑物中向外抛掷物品；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_14bbec03dc81_19 : Rule :=
  ⟨"在维护公共场所秩序方面，重点治理下列行为", .includeItem, ["从建筑物、构筑物中向外抛掷物品"]⟩
theorem rule_14bbec03dc81_19 (e : Evidence) :
    review check_14bbec03dc81_19 1 e = positive check_14bbec03dc81_19.mode ↔
    e.scope check_14bbec03dc81_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14bbec03dc81_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_14bbec03dc81_19 1 e
set_option maxRecDepth 4096 in
example : tests check_14bbec03dc81_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_14bbec03dc81_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第二十条（节选）　在维护公共环境卫生方面，重点治理下列行为：（一）不按照规定分类投放垃圾，随意弃置、焚烧垃圾，不按照规定收集、运输、处置餐厨垃圾；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_14bbec03dc81_20 : Rule :=
  ⟨"在维护公共环境卫生方面，重点治理下列行为", .includeItem, ["不按照规定分类投放垃圾，随意弃置、焚烧垃圾，不按照规定收集、运输、处置餐厨垃圾"]⟩
theorem rule_14bbec03dc81_20 (e : Evidence) :
    review check_14bbec03dc81_20 1 e = positive check_14bbec03dc81_20.mode ↔
    e.scope check_14bbec03dc81_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14bbec03dc81_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_14bbec03dc81_20 1 e
set_option maxRecDepth 4096 in
example : tests check_14bbec03dc81_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_14bbec03dc81_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第十一条（节选）　森林、林木、林地、草原的经营管理单位和个人，国家公园、风景名胜区、自然保护区等自然保护地的管理机构以及在森林草原防火区从事生产经营活动的单位和个人，在其经营管理范围内履行以下职责：（一）划定防火责任区，落实防火责任制、责任人；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_16a9b8ecc40f_11 : Rule :=
  ⟨"森林、林木、林地、草原的经营管理单位和个人，国家公园、风景名胜区、自然保护区等自然保护地的管理机构以及在森林草原防火区从事生产经营活动的单位和个人，在其经营管理范围内履行以下职责", .role, ["划定防火责任区，落实防火责任制、责任人"]⟩
theorem rule_16a9b8ecc40f_11 (e : Evidence) :
    review check_16a9b8ecc40f_11 1 e = positive check_16a9b8ecc40f_11.mode ↔
    e.scope check_16a9b8ecc40f_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_16a9b8ecc40f_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_16a9b8ecc40f_11 1 e
set_option maxRecDepth 4096 in
example : tests check_16a9b8ecc40f_11 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_16a9b8ecc40f_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
