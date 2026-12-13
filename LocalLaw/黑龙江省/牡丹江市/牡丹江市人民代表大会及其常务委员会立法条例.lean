import Std

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
牡丹江市人民代表大会 · 索引公布日 2025-03-28，施行日 2025-03-28
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
-/

namespace LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市人民代表大会及其常务委员会立法条例»

/- 原文
第五十七条　提案人应当按照市人民代表大会常务委员会立法计划规定的时限提报地方性法规案，延期提报的，应当提交书面报告，并向主任会议说明。
-/

/- 延期提报。延期提报须提交书面报告并向主任会议说明。 -/
def submissionProcedure (onTime writtenReport explainedToDirectors : Bool) : Bool :=
  onTime || (writtenReport && explainedToDirectors)

theorem submissionProcedure_iff (onTime writtenReport explainedToDirectors : Bool) :
    submissionProcedure onTime writtenReport explainedToDirectors = true ↔
      onTime = true ∨ (writtenReport = true ∧ explainedToDirectors = true) := by
  cases onTime <;> cases writtenReport <;> cases explainedToDirectors <;> decide

example : submissionProcedure false true true = true := by decide
example : submissionProcedure false true false = false := by decide

/- 原文
第六十三条　市人民政府提出的地方性法规案，应当经市人民政府常务会议或者全体会议讨论通过，并由市长签署。
-/

/- 市人民政府提出的地方性法规案。市政府常务会议或全体会议讨论通过，且须由市长签署。 -/
def governmentBillProcedure (executiveApproved plenaryApproved mayorSigned : Bool) : Bool :=
  (executiveApproved || plenaryApproved) && mayorSigned

theorem governmentBillProcedure_iff (executiveApproved plenaryApproved mayorSigned : Bool) :
    governmentBillProcedure executiveApproved plenaryApproved mayorSigned = true ↔
      (executiveApproved = true ∨ plenaryApproved = true) ∧ mayorSigned = true := by
  cases executiveApproved <;> cases plenaryApproved <;> cases mayorSigned <;> decide

example : governmentBillProcedure false true true = true := by decide
example : governmentBillProcedure true false false = false := by decide

/- 原文
第六十六条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出。
-/

/- 表决未获通过后的重新提出。全体会议表决未获通过时，认为必须制定的提案人可以依程序重新提出。 -/
def resubmissionProcedure (failedVote deemedNecessary followedProcedure : Bool) : Bool :=
  failedVote && deemedNecessary && followedProcedure

theorem resubmissionProcedure_iff (failedVote deemedNecessary followedProcedure : Bool) :
    resubmissionProcedure failedVote deemedNecessary followedProcedure = true ↔
      failedVote = true ∧ deemedNecessary = true ∧ followedProcedure = true := by
  cases failedVote <;> cases deemedNecessary <;> cases followedProcedure <;> decide

example : resubmissionProcedure true true true = true := by decide
example : resubmissionProcedure true false true = false := by decide

end LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市人民代表大会及其常务委员会立法条例»
