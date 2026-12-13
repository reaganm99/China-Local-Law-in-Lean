import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第十四条（节选）　在维护公共卫生方面，自觉遵守下列规定：（一）维护公共场所干净、整洁，自行清理产生的垃圾并做好垃圾分类；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_33f646c2e048_14 : Rule :=
  ⟨"在维护公共卫生方面，自觉遵守下列规定", .standard, ["维护公共场所干净、整洁，自行清理产生的垃圾并做好垃圾分类"]⟩
theorem rule_33f646c2e048_14 (e : Evidence) :
    review check_33f646c2e048_14 1 e = positive check_33f646c2e048_14.mode ↔
    e.scope check_33f646c2e048_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_33f646c2e048_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_33f646c2e048_14 1 e
set_option maxRecDepth 4096 in
example : tests check_33f646c2e048_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_33f646c2e048_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第十九条（节选）　在维护医疗秩序方面，自觉遵守下列规定：（一）医疗卫生机构应当加强医务人员职业道德建设，优化工作和服务流程，落实便民措施，加强医患沟通和医疗卫生安全风险防范，提升医疗和服务质量；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_33f646c2e048_19 : Rule :=
  ⟨"在维护医疗秩序方面，自觉遵守下列规定", .standard, ["医疗卫生机构应当加强医务人员职业道德建设，优化工作和服务流程，落实便民措施，加强医患沟通和医疗卫生安全风险防范，提升医疗和服务质量"]⟩
theorem rule_33f646c2e048_19 (e : Evidence) :
    review check_33f646c2e048_19 1 e = positive check_33f646c2e048_19.mode ↔
    e.scope check_33f646c2e048_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_33f646c2e048_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_33f646c2e048_19 1 e
set_option maxRecDepth 4096 in
example : tests check_33f646c2e048_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_33f646c2e048_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第二十三条（节选）　在体现社会主义核心价值观、弘扬社会正气方面，倡导下列行为：（一）见义勇为，参加抢险救灾救人，依法制止违法犯罪行为；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_33f646c2e048_23 : Rule :=
  ⟨"在体现社会主义核心价值观、弘扬社会正气方面，倡导下列行为", .support, ["见义勇为，参加抢险救灾救人，依法制止违法犯罪行为"]⟩
theorem rule_33f646c2e048_23 (e : Evidence) :
    review check_33f646c2e048_23 1 e = positive check_33f646c2e048_23.mode ↔
    e.scope check_33f646c2e048_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_33f646c2e048_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_33f646c2e048_23 1 e
set_option maxRecDepth 4096 in
example : tests check_33f646c2e048_23 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_33f646c2e048_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
