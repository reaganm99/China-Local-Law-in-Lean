import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第二十九条（节选）　樟江流域禁止下列行为：（一）污染、侵占、填埋地下水出露泉点；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8afa5423811a_29 : Rule :=
  ⟨"樟江流域禁止下列行为", .ban, ["污染、侵占、填埋地下水出露泉点"]⟩
theorem rule_8afa5423811a_29 (e : Evidence) :
    review check_8afa5423811a_29 1 e = positive check_8afa5423811a_29.mode ↔
    e.scope check_8afa5423811a_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8afa5423811a_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8afa5423811a_29 1 e
set_option maxRecDepth 4096 in
example : tests check_8afa5423811a_29 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8afa5423811a_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第二十条（节选）　在涟江流域河道管理范围内进行下列活动，应当报经县级人民政府水行政主管部门批准；涉及其他部门的，由县级人民政府水行政主管部门会同有关部门批准：（一）取土、淘金；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_045539edf29e_20 : Rule :=
  ⟨"在涟江流域河道管理范围内进行下列活动，应当报经县级人民政府水行政主管部门批准；涉及其他部门的，由县级人民政府水行政主管部门会同有关部门批准", .duty, ["取土、淘金"]⟩
theorem rule_045539edf29e_20 (e : Evidence) :
    review check_045539edf29e_20 1 e = positive check_045539edf29e_20.mode ↔
    e.scope check_045539edf29e_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_045539edf29e_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_045539edf29e_20 1 e
set_option maxRecDepth 4096 in
example : tests check_045539edf29e_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_045539edf29e_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
