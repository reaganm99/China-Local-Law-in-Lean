import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第三十九条（节选）　对违反本条例规定的行为，任何单位和个人有权进行投诉、举报。
并列主体的权利行使
-/
def check_a13915b9f595_39 : Rule :=
  ⟨"对违反本条例规定的行为，任何单位和个人", [.unit, .individual], .right, "进行投诉、举报"⟩
theorem rule_a13915b9f595_39 (e : Evidence) :
    assess check_a13915b9f595_39 e = judge check_a13915b9f595_39.mode .yes ↔ e.applied check_a13915b9f595_39.context = .yes ∧
      (∃ c ∈ check_a13915b9f595_39.categories, e.identity c = .yes) ∧ e.observed check_a13915b9f595_39.action = .yes :=
  observed_iff check_a13915b9f595_39 e
example : tests check_a13915b9f595_39 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
