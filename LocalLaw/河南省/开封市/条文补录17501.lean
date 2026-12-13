import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第三十二条（节选）　申请砍伐、移植城市绿化树木，应当具备下列条件之一：（一）建设工程施工所必需的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_025ff1eca78b_32 : Rule :=
  ⟨"申请砍伐、移植城市绿化树木，应当具备下列条件之一", .includeItem, ["建设工程施工所必需的"]⟩
theorem rule_025ff1eca78b_32 (e : Evidence) :
    review check_025ff1eca78b_32 1 e = positive check_025ff1eca78b_32.mode ↔
    e.scope check_025ff1eca78b_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_025ff1eca78b_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_025ff1eca78b_32 1 e
set_option maxRecDepth 4096 in
example : tests check_025ff1eca78b_32 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_025ff1eca78b_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第七条（节选）　公民应当维护公共秩序，自觉遵守下列规定：（一）遇到突发事件，服从现场指挥和应急处置要求，配合疏导、疏散工作，不聚集围观；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5f2e532f03ce_7 : Rule :=
  ⟨"公民应当维护公共秩序，自觉遵守下列规定", .duty, ["遇到突发事件，服从现场指挥和应急处置要求，配合疏导、疏散工作，不聚集围观"]⟩
theorem rule_5f2e532f03ce_7 (e : Evidence) :
    review check_5f2e532f03ce_7 1 e = positive check_5f2e532f03ce_7.mode ↔
    e.scope check_5f2e532f03ce_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f2e532f03ce_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5f2e532f03ce_7 1 e
set_option maxRecDepth 4096 in
example : tests check_5f2e532f03ce_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5f2e532f03ce_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第十二条（节选）　公民应当文明饲养宠物，自觉遵守下列规定：（一）不违反规定饲养烈性犬、大型犬或者其他具有危险性的宠物；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5f2e532f03ce_12 : Rule :=
  ⟨"公民应当文明饲养宠物，自觉遵守下列规定", .includeItem, ["不违反规定饲养烈性犬、大型犬或者其他具有危险性的宠物"]⟩
theorem rule_5f2e532f03ce_12 (e : Evidence) :
    review check_5f2e532f03ce_12 1 e = positive check_5f2e532f03ce_12.mode ↔
    e.scope check_5f2e532f03ce_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f2e532f03ce_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5f2e532f03ce_12 1 e
set_option maxRecDepth 4096 in
example : tests check_5f2e532f03ce_12 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5f2e532f03ce_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第十六条（节选）　维护旅游文明，自觉遵守下列规定：（一）旅游景区应当保持环境卫生整洁，配备停车场、厕所、无障碍设施、母婴设施、医疗救助设施等公共服务设施，提供文明指引、安全保障、紧急救助等服务；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5f2e532f03ce_16 : Rule :=
  ⟨"维护旅游文明，自觉遵守下列规定", .standard, ["旅游景区应当保持环境卫生整洁，配备停车场、厕所、无障碍设施、母婴设施、医疗救助设施等公共服务设施，提供文明指引、安全保障、紧急救助等服务"]⟩
theorem rule_5f2e532f03ce_16 (e : Evidence) :
    review check_5f2e532f03ce_16 1 e = positive check_5f2e532f03ce_16.mode ↔
    e.scope check_5f2e532f03ce_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f2e532f03ce_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5f2e532f03ce_16 1 e
set_option maxRecDepth 4096 in
example : tests check_5f2e532f03ce_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5f2e532f03ce_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第十九条（节选）　倡导下列弘扬社会正气的行为：（一）见义勇为，积极参与抢险救灾、救死扶伤，紧急救助；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5f2e532f03ce_19 : Rule :=
  ⟨"倡导下列弘扬社会正气的行为", .support, ["见义勇为，积极参与抢险救灾、救死扶伤，紧急救助"]⟩
theorem rule_5f2e532f03ce_19 (e : Evidence) :
    review check_5f2e532f03ce_19 1 e = positive check_5f2e532f03ce_19.mode ↔
    e.scope check_5f2e532f03ce_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f2e532f03ce_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5f2e532f03ce_19 1 e
set_option maxRecDepth 4096 in
example : tests check_5f2e532f03ce_19 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5f2e532f03ce_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
