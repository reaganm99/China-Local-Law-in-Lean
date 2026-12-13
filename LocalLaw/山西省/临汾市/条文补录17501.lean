import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第三十三条（节选）　机动车和非道路移动机械排气污染的相关行政管理部门应当按照下列规定，履行监督管理职责：（一）生态环境主管部门可以在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染排放状况、排放控制系统运行情况进行监督抽测，在不影响正常通行的情况下，可以通过遥感监测等技术手段对在道路上行驶的机动车的大气污染物排放状况进行监督抽测，公安机关交通管理部门应当予以配合；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d442be7e0010_33 : Rule :=
  ⟨"机动车和非道路移动机械排气污染的相关行政管理部门应当按照下列规定，履行监督管理职责", .includeItem, ["生态环境主管部门可以在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染排放状况、排放控制系统运行情况进行监督抽测，在不影响正常通行的情况下，可以通过遥感监测等技术手段对在道路上行驶的机动车的大气污染物排放状况进行监督抽测，公安机关交通管理部门应当予以配合"]⟩
theorem rule_d442be7e0010_33 (e : Evidence) :
    review check_d442be7e0010_33 1 e = positive check_d442be7e0010_33.mode ↔
    e.scope check_d442be7e0010_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d442be7e0010_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d442be7e0010_33 1 e
set_option maxRecDepth 4096 in
example : tests check_d442be7e0010_33 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d442be7e0010_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第十二条（节选）　公民应当自觉遵守下列公共环境文明行为规范：（一）不乱扔杂物，不随地吐痰、便溺；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f2d790909ac1_12 : Rule :=
  ⟨"公民应当自觉遵守下列公共环境文明行为规范", .duty, ["不乱扔杂物，不随地吐痰、便溺"]⟩
theorem rule_f2d790909ac1_12 (e : Evidence) :
    review check_f2d790909ac1_12 1 e = positive check_f2d790909ac1_12.mode ↔
    e.scope check_f2d790909ac1_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f2d790909ac1_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f2d790909ac1_12 1 e
set_option maxRecDepth 4096 in
example : tests check_f2d790909ac1_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f2d790909ac1_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
