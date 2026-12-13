import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第二十四条（节选）　乡、镇人民代表大会主席团的职责是：（一）保证宪法、法律、法规、规章和上级人民代表大会及其常务委员会的决议、决定在本行政区域内的遵守和执行，有计划地组织代表对法律、法规实施情况进行检查；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2cc02d9c2927_24 : Rule :=
  ⟨"乡、镇人民代表大会主席团的职责是", .includeItem, ["保证宪法、法律、法规、规章和上级人民代表大会及其常务委员会的决议、决定在本行政区域内的遵守和执行，有计划地组织代表对法律、法规实施情况进行检查"]⟩
theorem rule_2cc02d9c2927_24 (e : Evidence) :
    review check_2cc02d9c2927_24 1 e = positive check_2cc02d9c2927_24.mode ↔
    e.scope check_2cc02d9c2927_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2cc02d9c2927_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2cc02d9c2927_24 1 e
set_option maxRecDepth 4096 in
example : tests check_2cc02d9c2927_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2cc02d9c2927_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第三条（节选）　本条例所称地名包括：（一）设区的市、县（市、区）、乡（镇）行政区划名称；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0397479e945d_3 : Rule :=
  ⟨"本条例所称地名包括", .includeItem, ["设区的市、县（市、区）、乡（镇）行政区划名称"]⟩
theorem rule_0397479e945d_3 (e : Evidence) :
    review check_0397479e945d_3 1 e = positive check_0397479e945d_3.mode ↔
    e.scope check_0397479e945d_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0397479e945d_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0397479e945d_3 1 e
set_option maxRecDepth 4096 in
example : tests check_0397479e945d_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0397479e945d_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第二十条（节选）　下列范围内应当使用标准地名：（一）涉外协定、文件；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0397479e945d_20 : Rule :=
  ⟨"下列范围内应当使用标准地名", .includeItem, ["涉外协定、文件"]⟩
theorem rule_0397479e945d_20 (e : Evidence) :
    review check_0397479e945d_20 1 e = positive check_0397479e945d_20.mode ↔
    e.scope check_0397479e945d_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0397479e945d_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0397479e945d_20 1 e
set_option maxRecDepth 4096 in
example : tests check_0397479e945d_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0397479e945d_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
