import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第十条（节选）　福州历史文化名城的保护内容主要包括：（一）历史城区的传统格局和历史风貌；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_25f57fdafde8_10 : Rule :=
  ⟨"福州历史文化名城的保护内容主要包括", .includeItem, ["历史城区的传统格局和历史风貌"]⟩
theorem rule_25f57fdafde8_10 (e : Evidence) :
    review check_25f57fdafde8_10 1 e = positive check_25f57fdafde8_10.mode ↔
    e.scope check_25f57fdafde8_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_25f57fdafde8_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_25f57fdafde8_10 1 e
set_option maxRecDepth 4096 in
example : tests check_25f57fdafde8_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_25f57fdafde8_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第十五条（节选）　摩崖石刻保护管理责任人负责摩崖石刻日常巡查和保养维护，履行以下职责：（一）建立摩崖石刻安全责任制度，配备相应设施，落实各项安全措施；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f727615c6232_15 : Rule :=
  ⟨"摩崖石刻保护管理责任人负责摩崖石刻日常巡查和保养维护，履行以下职责", .role, ["建立摩崖石刻安全责任制度，配备相应设施，落实各项安全措施"]⟩
theorem rule_f727615c6232_15 (e : Evidence) :
    review check_f727615c6232_15 1 e = positive check_f727615c6232_15.mode ↔
    e.scope check_f727615c6232_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f727615c6232_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f727615c6232_15 1 e
set_option maxRecDepth 4096 in
example : tests check_f727615c6232_15 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f727615c6232_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第三十七条（节选）　下列影响社区公共秩序的不文明行为列入重点治理清单：（一）占用、堵塞、封闭疏散通道、安全出口或者消防车通道；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f90cb62a7e56_37 : Rule :=
  ⟨"下列影响社区公共秩序的不文明行为列入重点治理清单", .includeItem, ["占用、堵塞、封闭疏散通道、安全出口或者消防车通道"]⟩
theorem rule_f90cb62a7e56_37 (e : Evidence) :
    review check_f90cb62a7e56_37 1 e = positive check_f90cb62a7e56_37.mode ↔
    e.scope check_f90cb62a7e56_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f90cb62a7e56_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f90cb62a7e56_37 1 e
set_option maxRecDepth 4096 in
example : tests check_f90cb62a7e56_37 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f90cb62a7e56_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
