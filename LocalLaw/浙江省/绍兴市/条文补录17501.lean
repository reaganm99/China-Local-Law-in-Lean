import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第二十六条（节选）　运营单位应当为乘客提供良好乘车环境，履行下列义务：（一）保持车站和车厢环境整洁、卫生，落实卫生管理措施；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1cd8e404c84f_26 : Rule :=
  ⟨"运营单位应当为乘客提供良好乘车环境，履行下列义务", .duty, ["保持车站和车厢环境整洁、卫生，落实卫生管理措施"]⟩
theorem rule_1cd8e404c84f_26 (e : Evidence) :
    review check_1cd8e404c84f_26 1 e = positive check_1cd8e404c84f_26.mode ↔
    e.scope check_1cd8e404c84f_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1cd8e404c84f_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1cd8e404c84f_26 1 e
set_option maxRecDepth 4096 in
example : tests check_1cd8e404c84f_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1cd8e404c84f_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第五十一条（节选）　县（市、区）住房和城乡建设行政主管部门应当按照首期交存的物业维修资金总额百分之五的标准设立应急备用金，用于下列紧急情况：（一）电梯故障无法正常运行的；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c234ef54cf3c_51 : Rule :=
  ⟨"县（市、区）住房和城乡建设行政主管部门应当按照首期交存的物业维修资金总额百分之五的标准设立应急备用金，用于下列紧急情况", .duty, ["电梯故障无法正常运行的"]⟩
theorem rule_c234ef54cf3c_51 (e : Evidence) :
    review check_c234ef54cf3c_51 1 e = positive check_c234ef54cf3c_51.mode ↔
    e.scope check_c234ef54cf3c_51.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c234ef54cf3c_51 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c234ef54cf3c_51 1 e
set_option maxRecDepth 4096 in
example : tests check_c234ef54cf3c_51 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c234ef54cf3c_51 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
