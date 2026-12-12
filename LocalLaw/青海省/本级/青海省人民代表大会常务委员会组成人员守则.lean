import Std

/- 《青海省人民代表大会常务委员会组成人员守则》
青海省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286165af2081
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286165af2081
-/

namespace LocalLaw.«青海省».«本级».«青海省人民代表大会常务委员会组成人员守则»

/- 原文
第十二条　常委会组成人员应当参加对议案的表决，服从表决结果。
会议主持人宣布议案交付表决后，常委会组成人员不得再对该议案发表意见，但与表决有关的程序问题除外。
-/

/- 宣布交付表决后的发言限制。主持人宣布议案交付表决后，只保留与表决有关的程序发言例外。 -/
def remarksBarredByVoteRule (announcedForVote votingProcedureIssue : Bool) : Bool :=
  announcedForVote && !votingProcedureIssue

theorem nonProceduralRemarksBarredAfterAnnouncement :
    remarksBarredByVoteRule true false = true := by decide

example : remarksBarredByVoteRule true true = false := by decide
example : remarksBarredByVoteRule false false = false := by decide

/- 原文
第十四条　常委会组成人员兼任专门委员会职务的，应当遵守专门委员会的工作规则和制度，参加专门委员会的工作。
-/

/- 兼任专门委员会职务所负义务。兼任专门委员会职务时，须遵守该委员会工作规则和制度并参加其工作。 -/
def committeeDutiesFulfilled (holdsConcurrentPost followsRules followsSystems participates : Bool) : Bool :=
  !holdsConcurrentPost || (followsRules && followsSystems && participates)

theorem dualAppointmentRequiresParticipation (followsRules followsSystems : Bool) :
    committeeDutiesFulfilled true followsRules followsSystems false = false := by
  cases followsRules <;> cases followsSystems <;> decide

example : committeeDutiesFulfilled true true true true = true := by decide
example : committeeDutiesFulfilled true true false true = false := by decide

end LocalLaw.«青海省».«本级».«青海省人民代表大会常务委员会组成人员守则»
