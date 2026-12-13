import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第三十六条（节选）　有下列情形之一的农产品，不得销售：（一）含有国家禁止使用的农药、兽药或者其他化合物；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_06422e514f3a_36 : Rule :=
  ⟨"有下列情形之一的农产品，不得销售", .includeItem, ["含有国家禁止使用的农药、兽药或者其他化合物"]⟩
theorem rule_06422e514f3a_36 (e : Evidence) :
    review check_06422e514f3a_36 1 e = positive check_06422e514f3a_36.mode ↔
    e.scope check_06422e514f3a_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_06422e514f3a_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_06422e514f3a_36 1 e
set_option maxRecDepth 4096 in
example : tests check_06422e514f3a_36 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_06422e514f3a_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第四条（节选）　县级以上人民政府应当对红十字会给予支持和资助：（一）将红十字事业纳入国民经济和社会发展规划;
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e27477af83f1_4 : Rule :=
  ⟨"县级以上人民政府应当对红十字会给予支持和资助", .includeItem, ["将红十字事业纳入国民经济和社会发展规划"]⟩
theorem rule_e27477af83f1_4 (e : Evidence) :
    review check_e27477af83f1_4 1 e = positive check_e27477af83f1_4.mode ↔
    e.scope check_e27477af83f1_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e27477af83f1_4 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e27477af83f1_4 1 e
set_option maxRecDepth 4096 in
example : tests check_e27477af83f1_4 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e27477af83f1_4 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第十四条（节选）　举行集会、游行、示威，应在主管机关许可的范围内和平进行，并遵守下列规定：（一）不得拦截车辆、堵塞交通、破坏交通工具和交通设施；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a9b58b671801_14 : Rule :=
  ⟨"举行集会、游行、示威，应在主管机关许可的范围内和平进行，并遵守下列规定", .includeItem, ["不得拦截车辆、堵塞交通、破坏交通工具和交通设施"]⟩
theorem rule_a9b58b671801_14 (e : Evidence) :
    review check_a9b58b671801_14 1 e = positive check_a9b58b671801_14.mode ↔
    e.scope check_a9b58b671801_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a9b58b671801_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a9b58b671801_14 1 e
set_option maxRecDepth 4096 in
example : tests check_a9b58b671801_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a9b58b671801_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第三十八条（节选）　自治区人民政府应当根据需要安排专项资金用于非物质文化遗产的保护、保存：（一）非物质文化遗产的调查与研究；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a37e4e8b3cfc_38 : Rule :=
  ⟨"自治区人民政府应当根据需要安排专项资金用于非物质文化遗产的保护、保存", .duty, ["非物质文化遗产的调查与研究"]⟩
theorem rule_a37e4e8b3cfc_38 (e : Evidence) :
    review check_a37e4e8b3cfc_38 1 e = positive check_a37e4e8b3cfc_38.mode ↔
    e.scope check_a37e4e8b3cfc_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a37e4e8b3cfc_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a37e4e8b3cfc_38 1 e
set_option maxRecDepth 4096 in
example : tests check_a37e4e8b3cfc_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a37e4e8b3cfc_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
