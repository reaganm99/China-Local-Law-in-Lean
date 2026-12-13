import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第十三条（节选）　保护生态环境，遵守下列行为规范：（一）不在城市绿地内攀折花木、采摘果实、踩踏草坪、毁绿种菜。
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9d27e3a0d5f8_13 : Rule :=
  ⟨"保护生态环境，遵守下列行为规范", .standard, ["不在城市绿地内攀折花木、采摘果实、踩踏草坪、毁绿种菜"]⟩
theorem rule_9d27e3a0d5f8_13 (e : Evidence) :
    review check_9d27e3a0d5f8_13 1 e = positive check_9d27e3a0d5f8_13.mode ↔
    e.scope check_9d27e3a0d5f8_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d27e3a0d5f8_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9d27e3a0d5f8_13 1 e
set_option maxRecDepth 4096 in
example : tests check_9d27e3a0d5f8_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9d27e3a0d5f8_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第十九条（节选）　维护医疗文明，遵守下列行为规范：（一）遵守医疗机构从业人员行为规范，尊重患者的知情权、同意权、隐私权，不歧视患者，不对患者实施过度医疗。
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9d27e3a0d5f8_19 : Rule :=
  ⟨"维护医疗文明，遵守下列行为规范", .standard, ["遵守医疗机构从业人员行为规范，尊重患者的知情权、同意权、隐私权，不歧视患者，不对患者实施过度医疗"]⟩
theorem rule_9d27e3a0d5f8_19 (e : Evidence) :
    review check_9d27e3a0d5f8_19 1 e = positive check_9d27e3a0d5f8_19.mode ↔
    e.scope check_9d27e3a0d5f8_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d27e3a0d5f8_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9d27e3a0d5f8_19 1 e
set_option maxRecDepth 4096 in
example : tests check_9d27e3a0d5f8_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9d27e3a0d5f8_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第二十五条（节选）　弘扬社会正气，传承优秀文化，倡导下列行为：（一）见义勇为，抢险救人，依法制止违法犯罪行为。
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9d27e3a0d5f8_25 : Rule :=
  ⟨"弘扬社会正气，传承优秀文化，倡导下列行为", .support, ["见义勇为，抢险救人，依法制止违法犯罪行为"]⟩
theorem rule_9d27e3a0d5f8_25 (e : Evidence) :
    review check_9d27e3a0d5f8_25 1 e = positive check_9d27e3a0d5f8_25.mode ↔
    e.scope check_9d27e3a0d5f8_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d27e3a0d5f8_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9d27e3a0d5f8_25 1 e
set_option maxRecDepth 4096 in
example : tests check_9d27e3a0d5f8_25 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9d27e3a0d5f8_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
