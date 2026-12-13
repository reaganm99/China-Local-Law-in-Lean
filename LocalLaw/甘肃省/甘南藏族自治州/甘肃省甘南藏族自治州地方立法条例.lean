import Std

/- 《甘肃省甘南藏族自治州地方立法条例》
甘南藏族自治州人民代表大会 · 索引公布日 2019-06-27，施行日 2019-06-27
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
-/

namespace LocalLaw.«甘肃省».«甘南藏族自治州».«甘肃省甘南藏族自治州地方立法条例»

/- 原文
第二条　自治州自治条例、单行条例、地方性法规的制定、修改、废止和解释适用本条例。
-/

/- 适用范围。三种法规的四类立法活动均适用本条例 -/
inductive RegulationKind where
  | autonomy | separate | local | other
inductive LegislativeActivity where
  | enact | amend | repeal | interpret | implement
def withinScope : RegulationKind → LegislativeActivity → Bool
  | .other, _ => false
  | _, .implement => false
  | _, _ => true
theorem interpretAutonomyAndRepealLocalAreCovered :
    withinScope .autonomy .interpret = true ∧ withinScope .local .repeal = true := by decide
example : withinScope .separate .amend = true := rfl
example : withinScope .local .implement = false := rfl

/- 原文
第四条　自治州人民代表大会常务委员会通过建立立法联系点、聘请立法顾问、开展立法调研、组织立法考察、公开征求意见等办法和措施，促进科学立法、民主立法、依法立法。
-/

/- 列举的常委会措施。常委会可通过立法联系点、立法顾问、调研、考察及公开征求意见促进立法 -/
inductive LegislativeMeasure where
  | contactPoint | advisor | research | studyVisit | publicConsultation | other
def expresslyListedMeasure : LegislativeMeasure → Bool
  | .other => false
  | _ => true
theorem publicConsultationAndContactPointAreListed :
    expresslyListedMeasure .publicConsultation = true ∧ expresslyListedMeasure .contactPoint = true := by decide
example : expresslyListedMeasure .advisor = true := rfl
example : expresslyListedMeasure .other = false := rfl

/- 原文
第九条　制定地方性法规，对上位法已经明确规定的内容，一般不作重复性规定。
地方性法规一般称为条例、规定、办法、实施办法、规则。
-/

/- 重复规定的一般规则。上位法已经明确规定时一般不作重复性规定 -/
def duplicationGenerallyRestricted (superiorRuleClear duplicatesContent : Bool) : Bool :=
  superiorRuleClear && duplicatesContent
theorem clearSuperiorRuleRestrictsDuplication (duplicatesContent : Bool) :
    duplicationGenerallyRestricted true duplicatesContent = duplicatesContent := by
  cases duplicatesContent <;> rfl
example : duplicationGenerallyRestricted true true = true := rfl
example : duplicationGenerallyRestricted false true = false := rfl

/- 原文
第十条　自治州人民代表大会闭会期间，常务委员会可以对自治州人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该法规的基本原则相抵触。
-/

/- 闭会期间部分修改的权限。闭会期间常委会可对大会制定的地方性法规作部分补充和修改，且不得抵触基本原则 -/
def mayPartiallyRevise (inRecess enactedByCongress isPartial conflictsWithPrinciples : Bool) : Bool :=
  inRecess && enactedByCongress && isPartial && !conflictsWithPrinciples
theorem conflictBarsPartialRevision (inRecess enactedByCongress isPartial : Bool) :
    mayPartiallyRevise inRecess enactedByCongress isPartial true = false := by
  simp [mayPartiallyRevise]
example : mayPartiallyRevise true true true false = true := rfl
example : mayPartiallyRevise false true true false = false := rfl

/- 原文
第二十条　起草单位形成的法规草案征求意见稿应当广泛听取各方面的意见，听取意见可以采取实地调研、召开座谈会、论证会、听证会，或以书面、网络等形式征询公众意见。
-/

/- 征求意见的形式。征求意见稿须广泛听取各方面意见，实地调研等为明列形式 -/
inductive ConsultationMethod where
  | fieldResearch | symposium | expertDiscussion | hearing | written | online | other
def expresslyListedConsultation : ConsultationMethod → Bool
  | .other => false
  | _ => true
theorem writtenAndOnlineCommentsAreListed :
    expresslyListedConsultation .written = true ∧ expresslyListedConsultation .online = true := by decide
example : expresslyListedConsultation .hearing = true := rfl
example : expresslyListedConsultation .other = false := rfl

/- 原文
第五十三条　自治州人民代表大会常务委员会的自治条例、单行条例和地方性法规解释同法规具有同等效力。
-/

/- 解释的同等效力。州人大常委会对三种法规所作解释同对应法规具有同等效力 -/
inductive InterpretedRegulation where
  | autonomy | separate | local | other
def interpretationHasEqualEffect (byStandingCommittee : Bool) : InterpretedRegulation → Bool
  | .other => false
  | _ => byStandingCommittee
theorem standingCommitteeSeparateInterpretationHasEqualEffect :
    interpretationHasEqualEffect true .separate = true := rfl
example : interpretationHasEqualEffect true .local = true := rfl
example : interpretationHasEqualEffect false .autonomy = false := rfl

/- 原文
第五十四条　交付自治州人民代表大会全体会议表决、常务委员会全体会议表决未获得通过，或者虽然获得自治州人民代表大会会议通过、常务委员会会议通过，但省人大常委会不予批准的自治条例、单行条例和地方性法规，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向自治州人民代表大会或者向常务委员会提出，由主席团决定是否列入大会会议议程或者由主任会议决定是否列入常务委员会会议议程。
-/

/- 重新提出及议程决定。未获州级全体会议通过或经州级通过但省人大常委会不批准时，认为必须制定的提案人可按规定重新提出；议程决定机关随受理机关确定 -/
inductive ProposalOutcome where
  | failedPlenaryVote | rejectedByProvince | other
inductive ReceivingBody where
  | congress | standingCommittee
inductive AgendaAuthority where
  | presidium | councilOfChairs
def mayResubmit (sponsorConsidersNecessary : Bool) : ProposalOutcome → Bool
  | .failedPlenaryVote | .rejectedByProvince => sponsorConsidersNecessary
  | .other => false
def agendaAuthority : ReceivingBody → AgendaAuthority
  | .congress => .presidium
  | .standingCommittee => .councilOfChairs
theorem provincialRejectionAllowsResubmission :
    mayResubmit true .rejectedByProvince = true ∧
    agendaAuthority .standingCommittee = .councilOfChairs := ⟨rfl, rfl⟩
example : mayResubmit true .failedPlenaryVote = true := rfl
example : mayResubmit false .rejectedByProvince = false := rfl
example : agendaAuthority .congress = .presidium := rfl

end LocalLaw.«甘肃省».«甘南藏族自治州».«甘肃省甘南藏族自治州地方立法条例»
