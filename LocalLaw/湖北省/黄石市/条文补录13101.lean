import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第二十八条（节选）　任何单位或者个人有权劝阻、制止危害或者损坏海绵城市设施的行为，并向有关部门举报。
并列主体的权利行使
-/
def check_1dc2b558c1ff_28 : Rule :=
  ⟨"任何单位或者个人", [.unit, .individual], .right, "劝阻、制止危害或者损坏海绵城市设施的行为，并向有关部门举报"⟩
theorem rule_1dc2b558c1ff_28 (e : Evidence) :
    assess check_1dc2b558c1ff_28 e = judge check_1dc2b558c1ff_28.mode .yes ↔ e.applied check_1dc2b558c1ff_28.context = .yes ∧
      (∃ c ∈ check_1dc2b558c1ff_28.categories, e.identity c = .yes) ∧ e.observed check_1dc2b558c1ff_28.action = .yes :=
  observed_iff check_1dc2b558c1ff_28 e
example : tests check_1dc2b558c1ff_28 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
