import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文节选
第二十一条（节选）　从事犬只销售、运输、诊疗、展览、美容、寄养、训练等活动的，应当依法办理相关证照，接受市场监督管理、农业农村等部门的监督检查，并遵守下列规定：（一）建立犬只品种、来源、流向、诊疗记录等台账；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e9d04fe8975e_21 : Rule :=
  ⟨"从事犬只销售、运输、诊疗、展览、美容、寄养、训练等活动的，应当依法办理相关证照，接受市场监督管理、农业农村等部门的监督检查，并遵守下列规定", .duty, ["建立犬只品种、来源、流向、诊疗记录等台账"]⟩
theorem rule_e9d04fe8975e_21 (e : Evidence) :
    review check_e9d04fe8975e_21 1 e = positive check_e9d04fe8975e_21.mode ↔
    e.scope check_e9d04fe8975e_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e9d04fe8975e_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e9d04fe8975e_21 1 e
set_option maxRecDepth 4096 in
example : tests check_e9d04fe8975e_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e9d04fe8975e_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第三十三条（节选）　城市公共交通企业应当履行下列安全生产管理责任：（一）建立企业安全生产管理机构和安全生产管理责任制，配备专职安全生产管理人员；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_828faf43a59b_33 : Rule :=
  ⟨"城市公共交通企业应当履行下列安全生产管理责任", .duty, ["建立企业安全生产管理机构和安全生产管理责任制，配备专职安全生产管理人员"]⟩
theorem rule_828faf43a59b_33 (e : Evidence) :
    review check_828faf43a59b_33 1 e = positive check_828faf43a59b_33.mode ↔
    e.scope check_828faf43a59b_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_828faf43a59b_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_828faf43a59b_33 1 e
set_option maxRecDepth 4096 in
example : tests check_828faf43a59b_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_828faf43a59b_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第七条（节选）　公民应当维护公共卫生，遵守下列行为规范：（一）不随地吐痰、便溺；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_32969c8180e7_7 : Rule :=
  ⟨"公民应当维护公共卫生，遵守下列行为规范", .duty, ["不随地吐痰、便溺"]⟩
theorem rule_32969c8180e7_7 (e : Evidence) :
    review check_32969c8180e7_7 1 e = positive check_32969c8180e7_7.mode ↔
    e.scope check_32969c8180e7_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_32969c8180e7_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_32969c8180e7_7 1 e
set_option maxRecDepth 4096 in
example : tests check_32969c8180e7_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_32969c8180e7_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第十七条（节选）　鼓励和支持下列文明行为：（一）见义勇为、扶贫帮困、慈善捐助、扶危救难；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_32969c8180e7_17 : Rule :=
  ⟨"鼓励和支持下列文明行为", .support, ["见义勇为、扶贫帮困、慈善捐助、扶危救难"]⟩
theorem rule_32969c8180e7_17 (e : Evidence) :
    review check_32969c8180e7_17 1 e = positive check_32969c8180e7_17.mode ↔
    e.scope check_32969c8180e7_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_32969c8180e7_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_32969c8180e7_17 1 e
set_option maxRecDepth 4096 in
example : tests check_32969c8180e7_17 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_32969c8180e7_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
