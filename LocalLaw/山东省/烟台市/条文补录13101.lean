import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文节选
第二十三条（节选）　任何单位和个人有权对违反本条例规定的行为，向市场监督管理部门或者其他有关部门举报。
并列主体的权利行使
-/
def check_20a4169b798d_23 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "对违反本条例规定的行为，向市场监督管理部门或者其他有关部门举报"⟩
theorem rule_20a4169b798d_23 (e : Evidence) :
    assess check_20a4169b798d_23 e = judge check_20a4169b798d_23.mode .yes ↔ e.applied check_20a4169b798d_23.context = .yes ∧
      (∃ c ∈ check_20a4169b798d_23.categories, e.identity c = .yes) ∧ e.observed check_20a4169b798d_23.action = .yes :=
  observed_iff check_20a4169b798d_23 e
example : tests check_20a4169b798d_23 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
