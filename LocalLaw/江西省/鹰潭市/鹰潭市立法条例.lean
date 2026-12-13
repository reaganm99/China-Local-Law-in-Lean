import Std

/- 《鹰潭市立法条例》
鹰潭市人民代表大会 · 索引公布日 2017-06-07，施行日 2017-06-07
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
-/

namespace LocalLaw.«江西省».«鹰潭市».«鹰潭市立法条例»

/- 原文
第五条　下列事项由市人民代表大会制定法规：
（一）涉及市城乡建设与管理、环境保护、历史文化保护等方面特别重大的事项；
（二）涉及市人民代表大会及其常务委员会立法程序方面的事项；
（三）法律规定应当由设区的市人民代表大会制定法规的其他事项。
-/

/- 法规制定机关。特别重大事项、涉及市人大及其常委会立法程序的事项以及法律规定应由市人大制定法规的其他事项均由市人大制定法规。 -/
def cityCongressRequired (particularlyImportant legislativeProcedure legallyReserved : Prop) : Prop :=
  particularlyImportant ∨ legislativeProcedure ∨ legallyReserved

theorem legislativeProcedureRequiresCityCongress
    {particularlyImportant legislativeProcedure legallyReserved : Prop}
    (procedure : legislativeProcedure) :
    cityCongressRequired particularlyImportant legislativeProcedure legallyReserved :=
  Or.inr (Or.inl procedure)

example : cityCongressRequired False True False := Or.inr (Or.inl trivial)
example : ¬ cityCongressRequired False False False := by
  intro reserved
  rcases reserved with impossible | impossible | impossible <;> exact impossible

/- 原文
第六条　除应当由市人民代表大会制定法规以外的下列事项，市人民代表大会常务委员会可以制定法规：
（一）市城乡建设与管理、环境保护、历史文化保护等方面需要具体规定的事项；
（二）市人民代表大会依法授权常务委员会作出规定的事项；
（三）法律规定可以由设区的市人民代表大会常务委员会制定法规的其他事项。
在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的法规进行部分修改和补充，但不得同该法规的基本原则相抵触。
-/

/- 常委会制定法规及闭会期间部分修改补充。常委会可就第一款所列且未保留给市人大的事项制定法规。闭会期间可部分修改和补充市人大制定的法规，但不得抵触其基本原则。 -/
def committeeMayEnact (reserved specificRule delegated legallyAllowed : Prop) : Prop :=
  ¬ reserved ∧ (specificRule ∨ delegated ∨ legallyAllowed)

def committeeMayPartlyRevise
    (congressInRecess congressEnacted isPartial conflictsWithPrinciples : Prop) : Prop :=
  congressInRecess ∧ congressEnacted ∧ isPartial ∧ ¬ conflictsWithPrinciples

theorem reservedMatterExcludesCommitteeEnactment
    {reserved specificRule delegated legallyAllowed : Prop} (reservation : reserved) :
    ¬ committeeMayEnact reserved specificRule delegated legallyAllowed := by
  intro authority
  exact authority.1 reservation

theorem principlesConflictExcludesPartialRevision
    {congressInRecess congressEnacted isPartial conflictsWithPrinciples : Prop}
    (conflict : conflictsWithPrinciples) :
    ¬ committeeMayPartlyRevise congressInRecess congressEnacted isPartial conflictsWithPrinciples := by
  intro authority
  exact authority.2.2.2 conflict

example : committeeMayEnact False False True False :=
  ⟨id, Or.inr (Or.inl trivial)⟩
example : ¬ committeeMayEnact True True True True :=
  reservedMatterExcludesCommitteeEnactment trivial
example : committeeMayPartlyRevise True True True False :=
  ⟨trivial, trivial, trivial, id⟩
example : ¬ committeeMayPartlyRevise True True True True :=
  principlesConflictExcludesPartialRevision trivial

end LocalLaw.«江西省».«鹰潭市».«鹰潭市立法条例»


/- 《鹰潭市立法条例》
鹰潭市人民代表大会 · 索引公布日 2017-06-07，施行日 2017-06-07
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
-/

namespace LocalLaw.«江西省».«鹰潭市».«鹰潭市立法条例».Extra2

/- 原文
第二条　市人民代表大会及其常务委员会制定、修改和废止[法规](http://www.fdcew.com/fgwk/Index.html)及相关活动，适用本条例。
-/

/- 条例适用范围。市人民代表大会及其常务委员会从事法规制定、修改、废止及相关活动，适用本条例。 -/
inductive ScopeBody where
  | cityCongress | standingCommittee | other
inductive ScopeActivity where
  | make | amend | repeal | related | unrelated

def ordinanceApplies : ScopeBody → ScopeActivity → Bool
  | .other, _ => false
  | _, .unrelated => false
  | _, _ => true

theorem amendmentDependsOnLegislativeBody :
    ordinanceApplies .standingCommittee .amend = true ∧
    ordinanceApplies .other .amend = false := by decide

example : ordinanceApplies .cityCongress .related = true := by decide
example : ordinanceApplies .cityCongress .unrelated = false := by decide

/- 原文
第六十二条　交付市人民代表大会全体会议表决未获得通过，或者虽然获得市人民代表大会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会提出，由主席团决定是否列入市人民代表大会会议议程。
交付市人民代表大会常务委员会全体会议表决未获得通过，或者虽然获得市人民代表大会常务委员会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会常务委员会提出，由主任会议决定是否列入市人民代表大会常务委员会会议议程。
-/

/- 未获通过或批准的法规案重新提出。全体会议未通过，或会议通过但省人大常委会不予批准，且提案人认为必须制定时，可依条例程序向原机关重提。市人大主席团或常委会主任会议依机关分别决定是否列入议程。 -/
inductive ProposalBody where
  | congress | standingCommittee
inductive ProposalOutcome where
  | failedPlenaryVote | provincialDisapprovalAfterPassage | other
inductive AgendaAuthority where
  | presidium | directorsMeeting
  deriving DecidableEq

def resubmissionAgendaAuthority :
    ProposalBody → ProposalOutcome → Bool → Option AgendaAuthority
  | _, _, false => none
  | _, .other, true => none
  | .congress, _, true => some .presidium
  | .standingCommittee, _, true => some .directorsMeeting

theorem congressResubmissionGoesToPresidium :
    resubmissionAgendaAuthority .congress .provincialDisapprovalAfterPassage true =
      some .presidium := by decide

example : resubmissionAgendaAuthority .standingCommittee .failedPlenaryVote true =
    some .directorsMeeting := by decide
example : resubmissionAgendaAuthority .standingCommittee .failedPlenaryVote false =
    none := by decide
example : resubmissionAgendaAuthority .congress .other true = none := by decide

/- 原文
第六十五条　法规一般称为条例、规定、办法、实施办法、规则。
-/

/- 法规的一般名称。条例、规定、办法、实施办法和规则属于一般名称，定义仅识别名称类型是否列举在本条。 -/
inductive RegulationTitleForm where
  | ordinance | provisions | measures | implementingMeasures | rules | other

def isOrdinaryTitleForm : RegulationTitleForm → Bool
  | .ordinance | .provisions | .measures | .implementingMeasures | .rules => true
  | .other => false

theorem implementingMeasuresAreListed :
    isOrdinaryTitleForm .implementingMeasures = true := by decide

example : isOrdinaryTitleForm .rules = true := by decide
example : isOrdinaryTitleForm .other = false := by decide

end LocalLaw.«江西省».«鹰潭市».«鹰潭市立法条例».Extra2
