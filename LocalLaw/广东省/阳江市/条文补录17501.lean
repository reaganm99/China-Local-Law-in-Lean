import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第十九条（节选）　在家庭文明建设方面，自觉遵守下列行为规范：（一）注重言传身教，弘扬家庭美德，培育良好家风；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f9df0532b0de_19 : Rule :=
  ⟨"在家庭文明建设方面，自觉遵守下列行为规范", .standard, ["注重言传身教，弘扬家庭美德，培育良好家风"]⟩
theorem rule_f9df0532b0de_19 (e : Evidence) :
    review check_f9df0532b0de_19 1 e = positive check_f9df0532b0de_19.mode ↔
    e.scope check_f9df0532b0de_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9df0532b0de_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f9df0532b0de_19 1 e
set_option maxRecDepth 4096 in
example : tests check_f9df0532b0de_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f9df0532b0de_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第二十二条（节选）　在文明饲养宠物方面，自觉遵守下列行为规范：（一）依法饲养宠物，管理好所养宠物；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f9df0532b0de_22 : Rule :=
  ⟨"在文明饲养宠物方面，自觉遵守下列行为规范", .standard, ["依法饲养宠物，管理好所养宠物"]⟩
theorem rule_f9df0532b0de_22 (e : Evidence) :
    review check_f9df0532b0de_22 1 e = positive check_f9df0532b0de_22.mode ↔
    e.scope check_f9df0532b0de_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9df0532b0de_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f9df0532b0de_22 1 e
set_option maxRecDepth 4096 in
example : tests check_f9df0532b0de_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f9df0532b0de_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第二十六条（节选）　在弘扬社会正气方面，倡导下列文明行为：（一）在力所能及的范围内参加抢险救灾、紧急救助、依法制止违法犯罪等见义勇为行为；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f9df0532b0de_26 : Rule :=
  ⟨"在弘扬社会正气方面，倡导下列文明行为", .support, ["在力所能及的范围内参加抢险救灾、紧急救助、依法制止违法犯罪等见义勇为行为"]⟩
theorem rule_f9df0532b0de_26 (e : Evidence) :
    review check_f9df0532b0de_26 1 e = positive check_f9df0532b0de_26.mode ↔
    e.scope check_f9df0532b0de_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9df0532b0de_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f9df0532b0de_26 1 e
set_option maxRecDepth 4096 in
example : tests check_f9df0532b0de_26 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f9df0532b0de_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
