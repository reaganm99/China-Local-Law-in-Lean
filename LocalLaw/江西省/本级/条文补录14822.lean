import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第二十二条（节选）　任何单位和个人对违反《会计法》、本办法和会计制度规定的行为，有权向财政部门或者其他有关部门检举。
并列主体的权利行使
-/
def check_306f0468118d_22 : Rule :=
  ⟨"任何单位和个人对违反《会计法》、本办法和会计制度规定的行为，", [.unit, .individual], .right, "向财政部门或者其他有关部门检举"⟩
theorem rule_306f0468118d_22 (e : Evidence) :
    assess check_306f0468118d_22 e = judge check_306f0468118d_22.mode .yes ↔ e.applied check_306f0468118d_22.context = .yes ∧
      (∃ c ∈ check_306f0468118d_22.categories, e.identity c = .yes) ∧ e.observed check_306f0468118d_22.action = .yes :=
  observed_iff check_306f0468118d_22 e
example : tests check_306f0468118d_22 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
