import Std

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
益阳市人民代表大会 · 索引公布日 2025-06-21，施行日 2025-06-21
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
-/

namespace LocalLaw.«湖南省».«益阳市».«益阳市人民代表大会及其常务委员会制定地方性法规条例»

/- 原文
第四十九条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。
-/

/- 法规案未获通过后的重新提出及审议机关。交付全体会议表决未获通过，且提案人认为必须制定时，可按程序重提；原未获市人大通过的应提请市人大审议决定 -/
inductive ReconsideringBody where
  | assembly
  | standingCommittee
  deriving DecidableEq

def resubmissionBody (originalBody : ReconsideringBody)
    (rejectedAtPlenary sponsorDeemsNecessary followsProcedure : Bool) :
    Option ReconsideringBody :=
  if rejectedAtPlenary && sponsorDeemsNecessary && followsProcedure then
    some originalBody
  else none

theorem assemblyReconsidersItsRejectedBill :
    resubmissionBody .assembly true true true = some .assembly := by decide

example : resubmissionBody .standingCommittee true true true =
    some .standingCommittee := by decide
example : resubmissionBody .assembly true false true = none := by decide

/- 原文
第五十七条　地方性法规不溯及既往，但为了更好地保护公民、法人和其他组织的权益而作的特别规定除外。
-/

/- 地方性法规原则上不溯及既往的例外。为更好保护有关主体权益而作的特别规定属于该条溯及既往例外 -/
def qualifiesForRetroactivityException
    (specialProvision madeForBetterProtection : Bool) : Bool :=
  specialProvision && madeForBetterProtection

theorem betterProtectionAloneDoesNotTriggerException :
    qualifiesForRetroactivityException false true = false := by decide

example : qualifiesForRetroactivityException true true = true := by decide
example : qualifiesForRetroactivityException true false = false := by decide

end LocalLaw.«湖南省».«益阳市».«益阳市人民代表大会及其常务委员会制定地方性法规条例»


/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
益阳市人民代表大会 · 索引公布日 2025-06-21，施行日 2025-06-21
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
-/

namespace LocalLaw.«湖南省».«益阳市».«益阳市人民代表大会及其常务委员会制定地方性法规条例».Extra23

/- 原文
第二十三条　市人民代表大会常务委员会会议审议地方性法规案，主要审议地方性法规草案是否与宪法、法律、行政法规和本省的地方性法规相抵触，是否符合本市实际，地方性法规草案的体例、结构、用语是否规范。
-/

/- 市人民代表大会常务委员会会议审议地方性法规案。会议主要审查草案是否与宪法、法律、行政法规和本省地方性法规相抵触，是否符合本市实际，以及体例、结构、用语是否规范。 -/
structure DraftReview where
  constitutionChecked : Bool
  statutesChecked : Bool
  administrativeRegulationsChecked : Bool
  provincialRegulationsChecked : Bool
  localConditionsChecked : Bool
  formChecked : Bool
  structureChecked : Bool
  wordingChecked : Bool

def coversPrincipalReviewMatters (review : DraftReview) : Bool :=
  review.constitutionChecked && review.statutesChecked &&
    review.administrativeRegulationsChecked && review.provincialRegulationsChecked &&
    review.localConditionsChecked && review.formChecked &&
    review.structureChecked && review.wordingChecked

theorem reviewCoversProvincialRegulations (review : DraftReview)
    (h : coversPrincipalReviewMatters review = true) :
    review.provincialRegulationsChecked = true := by
  simp only [coversPrincipalReviewMatters, Bool.and_eq_true] at h
  exact h.1.1.1.1.2

example : coversPrincipalReviewMatters ⟨true, true, true, true, true, true, true, true⟩ =
    true := by decide

example : coversPrincipalReviewMatters ⟨true, true, true, false, true, true, true, true⟩ =
    false := by decide

end LocalLaw.«湖南省».«益阳市».«益阳市人民代表大会及其常务委员会制定地方性法规条例».Extra23
