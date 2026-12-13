import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第十一条（节选）　被收取的单位或个人有权拒付：（一）超越规定权限，擅自增加收费项目的；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bc76a49b776c_11 : Rule :=
  ⟨"被收取的单位或个人有权拒付", .includeItem, ["超越规定权限，擅自增加收费项目的"]⟩
theorem rule_bc76a49b776c_11 (e : Evidence) :
    review check_bc76a49b776c_11 1 e = positive check_bc76a49b776c_11.mode ↔
    e.scope check_bc76a49b776c_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc76a49b776c_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bc76a49b776c_11 1 e
set_option maxRecDepth 4096 in
example : tests check_bc76a49b776c_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bc76a49b776c_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第二十六条（节选）　见义勇为基金主要用途：（一）表彰奖励、慰问见义勇为人员；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3fee857051a3_26 : Rule :=
  ⟨"见义勇为基金主要用途", .includeItem, ["表彰奖励、慰问见义勇为人员"]⟩
theorem rule_3fee857051a3_26 (e : Evidence) :
    review check_3fee857051a3_26 1 e = positive check_3fee857051a3_26.mode ↔
    e.scope check_3fee857051a3_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3fee857051a3_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3fee857051a3_26 1 e
set_option maxRecDepth 4096 in
example : tests check_3fee857051a3_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3fee857051a3_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
