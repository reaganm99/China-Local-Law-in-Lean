import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第九条（节选）　任何组织和个人有权对违反本条例规定的行为向农业行政主管部门或其他有关部门举报。
并列主体的权利行使
-/
def check_903d833d992e_9 : Rule :=
  ⟨"任何组织和个人", [.organization, .individual], .right, "对违反本条例规定的行为向农业行政主管部门或其他有关部门举报"⟩
theorem rule_903d833d992e_9 (e : Evidence) :
    assess check_903d833d992e_9 e = judge check_903d833d992e_9.mode .yes ↔ e.applied check_903d833d992e_9.context = .yes ∧
      (∃ c ∈ check_903d833d992e_9.categories, e.identity c = .yes) ∧ e.observed check_903d833d992e_9.action = .yes :=
  observed_iff check_903d833d992e_9 e
example : tests check_903d833d992e_9 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第三十五条（节选）　任何单位和个人不得在禁采区、禁采期进行河道采砂活动。
并列主体的禁止行为
-/
def check_f772148ff8c2_35 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "在禁采区、禁采期进行河道采砂活动"⟩
theorem rule_f772148ff8c2_35 (e : Evidence) :
    assess check_f772148ff8c2_35 e = judge check_f772148ff8c2_35.mode .yes ↔ e.applied check_f772148ff8c2_35.context = .yes ∧
      (∃ c ∈ check_f772148ff8c2_35.categories, e.identity c = .yes) ∧ e.observed check_f772148ff8c2_35.action = .yes :=
  observed_iff check_f772148ff8c2_35 e
example : tests check_f772148ff8c2_35 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
