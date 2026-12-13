import Std

/- 《合肥市人民代表大会及其常务委员会立法条例》
合肥市人民代表大会常务委员会 · 施行日 2001-07-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市人民代表大会及其常务委员会立法条例»

/- 原文
第二条　市人民代表大会及其常务委员会制定、修改、废止和解释法规，适用本条例。
-/

/- 适用范围。适用于市人大及其常委会制定、修改、废止和解释法规 -/
inductive LegislativeAction where
  | enact | amend | repeal | interpret | other
def covered (cityCongressOrCommittee : Bool) (action : LegislativeAction) : Bool :=
  match action with
  | .other => false
  | _ => cityCongressOrCommittee
theorem interpretationCovered : covered true .interpret = true := rfl
example : covered true .repeal = true := by decide
example : covered false .enact = false := by decide

/- 原文
第四条　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的法规进行补充和修改，但是不得同该法规的基本原则相抵触。
-/

/- 闭会期间补充修改。常委会闭会期间补充或修改市人大所制定法规须遵守其基本原则 -/
def committeeAmendment (inRecess congressLaw respectsPrinciples : Bool) : Bool :=
  inRecess && congressLaw && respectsPrinciples
theorem conflictPrecludesAmendment :
    committeeAmendment true true false = false := rfl
example : committeeAmendment true true true = true := by decide
example : committeeAmendment false true true = false := by decide

/- 原文
第十一条　市人民代表大会法制委员会根据各代表团的审议意见和其他方面的意见对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
-/

/- 统一审议及印发。法制委员会统一审议并提交报告与修改稿，重要分歧须在报告中说明，主席团审议通过后印发 -/
def reviewForCirculation (unifiedReview report draft dissent explained presidiumApproved : Bool) : Bool :=
  unifiedReview && report && draft && (!dissent || explained) && presidiumApproved
theorem dissentMustBeExplained :
    reviewForCirculation true true true true false true = false := rfl
example : reviewForCirculation true true true true true true = true := by decide
example : reviewForCirculation true true true false false false = false := by decide

/- 原文
第二十二条　经市人民代表大会常务委员会会议一次审议即可以交付表决的法规案，在全体会议上听取提案人的说明，印发或者听取有关专门委员会或者工作委员会的审查意见，由分组会议审议；法制委员会在全体会议上作关于法规草案审议结果的报告，并提出法规草案表决稿。
-/

/- 一次审议程序。全体会议听取提案说明，印发或听取委员会审查意见，分组审议，法制委员会作报告并提出表决稿 -/
def singleReview (sponsorHeard reviewPrinted reviewHeard groupReview reportToPlenary votingDraft : Bool) : Bool :=
  sponsorHeard && (reviewPrinted || reviewHeard) && groupReview && reportToPlenary && votingDraft
theorem writtenReviewSuffices : singleReview true true false true true true = true := rfl
example : singleReview true false true true true true = true := by decide
example : singleReview true false false true true true = false := by decide

/- 原文
第三十条　列入市人民代表大会常务委员会会议审议的法规案，因各方面意见分歧较大搁置满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程的，由主任会议向常务委员会报告，该法规案终止审议。
-/

/- 终止审议。因较大分歧搁置满两年，或暂不表决且两年未再次列入议程，主任会议报告并终止审议 -/
def endReview (listed disagreement deferred relisted : Bool) (shelvedYears deferredYears : Nat) : Bool :=
  listed && ((disagreement && decide (2 ≤ shelvedYears)) ||
    (deferred && !relisted && decide (2 ≤ deferredYears)))
theorem twoYearsWithoutRelisting : endReview true false true false 0 2 = true := by decide
example : endReview true true false false 2 0 = true := by decide
example : endReview true false true true 0 2 = false := by decide

/- 原文
第四十条　交付市人民代表大会及其常务委员会全体会议表决未获通过的法规案，如果提案人仍然认为应当制定该法规，可以按照本条例规定的程序重新提出，由主席团或者主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请下一次市人民代表大会会议审议决定。
-/

/- 未通过议案重新提出。提案人仍认为有必要时可依程序重提，全体会议未通过且属市人大会议的须提请下次市人大 -/
def resubmissionRoute (rejected necessary procedure congress : Bool) : Option Bool :=
  if rejected && necessary && procedure then some congress else none
theorem congressRejectionReturnsToCongress :
    resubmissionRoute true true true true = some true := rfl
example : resubmissionRoute true true true false = some false := by decide
example : resubmissionRoute true false true true = none := by decide

end LocalLaw.«安徽省».«合肥市».«合肥市人民代表大会及其常务委员会立法条例»
