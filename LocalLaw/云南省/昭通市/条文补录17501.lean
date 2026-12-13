import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第十九条（节选）　市、县（市、区）人民政府应当推动和支持公民、法人和其他组织，依托村（居）民委员会，按照就近便利、安全优质、价格合理的原则，为老年人提供下列居家养老服务：（一）助餐、助浴、助洁、助医、助急、助行、助购等生活照料服务；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0acd04453aeb_19 : Rule :=
  ⟨"市、县（市、区）人民政府应当推动和支持公民、法人和其他组织，依托村（居）民委员会，按照就近便利、安全优质、价格合理的原则，为老年人提供下列居家养老服务", .includeItem, ["助餐、助浴、助洁、助医、助急、助行、助购等生活照料服务"]⟩
theorem rule_0acd04453aeb_19 (e : Evidence) :
    review check_0acd04453aeb_19 1 e = positive check_0acd04453aeb_19.mode ↔
    e.scope check_0acd04453aeb_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0acd04453aeb_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0acd04453aeb_19 1 e
set_option maxRecDepth 4096 in
example : tests check_0acd04453aeb_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0acd04453aeb_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第十六条（节选）　文明使用网络，遵守下列行为规范：（一）抵制网络谣言和不良信息，不造谣、不传谣、不信谣；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_dadf61f4a22f_16 : Rule :=
  ⟨"文明使用网络，遵守下列行为规范", .standard, ["抵制网络谣言和不良信息，不造谣、不传谣、不信谣"]⟩
theorem rule_dadf61f4a22f_16 (e : Evidence) :
    review check_dadf61f4a22f_16 1 e = positive check_dadf61f4a22f_16.mode ↔
    e.scope check_dadf61f4a22f_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dadf61f4a22f_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_dadf61f4a22f_16 1 e
set_option maxRecDepth 4096 in
example : tests check_dadf61f4a22f_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_dadf61f4a22f_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第二十二条（节选）　弘扬社会正气，倡导下列文明行为：（一）见义勇为、救死扶伤、紧急救助、互相关爱；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_dadf61f4a22f_22 : Rule :=
  ⟨"弘扬社会正气，倡导下列文明行为", .support, ["见义勇为、救死扶伤、紧急救助、互相关爱"]⟩
theorem rule_dadf61f4a22f_22 (e : Evidence) :
    review check_dadf61f4a22f_22 1 e = positive check_dadf61f4a22f_22.mode ↔
    e.scope check_dadf61f4a22f_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dadf61f4a22f_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_dadf61f4a22f_22 1 e
set_option maxRecDepth 4096 in
example : tests check_dadf61f4a22f_22 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_dadf61f4a22f_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
