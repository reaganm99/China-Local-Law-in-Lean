import Std

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2020-09-19，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区气候资源保护和开发利用条例»

/- 原文
第十二条　气候资源探测资料实行统一汇交制度。县级以上气象主管机构所属气象台站，应当按照国家有关规定进行汇交。依法从事气候资源探测活动的组织或者个人，应当按照国家规定将上一年度气候资源探测资料及相关文档汇交至自治区气象主管机构，或者按照双方约定汇交。
汇交应当在每年三月底之前完成。
-/

/- 依法从事气候资源探测的组织或者个人汇交上一年度资料及相关文档。依国家规定向自治区气象主管机构汇交或者依双方约定汇交，并于三月底前完成。 -/
def article12Submission
    (toRegionalAuthorityUnderNationalRules underAgreement : Prop)
    (completionDay aprilFirstDay : Nat) : Prop :=
  (toRegionalAuthorityUnderNationalRules ∨ underAgreement) ∧ completionDay < aprilFirstDay

theorem article12_submissionBeforeApril
    {national agreed : Prop} {day cutoff : Nat}
    (h : article12Submission national agreed day cutoff) : day < cutoff :=
  h.2

example : article12Submission False True 90 91 := by
  unfold article12Submission
  decide

example : ¬ article12Submission True True 91 91 := by
  unfold article12Submission
  decide

/- 原文
第十九条　气候资源保护和开发利用规划应当与有关区域规划、专项规划和产业规划相衔接，每五年修订一次。
编制、修订气候资源保护和开发利用规划应当进行科学性、可行性论证，并征求有关单位、专家和公众的意见。
-/

/- 气候资源保护和开发利用规划的衔接、修订周期及编制修订程序。规划须衔接有关区域、专项和产业规划，每五年修订一次，编制和修订须论证科学性、可行性并征求有关单位、专家和公众意见。 -/
def article19PlanningRequirements
    (yearsBetweenRevisions : Nat)
    (regionalAligned specialAligned industryAligned
      scienceReviewed feasibilityReviewed consultedUnits consultedExperts consultedPublic : Prop) : Prop :=
  yearsBetweenRevisions = 5 ∧ regionalAligned ∧ specialAligned ∧ industryAligned ∧
  scienceReviewed ∧ feasibilityReviewed ∧ consultedUnits ∧ consultedExperts ∧ consultedPublic

theorem article19_missingPublicConsultation
    {years : Nat} {regional special industry science feasible units experts publicInput : Prop}
    (missing : ¬ publicInput) :
    ¬ article19PlanningRequirements years regional special industry
      science feasible units experts publicInput :=
  fun h => missing h.2.2.2.2.2.2.2.2

example : article19PlanningRequirements 5 True True True True True True True True := by
  unfold article19PlanningRequirements
  decide

example : ¬ article19PlanningRequirements 5 True True True True True True True False := by
  unfold article19PlanningRequirements
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区气候资源保护和开发利用条例»
