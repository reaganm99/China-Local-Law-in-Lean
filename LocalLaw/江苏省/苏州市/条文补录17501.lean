import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第三十六条（节选）　本条例下列用语的含义为：（一）学校，是指在本市行政区域内经批准设立的全日制小学、初级中学、高级中学、各类中等专业学校、中等职业学校、中等技术学校和其他中等以下教育教学机构（不包括各类学前教育机构）；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a34320c337fa_36 : Rule :=
  ⟨"本条例下列用语的含义为", .includeItem, ["学校，是指在本市行政区域内经批准设立的全日制小学、初级中学、高级中学、各类中等专业学校、中等职业学校、中等技术学校和其他中等以下教育教学机构（不包括各类学前教育机构）"]⟩
theorem rule_a34320c337fa_36 (e : Evidence) :
    review check_a34320c337fa_36 1 e = positive check_a34320c337fa_36.mode ↔
    e.scope check_a34320c337fa_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a34320c337fa_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a34320c337fa_36 1 e
set_option maxRecDepth 4096 in
example : tests check_a34320c337fa_36 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a34320c337fa_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第四十条（节选）　公安、农业农村和城市管理等部门及其工作人员有下列行为之一的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反本条例规定办理养犬登记或者故意拖延不办的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_62377885dc7e_40 : Rule :=
  ⟨"公安、农业农村和城市管理等部门及其工作人员有下列行为之一的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .includeItem, ["违反本条例规定办理养犬登记或者故意拖延不办的"]⟩
theorem rule_62377885dc7e_40 (e : Evidence) :
    review check_62377885dc7e_40 1 e = positive check_62377885dc7e_40.mode ↔
    e.scope check_62377885dc7e_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_62377885dc7e_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_62377885dc7e_40 1 e
set_option maxRecDepth 4096 in
example : tests check_62377885dc7e_40 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_62377885dc7e_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第十一条（节选）　支持和鼓励践行下列文明行为：（一）见义勇为；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_92cac1c3cecb_11 : Rule :=
  ⟨"支持和鼓励践行下列文明行为", .support, ["见义勇为"]⟩
theorem rule_92cac1c3cecb_11 (e : Evidence) :
    review check_92cac1c3cecb_11 1 e = positive check_92cac1c3cecb_11.mode ↔
    e.scope check_92cac1c3cecb_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_92cac1c3cecb_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_92cac1c3cecb_11 1 e
set_option maxRecDepth 4096 in
example : tests check_92cac1c3cecb_11 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_92cac1c3cecb_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
