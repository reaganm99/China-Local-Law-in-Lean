import Std

/- 《河北省法律援助条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
-/

namespace LocalLaw.«河北省».«本级».«河北省法律援助条例»

/- 原文
第二十二条　除《中华人民共和国法律援助法》第三十一条规定事项外，因经济困难没有委托代理人的当事人有下列事项之一的，可以向法律援助机构申请法律援助：
（一）主张享受义务教育权利；
（二）因公共卫生事件、安全生产事故、产品质量事故造成人身损害或者财产损失，请求赔偿；
（三）因农村土地承包经营权及其流转产生的民事权益，请求确认或者赔偿；
（四）因农作物受到损害产生的民事权益，请求赔偿；
（五）因继承权受到侵害，请求确认或者赔偿；
（六）婚姻关系中一方重婚或者与他人同居，另一方要求离婚或者主张相关权益；
（七）国家和本省规定的其他事项。
-/

/- 第一项、第三项至第五项。主张所列权益的当事人因经济困难未委托代理人时，可以向法律援助机构申请法律援助 -/
inductive AidClaim where
  | compulsoryEducation
  | ruralContractLand
  | cropDamage
  | infringedInheritance
  | other
  deriving DecidableEq

def eligibleThroughSelectedClaims (noAgentDueToHardship : Prop) (claim : AidClaim) : Prop :=
  noAgentDueToHardship ∧
    (claim = .compulsoryEducation ∨ claim = .ruralContractLand ∨
      claim = .cropDamage ∨ claim = .infringedInheritance)

theorem compulsoryEducationClaimSupportsApplication {noAgentDueToHardship : Prop}
    (hardship : noAgentDueToHardship) :
    eligibleThroughSelectedClaims noAgentDueToHardship .compulsoryEducation :=
  ⟨hardship, Or.inl rfl⟩

example : eligibleThroughSelectedClaims True .cropDamage := by unfold eligibleThroughSelectedClaims; decide
example : ¬ eligibleThroughSelectedClaims False .compulsoryEducation := by unfold eligibleThroughSelectedClaims; decide

/- 原文
第二十九条　申请人向法律援助机构申请法律援助事项，应当填写申请表，并提交下列材料：
（一）居民身份证或者其他有效的身份证明，代为申请的还应当提交有代理权的证明；
（二）经济困难状况说明及个人诚信承诺，或者依法不受经济困难条件限制的证明材料；
（三）与申请事项有关的案件材料。
申请人可以通过服务窗口、网络平台等方式提出法律援助申请。法律援助机构应当采取措施，方便申请人线上办理、就近办理；对行动不便的老年人、残疾人、重病患者以及其他有特殊困难的当事人，可以提供上门服务。
-/

/- 第一款。申请应填写表格并提交有效身份证明及案件材料，代为申请还须证明代理权，另须经济困难说明和诚信承诺或不受经济困难条件限制的证明 -/
def aidApplicationComplete (form validIdentity byRepresentative authorityProof hardshipStatement
    integrityPledge exemptProof caseMaterials : Prop) : Prop :=
  form ∧ validIdentity ∧ (byRepresentative → authorityProof) ∧
    ((hardshipStatement ∧ integrityPledge) ∨ exemptProof) ∧ caseMaterials

theorem representativeApplicationNeedsAuthorityProof
    {form validIdentity byRepresentative authorityProof hardshipStatement integrityPledge
      exemptProof caseMaterials : Prop}
    (representative : byRepresentative) (noProof : ¬ authorityProof) :
    ¬ aidApplicationComplete form validIdentity byRepresentative authorityProof hardshipStatement
      integrityPledge exemptProof caseMaterials := by
  intro complete
  exact noProof (complete.2.2.1 representative)

example : aidApplicationComplete True True True True False False True True := by
  unfold aidApplicationComplete
  decide

example : ¬ aidApplicationComplete True True True False True True False True := by
  unfold aidApplicationComplete
  decide

end LocalLaw.«河北省».«本级».«河北省法律援助条例»
