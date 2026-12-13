import Std

/- 《黔东南苗族侗族自治州立法条例》
黔东南苗族侗族自治州人民代表大会 · 索引公布日 2026-04-08，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
-/

namespace LocalLaw.«贵州省».«黔东南苗族侗族自治州».«黔东南苗族侗族自治州立法条例»

/- 原文
第二条　本条例适用于自治州自治条例、单行条例、地方性法规的制定、修改、废止和解释，自治州人民政府制定的规章的备案审查等活动。
-/

/- 适用范围。四种立法活动覆盖自治州三类法规，备案审查覆盖州政府制定的规章。 -/
inductive Legislation where
  | autonomyRegulation | separateRegulation | localRegulation | governmentRule
inductive Activity where
  | enact | amend | repeal | interpret | filingReview

def inScope : Legislation → Activity → Bool
  | .governmentRule, .filingReview => true
  | .governmentRule, _ => false
  | _, .filingReview => false
  | _, _ => true

theorem scopeExamples :
    inScope .localRegulation .interpret = true ∧
    inScope .governmentRule .interpret = false := by decide

example : inScope .governmentRule .filingReview = true := by decide
example : inScope .separateRegulation .filingReview = false := by decide

/- 原文
第十四条　法制委员会根据各代表团和有关专门委员会的审议意见，对自治条例、单行条例、地方性法规案进行统一审议，向主席团提出审议结果报告及草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
-/

/- 统一审议与会议材料。法制委员会根据各代表团和有关专门委员会的意见统一审议并提交报告与修改稿，报告说明重要分歧，主席团会议审议通过后印发。 -/
structure BillReview where
  consideredDelegations : Bool
  consideredSpecialCommittees : Bool
  unifiedReview : Bool
  submittedReport : Bool
  submittedRevision : Bool
  importantDisagreement : Bool
  explainedInReport : Bool
  presidiumApproved : Bool

def mayCirculate (r : BillReview) : Bool :=
  r.consideredDelegations && r.consideredSpecialCommittees && r.unifiedReview &&
  r.submittedReport && r.submittedRevision &&
  (!r.importantDisagreement || r.explainedInReport) && r.presidiumApproved

theorem circulationRequiresApproval (r : BillReview) (h : mayCirculate r = true) :
    r.presidiumApproved = true ∧
      (r.importantDisagreement = true → r.explainedInReport = true) := by
  simp only [mayCirculate, Bool.and_eq_true] at h
  refine ⟨h.2, ?_⟩
  intro disagreement
  simpa [disagreement] using h.1.2

example : mayCirculate ⟨true, true, true, true, true, true, true, true⟩ = true := by decide
example : mayCirculate ⟨true, true, true, true, true, true, false, true⟩ = false := by decide

/- 原文
第三十六条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以协同制定相关法规，在本行政区域或者有关区域内实施。
-/

/- 区域协同立法。州人民代表大会及其常委会可按区域协调发展需要协同制定相关法规，在本行政区域或有关区域实施。 -/
inductive ParticipatingBody where
  | congress | standingCommittee | other
inductive ImplementationArea where
  | own | related | unrelated

def cooperativeAuthority (regionalNeed : Bool) (body : ParticipatingBody)
    (area : ImplementationArea) : Bool :=
  regionalNeed && (match body with
    | .congress | .standingCommittee => true
    | .other => false) && (match area with
    | .own | .related => true
    | .unrelated => false)

theorem authorityRequiresNeed (body : ParticipatingBody) (area : ImplementationArea) :
    cooperativeAuthority false body area = false := by rfl

example : cooperativeAuthority true .standingCommittee .related = true := by decide
example : cooperativeAuthority true .congress .unrelated = false := by decide

/- 原文
第四十三条　自治条例、单行条例、地方性法规明确授权有关国家机关对专门事项作出实施配套规定的，应当于自治条例、单行条例、地方性法规施行之日起一年内作出，自治条例、单行条例、地方性法规对实施配套规定制定期限另有规定的，从其规定。
-/

/- 配套规定制定期限。明确授权有关国家机关制定专门事项配套规定时，优先适用法规另定的期限，否则自施行日起一年内制定。 -/
def implementingDeadline (expressAuthorization : Bool)
    (oneYearFromCommencement : Nat) (specificDeadline : Option Nat) : Option Nat :=
  if expressAuthorization then some (specificDeadline.getD oneYearFromCommencement)
  else none

def implementingTimely (deadline : Option Nat) (issuanceDate : Nat) : Bool :=
  deadline.any (fun boundary => issuanceDate ≤ boundary)

theorem specificDeadlineControls (ordinary special : Nat) :
    implementingDeadline true ordinary (some special) = some special := rfl

example : implementingTimely (implementingDeadline true 365 none) 365 = true := by decide
example : implementingTimely (implementingDeadline true 365 (some 180)) 181 = false := by decide

/- 原文
第五十五条　法制委员会、有关专门委员会、法制工作机构经审查认为自治州人民政府制定的规章与同宪法、法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规和自治州人民代表大会及其常务委员会制定的自治条例、单行条例、地方性法规相抵触，或者存在合法性问题需要修改或者废止，而制定机关不予修改或者废止的，应当向主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定。
-/

/- 规章备案审查与撤销程序。审查发现规章抵触上位规范或存在须修改、废止的合法性问题，且制定机关不作修改或废止时，向主任会议提出撤销议案或建议，由主任会议决定提请常委会审议决定。 -/
def revocationProposalRequired (conflict legalityNeedsCorrection
    makerModifiedOrRepealed : Bool) : Bool :=
  (conflict || legalityNeedsCorrection) && !makerModifiedOrRepealed

def submitRevocationToStandingCommittee (conflict legalityNeedsCorrection
    makerModifiedOrRepealed directorsDecidedToSubmit : Bool) : Bool :=
  revocationProposalRequired conflict legalityNeedsCorrection makerModifiedOrRepealed &&
  directorsDecidedToSubmit

theorem submissionRequiresDirectors (conflict legality corrected submit : Bool)
    (h : submitRevocationToStandingCommittee conflict legality corrected submit = true) :
    submit = true := by
  cases submit <;> simp_all [submitRevocationToStandingCommittee]

example : submitRevocationToStandingCommittee false true false true = true := by decide
example : revocationProposalRequired true false true = false := by decide

end LocalLaw.«贵州省».«黔东南苗族侗族自治州».«黔东南苗族侗族自治州立法条例»
