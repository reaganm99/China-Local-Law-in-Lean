import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第四十八条（节选）　公民、法人或者其他组织有权采用函件、电话、短信、来访等方式，向司法行政部门或者律师协会投诉举报律师在执业中的违法违规行为。
并列主体的权利行使
-/
def check_bc4e25ffa328_48 : Rule :=
  ⟨"公民、法人或者其他组织", [.citizen, .legalPerson, .otherOrganization], .right, "采用函件、电话、短信、来访等方式，向司法行政部门或者律师协会投诉举报律师在执业中的违法违规行为"⟩
theorem rule_bc4e25ffa328_48 (e : Evidence) :
    assess check_bc4e25ffa328_48 e = judge check_bc4e25ffa328_48.mode .yes ↔ e.applied check_bc4e25ffa328_48.context = .yes ∧
      (∃ c ∈ check_bc4e25ffa328_48.categories, e.identity c = .yes) ∧ e.observed check_bc4e25ffa328_48.action = .yes :=
  observed_iff check_bc4e25ffa328_48 e
example : tests check_bc4e25ffa328_48 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
