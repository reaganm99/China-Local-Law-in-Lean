import Std

/- 《黑龙江省边境经济合作区管理条例》
黑龙江省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127d851121748
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省边境经济合作区管理条例»

/- 原文
第十五条　在合作区投资经营可以采取下列方式:\
（一）外商独资、中外合资、中外合作经营;\
（二）国有、集体、个体、私营经济组织独资、合资、股份制以及股份合作制经营;\
（三）租赁、委托经营;\
（四）来料加工、来样加工、来件装配和补偿贸易;\
（五）购买合作区的债券和股票;\
（六）法律、法规允许的其他经营方式。\
-/

/- 合作区投资经营方式。本条列举投资经营方式，并允许法律、法规准许的其他经营方式。 -/
inductive InvestmentMode where
  | foreignInvestment | domesticOrganization | leaseOrEntrustment
  | processingOrCompensationTrade | zoneBondsOrShares | other
  deriving DecidableEq

def allowedInvestmentMode (mode : InvestmentMode) (otherAllowedByLaw : Bool) : Bool :=
  match mode with
  | .other => otherAllowedByLaw
  | _ => true

theorem otherInvestmentMode (otherAllowedByLaw : Bool) :
    allowedInvestmentMode .other otherAllowedByLaw = otherAllowedByLaw := rfl

example : allowedInvestmentMode .zoneBondsOrShares false = true := rfl
example : allowedInvestmentMode .other false = false := rfl

/- 原文
第十六条　在合作区兴办企业应当向管委会提出申请，经国家规定的审查批准机关批准后，到工商行政管理部门办理营业执照。\
-/

/- 在合作区兴办企业。依次向管委会提出申请，经国家规定的审查批准机关批准，再向工商行政管理部门办理营业执照。 -/
def licensePrerequisites (appliedToCommittee approvedByCompetentAuthority : Bool) : Bool :=
  appliedToCommittee && approvedByCompetentAuthority

theorem approvalRequired (appliedToCommittee : Bool) :
    licensePrerequisites appliedToCommittee false = false := by
  cases appliedToCommittee <;> rfl

example : licensePrerequisites true true = true := rfl
example : licensePrerequisites false true = false := rfl
example : licensePrerequisites true false = false := rfl

end LocalLaw.«黑龙江省».«本级».«黑龙江省边境经济合作区管理条例»
