import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第十九条（节选）　行政首长负责制的主要内容：（一）贯彻实施有关防洪法律、法规；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_752bd0e5a611_19 : Rule :=
  ⟨"行政首长负责制的主要内容", .includeItem, ["贯彻实施有关防洪法律、法规"]⟩
theorem rule_752bd0e5a611_19 (e : Evidence) :
    review check_752bd0e5a611_19 1 e = positive check_752bd0e5a611_19.mode ↔
    e.scope check_752bd0e5a611_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_752bd0e5a611_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_752bd0e5a611_19 1 e
set_option maxRecDepth 4096 in
example : tests check_752bd0e5a611_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_752bd0e5a611_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第三十四条（节选）　防洪专项经费主要用于下列事项：（一）防洪工程设施建设、维护和修复；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_752bd0e5a611_34 : Rule :=
  ⟨"防洪专项经费主要用于下列事项", .includeItem, ["防洪工程设施建设、维护和修复"]⟩
theorem rule_752bd0e5a611_34 (e : Evidence) :
    review check_752bd0e5a611_34 1 e = positive check_752bd0e5a611_34.mode ↔
    e.scope check_752bd0e5a611_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_752bd0e5a611_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_752bd0e5a611_34 1 e
set_option maxRecDepth 4096 in
example : tests check_752bd0e5a611_34 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_752bd0e5a611_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第三十六条（节选）　地震灾区人民政府抗震救灾指挥机构除依法采取有关紧急措施外，还可以采取下列措施：（一）公告震情、灾情以及抗震救灾动态信息；
列举首项与共同条件之按项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_314815dd714e_36 : Rule :=
  ⟨"地震灾区人民政府抗震救灾指挥机构除依法采取有关紧急措施外，还可以采取下列措施：", .option, ["公告震情、灾情以及抗震救灾动态信息；"]⟩
theorem rule_314815dd714e_36 (e : Evidence) :
    review check_314815dd714e_36 1 e = positive check_314815dd714e_36.mode ↔
    e.scope check_314815dd714e_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_314815dd714e_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_314815dd714e_36 1 e
set_option maxRecDepth 4096 in
example : tests check_314815dd714e_36 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_314815dd714e_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第四十四条（节选）　地震工作主管部门对下列防震减灾工作进行监督检查：（一）地震监测设施建设与地震观测环境保护；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_314815dd714e_44 : Rule :=
  ⟨"地震工作主管部门对下列防震减灾工作进行监督检查", .includeItem, ["地震监测设施建设与地震观测环境保护"]⟩
theorem rule_314815dd714e_44 (e : Evidence) :
    review check_314815dd714e_44 1 e = positive check_314815dd714e_44.mode ↔
    e.scope check_314815dd714e_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_314815dd714e_44 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_314815dd714e_44 1 e
set_option maxRecDepth 4096 in
example : tests check_314815dd714e_44 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_314815dd714e_44 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
