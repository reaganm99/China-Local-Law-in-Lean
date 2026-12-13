import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第十条（节选）　农业技术推广机构是各级政府主办的，依法履行公益性农业技术推广职能的公共服务机构，履行下列公益性职责：（一）参与制定辖区内农业技术推广长远规划和年度计划并且组织实施；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d819d76c342a_10 : Rule :=
  ⟨"农业技术推广机构是各级政府主办的，依法履行公益性农业技术推广职能的公共服务机构，履行下列公益性职责", .includeItem, ["参与制定辖区内农业技术推广长远规划和年度计划并且组织实施"]⟩
theorem rule_d819d76c342a_10 (e : Evidence) :
    review check_d819d76c342a_10 1 e = positive check_d819d76c342a_10.mode ↔
    e.scope check_d819d76c342a_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d819d76c342a_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d819d76c342a_10 1 e
set_option maxRecDepth 4096 in
example : tests check_d819d76c342a_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d819d76c342a_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第三十七条（节选）　农业技术推广机构及其工作人员有下列行为之一的，由农业技术推广部门依法给予行政处分；造成经济损失的，应当依法赔偿经济损失：（一）未经试验示范成功，擅自推广农业技术的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d819d76c342a_37 : Rule :=
  ⟨"农业技术推广机构及其工作人员有下列行为之一的，由农业技术推广部门依法给予行政处分；造成经济损失的，应当依法赔偿经济损失", .includeItem, ["未经试验示范成功，擅自推广农业技术的"]⟩
theorem rule_d819d76c342a_37 (e : Evidence) :
    review check_d819d76c342a_37 1 e = positive check_d819d76c342a_37.mode ↔
    e.scope check_d819d76c342a_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d819d76c342a_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d819d76c342a_37 1 e
set_option maxRecDepth 4096 in
example : tests check_d819d76c342a_37 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d819d76c342a_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第二十八条（节选）　生活垃圾分类收集设施的配置，应当遵守下列规定：（一）居民住宅区的生活垃圾分类收集设施，由县（市）、区市容环境卫生行政主管部门负责首次配置，由物业服务人负责管理、维护、更换。
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6677b34f8a8a_28 : Rule :=
  ⟨"生活垃圾分类收集设施的配置，应当遵守下列规定", .duty, ["居民住宅区的生活垃圾分类收集设施，由县（市）、区市容环境卫生行政主管部门负责首次配置，由物业服务人负责管理、维护、更换"]⟩
theorem rule_6677b34f8a8a_28 (e : Evidence) :
    review check_6677b34f8a8a_28 1 e = positive check_6677b34f8a8a_28.mode ↔
    e.scope check_6677b34f8a8a_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6677b34f8a8a_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6677b34f8a8a_28 1 e
set_option maxRecDepth 4096 in
example : tests check_6677b34f8a8a_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6677b34f8a8a_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第三十七条（节选）　本条例下列用语的含义：（一）可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6677b34f8a8a_37 : Rule :=
  ⟨"本条例下列用语的含义", .includeItem, ["可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等"]⟩
theorem rule_6677b34f8a8a_37 (e : Evidence) :
    review check_6677b34f8a8a_37 1 e = positive check_6677b34f8a8a_37.mode ↔
    e.scope check_6677b34f8a8a_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6677b34f8a8a_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6677b34f8a8a_37 1 e
set_option maxRecDepth 4096 in
example : tests check_6677b34f8a8a_37 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6677b34f8a8a_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
