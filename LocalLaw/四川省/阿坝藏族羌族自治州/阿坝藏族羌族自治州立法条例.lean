import Std

/- 《阿坝藏族羌族自治州立法条例》
阿坝藏族羌族自治州人民代表大会 · 索引公布日 2018-06-11，施行日 2018-08-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
-/

namespace LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州立法条例»

/- 原文
第二条　自治州人民代表大会及其常务委员会制定、修改、废止地方性法规、自治条例、单行条例，自治州人民政府规章的备案审查，适用本条例。
-/

/- 条例适用范围。覆盖州人大及常委会的三类立法行为，以及州政府规章的备案审查。 -/
inductive AbaActor where
  | congress | standingCommittee | government
inductive AbaInstrument where
  | localRegulation | autonomyRegulation | separateRegulation | governmentRule
inductive AbaAction where
  | enact | amend | repeal | filingReview

def abaLegislationApplies : AbaActor → AbaInstrument → AbaAction → Bool
  | _, .governmentRule, .filingReview => true
  | .government, _, _ => false
  | _, .governmentRule, _ => false
  | _, _, .filingReview => false
  | _, _, _ => true

theorem governmentRuleReviewCovered (actor : AbaActor) :
    abaLegislationApplies actor .governmentRule .filingReview = true := by
  cases actor <;> rfl

example : abaLegislationApplies .standingCommittee .separateRegulation .repeal = true := by decide
example : abaLegislationApplies .government .autonomyRegulation .amend = false := by decide

/- 原文
第五条　自治州人民代表大会闭会期间，自治州人民代表大会常务委员会可以对自治州人民代表大会制定的地方性法规进行部分修改，但不得与其制定的原则相抵触。
-/

/- 闭会期间部分修改。常委会在州人大闭会期间可以部分修改州人大制定的地方性法规，条件包括不抵触制定原则。 -/
def abaPartialAmendmentAllowed
    (congressInSession congressEnactedLocalRegulation isPartial conflictsWithPrinciples : Bool) : Bool :=
  !congressInSession && congressEnactedLocalRegulation && isPartial && !conflictsWithPrinciples

theorem conflictBarsPartialAmendment (inSession congressEnacted isPartial : Bool) :
    abaPartialAmendmentAllowed inSession congressEnacted isPartial true = false := by
  simp [abaPartialAmendmentAllowed]

example : abaPartialAmendmentAllowed false true true false = true := by decide
example : abaPartialAmendmentAllowed true true true false = false := by decide

/- 原文
第二十条　自治州人民代表大会闭会期间，向自治州人民代表大会提出地方性法规、自治条例和单行条例案，可以先向自治州人民代表大会常务委员会提出，经常务委员会会议审议后，决定提请自治州人民代表大会审议表决。
-/

/- 闭会期间立法案先行提交程序。向州人大提出的三类条例案可在闭会时先交常委会，经常委会会议审议并决定后交州人大审议表决。 -/
def abaStandingCommitteeReferral
    (congressInSession coveredBill firstSubmittedToCommittee committeeDeliberated committeeDecidedToRefer : Bool)
    : Bool :=
  !congressInSession && coveredBill && firstSubmittedToCommittee &&
    committeeDeliberated && committeeDecidedToRefer

theorem deliberationRequiredForReferral (inSession covered submitted decided : Bool) :
    abaStandingCommitteeReferral inSession covered submitted false decided = false := by
  simp [abaStandingCommitteeReferral]

example : abaStandingCommitteeReferral false true true true true = true := by decide
example : abaStandingCommitteeReferral false true true true false = false := by decide

/- 原文
第四十九条　应当制定地方性法规，但条件尚不成熟的，因行政管理迫切需要，自治州人民政府可以先行制定规章。
前款规定的规章实施满两年，需要继续实施规章所规定的行政措施的，自治州人民政府应当及时向自治州人民代表大会或者常务委员会提出制定地方性法规的议案。未提出的，该规章所规定的行政措施自行失效。
-/

/- 先行规章与行政措施失效。应制定地方性法规、条件未成熟且行政管理迫切时可先制定规章。该规章实施满两年且需继续实施行政措施时应及时提出立法案，未提出则该措施自行失效。 -/
def abaInterimRuleAllowed
    (localRegulationRequired conditionsMature administrationUrgent : Bool) : Bool :=
  localRegulationRequired && !conditionsMature && administrationUrgent

def abaInterimBillRequired
    (interimRuleUnderArticle twoYearsCompleted measureStillNeeded : Bool) : Bool :=
  interimRuleUnderArticle && twoYearsCompleted && measureStillNeeded

def abaInterimMeasureExpires
    (interimRuleUnderArticle twoYearsCompleted measureStillNeeded billSubmitted : Bool) : Bool :=
  abaInterimBillRequired interimRuleUnderArticle twoYearsCompleted measureStillNeeded && !billSubmitted

theorem unfiledMeasureExpiresAfterTwoYears :
    abaInterimMeasureExpires true true true false = true := by decide

example : abaInterimRuleAllowed true false true = true := by decide
example : abaInterimRuleAllowed true true true = false := by decide
example : abaInterimMeasureExpires true false true false = false := by decide
example : abaInterimMeasureExpires true true true true = false := by decide

/- 原文
第五十七条　自治州人民代表大会及其常务委员会制定、修改和废止地方性法规、自治条例、单行条例，应当在提请自治州人民代表大会或者常务委员会审议表决一个月前，将法规草案送省人民代表大会有关专门委员会和常务委员会有关工作机构征求意见。
-/

/- 审议表决前向省人大有关机构征求意见。提请审议表决前须至少提前一个月把草案送省人大有关专门委员会和常委会有关工作机构征求意见。 -/
def abaProvincialConsultationCompliant
    (atLeastOneMonthBefore sentToSpecialCommittee sentToStandingCommitteeOffice forComments : Bool)
    : Bool :=
  atLeastOneMonthBefore && sentToSpecialCommittee && sentToStandingCommitteeOffice && forComments

theorem bothProvincialRecipientsRequired (inTime sentToSpecialCommittee forComments : Bool) :
    abaProvincialConsultationCompliant inTime sentToSpecialCommittee false forComments = false := by
  simp [abaProvincialConsultationCompliant]

example : abaProvincialConsultationCompliant true true true true = true := by decide
example : abaProvincialConsultationCompliant false true true true = false := by decide

end LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州立法条例»
