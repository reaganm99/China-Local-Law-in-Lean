import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第八条（节选）　公民应当自觉维护公共场所秩序：（一）着装整洁、言行文明；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_96e99a09e514_8 : Rule :=
  ⟨"公民应当自觉维护公共场所秩序", .duty, ["着装整洁、言行文明"]⟩
theorem rule_96e99a09e514_8 (e : Evidence) :
    review check_96e99a09e514_8 1 e = positive check_96e99a09e514_8.mode ↔
    e.scope check_96e99a09e514_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_96e99a09e514_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_96e99a09e514_8 1 e
set_option maxRecDepth 4096 in
example : tests check_96e99a09e514_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_96e99a09e514_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第九条（节选）　公民应当自觉维护公共环境：（一）不随地吐痰、便溺，不乱扔垃圾、不乱倒污水；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_96e99a09e514_9 : Rule :=
  ⟨"公民应当自觉维护公共环境", .duty, ["不随地吐痰、便溺，不乱扔垃圾、不乱倒污水"]⟩
theorem rule_96e99a09e514_9 (e : Evidence) :
    review check_96e99a09e514_9 1 e = positive check_96e99a09e514_9.mode ↔
    e.scope check_96e99a09e514_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_96e99a09e514_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_96e99a09e514_9 1 e
set_option maxRecDepth 4096 in
example : tests check_96e99a09e514_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_96e99a09e514_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第十一条（节选）　公民应当自觉维护社区秩序：（一）遵守居民公约、村规民约、管理规约；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_96e99a09e514_11 : Rule :=
  ⟨"公民应当自觉维护社区秩序", .duty, ["遵守居民公约、村规民约、管理规约"]⟩
theorem rule_96e99a09e514_11 (e : Evidence) :
    review check_96e99a09e514_11 1 e = positive check_96e99a09e514_11.mode ↔
    e.scope check_96e99a09e514_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_96e99a09e514_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_96e99a09e514_11 1 e
set_option maxRecDepth 4096 in
example : tests check_96e99a09e514_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_96e99a09e514_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第十四条（节选）　网络运营者、使用者应当文明办网、文明上网：（一）依法办网、管理网络信息内容、传播健康信息，不编造、散布虚假信息；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_96e99a09e514_14 : Rule :=
  ⟨"网络运营者、使用者应当文明办网、文明上网", .duty, ["依法办网、管理网络信息内容、传播健康信息，不编造、散布虚假信息"]⟩
theorem rule_96e99a09e514_14 (e : Evidence) :
    review check_96e99a09e514_14 1 e = positive check_96e99a09e514_14.mode ↔
    e.scope check_96e99a09e514_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_96e99a09e514_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_96e99a09e514_14 1 e
set_option maxRecDepth 4096 in
example : tests check_96e99a09e514_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_96e99a09e514_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
