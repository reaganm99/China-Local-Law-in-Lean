import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第九条（节选）　公民应当维护公共秩序，遵守下列规定：（一）在公共场所注重自身形象，举止文明、着装得体，不过度暴露身体，不大声喧哗；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_87b01219eacf_9 : Rule :=
  ⟨"公民应当维护公共秩序，遵守下列规定", .duty, ["在公共场所注重自身形象，举止文明、着装得体，不过度暴露身体，不大声喧哗"]⟩
theorem rule_87b01219eacf_9 (e : Evidence) :
    review check_87b01219eacf_9 1 e = positive check_87b01219eacf_9.mode ↔
    e.scope check_87b01219eacf_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_87b01219eacf_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_87b01219eacf_9 1 e
set_option maxRecDepth 4096 in
example : tests check_87b01219eacf_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_87b01219eacf_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第十三条（节选）　在河道管理范围内从事下列活动，必须报经水行政主管部门批准，涉及其他部门的，按照有关规定审批：（一）挖采沙石、取土、淘金的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7bc2d5dfc859_13 : Rule :=
  ⟨"在河道管理范围内从事下列活动，必须报经水行政主管部门批准，涉及其他部门的，按照有关规定审批", .includeItem, ["挖采沙石、取土、淘金的"]⟩
theorem rule_7bc2d5dfc859_13 (e : Evidence) :
    review check_7bc2d5dfc859_13 1 e = positive check_7bc2d5dfc859_13.mode ↔
    e.scope check_7bc2d5dfc859_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7bc2d5dfc859_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7bc2d5dfc859_13 1 e
set_option maxRecDepth 4096 in
example : tests check_7bc2d5dfc859_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7bc2d5dfc859_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
