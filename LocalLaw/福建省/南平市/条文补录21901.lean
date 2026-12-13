import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第十六条（节选）　市、县（市、区）水行政主管部门和自然资源、住房和城乡建设、交通运输等其他有关部门应当根据城市防洪规划，结合城市实际，统筹推进城市防洪工程设施建设：（一）根据城市发展、城市建设、环境风貌等要求，结合城市地形、地质、水环境等因素，加强城市防洪堤防工程设施建设，确保能够有效防御江河洪水灾害；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1d6a08926a99_16 : Rule :=
  ⟨"市、县（市、区）水行政主管部门和自然资源、住房和城乡建设、交通运输等其他有关部门应当根据城市防洪规划，结合城市实际，统筹推进城市防洪工程设施建设", .duty, ["根据城市发展、城市建设、环境风貌等要求，结合城市地形、地质、水环境等因素，加强城市防洪堤防工程设施建设，确保能够有效防御江河洪水灾害"]⟩
theorem rule_1d6a08926a99_16 (e : Evidence) :
    review check_1d6a08926a99_16 1 e = positive check_1d6a08926a99_16.mode ↔
    e.scope check_1d6a08926a99_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1d6a08926a99_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1d6a08926a99_16 1 e
set_option maxRecDepth 4096 in
example : tests check_1d6a08926a99_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1d6a08926a99_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第十八条（节选）　市、县（市、区）住房和城乡建设主管部门、水行政主管部门和城市排水主管部门等应当根据城市排涝规划，结合城市实际，系统推进城市排涝工程设施建设：（一）实施河湖水系和生态空间治理与修复，加强雨水调蓄设施等城市生态基础设施建设，提高城市雨水调蓄能力；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1d6a08926a99_18 : Rule :=
  ⟨"市、县（市、区）住房和城乡建设主管部门、水行政主管部门和城市排水主管部门等应当根据城市排涝规划，结合城市实际，系统推进城市排涝工程设施建设", .duty, ["实施河湖水系和生态空间治理与修复，加强雨水调蓄设施等城市生态基础设施建设，提高城市雨水调蓄能力"]⟩
theorem rule_1d6a08926a99_18 (e : Evidence) :
    review check_1d6a08926a99_18 1 e = positive check_1d6a08926a99_18.mode ↔
    e.scope check_1d6a08926a99_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1d6a08926a99_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1d6a08926a99_18 1 e
set_option maxRecDepth 4096 in
example : tests check_1d6a08926a99_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1d6a08926a99_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文节选
第二十条（节选）　鼓励和支持在尊重廊桥本体及其附属建筑的原有交通、集会、展陈、祭祀等功能的基础上，对廊桥进行合理利用：（一）发挥廊桥本体的使用功能，将廊桥及其周边建筑物作为乡村公共活动场所、文化中心和基层治理阵地等加以利用；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9abaa1212eef_20 : Rule :=
  ⟨"鼓励和支持在尊重廊桥本体及其附属建筑的原有交通、集会、展陈、祭祀等功能的基础上，对廊桥进行合理利用", .includeItem, ["发挥廊桥本体的使用功能，将廊桥及其周边建筑物作为乡村公共活动场所、文化中心和基层治理阵地等加以利用"]⟩
theorem rule_9abaa1212eef_20 (e : Evidence) :
    review check_9abaa1212eef_20 1 e = positive check_9abaa1212eef_20.mode ↔
    e.scope check_9abaa1212eef_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9abaa1212eef_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9abaa1212eef_20 1 e
set_option maxRecDepth 4096 in
example : tests check_9abaa1212eef_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9abaa1212eef_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
