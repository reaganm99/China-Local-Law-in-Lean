import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第十七条（节选）　在维护医疗秩序方面，自觉遵守下列文明行为规范：（一）遵守医疗机构有关就诊、治疗、检查的规定，听从工作人员指引，配合开展诊疗活动，保持诊疗场所的整洁和安静；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e609d94b809c_17 : Rule :=
  ⟨"在维护医疗秩序方面，自觉遵守下列文明行为规范", .standard, ["遵守医疗机构有关就诊、治疗、检查的规定，听从工作人员指引，配合开展诊疗活动，保持诊疗场所的整洁和安静"]⟩
theorem rule_e609d94b809c_17 (e : Evidence) :
    review check_e609d94b809c_17 1 e = positive check_e609d94b809c_17.mode ↔
    e.scope check_e609d94b809c_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e609d94b809c_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e609d94b809c_17 1 e
set_option maxRecDepth 4096 in
example : tests check_e609d94b809c_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e609d94b809c_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第十八条（节选）　在维护网络文明方面，自觉遵守下列文明行为规范：（一）文明互动，理性表达；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e609d94b809c_18 : Rule :=
  ⟨"在维护网络文明方面，自觉遵守下列文明行为规范", .standard, ["文明互动，理性表达"]⟩
theorem rule_e609d94b809c_18 (e : Evidence) :
    review check_e609d94b809c_18 1 e = positive check_e609d94b809c_18.mode ↔
    e.scope check_e609d94b809c_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e609d94b809c_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e609d94b809c_18 1 e
set_option maxRecDepth 4096 in
example : tests check_e609d94b809c_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e609d94b809c_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第二十一条（节选）　在弘扬社会正气、参与社会公益方面，鼓励和支持下列文明行为：（一）参加抢险救灾、依法制止违法犯罪等见义勇为行为；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e609d94b809c_21 : Rule :=
  ⟨"在弘扬社会正气、参与社会公益方面，鼓励和支持下列文明行为", .support, ["参加抢险救灾、依法制止违法犯罪等见义勇为行为"]⟩
theorem rule_e609d94b809c_21 (e : Evidence) :
    review check_e609d94b809c_21 1 e = positive check_e609d94b809c_21.mode ↔
    e.scope check_e609d94b809c_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e609d94b809c_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e609d94b809c_21 1 e
set_option maxRecDepth 4096 in
example : tests check_e609d94b809c_21 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e609d94b809c_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
