import Std

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
按索引 2025-04-02 公布版本，2025-04-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«龙岩市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案在常务委员会门户网站或者本市范围内发行的报纸上向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«福建省».«龙岩市».«草案征求意见»


/- 《龙岩市人民代表大会及其常务委员会立法条例》
龙岩市人民代表大会 · 索引公布日 2025-04-02，施行日 2025-04-02
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市人民代表大会及其常务委员会立法条例».Extra5

/- 原文
第五条　坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局，发挥市人民代表大会及其常务委员会在地方立法工作中的主导作用。
-/

/- 全条。立法工作格局包括党委领导、人大主导、政府依托、各方参与，并发挥市人民代表大会及其常务委员会在地方立法中的主导作用。 -/
inductive Article5Role where
  | partyLeadership | legislativeLead | governmentSupport | participation
  deriving DecidableEq

inductive Article5Actor where
  | partyCommittee | municipalCongress | municipalStandingCommittee | government | participatingParties

def article5Role : Article5Actor → Article5Role
  | .partyCommittee => .partyLeadership
  | .municipalCongress | .municipalStandingCommittee => .legislativeLead
  | .government => .governmentSupport
  | .participatingParties => .participation

theorem article5_municipal_legislative_lead :
    article5Role .municipalCongress = .legislativeLead ∧
    article5Role .municipalStandingCommittee = .legislativeLead := by decide

example : article5Role .partyCommittee = .partyLeadership := by decide
example : article5Role .government ≠ .legislativeLead := by decide

/- 原文
第四十七条　省人民代表大会常务委员会要求对合法性问题和不适当部分进行修改或者不予批准的法规，由法制委员会进行修改，经主任会议研究决定列入常务委员会会议议程，常务委员会会议审议表决通过后，再报请省人民代表大会常务委员会批准。
-/

/- 全条。省人大常委会要求作相应修改或者不予批准时，由法制委员会修改，经主任会议研究决定列入常委会会议议程，常委会会议审议表决通过后再报请省人大常委会批准。 -/
inductive Article47ProvincialAction where
  | requestedRevisionForLegalityOrImpropriety | withheldApproval | other

def article47Applies : Article47ProvincialAction → Bool
  | .requestedRevisionForLegalityOrImpropriety | .withheldApproval => true
  | .other => false

structure Article47Procedure where
  revisedByLegalAffairsCommittee : Bool
  placedOnAgendaByChairpersonsMeetingAfterRevision : Bool
  deliberatedAndPassedByStandingCommitteeAfterAgenda : Bool

def article47ReadyToResubmit (action : Article47ProvincialAction)
    (procedure : Article47Procedure) : Bool :=
  article47Applies action && procedure.revisedByLegalAffairsCommittee &&
    procedure.placedOnAgendaByChairpersonsMeetingAfterRevision &&
    procedure.deliberatedAndPassedByStandingCommitteeAfterAgenda

theorem article47_resubmission_after_review (action : Article47ProvincialAction)
    (trigger : article47Applies action = true) :
    article47ReadyToResubmit action ⟨true, true, true⟩ = true := by
  simp [article47ReadyToResubmit, trigger]

example : article47ReadyToResubmit .withheldApproval ⟨true, true, true⟩ = true := by decide
example : article47ReadyToResubmit .requestedRevisionForLegalityOrImpropriety
    ⟨true, true, false⟩ = false := by decide
example : article47ReadyToResubmit .withheldApproval ⟨true, false, true⟩ = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市人民代表大会及其常务委员会立法条例».Extra5
