import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第二十九条（节选）　对危害海绵设施的行为，单位和个人有权劝阻，并向有关部门投诉和举报。
并列主体的权利行使
-/
def check_b3a2da714978_29 : Rule :=
  ⟨"对危害海绵设施的行为，单位和个人", [.unit, .individual], .right, "劝阻，并向有关部门投诉和举报"⟩
theorem rule_b3a2da714978_29 (e : Evidence) :
    assess check_b3a2da714978_29 e = judge check_b3a2da714978_29.mode .yes ↔ e.applied check_b3a2da714978_29.context = .yes ∧
      (∃ c ∈ check_b3a2da714978_29.categories, e.identity c = .yes) ∧ e.observed check_b3a2da714978_29.action = .yes :=
  observed_iff check_b3a2da714978_29 e
example : tests check_b3a2da714978_29 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
