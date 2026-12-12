import Std

/- 《宁夏回族自治区技术市场管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2019-03-26，施行日 2019-03-26
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区技术市场管理条例»

/- 原文
第十七条　技术合同的研究开发方、转让方、顾问方和服务方应当自合同成立之日起30日内，向所在地的技术市场主管部门申请认定登记。
从区外引进技术，技术受让方应当自合同成立之日起30日内，向所在地技术市场主管部门备案。
-/

/- 合同认定登记与备案。研究开发方、转让方、顾问方和服务方申请认定登记，区外引进技术的受让方办理备案。两项手续均以合同成立后30日为期限，并向所在地技术市场主管部门办理。 -/
inductive ContractParty17 where
  | developer | transferor | consultant | serviceProvider | transferee | other

def registrationRequired17 : ContractParty17 → Bool
  | .developer | .transferor | .consultant | .serviceProvider => true
  | _ => false

def filingRequired17 (party : ContractParty17) (introducedFromOutside : Bool) : Bool :=
  match party with
  | .transferee => introducedFromOutside
  | _ => false

def timelyLocalSubmission17 (daysSinceFormation : Nat) (toLocalAuthority : Bool) : Bool :=
  toLocalAuthority && decide (daysSinceFormation ≤ 30)

theorem outsideTransfereeFilingOnDayThirty :
    filingRequired17 .transferee true && timelyLocalSubmission17 30 true = true := by decide

example : registrationRequired17 .consultant && timelyLocalSubmission17 12 true = true := by decide
example : filingRequired17 .transferee true && timelyLocalSubmission17 31 true = false := by decide
example : timelyLocalSubmission17 10 false = false := by decide

/- 原文
第二十条　当事人对技术市场主管部门的认定结论有异议的，可以在收到认定结论之日起15日内，按行政复议程序申请复议。
-/

/- 行政复议申请。当事人对主管部门的认定结论有异议的，可以在收到结论后15日内按行政复议程序申请复议。 -/
def mayApplyForReview20
    (isParty disputesFinding followsReviewProcedure : Bool) (daysSinceReceipt : Nat) : Bool :=
  isParty && disputesFinding && followsReviewProcedure && decide (daysSinceReceipt ≤ 15)

theorem reviewApplicationDeadline :
    mayApplyForReview20 true true true 15 = true ∧
    mayApplyForReview20 true true true 16 = false := by decide

example : mayApplyForReview20 true true true 8 = true := by decide
example : mayApplyForReview20 true true false 8 = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区技术市场管理条例»
