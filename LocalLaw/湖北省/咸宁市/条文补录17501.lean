import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第二十二条（节选）　山体保护线内建设下列项目，应当依法批准：（一）山体保护工程设施；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a8a6ce332521_22 : Rule :=
  ⟨"山体保护线内建设下列项目，应当依法批准", .duty, ["山体保护工程设施"]⟩
theorem rule_a8a6ce332521_22 (e : Evidence) :
    review check_a8a6ce332521_22 1 e = positive check_a8a6ce332521_22.mode ↔
    e.scope check_a8a6ce332521_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a8a6ce332521_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a8a6ce332521_22 1 e
set_option maxRecDepth 4096 in
example : tests check_a8a6ce332521_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a8a6ce332521_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第二十二条（节选）　倡导下列文明行为：（一）规范用语，在公共场合使用普通话；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fadb820f5d6d_22 : Rule :=
  ⟨"倡导下列文明行为", .support, ["规范用语，在公共场合使用普通话"]⟩
theorem rule_fadb820f5d6d_22 (e : Evidence) :
    review check_fadb820f5d6d_22 1 e = positive check_fadb820f5d6d_22.mode ↔
    e.scope check_fadb820f5d6d_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fadb820f5d6d_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fadb820f5d6d_22 1 e
set_option maxRecDepth 4096 in
example : tests check_fadb820f5d6d_22 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fadb820f5d6d_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第五十三条（节选）　有下列情形之一，构成违反治安管理行为的，由公安机关依法处理；构成犯罪的，依法追究刑事责任：（一）违反本条例规定，拒不配合行政执法工作，拒不履行行政处罚决定的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fadb820f5d6d_53 : Rule :=
  ⟨"有下列情形之一，构成违反治安管理行为的，由公安机关依法处理；构成犯罪的，依法追究刑事责任", .includeItem, ["违反本条例规定，拒不配合行政执法工作，拒不履行行政处罚决定的"]⟩
theorem rule_fadb820f5d6d_53 (e : Evidence) :
    review check_fadb820f5d6d_53 1 e = positive check_fadb820f5d6d_53.mode ↔
    e.scope check_fadb820f5d6d_53.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fadb820f5d6d_53 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fadb820f5d6d_53 1 e
set_option maxRecDepth 4096 in
example : tests check_fadb820f5d6d_53 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fadb820f5d6d_53 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
