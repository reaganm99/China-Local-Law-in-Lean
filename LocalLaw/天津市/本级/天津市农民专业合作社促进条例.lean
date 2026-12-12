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
