import Std

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-09-29
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会常务委员会工作条例»

/- 原文
第十六条　常务委员会主任因为健康情况不能工作或者缺位的时候，由常务委员会在副主任中推选一人代理主任的职务，直到主任恢复健康或者人民代表大会选出新的主任为止。
-/

/- 主任职务代理。主任因健康不能工作或者缺位时，由常务委员会从副主任中推选一人；主任恢复健康或者选出新主任时，代理结束。 -/
def actingChairContinues (unableForHealth vacant electedByCommittee isDeputy
    recovered newChairElected : Bool) : Bool :=
  (unableForHealth || vacant) && electedByCommittee && isDeputy &&
    !recovered && !newChairElected

theorem actingChairEndsOnRecovery (vacant electedByCommittee isDeputy newChairElected : Bool) :
    actingChairContinues true vacant electedByCommittee isDeputy true newChairElected = false := by
  simp [actingChairContinues]

example : actingChairContinues false true true true false false = true := by decide
example : actingChairContinues true false true false false false = false := by decide
example : actingChairContinues false true true true false true = false := by decide

/- 原文
第二十一条　常务委员会设立代表资格审查委员会。
代表资格审查委员会的主任委员、副主任委员和委员的人选，由常务委员会主任会议在常务委员会组成人员中提名，常务委员会会议通过。
代表资格审查委员会审查代表的选举是否符合法律规定。
-/

/- 代表资格审查委员会人选产生。由常务委员会主任会议在常务委员会组成人员中提名，并由常务委员会会议通过。 -/
def credentialsCandidateSelected (standingCommitteeMember nominatedByChairs
    approvedByCommittee : Bool) : Bool :=
  standingCommitteeMember && nominatedByChairs && approvedByCommittee

theorem outsideNomineeIneligible :
    credentialsCandidateSelected false true true = false := by decide

example : credentialsCandidateSelected true true true = true := by decide
example : credentialsCandidateSelected true true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会常务委员会工作条例»
