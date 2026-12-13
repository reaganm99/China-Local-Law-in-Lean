import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第八十五条（节选）　本条例第八十三条所称不能拆除的违法建设是指:（一）拆除违法建设对公共利益造成重大损害的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_be7bfb6ca5d0_85 : Rule :=
  ⟨"本条例第八十三条所称不能拆除的违法建设是指:", .includeItem, ["拆除违法建设对公共利益造成重大损害的；"]⟩
theorem rule_be7bfb6ca5d0_85 (e : Evidence) :
    review check_be7bfb6ca5d0_85 1 e = positive check_be7bfb6ca5d0_85.mode ↔
    e.scope check_be7bfb6ca5d0_85.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_be7bfb6ca5d0_85 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_be7bfb6ca5d0_85 1 e
set_option maxRecDepth 4096 in
example : tests check_be7bfb6ca5d0_85 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_be7bfb6ca5d0_85 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第二十八条（节选）　城市园林绿化养护管理实行分工负责制：（一）公园绿地、广场用地由城市园林绿化主管部门或者有关单位负责；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_11d468cecb90_28 : Rule :=
  ⟨"城市园林绿化养护管理实行分工负责制：", .includeItem, ["公园绿地、广场用地由城市园林绿化主管部门或者有关单位负责；"]⟩
theorem rule_11d468cecb90_28 (e : Evidence) :
    review check_11d468cecb90_28 1 e = positive check_11d468cecb90_28.mode ↔
    e.scope check_11d468cecb90_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_11d468cecb90_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_11d468cecb90_28 1 e
set_option maxRecDepth 4096 in
example : tests check_11d468cecb90_28 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_11d468cecb90_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第十九条（节选）　企业事业单位和其他生产经营者，有下列行为之一，造成或者可能造成严重污染的，或者有关证据可能灭失或者被隐匿的，生态环境主管部门和其他负有环境监督管理职责的部门可以依法对有关场所、船舶、设施、设备、工具、物品进行查封、扣押：（一）在高污染燃料禁燃区燃用高污染燃料的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_01c5111672d9_19 : Rule :=
  ⟨"企业事业单位和其他生产经营者，有下列行为之一，造成或者可能造成严重污染的，或者有关证据可能灭失或者被隐匿的，生态环境主管部门和其他负有环境监督管理职责的部门可以依法对有关场所、船舶、设施、设备、工具、物品进行查封、扣押：", .includeItem, ["在高污染燃料禁燃区燃用高污染燃料的；"]⟩
theorem rule_01c5111672d9_19 (e : Evidence) :
    review check_01c5111672d9_19 1 e = positive check_01c5111672d9_19.mode ↔
    e.scope check_01c5111672d9_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_01c5111672d9_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_01c5111672d9_19 1 e
set_option maxRecDepth 4096 in
example : tests check_01c5111672d9_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_01c5111672d9_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第七条（节选）　但是，下列情形除外：（一）犯罪证据不足的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c9128369c006_7 : Rule :=
  ⟨"但是，下列情形除外：", .includeItem, ["犯罪证据不足的；"]⟩
theorem rule_c9128369c006_7 (e : Evidence) :
    review check_c9128369c006_7 1 e = positive check_c9128369c006_7.mode ↔
    e.scope check_c9128369c006_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c9128369c006_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c9128369c006_7 1 e
set_option maxRecDepth 4096 in
example : tests check_c9128369c006_7 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c9128369c006_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第十九条（节选）　当事人可以依法通过下列途径化解矛盾纠纷：（一）和解；
列举首项与共同条件之按项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1200e13e8daf_19 : Rule :=
  ⟨"当事人可以依法通过下列途径化解矛盾纠纷：", .option, ["和解；"]⟩
theorem rule_1200e13e8daf_19 (e : Evidence) :
    review check_1200e13e8daf_19 1 e = positive check_1200e13e8daf_19.mode ↔
    e.scope check_1200e13e8daf_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1200e13e8daf_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1200e13e8daf_19 1 e
set_option maxRecDepth 4096 in
example : tests check_1200e13e8daf_19 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1200e13e8daf_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
