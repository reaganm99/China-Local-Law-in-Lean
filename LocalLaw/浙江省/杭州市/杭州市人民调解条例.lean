import Std

/- 《杭州市人民调解条例》
杭州市人民代表大会常务委员会 · 索引公布日 2005-11-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市人民调解条例»

/- 原文
第二十四条　对人民法院或者其他单位转告、群众告知、人民调解员自己得知属于人民调解委员会受理范围的纠纷，人民调解委员会可以主动调解，但纠纷当事人表示异议的除外。
-/

/- 人民调解委员会主动调解。纠纷在受理范围内且由规定途径得知时，任何当事人提出异议即排除主动调解 -/
def mayInitiate (inScope referred notified learned objection : Bool) : Bool :=
  inScope && (referred || notified || learned) && !objection

theorem objectionBarsInitiative (inScope referred notified learned : Bool) :
    mayInitiate inScope referred notified learned true = false := by
  simp [mayInitiate]

example : mayInitiate true false true false false = true := by decide
example : mayInitiate true true false false true = false := by decide

/- 原文
第三十九条　人民调解委员会调解纠纷，一般在一个月内调结。如有特殊情况不能在一个月内调结的，经纠纷双方当事人同意可以继续调解。
-/

/- 特殊情形下的继续调解。因特殊情况不能在一个月内调结的，经双方当事人同意可以继续调解 -/
def mayExtend (special unableInMonth firstAgrees secondAgrees : Bool) : Bool :=
  special && unableInMonth && firstAgrees && secondAgrees

theorem extensionRequiresBothParties (special unableInMonth : Bool) :
    mayExtend special unableInMonth false true = false ∧
    mayExtend special unableInMonth true false = false := by
  simp [mayExtend]

example : mayExtend true true true true = true := by decide
example : mayExtend false true true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市人民调解条例»


/- 《杭州市人民调解条例》
杭州市人民代表大会常务委员会 · 索引公布日 2005-11-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市人民调解条例».Extra6

/- 原文
第六条　人民调解委员会调解民间纠纷不收费。
-/

/- 人民调解免费规则。人民调解委员会调解民间纠纷不得收费 -/
def mediationFeePermitted (feeProposed peopleMediationCommittee civilDisputeMediation : Bool) : Bool :=
  feeProposed && !(peopleMediationCommittee && civilDisputeMediation)

theorem mediationFeePermittedBoundary :
    mediationFeePermitted true true false = true ∧ mediationFeePermitted true true true = false := by decide

example : mediationFeePermitted true true false = true := by decide
example : mediationFeePermitted true true true = false := by decide

/- 原文
第二十一条　人民调解委员会调解的民间纠纷，包括发生在公民与公民之间、公民与法人之间、公民与其他社会组织之间涉及民事权利义务争议的各种纠纷。
-/

/- 民间纠纷的主体及权利义务范围。公民与公民、法人或其他社会组织间的民事权利义务纠纷可调解 -/
def civilDisputeMediationScope (citizenParty otherCitizen legalPerson otherSocialOrganization civilRightsOrObligationsDispute : Bool) : Bool :=
  citizenParty && (otherCitizen || legalPerson || otherSocialOrganization) && civilRightsOrObligationsDispute

theorem civilDisputeMediationScopeBoundary :
    civilDisputeMediationScope true true true true true = true ∧ civilDisputeMediationScope true true true true false = false := by decide

example : civilDisputeMediationScope true true true true true = true := by decide
example : civilDisputeMediationScope true true true true false = false := by decide

/- 原文
第四十七条　对纠纷当事人因不履行调解协议或者达成调解协议后又反悔，起诉到人民法院的民事案件，承办该纠纷调解的人民调解委员会应人民法院的要求应当配合对该案件的审判工作。
-/

/- 原调解委员会配合审判的条件。调解协议不履行或反悔诉至法院，原调解委员会应法院要求配合审判 -/
def mediationCommitteeCourtCooperation (nonperformance repudiation civilCaseFiled originalMediationCommittee requestedByCourt : Bool) : Bool :=
  (nonperformance || repudiation) && civilCaseFiled && originalMediationCommittee && requestedByCourt

theorem mediationCommitteeCourtCooperationBoundary :
    mediationCommitteeCourtCooperation true true true true true = true ∧ mediationCommitteeCourtCooperation true true true true false = false := by decide

example : mediationCommitteeCourtCooperation true true true true true = true := by decide
example : mediationCommitteeCourtCooperation true true true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市人民调解条例».Extra6
