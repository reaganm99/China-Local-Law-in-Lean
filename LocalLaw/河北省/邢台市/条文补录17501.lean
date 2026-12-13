import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第二十五条（节选）　城市供热设施的维护和管理，按下列规定划分：（一）热源方厂区的供热设施由热源单位负责；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_80c65d310abd_25 : Rule :=
  ⟨"城市供热设施的维护和管理，按下列规定划分", .standard, ["热源方厂区的供热设施由热源单位负责"]⟩
theorem rule_80c65d310abd_25 (e : Evidence) :
    review check_80c65d310abd_25 1 e = positive check_80c65d310abd_25.mode ↔
    e.scope check_80c65d310abd_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_80c65d310abd_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_80c65d310abd_25 1 e
set_option maxRecDepth 4096 in
example : tests check_80c65d310abd_25 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_80c65d310abd_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第十四条（节选）　重点治理下列影响公共秩序的不文明行为：（一）在公共场所娱乐、健身时产生超标噪声，干扰他人正常生产生活；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_21bfd8a7fbb4_14 : Rule :=
  ⟨"重点治理下列影响公共秩序的不文明行为", .includeItem, ["在公共场所娱乐、健身时产生超标噪声，干扰他人正常生产生活"]⟩
theorem rule_21bfd8a7fbb4_14 (e : Evidence) :
    review check_21bfd8a7fbb4_14 1 e = positive check_21bfd8a7fbb4_14.mode ↔
    e.scope check_21bfd8a7fbb4_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_21bfd8a7fbb4_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_21bfd8a7fbb4_14 1 e
set_option maxRecDepth 4096 in
example : tests check_21bfd8a7fbb4_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_21bfd8a7fbb4_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第十五条（节选）　重点治理下列影响交通出行的不文明行为：（一）驾乘机动车不系安全带，违反规定使用远光灯，在禁止鸣笛的区域、路段、时段鸣喇叭，行驶中隔窗抛洒废弃物；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_21bfd8a7fbb4_15 : Rule :=
  ⟨"重点治理下列影响交通出行的不文明行为", .includeItem, ["驾乘机动车不系安全带，违反规定使用远光灯，在禁止鸣笛的区域、路段、时段鸣喇叭，行驶中隔窗抛洒废弃物"]⟩
theorem rule_21bfd8a7fbb4_15 (e : Evidence) :
    review check_21bfd8a7fbb4_15 1 e = positive check_21bfd8a7fbb4_15.mode ↔
    e.scope check_21bfd8a7fbb4_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_21bfd8a7fbb4_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_21bfd8a7fbb4_15 1 e
set_option maxRecDepth 4096 in
example : tests check_21bfd8a7fbb4_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_21bfd8a7fbb4_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
