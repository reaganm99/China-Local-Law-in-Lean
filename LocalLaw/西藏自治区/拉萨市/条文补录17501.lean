import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第五条（节选）　市人大常委会决定任免本市国家行政机关下列人员：（一）决定市人民政府秘书长、局长、委（办）主任的任免。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bf5276af94bf_5 : Rule :=
  ⟨"市人大常委会决定任免本市国家行政机关下列人员", .includeItem, ["决定市人民政府秘书长、局长、委（办）主任的任免"]⟩
theorem rule_bf5276af94bf_5 (e : Evidence) :
    review check_bf5276af94bf_5 1 e = positive check_bf5276af94bf_5.mode ↔
    e.scope check_bf5276af94bf_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bf5276af94bf_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bf5276af94bf_5 1 e
set_option maxRecDepth 4096 in
example : tests check_bf5276af94bf_5 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bf5276af94bf_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第三十二条（节选）　任何单位和个人不得擅自砍伐城市树木，符合下列情形之一的，经城市绿化主管部门批准方可砍伐：（一）已经枯死的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e4e2300e5ea0_32 : Rule :=
  ⟨"任何单位和个人不得擅自砍伐城市树木，符合下列情形之一的，经城市绿化主管部门批准方可砍伐", .includeItem, ["已经枯死的"]⟩
theorem rule_e4e2300e5ea0_32 (e : Evidence) :
    review check_e4e2300e5ea0_32 1 e = positive check_e4e2300e5ea0_32.mode ↔
    e.scope check_e4e2300e5ea0_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e4e2300e5ea0_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e4e2300e5ea0_32 1 e
set_option maxRecDepth 4096 in
example : tests check_e4e2300e5ea0_32 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e4e2300e5ea0_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
