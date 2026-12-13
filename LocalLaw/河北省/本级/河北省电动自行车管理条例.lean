import Std

/- 《河北省电动自行车管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2021-11-23，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
-/

namespace LocalLaw.«河北省».«本级».«河北省电动自行车管理条例»

/- 原文
第九条　电动自行车生产者或者销售者、进口商应当委托国家指定的认证机构对其生产、销售或者进口的电动自行车进行强制性产品认证。
电动自行车经强制性产品认证并标注认证标志后，方可出厂、进口、销售。未经过强制性产品认证的不得销售。
-/

/- 电动自行车出厂、进口、销售的认证条件。通过强制性产品认证、标注认证标志是相应行为的必要条件 -/
def releaseCertificationSatisfied (certified marked : Bool) : Prop :=
  certified = true ∧ marked = true

theorem releaseRequiresCertificationAndMark (certified marked : Bool)
    (h : certified = false ∨ marked = false) :
    ¬ releaseCertificationSatisfied certified marked := by
  intro satisfied
  rcases h with hc | hm
  · cases hc.symm.trans satisfied.1
  · cases hm.symm.trans satisfied.2

example : releaseCertificationSatisfied true true := ⟨rfl, rfl⟩
example : ¬ releaseCertificationSatisfied true false := by
  unfold releaseCertificationSatisfied
  decide
example : ¬ releaseCertificationSatisfied false true := by
  unfold releaseCertificationSatisfied
  decide

/- 原文
第十五条　申请电动自行车登记，应当交验电动自行车，并提交下列材料：
（一）电动自行车所有人的身份证明；
（二）电动自行车购车凭证或者其他来历合法合规证明；
（三）电动自行车整车出厂合格证明或者进口凭证，且符合强制性国家标准。
-/

/- 登记申请时的交验与材料条件。须交验车辆并提交身份证明、购车凭证或其他合法合规来历证明，以及整车出厂合格证明或进口凭证，车辆须符合强制性国家标准 -/
def registrationSubmissionSatisfied
    (vehicle identity receipt lawfulOrigin factoryCertificate importVoucher compliant : Bool) : Prop :=
  vehicle = true ∧ identity = true ∧ (receipt = true ∨ lawfulOrigin = true) ∧
    (factoryCertificate = true ∨ importVoucher = true) ∧ compliant = true

theorem importVoucherSatisfiesVehicleDocumentRequirement (receipt lawfulOrigin : Bool)
    (h : receipt = true ∨ lawfulOrigin = true) :
    registrationSubmissionSatisfied true true receipt lawfulOrigin false true true :=
  ⟨rfl, rfl, h, Or.inr rfl, rfl⟩

example : registrationSubmissionSatisfied true true false true false true true :=
  importVoucherSatisfiesVehicleDocumentRequirement false true (Or.inr rfl)
example : ¬ registrationSubmissionSatisfied true true true false false true false := by
  unfold registrationSubmissionSatisfied
  decide

end LocalLaw.«河北省».«本级».«河北省电动自行车管理条例»
