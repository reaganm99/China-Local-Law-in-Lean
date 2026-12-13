import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第十四条（节选）　遵守下列生态文明行为规范：（一）爱护森林、草原、湿地等资源，积极参与义务植树、种草，不破坏相关保护设施，不超载过牧；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_dbdef0fec394_14 : Rule :=
  ⟨"遵守下列生态文明行为规范", .includeItem, ["爱护森林、草原、湿地等资源，积极参与义务植树、种草，不破坏相关保护设施，不超载过牧"]⟩
theorem rule_dbdef0fec394_14 (e : Evidence) :
    review check_dbdef0fec394_14 1 e = positive check_dbdef0fec394_14.mode ↔
    e.scope check_dbdef0fec394_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dbdef0fec394_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_dbdef0fec394_14 1 e
set_option maxRecDepth 4096 in
example : tests check_dbdef0fec394_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_dbdef0fec394_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第二十七条（节选）　自治州、县（市）人民政府有关部门和单位应当采取以下措施，促进文明行为工作的开展：（一）市政管理部门应当加强市容市貌、环境秩序管理，制止和查处破坏环境卫生、公共设施、园林绿化的行为，监督落实市容环境卫生责任制，提升城市文明水平；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_dbdef0fec394_27 : Rule :=
  ⟨"自治州、县（市）人民政府有关部门和单位应当采取以下措施，促进文明行为工作的开展", .includeItem, ["市政管理部门应当加强市容市貌、环境秩序管理，制止和查处破坏环境卫生、公共设施、园林绿化的行为，监督落实市容环境卫生责任制，提升城市文明水平"]⟩
theorem rule_dbdef0fec394_27 (e : Evidence) :
    review check_dbdef0fec394_27 1 e = positive check_dbdef0fec394_27.mode ↔
    e.scope check_dbdef0fec394_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dbdef0fec394_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_dbdef0fec394_27 1 e
set_option maxRecDepth 4096 in
example : tests check_dbdef0fec394_27 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_dbdef0fec394_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
