import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第六条（节选）　任何单位和个人有权对违反本办法规定的行为，向产品质量技术监督部门或者其他有关部门检举。
并列主体的权利行使
-/
def check_cc2341f87d88_6 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "对违反本办法规定的行为，向产品质量技术监督部门或者其他有关部门检举"⟩
theorem rule_cc2341f87d88_6 (e : Evidence) :
    assess check_cc2341f87d88_6 e = judge check_cc2341f87d88_6.mode .yes ↔ e.applied check_cc2341f87d88_6.context = .yes ∧
      (∃ c ∈ check_cc2341f87d88_6.categories, e.identity c = .yes) ∧ e.observed check_cc2341f87d88_6.action = .yes :=
  observed_iff check_cc2341f87d88_6 e
example : tests check_cc2341f87d88_6 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第四十二条（节选）　任何单位和个人都有权对招标投标活动中的违法行为进行检举和控告。
并列主体的权利行使
-/
def check_6abcebca8cd5_42 : Rule :=
  ⟨"任何单位和个人都", [.unit, .individual], .right, "对招标投标活动中的违法行为进行检举和控告"⟩
theorem rule_6abcebca8cd5_42 (e : Evidence) :
    assess check_6abcebca8cd5_42 e = judge check_6abcebca8cd5_42.mode .yes ↔ e.applied check_6abcebca8cd5_42.context = .yes ∧
      (∃ c ∈ check_6abcebca8cd5_42.categories, e.identity c = .yes) ∧ e.observed check_6abcebca8cd5_42.action = .yes :=
  observed_iff check_6abcebca8cd5_42 e
example : tests check_6abcebca8cd5_42 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
