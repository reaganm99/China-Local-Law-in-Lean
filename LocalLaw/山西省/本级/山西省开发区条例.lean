import Std

/- 《山西省开发区条例》
山西省人民代表大会常务委员会 · 索引公布日 2026-09-24，施行日 2026-09-24
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
-/

namespace LocalLaw.«山西省».«本级».«山西省开发区条例»

/- 原文
第十七条　县级以上人民政府应当明确开发区财政体制，完善开发区财政预算管理制度，有条件的开发区可以实行财政独立核算。
设区的市、县（市、区）人民政府应当与开发区建立合理的投入和收益分配制度，支持和促进开发区可持续发展。
县级以上人民政府应当建立健全开发区资产、负债登记管理制度，加强对开发区管理机构以及运营公司举债、融资的约束和监督，防范化解债务风险。
-/

/- 开发区财政核算及收益分配。区分开发区独立核算的条件与所在地政府建立投入和收益分配制度的职责 -/
inductive LocalGovernment where
  | prefectureCity | countyLevel | other

def independentAccountingPermitted (hasConditions : Bool) : Bool :=
  hasConditions

def investmentAndRevenueSystemRequired : LocalGovernment → Bool
  | .prefectureCity | .countyLevel => true
  | .other => false

theorem distributionDutyDespiteNoIndependentAccounting (government : LocalGovernment)
    (h : government = .prefectureCity ∨ government = .countyLevel) :
    independentAccountingPermitted false = false ∧
      investmentAndRevenueSystemRequired government = true := by
  rcases h with h | h <;> subst government <;> decide

example : independentAccountingPermitted true = true ∧
    investmentAndRevenueSystemRequired .countyLevel = true := by decide
example : independentAccountingPermitted false = false ∧
    investmentAndRevenueSystemRequired .other = false := by decide

/- 原文
第十九条　开发区管理机构对权限范围内的审批事项，应当简化审批流程，推行一个窗口受理、集中办理、限时办结，为企业、投资创业者提供一站式、代办制等优质、便捷服务，其他建设、运营、服务等事务，可以通过市场化方式委托给专业机构办理。
-/

/- 开发区审批与其他事务办理。权限范围内的审批事项适用窗口受理、集中办理和限时办结；其他建设、运营、服务事务可按市场化方式委托专业机构 -/
inductive ZoneMatter where
  | approvalWithinAuthority | approvalOutsideAuthority
  | otherConstruction | otherOperation | otherService
  deriving DecidableEq

structure ApprovalDuties where
  singleWindow : Bool
  centralizedProcessing : Bool
  timeLimitedCompletion : Bool
  deriving DecidableEq

def approvalDuties (matter : ZoneMatter) : ApprovalDuties :=
  let applicable := decide (matter = .approvalWithinAuthority)
  ⟨applicable, applicable, applicable⟩

def marketEntrustmentPermitted : ZoneMatter → Bool
  | .otherConstruction | .otherOperation | .otherService => true
  | .approvalWithinAuthority | .approvalOutsideAuthority => false

theorem approvalDutiesAndOtherEntrustment :
    approvalDuties .approvalWithinAuthority = ⟨true, true, true⟩ ∧
    marketEntrustmentPermitted .otherConstruction = true ∧
    marketEntrustmentPermitted .otherOperation = true ∧
    marketEntrustmentPermitted .otherService = true := by decide

example : (approvalDuties .approvalWithinAuthority).singleWindow = true := by decide
example : approvalDuties .approvalOutsideAuthority = ⟨false, false, false⟩ ∧
    marketEntrustmentPermitted .approvalOutsideAuthority = false := by decide

end LocalLaw.«山西省».«本级».«山西省开发区条例»
