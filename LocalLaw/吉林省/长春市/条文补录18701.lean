import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第八十三条（节选）　本条例所称严重影响城乡规划是指：（一）非法占用城市规划公园、绿地、道路、停车场、广场、高压供电走廊、压占各种地下管线和消防通道进行建设的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5152916e18a2_83 : Rule :=
  ⟨"本条例所称严重影响城乡规划是指：", .includeItem, ["非法占用城市规划公园、绿地、道路、停车场、广场、高压供电走廊、压占各种地下管线和消防通道进行建设的；"]⟩
theorem rule_5152916e18a2_83 (e : Evidence) :
    review check_5152916e18a2_83 1 e = positive check_5152916e18a2_83.mode ↔
    e.scope check_5152916e18a2_83.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5152916e18a2_83 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5152916e18a2_83 1 e
set_option maxRecDepth 4096 in
example : tests check_5152916e18a2_83 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5152916e18a2_83 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第八条（节选）　下列城建档案应当向城建档案管理机构报送或者移交：（一）工业建筑、民用建筑、市政基础设施、公用基础设施、交通基础设施、园林建设、风景名胜建设、市容环境卫生设施建设、城市防洪工程、抗震工程、人防工程（机密级及以上的工程除外）等各类城市建设工程档案；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_36271675561a_8 : Rule :=
  ⟨"下列城建档案应当向城建档案管理机构报送或者移交：", .includeItem, ["工业建筑、民用建筑、市政基础设施、公用基础设施、交通基础设施、园林建设、风景名胜建设、市容环境卫生设施建设、城市防洪工程、抗震工程、人防工程（机密级及以上的工程除外）等各类城市建设工程档案；"]⟩
theorem rule_36271675561a_8 (e : Evidence) :
    review check_36271675561a_8 1 e = positive check_36271675561a_8.mode ↔
    e.scope check_36271675561a_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_36271675561a_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_36271675561a_8 1 e
set_option maxRecDepth 4096 in
example : tests check_36271675561a_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_36271675561a_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第三十三条（节选）　违反本条例规定，有下列行为之一的，视情节予以处罚。（一）未按规定申请用水计划指标的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fcab172d4a99_33 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，视情节予以处罚。", .includeItem, ["未按规定申请用水计划指标的；"]⟩
theorem rule_fcab172d4a99_33 (e : Evidence) :
    review check_fcab172d4a99_33 1 e = positive check_fcab172d4a99_33.mode ↔
    e.scope check_fcab172d4a99_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fcab172d4a99_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fcab172d4a99_33 1 e
set_option maxRecDepth 4096 in
example : tests check_fcab172d4a99_33 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fcab172d4a99_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
