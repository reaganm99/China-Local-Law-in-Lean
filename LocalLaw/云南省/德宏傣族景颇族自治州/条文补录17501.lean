import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第十条（节选）　鼓励和支持下列文明行为：（一）实施与自身能力相适应的见义勇为行为；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_26adc26992a1_10 : Rule :=
  ⟨"鼓励和支持下列文明行为", .support, ["实施与自身能力相适应的见义勇为行为"]⟩
theorem rule_26adc26992a1_10 (e : Evidence) :
    review check_26adc26992a1_10 1 e = positive check_26adc26992a1_10.mode ↔
    e.scope check_26adc26992a1_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_26adc26992a1_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_26adc26992a1_10 1 e
set_option maxRecDepth 4096 in
example : tests check_26adc26992a1_10 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_26adc26992a1_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第十七条（节选）　县级以上有关部门应当按照职责分工，做好以下文明行为促进工作：（一）公安机关、交通运输主管部门等应当加强交通管理和文明出行宣传，及时制止交通不文明行为；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_26adc26992a1_17 : Rule :=
  ⟨"县级以上有关部门应当按照职责分工，做好以下文明行为促进工作", .duty, ["公安机关、交通运输主管部门等应当加强交通管理和文明出行宣传，及时制止交通不文明行为"]⟩
theorem rule_26adc26992a1_17 (e : Evidence) :
    review check_26adc26992a1_17 1 e = positive check_26adc26992a1_17.mode ↔
    e.scope check_26adc26992a1_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_26adc26992a1_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_26adc26992a1_17 1 e
set_option maxRecDepth 4096 in
example : tests check_26adc26992a1_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_26adc26992a1_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第二十五条（节选）　在社区生活秩序方面，重点治理下列不文明行为：（一）在楼道等公共区域堆放杂物；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_26adc26992a1_25 : Rule :=
  ⟨"在社区生活秩序方面，重点治理下列不文明行为", .includeItem, ["在楼道等公共区域堆放杂物"]⟩
theorem rule_26adc26992a1_25 (e : Evidence) :
    review check_26adc26992a1_25 1 e = positive check_26adc26992a1_25.mode ↔
    e.scope check_26adc26992a1_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_26adc26992a1_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_26adc26992a1_25 1 e
set_option maxRecDepth 4096 in
example : tests check_26adc26992a1_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_26adc26992a1_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
