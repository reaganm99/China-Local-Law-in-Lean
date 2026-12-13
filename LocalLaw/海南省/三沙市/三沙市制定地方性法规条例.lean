import Std

/- 《三沙市制定地方性法规条例》
三沙市人民代表大会 · 索引公布日 2026-06-25，施行日 2026-06-25
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
-/

namespace LocalLaw.«海南省».«三沙市».«三沙市制定地方性法规条例»

/- 原文
第二条　本市地方性法规的制定、修改、废止和解释，以及其它相关立法活动，适用本条例。
-/

/- 立法活动范围。制定、修改、废止、解释及其他相关地方立法活动适用 -/
inductive Activity where
  | enactment | amendment | repeal | interpretation | relatedLegislation | unrelated

def localLegislativeActivity : Activity → Bool
  | .enactment | .amendment | .repeal | .interpretation | .relatedLegislation => true
  | .unrelated => false

theorem interpretationIsCovered : localLegislativeActivity .interpretation = true := rfl

example : localLegislativeActivity .enactment = true := by decide
example : localLegislativeActivity .unrelated = false := by decide

/- 原文
第八条　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省级地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对设区的市制定地方性法规的事项另有规定的，从其规定。
-/

/- 通常事项立法权限。在法律没有特别规定的通常情形下，市立法应有实际需要、属于依法可立法事项且不与上位规范抵触 -/
def ordinaryLocalLegislation (localNeed competentSubject consistentWithHigherLaw : Bool) : Bool := localNeed && competentSubject && consistentWithHigherLaw
theorem ordinaryLocalLegislationRequiresConsistentWithHigherLaw (localNeed competentSubject consistentWithHigherLaw : Bool) (h : ordinaryLocalLegislation localNeed competentSubject consistentWithHigherLaw = true) : consistentWithHigherLaw = true := by
  simp [ordinaryLocalLegislation, Bool.and_eq_true] at h
  grind

example : ordinaryLocalLegislation true true true = true := by decide
example : ordinaryLocalLegislation true true false = false := by decide

/- 原文
第二十七条　列入大会议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止。
-/

/- 交付表决前撤回。已列入大会议程的法规案，在交付表决前经提案人请求并说明理由、主席团同意及向大会报告后终止审议 -/
def withdrawalEndsReview (onAgenda beforeVoteSubmission sponsorRequest reasonGiven presidiumApproval reportedToAssembly : Bool) : Bool := onAgenda && beforeVoteSubmission && sponsorRequest && reasonGiven && presidiumApproval && reportedToAssembly
theorem withdrawalEndsReviewRequiresPresidiumApproval (onAgenda beforeVoteSubmission sponsorRequest reasonGiven presidiumApproval reportedToAssembly : Bool) (h : withdrawalEndsReview onAgenda beforeVoteSubmission sponsorRequest reasonGiven presidiumApproval reportedToAssembly = true) : presidiumApproval = true := by
  simp [withdrawalEndsReview, Bool.and_eq_true] at h
  grind

example : withdrawalEndsReview true true true true true true = true := by decide
example : withdrawalEndsReview true true true true false true = false := by decide

/- 原文
第二十九条　市人大常委会制定除应当由市人民代表大会制定的地方性法规以外，属其职权范围内的地方性法规；在市人民代表大会闭会期间，可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该地方性法规的基本原则相抵触。
-/

/- 部分补充和修改。常委会在市人民代表大会闭会期间可以部分补充和修改大会制定的法规，但须符合原法规基本原则 -/
def partialAssemblyLawAmendment (assemblyLaw recess partialChange consistentWithBasicPrinciples : Bool) : Bool := assemblyLaw && recess && partialChange && consistentWithBasicPrinciples
theorem partialAssemblyLawAmendmentRequiresConsistentWithBasicPrinciples (assemblyLaw recess partialChange consistentWithBasicPrinciples : Bool) (h : partialAssemblyLawAmendment assemblyLaw recess partialChange consistentWithBasicPrinciples = true) : consistentWithBasicPrinciples = true := by
  simp [partialAssemblyLawAmendment, Bool.and_eq_true] at h
  grind

example : partialAssemblyLawAmendment true true true true = true := by decide
example : partialAssemblyLawAmendment true true true false = false := by decide

/- 原文
第三十六条　拟提请市人大常委会会议审议的地方性法规案，应当在会议举行的十五日前将法规案送市人大常委会；未按规定期限送达的，一般不列入该次市人大常委会会议议程。
-/

/- 送达期限。拟提请市人大常委会审议的法规案应提前至少十五日送交，逾期一般不列入当次议程 -/
def ordinaryAgendaEligibility (daysBefore : Nat) : Bool := 15 ≤ daysBefore
theorem lateSubmissionExcludedByDefault (d : Nat) (late : d < 15) : ordinaryAgendaEligibility d = false := by
  simp [ordinaryAgendaEligibility, Nat.not_le.mpr late]

example : ordinaryAgendaEligibility 15 = true := by decide
example : ordinaryAgendaEligibility 14 = false := by decide

/- 原文
第六十二条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，提案人认为必须制定该法规的，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。
-/

/- 重新提出后列入议程。全体会议表决未通过、提案人认为必须制定且依法重新提出时，由相应主席团或主任会议决定是否列入议程 -/
def reintroducedBillOnAgenda (failedFullMeetingVote sponsorDeemsNecessary reintroducedByProcedure agendaApproval : Bool) : Bool := failedFullMeetingVote && sponsorDeemsNecessary && reintroducedByProcedure && agendaApproval
theorem reintroducedBillOnAgendaRequiresAgendaApproval (failedFullMeetingVote sponsorDeemsNecessary reintroducedByProcedure agendaApproval : Bool) (h : reintroducedBillOnAgenda failedFullMeetingVote sponsorDeemsNecessary reintroducedByProcedure agendaApproval = true) : agendaApproval = true := by
  simp [reintroducedBillOnAgenda, Bool.and_eq_true] at h
  grind

example : reintroducedBillOnAgenda true true true true = true := by decide
example : reintroducedBillOnAgenda true true true false = false := by decide

/- 原文
第六十八条　本条例自公布之日起施行。
-/

/- 施行起点。以公布日为施行起点 -/
def effectiveOnOrAfterPublication (publicationDay currentDay : Nat) : Bool := publicationDay ≤ currentDay
theorem effectiveOnPublicationDay (d : Nat) : effectiveOnOrAfterPublication d d = true := by
  simp [effectiveOnOrAfterPublication]

example : effectiveOnOrAfterPublication 4 4 = true := by decide
example : effectiveOnOrAfterPublication 4 3 = false := by decide

end LocalLaw.«海南省».«三沙市».«三沙市制定地方性法规条例»
