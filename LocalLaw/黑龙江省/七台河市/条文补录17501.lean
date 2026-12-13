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
第十二条（节选）　鼓励倡导下列体现社会主义核心价值观，弘扬社会正气的文明行为：(一)见义勇为，参加抢险救灾救人，依法制止违法犯罪行为；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eeaafe91fb3f_12 : Rule :=
  ⟨"鼓励倡导下列体现社会主义核心价值观，弘扬社会正气的文明行为", .support, ["见义勇为，参加抢险救灾救人，依法制止违法犯罪行为"]⟩
theorem rule_eeaafe91fb3f_12 (e : Evidence) :
    review check_eeaafe91fb3f_12 1 e = positive check_eeaafe91fb3f_12.mode ↔
    e.scope check_eeaafe91fb3f_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eeaafe91fb3f_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eeaafe91fb3f_12 1 e
set_option maxRecDepth 4096 in
example : tests check_eeaafe91fb3f_12 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eeaafe91fb3f_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第十七条（节选）　在维护社区和谐方面，应当遵守下列文明行为：(一)不占用公用设施、公共区域；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eeaafe91fb3f_17 : Rule :=
  ⟨"在维护社区和谐方面，应当遵守下列文明行为", .duty, ["不占用公用设施、公共区域"]⟩
theorem rule_eeaafe91fb3f_17 (e : Evidence) :
    review check_eeaafe91fb3f_17 1 e = positive check_eeaafe91fb3f_17.mode ↔
    e.scope check_eeaafe91fb3f_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eeaafe91fb3f_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eeaafe91fb3f_17 1 e
set_option maxRecDepth 4096 in
example : tests check_eeaafe91fb3f_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eeaafe91fb3f_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第二十七条（节选）　在社区生活方面，禁止下列不文明行为：(一)从建筑物中抛掷物品；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eeaafe91fb3f_27 : Rule :=
  ⟨"在社区生活方面，禁止下列不文明行为", .ban, ["从建筑物中抛掷物品"]⟩
theorem rule_eeaafe91fb3f_27 (e : Evidence) :
    review check_eeaafe91fb3f_27 1 e = positive check_eeaafe91fb3f_27.mode ↔
    e.scope check_eeaafe91fb3f_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eeaafe91fb3f_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eeaafe91fb3f_27 1 e
set_option maxRecDepth 4096 in
example : tests check_eeaafe91fb3f_27 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eeaafe91fb3f_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
