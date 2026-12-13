import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第四十六条（节选）　任何单位和个人有权揭发、检举、控告挪用住房公积金的行为。
并列主体的权利行使
-/
def check_545467a8a381_46 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "揭发、检举、控告挪用住房公积金的行为"⟩
theorem rule_545467a8a381_46 (e : Evidence) :
    assess check_545467a8a381_46 e = judge check_545467a8a381_46.mode .yes ↔ e.applied check_545467a8a381_46.context = .yes ∧
      (∃ c ∈ check_545467a8a381_46.categories, e.identity c = .yes) ∧ e.observed check_545467a8a381_46.action = .yes :=
  observed_iff check_545467a8a381_46 e
example : tests check_545467a8a381_46 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
