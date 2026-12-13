import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第二十八条（节选）　对于损害海绵城市设施的违法行为，任何单位和个人有权劝阻、制止，并向相关部门投诉、举报。
并列主体的权利行使
-/
def check_bc82e1c760da_28 : Rule :=
  ⟨"对于损害海绵城市设施的违法行为，任何单位和个人", [.unit, .individual], .right, "劝阻、制止，并向相关部门投诉、举报"⟩
theorem rule_bc82e1c760da_28 (e : Evidence) :
    assess check_bc82e1c760da_28 e = judge check_bc82e1c760da_28.mode .yes ↔ e.applied check_bc82e1c760da_28.context = .yes ∧
      (∃ c ∈ check_bc82e1c760da_28.categories, e.identity c = .yes) ∧ e.observed check_bc82e1c760da_28.action = .yes :=
  observed_iff check_bc82e1c760da_28 e
example : tests check_bc82e1c760da_28 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
