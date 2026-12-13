import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第五十八条（节选）　任何单位和个人有权对村庄规划编制、实施及其监督管理工作提出意见和建议，并对违反村庄规划的行为进行举报。
并列主体的权利行使
-/
def check_d03d68c0bed9_58 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "对村庄规划编制、实施及其监督管理工作提出意见和建议，并对违反村庄规划的行为进行举报"⟩
theorem rule_d03d68c0bed9_58 (e : Evidence) :
    assess check_d03d68c0bed9_58 e = judge check_d03d68c0bed9_58.mode .yes ↔ e.applied check_d03d68c0bed9_58.context = .yes ∧
      (∃ c ∈ check_d03d68c0bed9_58.categories, e.identity c = .yes) ∧ e.observed check_d03d68c0bed9_58.action = .yes :=
  observed_iff check_d03d68c0bed9_58 e
example : tests check_d03d68c0bed9_58 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
