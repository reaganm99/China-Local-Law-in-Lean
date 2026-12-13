import Std

/- 《天津市农民专业合作社促进条例》
天津市人民代表大会常务委员会 · 索引公布日 2014-07-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
-/

namespace LocalLaw.«天津市».«天津市农民专业合作社促进条例»

/- 原文
第九条　在本市承租土地、水面等从事农业生产的本市非农业户籍人员、非本市户籍人员，凭本人身份证和土地承包经营权证、承租合同或者村民委员会出具的承租证明，可以申请加入、设立农民专业合作社，并计入农民成员比例。
-/

/- 承租从事农业生产人员的申请条件。适用本市非农业户籍和非本市户籍人员。要求在本市承租并从事农业生产、持本人身份证，并具备三类证明之一。 -/
inductive ApplicantRegistration where
  | localAgricultural
  | localNonAgricultural
  | nonLocal

def mayApplyUnderArticle9 (registration : ApplicantRegistration)
    (leasesLocally conductsAgriculture hasIdentityCard hasContractRightCertificate
      hasLease hasVillageCommitteeProof : Bool) : Bool :=
  let eligibleRegistration :=
    match registration with
    | .localAgricultural => false
    | .localNonAgricultural | .nonLocal => true
  eligibleRegistration && leasesLocally && conductsAgriculture && hasIdentityCard &&
    (hasContractRightCertificate || hasLease || hasVillageCommitteeProof)

theorem noApplicationWithoutLeaseEvidence (registration : ApplicantRegistration)
    (leasesLocally conductsAgriculture hasIdentityCard : Bool) :
    mayApplyUnderArticle9 registration leasesLocally conductsAgriculture hasIdentityCard
      false false false = false := by
  simp [mayApplyUnderArticle9]

example : mayApplyUnderArticle9 .nonLocal true true true false true false = true := rfl
example : mayApplyUnderArticle9 .localNonAgricultural true true false false true false = false := rfl

/- 原文
第十四条　农民专业合作社盈余分配办法，由其章程规定。
按照成员与本社交易量（额）分配的，返还比例不得低于可分配盈余的百分之六十。理事长及主要管理人员可以按照本社年度经营状况及其贡献情况，由成员大会（成员代表大会）决定其分配额或者适当提高其分配额。
以土地承包经营权为主要出资方式，实行集约化、规模化生产经营的农民专业合作社，以及其他与成员没有产品或者服务交易的农民专业合作社，可以按照成员出资比例分配盈余。
-/

/- 第二款按交易量或交易额分配时的返还比例。以同一单位表示可分配盈余和返还额，用整数乘积比较百分之六十下限。 -/
def meetsTransactionReturnMinimum (distributable returned : Nat) : Prop :=
  3 * distributable ≤ 5 * returned

theorem sixtyPercentBoundary (units : Nat) :
    meetsTransactionReturnMinimum (5 * units) (3 * units) := by
  unfold meetsTransactionReturnMinimum
  omega

example : meetsTransactionReturnMinimum 100 60 := by
  unfold meetsTransactionReturnMinimum
  decide

example : ¬ meetsTransactionReturnMinimum 100 59 := by
  unfold meetsTransactionReturnMinimum
  decide

end LocalLaw.«天津市».«天津市农民专业合作社促进条例»


/- 《天津市农民专业合作社促进条例》
天津市人民代表大会常务委员会 · 索引公布日 2014-07-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
-/

namespace LocalLaw.«天津市».«本级».«天津市农民专业合作社促进条例».Extra2

/- 原文
第二条　农民专业合作社是以农村家庭承包经营为基础，以农民为主体，以服务成员为宗旨，以市场为导向，由社员自愿联合成为民主管理、利益共享、风险共担的互助性经济组织。
-/

/- 合作社法定组织性质。以家庭承包为基础、农民为主体、自愿联合、民主管理、服务成员及共享共担 -/
def farmersCooperativeLegalNature (familyContractingBasis farmerMembersPrimary voluntaryMembership democraticManagement memberServices sharesBenefitsAndRisks : Bool) : Bool :=
  familyContractingBasis && farmerMembersPrimary && voluntaryMembership && democraticManagement && memberServices && sharesBenefitsAndRisks

theorem farmersCooperativeLegalNatureBoundary :
    farmersCooperativeLegalNature true true true true true true = true ∧ farmersCooperativeLegalNature true true true true true false = false := by decide

example : farmersCooperativeLegalNature true true true true true true = true := by decide
example : farmersCooperativeLegalNature true true true true true false = false := by decide

/- 原文
第二十七条　农民专业合作社销售成员生产和初加工农产品、销售非本社成员同类农产品不超过本社成员自产农产品总额部分，视同农户自产自销。
-/

/- 成员及非成员农产品视同自产自销的范围。成员生产和初加工农产品视同自产自销；非成员同类农产品仅在成员自产总额限度内视同自产自销 -/
def memberAgriculturalSalesEligible (cooperativeSale producedOrInitiallyProcessedByMember : Bool) : Bool :=
  cooperativeSale && producedOrInitiallyProcessedByMember

def qualifyingNonmemberSales
    (cooperativeSale sameProductClass : Bool) (nonmemberSales memberProducedTotal : Nat) : Nat :=
  if cooperativeSale && sameProductClass then min nonmemberSales memberProducedTotal else 0

theorem nonmemberCooperativeSalesPortionBoundary :
    qualifyingNonmemberSales true true 110 100 = 100 ∧
    qualifyingNonmemberSales true true 90 100 = 90 := by decide

example : memberAgriculturalSalesEligible true true = true := by decide
example : qualifyingNonmemberSales true false 90 100 = 0 := by decide

end LocalLaw.«天津市».«本级».«天津市农民专业合作社促进条例».Extra2
