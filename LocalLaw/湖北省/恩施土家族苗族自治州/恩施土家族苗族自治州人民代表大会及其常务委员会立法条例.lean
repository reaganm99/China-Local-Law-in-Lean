import Std

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
恩施土家族苗族自治州人民代表大会 · 索引公布日 2025-04-07，施行日 2025-04-07
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
-/

namespace LocalLaw.«湖北省».«恩施土家族苗族自治州».«恩施土家族苗族自治州人民代表大会及其常务委员会立法条例»

/- 原文
第二条　自治条例、单行条例、地方性法规的制定、修改、废止、解释以及相关立法活动，适用本条例。
-/

/- 条例适用范围。自治条例、单行条例、地方性法规的制定、修改、废止、解释及相关立法活动均纳入适用范围 -/
inductive EnactmentKind where
  | autonomyRegulation | separateRegulation | localRegulation | other

inductive LegislativeActivity where
  | enact | amend | repeal | interpret | relatedLegislativeWork | other

def ordinanceApplies (kind : EnactmentKind) (activity : LegislativeActivity) : Bool :=
  match kind, activity with
  | .other, _ | _, .other => false
  | _, _ => true

theorem interpretationAndRelatedWorkCovered (kind : EnactmentKind)
    (h : kind ≠ .other) :
    ordinanceApplies kind .interpret = true ∧
    ordinanceApplies kind .relatedLegislativeWork = true := by
  cases kind with
  | other => exact False.elim (h rfl)
  | _ => exact ⟨rfl, rfl⟩

example : ordinanceApplies .separateRegulation .repeal = true := rfl
example : ordinanceApplies .localRegulation .other = false := rfl

/- 原文
第十一条　常务委员会根据实际需要设立基层立法联系点，推动基层立法联系点与代表之家、代表联络站等融合建设，深入听取人民代表大会代表、政协委员、基层群众和有关方面对法规草案和立法工作的意见和建议，发挥基层立法联系点在立法工作中的作用。
常务委员会应当加强立法智库建设，通过聘请立法顾问、立法咨询专家、设立地方立法研究和人才培养基地等方式，发挥专家在立法论证咨询、立法理论研究和立法人才培养等方面的作用。
州人民代表大会及其常务委员会应当加强州人民代表大会专门委员会（以下简称专门委员会）和常务委员会工作机构的立法能力建设，推进立法人才队伍正规化、专业化、职业化。
-/

/- 基层立法联系点、立法智库和立法能力建设。常委会根据实际需要设立基层立法联系点并推动融合、听取意见，加强立法智库建设；州人大及其常委会均应加强专门委员会和常委会工作机构的立法能力建设 -/
inductive LegislativeBody where
  | congress | standingCommittee

inductive LegislativeDuty where
  | establishContactPoint | integrateContactPoint | hearOpinions
  | strengthenThinkTank | strengthenLegislativeCapacity

def hasLegislativeDuty (body : LegislativeBody) (duty : LegislativeDuty)
    (contactPointNeeded : Bool) : Bool :=
  match body, duty with
  | _, .strengthenLegislativeCapacity => true
  | .standingCommittee, .establishContactPoint => contactPointNeeded
  | .standingCommittee, .integrateContactPoint
  | .standingCommittee, .hearOpinions
  | .standingCommittee, .strengthenThinkTank => true
  | .congress, _ => false

theorem committeeDutiesWhenContactPointNeeded :
    hasLegislativeDuty .standingCommittee .establishContactPoint true = true ∧
    hasLegislativeDuty .standingCommittee .strengthenThinkTank true = true ∧
    hasLegislativeDuty .standingCommittee .strengthenLegislativeCapacity true = true :=
  ⟨rfl, rfl, rfl⟩

example : hasLegislativeDuty .congress .strengthenLegislativeCapacity false = true := rfl
example : hasLegislativeDuty .standingCommittee .establishContactPoint false = false := rfl

/- 原文
第五十八条　交付州人民代表大会及其常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新提出法规案，由主席团、主任会议决定是否列入会议议程；其中，未获得州人民代表大会通过的法规案，应当提请州人民代表大会审议决定。
-/

/- 全体会议未通过的法规案重新提出。全体会议表决未通过且提案人认为必须制定时，可按条例程序重新提案，是否列入议程由主席团或主任会议决定；州人大未通过的须提请州人大审议决定 -/
inductive VotingBody where
  | congress | standingCommittee

inductive AgendaAuthority where
  | presidium | chairpersonsMeeting

def mayResubmitBill (failedPlenaryVote necessaryToProposer followsProcedure : Bool) : Bool :=
  failedPlenaryVote && necessaryToProposer && followsProcedure

def resubmissionAgendaAuthority (body : VotingBody) : AgendaAuthority :=
  match body with
  | .congress => .presidium
  | .standingCommittee => .chairpersonsMeeting

def mustReturnBillToCongress (body : VotingBody)
    (failedPlenaryVote resubmitted : Bool) : Bool :=
  match body with
  | .congress => failedPlenaryVote && resubmitted
  | .standingCommittee => false

theorem failedCongressBillReturnsToCongress
    (failedPlenaryVote necessaryToProposer followsProcedure : Bool)
    (eligible : mayResubmitBill failedPlenaryVote necessaryToProposer followsProcedure = true) :
    resubmissionAgendaAuthority .congress = .presidium ∧
    mustReturnBillToCongress .congress failedPlenaryVote true = true := by
  cases failedPlenaryVote with
  | false => simp [mayResubmitBill] at eligible
  | true => exact ⟨rfl, rfl⟩

example : mayResubmitBill true true true = true := rfl
example : mayResubmitBill true false true = false := rfl
example : resubmissionAgendaAuthority .standingCommittee = .chairpersonsMeeting := rfl
example : mustReturnBillToCongress .standingCommittee true true = false := rfl

end LocalLaw.«湖北省».«恩施土家族苗族自治州».«恩施土家族苗族自治州人民代表大会及其常务委员会立法条例»
