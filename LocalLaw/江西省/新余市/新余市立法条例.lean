import Std

/- 《新余市立法条例》
新余市人民代表大会 · 索引公布日 2017-03-28，施行日 2017-03-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
-/

namespace LocalLaw.«江西省».«新余市».«新余市立法条例»

/- 原文
第十六条　提请市人民代表大会或者常务委员会审议的地方性法规案，应当同时提出地方性法规草案文本和说明，并提供必要的参阅资料。修改地方性法规的，还应当提交修改前后的对照文本。
地方性法规草案的说明，应当阐明制定或者修改地方性法规的必要性、可行性和主要内容，以及起草过程中对重大分歧意见协调处理等方面的情况。
2.  　市人民代表大会立法程序
-/

/- 第一款。提请市人民代表大会或其常务委员会审议的法规案须提交草案、说明和必要参阅资料；修改案还须提交修改前后对照文本 -/
def legislativeMaterialsComplete
    (amendment draft explanation references comparison : Bool) : Bool :=
  draft && explanation && references && (!amendment || comparison)

theorem missingComparisonFailsForAmendment (draft explanation references : Bool) :
    legislativeMaterialsComplete true draft explanation references false = false := by
  simp [legislativeMaterialsComplete]

example : legislativeMaterialsComplete true true true true true = true := rfl
example : legislativeMaterialsComplete true true true true false = false := rfl
example : legislativeMaterialsComplete false true true true false = true := rfl

/- 原文
第四十九条　地方性法规公布后，应当及时在新余市人民代表大会常务委员会公报、新余人大网以及《新余日报》上刊载。
在新余市人民代表大会常务委员会公报上刊登的地方性法规文本为标准文本。
3.  法规解释
-/

/- 第一款。法规公布后应及时在常委会公报、新余人大网和《新余日报》刊载 -/
def publicationChannelsCompliant
    (promulgated timelyGazette timelyWebsite timelyNewspaper : Bool) : Bool :=
  !promulgated || (timelyGazette && timelyWebsite && timelyNewspaper)

theorem missingTimelyNewspaperPublicationFails (gazette website : Bool) :
    publicationChannelsCompliant true gazette website false = false := by
  simp [publicationChannelsCompliant]

example : publicationChannelsCompliant true true true true = true := rfl
example : publicationChannelsCompliant true true true false = false := rfl

end LocalLaw.«江西省».«新余市».«新余市立法条例»


/- 《新余市立法条例》
新余市人民代表大会 · 索引公布日 2017-03-28，施行日 2017-03-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
-/

namespace LocalLaw.«江西省».«新余市».«新余市立法条例».Extra56

/- 原文
第五十六条　交付市人民代表大会全体会议表决未获得通过，或者虽然获得市人民代表大会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会提出，由主席团决定是否列入市人民代表大会会议议程。
交付市人民代表大会常务委员会会议表决未获得通过，或者虽然获得市人民代表大会常务委员会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会常务委员会提出，由主任会议决定是否列入市人民代表大会常务委员会会议议程。
-/

/- 市人民代表大会及其常务委员会未获通过或经通过而未获省级批准的法规案。提案人认为必须制定的，可以依本条例程序向原表决机关重新提出。市人民代表大会案由主席团决定是否列入大会会议议程，常务委员会案由主任会议决定是否列入常务委员会会议议程。 -/
inductive MunicipalVotingBody where
  | congress | standingCommittee
  deriving DecidableEq

inductive MunicipalAgendaAuthority where
  | presidium | directorsMeeting
  deriving DecidableEq

inductive MunicipalVoteOutcome where
  | rejected | passedWithoutProvincialApproval | other
  deriving DecidableEq

structure MunicipalResubmission where
  recipient : MunicipalVotingBody
  agendaAuthority : MunicipalAgendaAuthority
  deriving DecidableEq

def municipalResubmission (priorBody : MunicipalVotingBody) (outcome : MunicipalVoteOutcome)
    (proponentDeemsNecessary followsProcedure : Bool) : Option MunicipalResubmission :=
  if (outcome = .rejected ∨ outcome = .passedWithoutProvincialApproval) ∧
      proponentDeemsNecessary = true ∧ followsProcedure = true then
    match priorBody with
    | .congress => some ⟨.congress, .presidium⟩
    | .standingCommittee => some ⟨.standingCommittee, .directorsMeeting⟩
  else none

theorem standingCommitteeResubmissionGoesToDirectors (outcome : MunicipalVoteOutcome)
    (h : outcome = .rejected ∨ outcome = .passedWithoutProvincialApproval) :
    municipalResubmission .standingCommittee outcome true true =
      some ⟨.standingCommittee, .directorsMeeting⟩ := by
  simp [municipalResubmission, h]

example : municipalResubmission .congress .rejected true true =
    some ⟨.congress, .presidium⟩ := by decide
example : municipalResubmission .congress .passedWithoutProvincialApproval false true =
    none := by decide
example : municipalResubmission .standingCommittee .other true true = none := by decide

end LocalLaw.«江西省».«新余市».«新余市立法条例».Extra56
