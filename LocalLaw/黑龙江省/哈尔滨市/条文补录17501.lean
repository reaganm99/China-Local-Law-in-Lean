import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第五十八条（节选）　本条例下列用语的含义：（一）城市供水，包括城市公共供水和自建设施供水。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5631913bfe46_58 : Rule :=
  ⟨"本条例下列用语的含义", .includeItem, ["城市供水，包括城市公共供水和自建设施供水"]⟩
theorem rule_5631913bfe46_58 (e : Evidence) :
    review check_5631913bfe46_58 1 e = positive check_5631913bfe46_58.mode ↔
    e.scope check_5631913bfe46_58.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5631913bfe46_58 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5631913bfe46_58 1 e
set_option maxRecDepth 4096 in
example : tests check_5631913bfe46_58 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5631913bfe46_58 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文节选
第二十三条（节选）　学校违反本规定，有下列行为之一的，由教育行政部门责令改正；拒不改正的，给予通报批评：（一）未按规定的程序、条件委托社会力量承办食堂；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1d5d10721ebf_23 : Rule :=
  ⟨"学校违反本规定，有下列行为之一的，由教育行政部门责令改正；拒不改正的，给予通报批评", .includeItem, ["未按规定的程序、条件委托社会力量承办食堂"]⟩
theorem rule_1d5d10721ebf_23 (e : Evidence) :
    review check_1d5d10721ebf_23 1 e = positive check_1d5d10721ebf_23.mode ↔
    e.scope check_1d5d10721ebf_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1d5d10721ebf_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1d5d10721ebf_23 1 e
set_option maxRecDepth 4096 in
example : tests check_1d5d10721ebf_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1d5d10721ebf_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第二十五条（节选）　在河道管理范围内进行下列活动，应当经水行政主管部门按照管理权限批准，涉及其它部门的，由水行政主管部门会同有关部门批准：（一）堆放物料；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1011717703fe_25 : Rule :=
  ⟨"在河道管理范围内进行下列活动，应当经水行政主管部门按照管理权限批准，涉及其它部门的，由水行政主管部门会同有关部门批准", .duty, ["堆放物料"]⟩
theorem rule_1011717703fe_25 (e : Evidence) :
    review check_1011717703fe_25 1 e = positive check_1011717703fe_25.mode ↔
    e.scope check_1011717703fe_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1011717703fe_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1011717703fe_25 1 e
set_option maxRecDepth 4096 in
example : tests check_1011717703fe_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1011717703fe_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第三条（节选）　生活垃圾分为可回收物、有害垃圾、厨余垃圾和其他垃圾，具体按照下列标准分类：（一）可回收物，是指适宜回收利用的生活垃圾，包括纸类（含饮料纸基复合包装）、塑料、金属、玻璃、织物等；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c24cfc0948b1_3 : Rule :=
  ⟨"生活垃圾分为可回收物、有害垃圾、厨余垃圾和其他垃圾，具体按照下列标准分类", .standard, ["可回收物，是指适宜回收利用的生活垃圾，包括纸类（含饮料纸基复合包装）、塑料、金属、玻璃、织物等"]⟩
theorem rule_c24cfc0948b1_3 (e : Evidence) :
    review check_c24cfc0948b1_3 1 e = positive check_c24cfc0948b1_3.mode ↔
    e.scope check_c24cfc0948b1_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c24cfc0948b1_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c24cfc0948b1_3 1 e
set_option maxRecDepth 4096 in
example : tests check_c24cfc0948b1_3 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c24cfc0948b1_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第二十一条（节选）　下列电梯应当由持有电梯特种设备作业人员证的人员操作：（一）医院病床电梯；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7772e4cc1411_21 : Rule :=
  ⟨"下列电梯应当由持有电梯特种设备作业人员证的人员操作", .duty, ["医院病床电梯"]⟩
theorem rule_7772e4cc1411_21 (e : Evidence) :
    review check_7772e4cc1411_21 1 e = positive check_7772e4cc1411_21.mode ↔
    e.scope check_7772e4cc1411_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7772e4cc1411_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7772e4cc1411_21 1 e
set_option maxRecDepth 4096 in
example : tests check_7772e4cc1411_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7772e4cc1411_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第二十三条（节选）　有关部门和企业应当按照各自职责，做好院前医疗急救相关工作：（一）公安机关应当依法处理扰乱院前医疗急救秩序的违法行为，协助对身份不明患者进行身份核查；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f83d7fcb1036_23 : Rule :=
  ⟨"有关部门和企业应当按照各自职责，做好院前医疗急救相关工作", .includeItem, ["公安机关应当依法处理扰乱院前医疗急救秩序的违法行为，协助对身份不明患者进行身份核查"]⟩
theorem rule_f83d7fcb1036_23 (e : Evidence) :
    review check_f83d7fcb1036_23 1 e = positive check_f83d7fcb1036_23.mode ↔
    e.scope check_f83d7fcb1036_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f83d7fcb1036_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f83d7fcb1036_23 1 e
set_option maxRecDepth 4096 in
example : tests check_f83d7fcb1036_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f83d7fcb1036_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
