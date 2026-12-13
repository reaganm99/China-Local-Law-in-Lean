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
第十八条（节选）　遵守下列网络文明行为规范：（一）维护网络秩序，传播向上向善网络文化，不编造、发布、传播虚假信息或者不良信息；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_dbdef0fec394_18 : Rule :=
  ⟨"遵守下列网络文明行为规范", .includeItem, ["维护网络秩序，传播向上向善网络文化，不编造、发布、传播虚假信息或者不良信息"]⟩
theorem rule_dbdef0fec394_18 (e : Evidence) :
    review check_dbdef0fec394_18 1 e = positive check_dbdef0fec394_18.mode ↔
    e.scope check_dbdef0fec394_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dbdef0fec394_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_dbdef0fec394_18 1 e
set_option maxRecDepth 4096 in
example : tests check_dbdef0fec394_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_dbdef0fec394_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第四十八条（节选）　自治州、县（市）人民政府及其森林草原防灭火指挥机构、林业和草原、应急管理部门和其他有关部门及其工作人员，有下列行为之一的，由其上级行政机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法处理：（一）未按照有关规定编制、修订森林草原火灾应急预案或者应急处置办法的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e735523eaed2_48 : Rule :=
  ⟨"自治州、县（市）人民政府及其森林草原防灭火指挥机构、林业和草原、应急管理部门和其他有关部门及其工作人员，有下列行为之一的，由其上级行政机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法处理", .includeItem, ["未按照有关规定编制、修订森林草原火灾应急预案或者应急处置办法的"]⟩
theorem rule_e735523eaed2_48 (e : Evidence) :
    review check_e735523eaed2_48 1 e = positive check_e735523eaed2_48.mode ↔
    e.scope check_e735523eaed2_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e735523eaed2_48 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e735523eaed2_48 1 e
set_option maxRecDepth 4096 in
example : tests check_e735523eaed2_48 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e735523eaed2_48 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
