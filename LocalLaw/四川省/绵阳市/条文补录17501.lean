import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第十七条（节选）　维护网络文明，遵守下列规范：（一）文明互动，理性表达；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b44bda08991f_17 : Rule :=
  ⟨"维护网络文明，遵守下列规范", .standard, ["文明互动，理性表达"]⟩
theorem rule_b44bda08991f_17 (e : Evidence) :
    review check_b44bda08991f_17 1 e = positive check_b44bda08991f_17.mode ↔
    e.scope check_b44bda08991f_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b44bda08991f_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b44bda08991f_17 1 e
set_option maxRecDepth 4096 in
example : tests check_b44bda08991f_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b44bda08991f_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第十八条（节选）　维护医疗秩序，遵守下列规范：（一）行医应当遵守各项诊疗服务制度，尊重患者隐私，维护患者合法权益；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b44bda08991f_18 : Rule :=
  ⟨"维护医疗秩序，遵守下列规范", .standard, ["行医应当遵守各项诊疗服务制度，尊重患者隐私，维护患者合法权益"]⟩
theorem rule_b44bda08991f_18 (e : Evidence) :
    review check_b44bda08991f_18 1 e = positive check_b44bda08991f_18.mode ↔
    e.scope check_b44bda08991f_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b44bda08991f_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b44bda08991f_18 1 e
set_option maxRecDepth 4096 in
example : tests check_b44bda08991f_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b44bda08991f_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第二十三条（节选）　培育传承良好家风，遵守下列规范：（一）尊老爱幼，男女平等，夫妻和睦，勤俭持家，邻里团结；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b44bda08991f_23 : Rule :=
  ⟨"培育传承良好家风，遵守下列规范", .standard, ["尊老爱幼，男女平等，夫妻和睦，勤俭持家，邻里团结"]⟩
theorem rule_b44bda08991f_23 (e : Evidence) :
    review check_b44bda08991f_23 1 e = positive check_b44bda08991f_23.mode ↔
    e.scope check_b44bda08991f_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b44bda08991f_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b44bda08991f_23 1 e
set_option maxRecDepth 4096 in
example : tests check_b44bda08991f_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b44bda08991f_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
