import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第五十六条（节选）　任何单位和个人对违反本条例的行为，均有权向政府有关部门和市、县（市、区）总工会举报。
并列主体的权利行使
-/
def check_441b8cf717e2_56 : Rule :=
  ⟨"任何单位和个人对违反本条例的行为，均", [.unit, .individual], .right, "向政府有关部门和市、县（市、区）总工会举报"⟩
theorem rule_441b8cf717e2_56 (e : Evidence) :
    assess check_441b8cf717e2_56 e = judge check_441b8cf717e2_56.mode .yes ↔ e.applied check_441b8cf717e2_56.context = .yes ∧
      (∃ c ∈ check_441b8cf717e2_56.categories, e.identity c = .yes) ∧ e.observed check_441b8cf717e2_56.action = .yes :=
  observed_iff check_441b8cf717e2_56 e
example : tests check_441b8cf717e2_56 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
