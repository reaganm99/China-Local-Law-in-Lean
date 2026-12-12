import Std

/- 《广西壮族自治区红色资源保护传承条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2022-07-28，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区红色资源保护传承条例»

/- 原文
第十三条　县级以上红色资源保护传承工作联席会议设立专家咨询委员会，对红色资源保护传承工作提供咨询、论证等意见。
县级以上红色资源保护传承工作联席会议办事机构拟订列入红色资源名录的建议名单，应当经专家咨询委员会的论证，向社会公示，征求公众意见，公示时间不得少于三十日。
红色资源保护传承工作联席会议根据专家咨询委员会意见和公示结果，研究确定列入红色资源名录的名单，由同级人民政府公布。
-/

/- 第十三条第二款。拟订建议名单须经专家咨询委员会论证，向社会公示并征求公众意见，公示不少于三十日。 -/
def proposalRequirements (expertReview publicNotice publicComments : Prop) (days : Nat) : Prop :=
  expertReview ∧ publicNotice ∧ publicComments ∧ 30 ≤ days

theorem proposal_public_notice_minimum (expertReview publicNotice publicComments : Prop)
    (days : Nat) (compliant : proposalRequirements expertReview publicNotice publicComments days) :
    30 ≤ days :=
  compliant.2.2.2

example : proposalRequirements True True True 30 := by unfold proposalRequirements; decide
example : ¬ proposalRequirements True True True 29 := by unfold proposalRequirements; decide

/- 原文
第十五条　对于现存的列入红色资源名录的重要旧址、遗址、纪念设施或者场所，应当由公布的人民政府设立保护标志；对于已经消失但列入红色资源名录的遗址，应当由公布的人民政府在其附近设置纪念标志。保护标志、纪念标志应当自名录公布之日起六个月内设置。
保护标志、纪念标志由自治区红色资源保护传承工作联席会议统一制定式样和编号。
-/

/- 第十五条第一款。列入名录的现存重要旧址、遗址、纪念设施或场所设保护标志，列入名录且已经消失的遗址在附近设纪念标志。标志在公布后六个月内设置。 -/
inductive RequiredSign where
  | protection
  | nearbyMemorial
  deriving DecidableEq

def requiredSign (listed importantExistingSite lostSite : Bool) : Option (RequiredSign × Nat) :=
  if !listed then none
  else if lostSite then some (.nearbyMemorial, 6)
  else if importantExistingSite then some (.protection, 6)
  else none

theorem listed_lost_site_sign :
    requiredSign true false true = some (.nearbyMemorial, 6) := by rfl

example : requiredSign true true false = some (.protection, 6) := by decide
example : requiredSign false false true ≠ some (.nearbyMemorial, 6) := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区红色资源保护传承条例»
