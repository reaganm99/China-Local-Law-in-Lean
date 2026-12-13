import Std

/- 《包头市城市房地产开发经营管理条例》
包头市人民代表大会常务委员会 · 索引公布日 1998-07-31，施行日 1998-07-31
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市城市房地产开发经营管理条例»

/- 原文
第二十九条　房地产开发企业在取得房地产开发项目验收合格证书三十日内，申请办理房地产权属登记手续。
销售的商品房由购买人在销售合同签订后的三十日内，预售的商品房由预购人在结算之日起的三十日内，办理房地产权属证书。
-/

/- 第29条的权属登记及证书办理期限。企业、买受人及预购人的期限分别以验收合格证书取得、销售合同签订及预售结算为起点 -/
inductive OwnershipFiling
  | developerRegistration (acceptanceCertificateDay : Nat)
  | saleBuyerCertificate (contractDay : Nat)
  | presaleBuyerCertificate (settlementDay : Nat)

def OwnershipFiling.startDay : OwnershipFiling → Nat
  | .developerRegistration day => day
  | .saleBuyerCertificate day => day
  | .presaleBuyerCertificate day => day

def OwnershipFiling.timely (filing : OwnershipFiling) (filingDay : Nat) : Prop :=
  filing.startDay ≤ filingDay ∧ filingDay ≤ filing.startDay + 30

theorem ownershipDeadlineIff (filing : OwnershipFiling) (filingDay : Nat) :
    filing.timely filingDay ↔
      filing.startDay ≤ filingDay ∧ filingDay - filing.startDay ≤ 30 := by
  unfold OwnershipFiling.timely
  omega

example : (OwnershipFiling.presaleBuyerCertificate 10).timely 40 := by
  unfold OwnershipFiling.timely OwnershipFiling.startDay
  decide

example : ¬ (OwnershipFiling.saleBuyerCertificate 10).timely 41 := by
  unfold OwnershipFiling.timely OwnershipFiling.startDay
  decide

/- 原文
第四十一条　违反本条例第二十八条规定的，由市房产行政主管部门按合同约定追究销售方的违约责任，并处以预售款额百分之五以下的罚款。
-/

/- 第41条对违反第28条规定的处理。市房产行政主管部门按合同约定追究销售方违约责任并处预售款额百分之五以下罚款 -/
def presalePenalty (violatesArt28 enforcesContractLiability : Bool)
    (presaleProceeds fine : Nat) : Prop :=
  violatesArt28 = true ∧ enforcesContractLiability = true ∧
    100 * fine ≤ 5 * presaleProceeds

theorem presalePenaltyRequirements
    (violation liability : Bool) (proceeds fine : Nat) :
    presalePenalty violation liability proceeds fine ↔
      violation = true ∧ liability = true ∧ 20 * fine ≤ proceeds := by
  unfold presalePenalty
  constructor
  · rintro ⟨hv, hl, hf⟩
    exact ⟨hv, hl, by omega⟩
  · rintro ⟨hv, hl, hf⟩
    exact ⟨hv, hl, by omega⟩

example : presalePenalty true true 900 45 := by
  unfold presalePenalty
  decide

example : ¬ presalePenalty true true 900 46 := by
  unfold presalePenalty
  decide

example : ¬ presalePenalty true false 900 45 := by
  unfold presalePenalty
  decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市城市房地产开发经营管理条例»


/- 《包头市城市房地产开发经营管理条例》
包头市人民代表大会常务委员会 · 索引公布日 1998-07-31，施行日 1998-07-31
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市城市房地产开发经营管理条例».Extra21

/- 原文
第二十一条　除享受国家优惠的居民住宅实行政府指导价或者政府定价外，房地产开发项目转让和商品房销售价格由当事人协商议定。
-/

/- 全文。项目转让或商品房销售价格协商确定，国家优惠住宅实行政府指导价或定价。 -/
def propertyNegotiatedPricing21 (projectTransfer commodityHousingSale nationallyPreferentialHousing : Bool) : Bool := (projectTransfer || commodityHousingSale) && !nationallyPreferentialHousing
theorem propertyNegotiatedPricing21Positive : propertyNegotiatedPricing21 false true false = true := rfl
example : propertyNegotiatedPricing21 false true false = true := rfl
example : propertyNegotiatedPricing21 false true true = false := rfl

end LocalLaw.«内蒙古自治区».«包头市».«包头市城市房地产开发经营管理条例».Extra21
