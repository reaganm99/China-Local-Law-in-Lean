import Std

/- 《甘肃省人民代表大会常务委员会讨论决定重大事项的规定》
甘肃省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161280d6bb34de1
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d6bb34de1
-/

namespace LocalLaw.«甘肃省».«本级».«甘肃省人民代表大会常务委员会讨论决定重大事项的规定»

/- 原文
第七条　下列组织和人员有权向常务委员会提出有关重大事项的议案：
（一）常务委员会主任会议；
（二）省人民政府；
（三）省人民代表大会专门委员会；
（四）常务委员会组成人员五人以上联名。
-/

/- 重大事项议案提出权。三个列举组织可提出议案，常务委员会组成人员联名须达到五人 -/
inductive ProposalSponsor where
  | chairpersonsMeeting
  | provincialGovernment
  | specialCommittee
  | jointStandingCommitteeMembers (count : Nat)
  | other

def maySubmitMajorMatterProposal : ProposalSponsor → Bool
  | .chairpersonsMeeting | .provincialGovernment | .specialCommittee => true
  | .jointStandingCommitteeMembers count => decide (5 ≤ count)
  | .other => false

theorem fiveMembersMaySubmitProposal :
    maySubmitMajorMatterProposal (.jointStandingCommitteeMembers 5) = true := rfl

example : maySubmitMajorMatterProposal (.jointStandingCommitteeMembers 4) = false := rfl
example : maySubmitMajorMatterProposal .specialCommittee = true := rfl

/- 原文
第九条　对常务委员会作出的重大事项决定，有关机关应当贯彻实施，并根据决定规定的期限报告执行情况，对需要较长时间办理的，可以分阶段报告。
-/

/- 重大事项决定的执行及报告。有关机关应当实施决定并按决定期限报告，办理需要较长时间时允许分阶段报告 -/
def majorDecisionFollowUp (implemented onTime staged needsLongHandling : Bool) : Bool :=
  implemented && onTime && (!staged || needsLongHandling)

theorem stagedReportStillRequiresDeadline (implemented : Bool) :
    majorDecisionFollowUp implemented false true true = false := by
  cases implemented <;> rfl

example : majorDecisionFollowUp true true true true = true := rfl
example : majorDecisionFollowUp true true true false = false := rfl

end LocalLaw.«甘肃省».«本级».«甘肃省人民代表大会常务委员会讨论决定重大事项的规定»
