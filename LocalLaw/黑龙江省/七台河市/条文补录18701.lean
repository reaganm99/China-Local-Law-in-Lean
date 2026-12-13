import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第二十六条（节选）　在交通出行方面，禁止下列不文明行为：(一)驾驶机动车乱停靠、乱插队、乱鸣笛，不规范使用远光灯，行经人行横道不礼让行人，停放车辆占用消防通道、盲道和人行道（按规定施划的停车泊位除外）；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eeaafe91fb3f_26 : Rule :=
  ⟨"在交通出行方面，禁止下列不文明行为：", .ban, ["驾驶机动车乱停靠、乱插队、乱鸣笛，不规范使用远光灯，行经人行横道不礼让行人，停放车辆占用消防通道、盲道和人行道（按规定施划的停车泊位除外）；"]⟩
theorem rule_eeaafe91fb3f_26 (e : Evidence) :
    review check_eeaafe91fb3f_26 1 e = positive check_eeaafe91fb3f_26.mode ↔
    e.scope check_eeaafe91fb3f_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eeaafe91fb3f_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eeaafe91fb3f_26 1 e
set_option maxRecDepth 4096 in
example : tests check_eeaafe91fb3f_26 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eeaafe91fb3f_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
