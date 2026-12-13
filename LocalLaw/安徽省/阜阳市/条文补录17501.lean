import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第二十八条（节选）　物业服务企业应当建立和保存下列档案、资料：（一）物业承接查验资料；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_abd2098a1b60_28 : Rule :=
  ⟨"物业服务企业应当建立和保存下列档案、资料", .duty, ["物业承接查验资料"]⟩
theorem rule_abd2098a1b60_28 (e : Evidence) :
    review check_abd2098a1b60_28 1 e = positive check_abd2098a1b60_28.mode ↔
    e.scope check_abd2098a1b60_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_abd2098a1b60_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_abd2098a1b60_28 1 e
set_option maxRecDepth 4096 in
example : tests check_abd2098a1b60_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_abd2098a1b60_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第二十二条（节选）　在文明出行方面，重点治理下列不文明行为：（一）驾驶机动车乱插队、乱鸣笛，随意变道，不规范使用灯光，行经斑马线不礼让行人；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a05c95beddff_22 : Rule :=
  ⟨"在文明出行方面，重点治理下列不文明行为", .includeItem, ["驾驶机动车乱插队、乱鸣笛，随意变道，不规范使用灯光，行经斑马线不礼让行人"]⟩
theorem rule_a05c95beddff_22 (e : Evidence) :
    review check_a05c95beddff_22 1 e = positive check_a05c95beddff_22.mode ↔
    e.scope check_a05c95beddff_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a05c95beddff_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a05c95beddff_22 1 e
set_option maxRecDepth 4096 in
example : tests check_a05c95beddff_22 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a05c95beddff_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
