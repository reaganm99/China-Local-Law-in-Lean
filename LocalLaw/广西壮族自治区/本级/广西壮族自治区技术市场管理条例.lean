import Std

/- 《广西壮族自治区技术市场管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区技术市场管理条例»

/- 原文
第十三条　具备下列条件的，可以申请自办或者联合举办技术交易会：
（一）有明确的目的和实际需要；
（二）有适应技术交易会所需的工作人员；
（三）具有一定数量和水平的技术成果、技术产品；
（四）有适应举办技术交易会所需的资金和物质条件；
（五）有符合展销要求的场所和其他必要设施。
-/

/- 技术交易会申请。自办或联办均需满足五项条件。 -/
def fairApplication (purposeAndNeed staff results fundingAndMaterials venueAndFacilities : Bool) : Bool :=
  purposeAndNeed && staff && results && fundingAndMaterials && venueAndFacilities

theorem fairApplication_requiresVenue (p s r f v : Bool)
    (h : fairApplication p s r f v = true) : v = true := by
  cases v <;> simp_all [fairApplication]

example : fairApplication true true true true true = true := by decide
example : fairApplication true true false true true = false := by decide

/- 原文
第十八条　国有科技无形资产占有单位有下列情形之一的，应当进行国有科技无形资产评估：
（一）科技无形资产拍卖转让；
（二）企业兼并、出售、联营、清算、股份经营；
（三）与外国公司、企业和其他经济组织或者个人开办中外合资经营企业或者中外合作经营企业；
（四）依照国家规定需要进行科技无形资产评估的其他情形。
非国有科技无形资产所有人，可以根据实际需要，进行科技无形资产评估。
-/

/- 国有科技无形资产评估。占有单位遇任一列举情形应当评估。 -/
def assessmentRequired (stateAssetHolder auction corporateEvent jointEnterprise otherStatutoryEvent : Bool) : Bool :=
  stateAssetHolder && (auction || corporateEvent || jointEnterprise || otherStatutoryEvent)

theorem auction_requiresAssessment (c j o : Bool) :
    assessmentRequired true true c j o = true := by
  rfl

example : assessmentRequired true false false true false = true := by decide
example : assessmentRequired true false false false false = false := by decide

/- 原文
第二十一条　技术合同订立后，技术合同的卖方（研究开发方、转让方、顾问方和服务方）根据自愿原则，可以向其所在地技术合同登记机构申请认定登记。
技术合同的卖方不在本自治区的，合同的买方（委托方或者受让方）根据自愿原则，可以向其所在地技术合同登记机构申请认定登记。
技术合同当事人就同一项技术合同在本自治区行政区域内只能申请认定登记一次。
-/

/- 买方申请技术合同认定登记。卖方在区外时，买方可自愿向所在地机构申请，同一合同区内只能申请一次。 -/
def buyerMayApply (contractConcluded sellerOutside voluntary localAgency : Bool)
    (priorApplications : Nat) : Bool :=
  contractConcluded && sellerOutside && voluntary && localAgency && (priorApplications == 0)

theorem priorApplication_blocksBuyer (c s v l : Bool) (n : Nat) :
    buyerMayApply c s v l (n + 1) = false := by
  simp [buyerMayApply]

example : buyerMayApply true true true true 0 = true := by decide
example : buyerMayApply true false true true 0 = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区技术市场管理条例»
