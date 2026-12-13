import Std

/- 《日照市12345政务服务便民热线条例》
日照市人民代表大会常务委员会 · 索引公布日 2022-12-22，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
-/

namespace LocalLaw.«山东省».«日照市».«日照市12345政务服务便民热线条例»

/- 原文
第二条　自然人、法人和非法人组织（以下称服务对象）通过12345政务服务便民热线对涉及本市行政区域内的社会治理和公共服务等提出咨询、求助、投诉、举报、意见建议等事项（以下称热线事项），依法由相关机关和单位处理的活动以及相关热线管理工作，适用本条例。
-/

/- 热线事项处理活动的适用范围。适用于规定服务对象通过热线就本市社会治理、公共服务等提出的事项依法由相关机关和单位处理的活动，另含相关热线管理工作 -/
def hotlineCaseWithinScope
    (eligibleObject throughHotline localConnection coveredSubject handledUnderLaw : Bool) : Bool :=
  eligibleObject && throughHotline && localConnection && coveredSubject && handledUnderLaw

theorem hotlineCaseNeedsLocalConnection
    (eligibleObject throughHotline coveredSubject handledUnderLaw : Bool) :
    hotlineCaseWithinScope eligibleObject throughHotline false coveredSubject handledUnderLaw =
      false := by simp [hotlineCaseWithinScope]

example : hotlineCaseWithinScope true true true true true = true := by decide
example : hotlineCaseWithinScope true false true true true = false := by decide

/- 原文
第十七条　服务对象提出热线事项应当具体明确，对真实性负责，不得歪曲捏造事实，不得诽谤、诬告和陷害他人，不得利用热线资源谋取不正当利益或者损害他人合法权益。
-/

/- 提出热线事项的要求和行为限制。事项须具体明确，服务对象须对真实性负责，并遵守事实陈述、他人权益和热线资源使用限制 -/
def hotlineSubmissionMeetsDuties
    (specific clear truthfulAccount distortsOrFabricates defamesOrFalselyAccusesOrFrames
      usesResourcesForImproperGain usesResourcesToHarmLawfulRights : Bool) : Bool :=
  specific && clear && truthfulAccount && !distortsOrFabricates &&
    !defamesOrFalselyAccusesOrFrames && !usesResourcesForImproperGain &&
    !usesResourcesToHarmLawfulRights

theorem improperGainViolatesHotlineDuties (truthfulAccount distorts defames harmsRights : Bool) :
    hotlineSubmissionMeetsDuties true true truthfulAccount distorts defames true harmsRights =
      false := by simp [hotlineSubmissionMeetsDuties]

example : hotlineSubmissionMeetsDuties true true true false false false false = true := by decide
example : hotlineSubmissionMeetsDuties true true true false true false false = false := by decide

end LocalLaw.«山东省».«日照市».«日照市12345政务服务便民热线条例»


/- 《日照市12345政务服务便民热线条例》
日照市人民代表大会常务委员会 · 索引公布日 2022-12-22，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
-/

namespace LocalLaw.«山东省».«日照市».«日照市12345政务服务便民热线条例».Extra4

/- 原文
第四条　热线工作坚持以人民为中心，遵循党委领导、政府负责、部门协同、社会参与、问题导向、主动治理、高效便民的原则。
-/

/- 热线工作的指导方针和原则。热线工作坚持以人民为中心，同时遵循党委领导、政府负责、部门协同、社会参与、问题导向、主动治理和高效便民七项原则。 -/
structure HotlineWorkPrinciples where
  peopleCentered : Bool
  partyCommitteeLeadership : Bool
  governmentResponsibility : Bool
  interdepartmentalCoordination : Bool
  publicParticipation : Bool
  problemOrientation : Bool
  proactiveGovernance : Bool
  efficientAndConvenientService : Bool

def satisfiesArticle4 (work : HotlineWorkPrinciples) : Prop :=
  work.peopleCentered = true ∧
  work.partyCommitteeLeadership = true ∧
  work.governmentResponsibility = true ∧
  work.interdepartmentalCoordination = true ∧
  work.publicParticipation = true ∧
  work.problemOrientation = true ∧
  work.proactiveGovernance = true ∧
  work.efficientAndConvenientService = true

theorem hotlineWorkRequiresPeopleCenterednessAndConvenience
    (work : HotlineWorkPrinciples) (h : satisfiesArticle4 work) :
    work.peopleCentered = true ∧ work.efficientAndConvenientService = true := by
  rcases h with ⟨peopleCentered, _, _, _, _, _, _, efficientAndConvenient⟩
  exact ⟨peopleCentered, efficientAndConvenient⟩

example : satisfiesArticle4 ⟨true, true, true, true, true, true, true, true⟩ := by
  unfold satisfiesArticle4
  decide

example : ¬ satisfiesArticle4 ⟨true, true, true, true, false, true, true, true⟩ := by
  unfold satisfiesArticle4
  decide

end LocalLaw.«山东省».«日照市».«日照市12345政务服务便民热线条例».Extra4
