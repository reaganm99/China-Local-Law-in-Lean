import Std

/- 《山西省人力资源市场条例》
山西省人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
-/

namespace LocalLaw.«山西省».«本级».«山西省人力资源市场条例»

/- 原文
第二十八条　用人单位和人力资源服务机构应当对求职者的个人信息资料予以保密，不得泄露、篡改、损毁所收集的个人信息，不得非法出售或者非法向他人提供所收集的个人信息，并采取必要措施防范盗取个人信息等违法行为。
-/

/- 用人单位及人力资源服务机构对求职者个人信息的处理。以保密、防盗措施和列举的禁止行为为合规条件，非法出售、非法提供分别判断。 -/
structure ApplicantDataHandling where
  confidential : Bool
  safeguards : Bool
  disclosed : Bool
  altered : Bool
  destroyed : Bool
  unlawfullySold : Bool
  unlawfullyProvided : Bool

def respectsApplicantData (h : ApplicantDataHandling) : Bool :=
  h.confidential && h.safeguards &&
    !(h.disclosed || h.altered || h.destroyed ||
      h.unlawfullySold || h.unlawfullyProvided)

theorem disclosureFails (h : ApplicantDataHandling) (disclosed : h.disclosed = true) :
    respectsApplicantData h = false := by
  simp [respectsApplicantData, disclosed]

example : respectsApplicantData ⟨true, true, false, false, false, false, false⟩ = true := by decide
example : respectsApplicantData ⟨true, true, false, false, false, false, true⟩ = false := by decide
example : respectsApplicantData ⟨true, false, false, false, false, false, false⟩ = false := by decide

/- 原文
第三十条　经营性人力资源服务机构不得向求职者收取明示服务项目以外的服务费用，不得以各种名目诱导、强迫求职者参与贷款、入股、集资等活动。
经营性人力资源服务机构不得向求职者收取押金，或者以担保等名义变相收取押金。
-/

/- 经营性人力资源服务机构与求职者之间的收费和活动安排。分别检查明示项目外服务收费、受诱导或强迫参与集资等活动以及直接或变相收取押金。 -/
structure ApplicantCharges where
  undisclosedServiceFee : Bool
  inducedFinancingActivity : Bool
  coercedFinancingActivity : Bool
  deposit : Bool
  disguisedDeposit : Bool

def respectsApplicantCharges (c : ApplicantCharges) : Bool :=
  !(c.undisclosedServiceFee || c.inducedFinancingActivity ||
    c.coercedFinancingActivity || c.deposit || c.disguisedDeposit)

theorem disguisedDepositFails (c : ApplicantCharges) (charged : c.disguisedDeposit = true) :
    respectsApplicantCharges c = false := by
  simp [respectsApplicantCharges, charged]

example : respectsApplicantCharges ⟨false, false, false, false, false⟩ = true := by decide
example : respectsApplicantCharges ⟨false, false, false, false, true⟩ = false := by decide
example : respectsApplicantCharges ⟨false, false, true, false, false⟩ = false := by decide

end LocalLaw.«山西省».«本级».«山西省人力资源市场条例»
