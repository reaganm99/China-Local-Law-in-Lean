import Std

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
江苏省人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-07-29
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
-/

namespace LocalLaw.«江苏省».«本级».«江苏省各级人民代表大会常务委员会人事任免工作条例»

/- 原文
第十五条　提请人大常委会审议的人事任免案，由提请机关正职领导人签署。
提请机关应当将人事任免案及其说明、被提请任命人员考察材料或者简历等，在人大常委会举行会议的十日前送达人大常委会人事任免工作机构。因特殊情况不能按期送达的，应当向人大常委会主任会议说明。
-/

/- 任免案材料送达。因特殊情况不能在会议十日前送达材料时，应向主任会议说明。 -/
def mustExplainLateDelivery (specialCircumstance : Bool) (daysBeforeMeeting : Nat) : Bool :=
  specialCircumstance && decide (daysBeforeMeeting < 10)

theorem explanation_required_at_nine_days : mustExplainLateDelivery true 9 = true := by decide

example : mustExplainLateDelivery true 10 = false := by decide
example : mustExplainLateDelivery false 9 = false := by decide

/- 原文
第十七条　人大常委会组织被提请任命人员进行任前法律知识考试，具体工作由人大常委会人事任免工作机构承办。考试结果应当书面报告人大常委会。
考试不及格并经补考仍然不及格的，提请机关应当撤回提名，并且在一年内不得再向人大常委会提请任命其职务。
-/

/- 任前法律知识考试。初考和补考均不及格时，提请机关应撤回提名，并在一年内不得再提请任命其职务。 -/
def mustWithdrawNomination (initialPassed makeupPassed : Bool) : Bool :=
  !initialPassed && !makeupPassed

def barredFromResubmission (initialPassed makeupPassed : Bool) (completedYears : Nat) : Bool :=
  mustWithdrawNomination initialPassed makeupPassed && decide (completedYears < 1)

theorem both_failures_trigger_first_year_bar : barredFromResubmission false false 0 = true := by decide

example : barredFromResubmission false true 0 = false := by decide
example : barredFromResubmission false false 1 = false := by decide

/- 原文
第三十五条　人大常委会会议表决人事任免、辞职请求和撤销职务等事项，以人大常委会全体组成人员过半数通过。表决采用无记名按表决器方式或者无记名投票方式。
人事任免、辞职请求和撤销职务等事项逐人表决，根据情况也可以合并表决。表决时，人大常委会组成人员可以表示赞成，可以表示反对，也可以表示弃权。表决结果由会议主持人当场宣布。
-/

/- 人事事项表决。通过须获得人大常委会全体组成人员的严格过半数赞成票。 -/
def meetsPersonnelVoteThreshold (yesVotes totalMembers : Nat) : Bool :=
  decide (totalMembers < 2 * yesVotes)

theorem eleven_of_twenty_passes : meetsPersonnelVoteThreshold 11 20 = true := by decide

example : meetsPersonnelVoteThreshold 10 20 = false := by decide
example : meetsPersonnelVoteThreshold 5 9 = true := by decide

end LocalLaw.«江苏省».«本级».«江苏省各级人民代表大会常务委员会人事任免工作条例»
