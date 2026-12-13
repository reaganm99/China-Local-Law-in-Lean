import Std

/- 《鞍山市人民代表大会及其常务委员会立法条例》
鞍山市人民代表大会 · 索引公布日 2025-04-11，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市人民代表大会及其常务委员会立法条例»

/- 原文
第九条　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和辽宁省地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对设区的市制定地方性法规的事项另有规定的，从其规定。
-/

/- 市级地方性法规制定的事项范围及上位规范约束。在符合本市具体情况和实际需要且不与上位规范抵触的前提下，法律另有事项范围规定时从其规定。 -/
def subjectWithinLegislativeScope (localNeed noConflict usualScope : Bool)
    (statutoryScope : Option Bool) : Bool :=
  localNeed && noConflict && statutoryScope.getD usualScope

theorem statutoryScopeOverridesDefault (localNeed noConflict : Bool) :
    subjectWithinLegislativeScope localNeed noConflict true (some false) = false := by
  simp [subjectWithinLegislativeScope]

example : subjectWithinLegislativeScope true true true none = true := by decide
example : subjectWithinLegislativeScope true false false (some true) = false := by decide

/- 原文
第十六条　市人民政府提出的立法建议项目，应当由市司法行政部门汇总市人民政府各职能部门的意见，经市人民政府常务会议讨论通过后，报送常务委员会。
-/

/- 市人民政府立法建议项目报送程序。市司法行政部门汇总各职能部门意见，经市政府常务会议讨论通过后报送常委会。 -/
def readyForSubmission (opinionsCompiled approvedByExecutiveMeeting : Bool) : Bool :=
  opinionsCompiled && approvedByExecutiveMeeting

theorem compilationAloneDoesNotQualify (opinionsCompiled approvedByExecutiveMeeting : Bool)
    (h : approvedByExecutiveMeeting = false) :
    readyForSubmission opinionsCompiled approvedByExecutiveMeeting = false := by
  simp [readyForSubmission, h]

example : readyForSubmission true true = true := by decide
example : readyForSubmission false true = false := by decide

/- 原文
第五十九条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该法规，可以按照法定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。
-/

/- 未获通过的地方性法规案的重新提出。提案人认为必须制定的未通过法规案，可以依法重新提出；未获市人民代表大会通过的法规案应提请该大会审议决定。 -/
inductive PreviousVote
  | rejectedByCongress
  | rejectedByStandingCommittee
  | adopted

def congressReviewRequiredOnRenewal
    (vote : PreviousVote) (sponsorConsidersNecessary lawfulRenewal : Bool) : Bool :=
  match vote with
  | .rejectedByCongress => sponsorConsidersNecessary && lawfulRenewal
  | _ => false

theorem renewedRejectedCongressBillGoesToCongress (vote : PreviousVote)
    (hv : vote = .rejectedByCongress) (necessary lawful : Bool)
    (hn : necessary = true) (hl : lawful = true) :
    congressReviewRequiredOnRenewal vote necessary lawful = true := by
  simp [congressReviewRequiredOnRenewal, hv, hn, hl]

example : congressReviewRequiredOnRenewal .rejectedByCongress true true = true := by decide
example : congressReviewRequiredOnRenewal .rejectedByStandingCommittee true true = false :=
  by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市人民代表大会及其常务委员会立法条例»
