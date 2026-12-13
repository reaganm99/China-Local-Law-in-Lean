import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第三条（节选）　对侵犯未成年人合法权益的行为，任何组织和个人都有权予以劝阻、制止或者向有关部门检举、控告。
并列主体的权利行使
-/
def check_e363feb4d1f9_3 : Rule :=
  ⟨"对侵犯未成年人合法权益的行为，任何组织和个人都", [.organization, .individual], .right, "予以劝阻、制止或者向有关部门检举、控告"⟩
theorem rule_e363feb4d1f9_3 (e : Evidence) :
    assess check_e363feb4d1f9_3 e = judge check_e363feb4d1f9_3.mode .yes ↔ e.applied check_e363feb4d1f9_3.context = .yes ∧
      (∃ c ∈ check_e363feb4d1f9_3.categories, e.identity c = .yes) ∧ e.observed check_e363feb4d1f9_3.action = .yes :=
  observed_iff check_e363feb4d1f9_3 e
example : tests check_e363feb4d1f9_3 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
