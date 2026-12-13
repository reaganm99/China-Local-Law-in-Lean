import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第三十九条（节选）　任何组织和个人有权举报有关失业保险费征缴的违法行为。
并列主体的权利行使
-/
def check_fe251720b6fc_39 : Rule :=
  ⟨"任何组织和个人", [.organization, .individual], .right, "举报有关失业保险费征缴的违法行为"⟩
theorem rule_fe251720b6fc_39 (e : Evidence) :
    assess check_fe251720b6fc_39 e = judge check_fe251720b6fc_39.mode .yes ↔ e.applied check_fe251720b6fc_39.context = .yes ∧
      (∃ c ∈ check_fe251720b6fc_39.categories, e.identity c = .yes) ∧ e.observed check_fe251720b6fc_39.action = .yes :=
  observed_iff check_fe251720b6fc_39 e
example : tests check_fe251720b6fc_39 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第二十九条（节选）　未经省文物管理机构批准，任何单位或个人不得从事文物的购销活动。
并列主体的禁止行为
-/
def check_68dcd8146f67_29 : Rule :=
  ⟨"未经省文物管理机构批准，任何单位或个人", [.unit, .individual], .ban, "从事文物的购销活动"⟩
theorem rule_68dcd8146f67_29 (e : Evidence) :
    assess check_68dcd8146f67_29 e = judge check_68dcd8146f67_29.mode .yes ↔ e.applied check_68dcd8146f67_29.context = .yes ∧
      (∃ c ∈ check_68dcd8146f67_29.categories, e.identity c = .yes) ∧ e.observed check_68dcd8146f67_29.action = .yes :=
  observed_iff check_68dcd8146f67_29 e
example : tests check_68dcd8146f67_29 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
