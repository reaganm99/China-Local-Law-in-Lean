import Std

/- 《重庆市人民代表大会代表议案工作条例》
重庆市人民代表大会常务委员会 · 索引公布日 2022-06-10，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
-/

namespace LocalLaw.«重庆市».«本级».«重庆市人民代表大会代表议案工作条例»

/- 原文
第十二条　在会议期间提出的代表议案，由代表团记录、核对后，在市人民代表大会主席团（以下简称大会主席团）决定的代表议案截止时间前提交；在闭会期间提出的代表议案，经代表联系组记录、核对后提交。
-/

/- 会议期间与闭会期间的提交程序。会议期间由代表团记录、核对并在截止时间前提交，闭会期间由代表联系组记录、核对后提交。 -/
inductive SubmissionPeriod where
  | inSession | betweenSessions

inductive CheckingBody where
  | delegation | liaisonGroup
  deriving DecidableEq

def submissionProcedureSatisfied (period : SubmissionPeriod) (body : CheckingBody)
    (recorded verified beforeDeadline : Bool) : Bool :=
  recorded && verified &&
    match period with
    | .inSession => decide (body = .delegation) && beforeDeadline
    | .betweenSessions => decide (body = .liaisonGroup)

theorem meetingSubmissionRequiresTimeliness (body : CheckingBody) (recorded verified : Bool) :
    submissionProcedureSatisfied .inSession body recorded verified false = false := by
  simp [submissionProcedureSatisfied]

example : submissionProcedureSatisfied .inSession .delegation true true true = true := by decide
example : submissionProcedureSatisfied .inSession .liaisonGroup true true true = false := by decide
example : submissionProcedureSatisfied .betweenSessions .liaisonGroup true true false = true := by decide
example : submissionProcedureSatisfied .betweenSessions .liaisonGroup true false false = false := by decide

/- 原文
第十九条　列入本次会议议程的代表议案在交付大会全体会议表决前，提出议案的代表团要求撤回，或者部分联名代表要求撤回，坚持提出该议案的代表不足十人的，经大会主席团同意，该议案的审议即行终止。
没有列入本次会议议程的代表议案，提出议案的代表团要求撤回，或者部分联名代表要求撤回，坚持提出该议案的代表不足十人的，该议案的处理即行终止。
-/

/- 议案撤回后的终止条件。原提案代表团要求撤回，或部分联名代表要求撤回且坚持提出者不足十人，构成撤回依据。列入议程的还须在交付全体会议表决前提出并经主席团同意。 -/
def withdrawalGround (proposingDelegationRequests someJointSponsorsRequest : Bool)
    (remainingSponsors : Nat) : Bool :=
  proposingDelegationRequests || (someJointSponsorsRequest && decide (remainingSponsors < 10))

def motionEnds (onAgenda beforeReferralForVote presidiumAgrees proposingDelegationRequests
    someJointSponsorsRequest : Bool) (remainingSponsors : Nat) : Bool :=
  withdrawalGround proposingDelegationRequests someJointSponsorsRequest remainingSponsors &&
    (!onAgenda || (beforeReferralForVote && presidiumAgrees))

theorem agendaWithdrawalRequiresApproval (delegationRequest jointRequest : Bool)
    (remainingSponsors : Nat) :
    motionEnds true true false delegationRequest jointRequest remainingSponsors = false := by
  simp [motionEnds]

example : motionEnds true true true false true 9 = true := by decide
example : motionEnds true true true false true 10 = false := by decide
example : motionEnds false false false true false 20 = true := by decide
example : motionEnds true false true true false 20 = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市人民代表大会代表议案工作条例»


/- 《重庆市人民代表大会代表议案工作条例》
重庆市人民代表大会常务委员会 · 索引公布日 2022-06-10，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
-/

namespace LocalLaw.«重庆市».«本级».«重庆市人民代表大会代表议案工作条例».Extra3

/- 原文
第三条　代表提出议案是执行代表职务，参加行使国家权力的重要工作。
处理代表议案是本市有关机关、组织的法定职责。
-/

/- 代表议案职责。代表提出议案属执行代表职务、参加行使国家权力，有关机关组织依法办理。 -/
def congressMotionProcessing (representativeMotionInOfficialCapacity concernedAgencyOrOrganization processedAsStatutoryDuty : Bool) : Bool :=
  representativeMotionInOfficialCapacity && concernedAgencyOrOrganization && processedAsStatutoryDuty

theorem congressMotionProcessingIff (representativeMotionInOfficialCapacity concernedAgencyOrOrganization processedAsStatutoryDuty : Bool) :
    congressMotionProcessing representativeMotionInOfficialCapacity concernedAgencyOrOrganization processedAsStatutoryDuty = true ↔ representativeMotionInOfficialCapacity = true ∧ concernedAgencyOrOrganization = true ∧ processedAsStatutoryDuty = true := by
  simp [congressMotionProcessing, Bool.and_eq_true, and_assoc]

example : congressMotionProcessing true true true = true := by decide
example : congressMotionProcessing false true true = false := by decide
example : congressMotionProcessing true false true = false := by decide
example : congressMotionProcessing true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市人民代表大会代表议案工作条例».Extra3
