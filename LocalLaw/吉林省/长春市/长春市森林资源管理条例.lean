import Std

/- 《长春市森林资源管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2025-04-06，施行日 2025-04-06
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
-/

namespace LocalLaw.«吉林省».«长春市».«长春市森林资源管理条例»

/- 原文
第三十一条　经批准使用的林地发生下列情况之一者，由土地行政主管部门报县级以上人民政府批准收回林地使用权，交原林业行政主管部门用于植树造林：
（一）用地单位撤销或者迁移的；
（二）未经原批准机关同意，连续2年未使用的；
（三）不按批准用途使用的；
（四）公路、铁路、机场、矿场等经核准报废的。
-/

/- 批准使用的林地连续两年未使用的收回事由。已获准使用的林地，未经原批准机关同意且连续至少两年未使用，构成第二项所列的报批收回事由。 -/
def nonuseRecoveryGround (approvedUse originalAuthorityConsented : Bool)
    (consecutiveUnusedYears : Nat) : Prop :=
  approvedUse = true ∧ originalAuthorityConsented = false ∧ 2 ≤ consecutiveUnusedYears

theorem originalApprovalExcludesNonuseGround (approvedUse : Bool) (years : Nat) :
    ¬ nonuseRecoveryGround approvedUse true years := by
  intro ground
  have inconsistent := ground.2.1
  cases inconsistent

example : nonuseRecoveryGround true false 2 := by
  unfold nonuseRecoveryGround
  decide

example : ¬ nonuseRecoveryGround true false 1 := by
  unfold nonuseRecoveryGround
  decide

example : ¬ nonuseRecoveryGround true true 3 :=
  originalApprovalExcludesNonuseGround true 3

/- 原文
第五十二条　违反本条例第三十七条规定，未完成更新造林任务的，由林业行政主管部门责令限期完成；逾期未完成的，可以处未完成造林任务所需费用二倍以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予处分。
-/

/- 更新造林逾期罚款。违反第三十七条未完成更新造林任务并逾期未完成时，可以处未完成任务所需费用二倍以下的罚款。金额按相同最小货币单位表示。 -/
def reforestationFineWithinRule
    (violatedArticle37 incompleteAfterDeadline : Bool) (requiredCost fine : Nat) : Prop :=
  violatedArticle37 = true ∧ incompleteAfterDeadline = true ∧ fine ≤ 2 * requiredCost

theorem doubleCostWithinFineLimit (requiredCost : Nat) :
    reforestationFineWithinRule true true requiredCost (2 * requiredCost) :=
  ⟨rfl, rfl, Nat.le_refl _⟩

example : reforestationFineWithinRule true true 100 200 :=
  doubleCostWithinFineLimit 100

example : ¬ reforestationFineWithinRule true true 100 201 := by
  unfold reforestationFineWithinRule
  decide

example : ¬ reforestationFineWithinRule true false 100 200 := by
  unfold reforestationFineWithinRule
  decide

end LocalLaw.«吉林省».«长春市».«长春市森林资源管理条例»


/- 《长春市森林资源管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2025-04-06，施行日 2025-04-06
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
-/

namespace LocalLaw.«吉林省».«长春市».«长春市森林资源管理条例».Extra39

/- 原文
第三十九条　运输木材必须持有木材起运地县级以上木材检疫部门核发的植物检疫证书。
-/

/- 木材运输检疫证。运输须持起运地县级以上木材检疫部门核发的植物检疫证。 -/
def timberTransportCertificate (hasPlantQuarantineCertificate issuedAtOrigin countyLevelOrHigherTimberAgency : Bool) : Bool :=
  hasPlantQuarantineCertificate && issuedAtOrigin && countyLevelOrHigherTimberAgency
theorem originTimberCertificateRequirements (hasPlantQuarantineCertificate issuedAtOrigin
    countyLevelOrHigherTimberAgency : Bool) :
    timberTransportCertificate hasPlantQuarantineCertificate issuedAtOrigin countyLevelOrHigherTimberAgency = true ↔
    hasPlantQuarantineCertificate = true ∧ issuedAtOrigin = true ∧ countyLevelOrHigherTimberAgency = true := by
  simp [timberTransportCertificate, Bool.and_eq_true, and_assoc]
example : timberTransportCertificate true true true = true := by decide
example : timberTransportCertificate true false true = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市森林资源管理条例».Extra39
