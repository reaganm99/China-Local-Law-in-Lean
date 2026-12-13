import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《四平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
原文节选
第八条（节选）　公民应当维护网络秩序，遵守下列规定：（一）理性参与网络直播、消费、游戏，抵制网络诈骗；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_46b432d5a4a8_8 : Rule :=
  ⟨"公民应当维护网络秩序，遵守下列规定", .duty, ["理性参与网络直播、消费、游戏，抵制网络诈骗"]⟩
theorem rule_46b432d5a4a8_8 (e : Evidence) :
    review check_46b432d5a4a8_8 1 e = positive check_46b432d5a4a8_8.mode ↔
    e.scope check_46b432d5a4a8_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_46b432d5a4a8_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_46b432d5a4a8_8 1 e
set_option maxRecDepth 4096 in
example : tests check_46b432d5a4a8_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_46b432d5a4a8_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
原文节选
第九条（节选）　公民应当维护医疗秩序，遵守下列规定：（一）医务人员应当恪守医德，尊重患者的知情权、同意权和隐私权，不得过度诊疗，不得索取和非法收受患者或者家属的财物；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_46b432d5a4a8_9 : Rule :=
  ⟨"公民应当维护医疗秩序，遵守下列规定", .includeItem, ["医务人员应当恪守医德，尊重患者的知情权、同意权和隐私权，不得过度诊疗，不得索取和非法收受患者或者家属的财物"]⟩
theorem rule_46b432d5a4a8_9 (e : Evidence) :
    review check_46b432d5a4a8_9 1 e = positive check_46b432d5a4a8_9.mode ↔
    e.scope check_46b432d5a4a8_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_46b432d5a4a8_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_46b432d5a4a8_9 1 e
set_option maxRecDepth 4096 in
example : tests check_46b432d5a4a8_9 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_46b432d5a4a8_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
