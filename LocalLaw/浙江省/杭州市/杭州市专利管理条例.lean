import Std

/- 《杭州市专利管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2005-11-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市专利管理条例»

/- 原文
第十一条　职务发明创造被授予专利权后，发明专利满二年、实用新型专利和外观设计专利满一年未实施的，发明人或者设计人在不改变专利权属的前提下，可以与单位约定自行实施。
单位转让专利权的，发明人或者设计人在同等条件下有优先受让的权利。
-/

/- 职务发明创造自行实施约定。获得专利权后，未实施满法定期限且不改变权属时，发明人或者设计人可以与单位约定自行实施 -/
inductive PatentKind where
  | invention
  | utilityModel
  | design

def minimumPatentYears : PatentKind → Nat
  | .invention => 2
  | .utilityModel | .design => 1

def canAgreeToSelfImplement (kind : PatentKind) (wholeYearsSinceGrant : Nat)
    (grantedServicePatent applicantInventorOrDesigner notImplemented retainsOwnership : Bool) :
    Bool :=
  grantedServicePatent && applicantInventorOrDesigner && notImplemented &&
    retainsOwnership && decide (minimumPatentYears kind ≤ wholeYearsSinceGrant)

theorem inventionQualifiesAfterTwoYears (years : Nat) (h : 2 ≤ years) :
    canAgreeToSelfImplement .invention years true true true true = true := by
  simp [canAgreeToSelfImplement, minimumPatentYears, h]

example : canAgreeToSelfImplement .utilityModel 1 true true true true = true := rfl
example : canAgreeToSelfImplement .invention 1 true true true true = false := rfl
example : canAgreeToSelfImplement .design 1 true true true false = false := rfl

/- 原文
第十四条　有下列情形之一的，专利权人应当提供有权机关出具的专利权有效证明：
（一）申请政府科技、经济计划项目及有关奖励中涉及专利权的：
（二）以专利权质押的；
（三）请求管理专利工作的部门或者海关保护专利权的；
（四）以专利技术、专利设备作价出资的；
（五）工程投标中的技术、设备和产品涉及专利权的；
（六）申请制作、发布的广告涉及专利权的；
（七）其他需要认定专利法律状态的情形。
-/

/- 专利权人提供专利权有效证明的触发情形。任一列举情形成立即触发提供有权机关出具的有效证明的义务 -/
structure PatentProofCircumstances where
  governmentProjectOrAwardInvolvesPatent : Bool
  patentPledged : Bool
  protectionRequested : Bool
  patentTechnologyOrEquipmentContributed : Bool
  engineeringBidInvolvesPatent : Bool
  advertisingApplicationInvolvesPatent : Bool
  otherNeedToDetermineStatus : Bool

def patentProofRequired (c : PatentProofCircumstances) : Bool :=
  c.governmentProjectOrAwardInvolvesPatent || c.patentPledged ||
    c.protectionRequested || c.patentTechnologyOrEquipmentContributed ||
    c.engineeringBidInvolvesPatent || c.advertisingApplicationInvolvesPatent ||
    c.otherNeedToDetermineStatus

theorem pledgeRequiresPatentProof (c : PatentProofCircumstances)
    (h : c.patentPledged = true) : patentProofRequired c = true := by
  simp [patentProofRequired, h]

example : patentProofRequired ⟨false, false, false, false, true, false, false⟩ = true := rfl
example : patentProofRequired ⟨false, false, false, false, false, false, false⟩ = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市专利管理条例»
