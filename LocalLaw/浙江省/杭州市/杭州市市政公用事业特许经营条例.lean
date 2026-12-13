import Std

/- 《杭州市市政公用事业特许经营条例》
杭州市人民代表大会常务委员会 · 索引公布日 2007-04-02
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市市政公用事业特许经营条例»

/- 原文
第十二条　市政府可以根据市政公用项目的不同特点收取特许经营权使用费，法律法规另有规定的除外。
特许经营权使用费应当专项用于市政公用事业，不得挪作他用，并依法接受审计监督。
-/

/- 特许经营权使用费的收取。按项目特点判断收取，法律法规另有规定时不适用本条一般授权 -/
def generalFeeAuthorization (projectSupportsFee separatelyRegulated : Bool) : Bool :=
  projectSupportsFee && !separatelyRegulated

theorem feeExceptionControls (projectSupportsFee : Bool) :
    generalFeeAuthorization projectSupportsFee true = false := by
  cases projectSupportsFee <;> decide

example : generalFeeAuthorization true false = true := by decide
example : generalFeeAuthorization true true = false := by decide

/- 原文
第十八条　特许经营期限届满，应当按本条例规定重新选择项目的特许经营者。
特许经营者的重新确定应当于特许经营期限届满六个月前完成。
-/

/- 期限届满前重新确定特许经营者。重新确定须按条例规定选择，并至迟在期限届满前六个月完成 -/
def reselectionCompliant (followsOrdinance : Bool) (monthsBeforeExpiry : Nat) : Bool :=
  followsOrdinance && decide (6 ≤ monthsBeforeExpiry)

theorem sixMonthBoundaryRequiresProcedure (followsOrdinance : Bool) :
    reselectionCompliant followsOrdinance 6 = followsOrdinance := by
  cases followsOrdinance <;> decide

example : reselectionCompliant true 6 = true := by decide
example : reselectionCompliant true 5 = false := by decide
example : reselectionCompliant false 8 = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市市政公用事业特许经营条例»


/- 《杭州市市政公用事业特许经营条例》
杭州市人民代表大会常务委员会 · 索引公布日 2007-04-02
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市市政公用事业特许经营条例».Extra9

/- 原文
第九条　社会公众享有对特许经营的知情权和监督权，对侵害公众合法权益的行为有权进行投诉、举报。
-/

/- 知情监督和投诉举报权。公众享有特许经营知情监督权，对侵害公众合法权益的行为有权投诉举报 -/
def publicFranchiseComplaintRight (memberOfPublic concessionActivity infringementOfPublicLegitimateInterest : Bool) : Bool :=
  memberOfPublic && concessionActivity && infringementOfPublicLegitimateInterest

theorem publicFranchiseComplaintRightBoundary :
    publicFranchiseComplaintRight true true true = true ∧ publicFranchiseComplaintRight true true false = false := by decide

example : publicFranchiseComplaintRight true true true = true := by decide
example : publicFranchiseComplaintRight true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市市政公用事业特许经营条例».Extra9
