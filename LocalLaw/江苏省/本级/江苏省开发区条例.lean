import Std

/- 《江苏省开发区条例》
江苏省人民代表大会常务委员会 · 索引公布日 2018-01-24，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
-/

namespace LocalLaw.«江苏省».«本级».«江苏省开发区条例»

/- 原文
第十条　对利用现有工业用地新建厂房或者改造原有厂房、增加容积率的，不增收土地出让价款。
经批准后允许工业用地使用权人按照有关规定对土地进行重大产业项目再开发，涉及原划拨土地使用权转让需补办出让手续的，可以采取规定方式办理并按照市场价格缴纳土地出让价款。
-/

/- 厂房建设或改造不增收土地出让价款。利用现有工业用地新建或改造厂房，并增加容积率，不增收土地出让价款。 -/
def qualifiesForNoAdditionalPremium (existingIndustrialLand buildsFactory renovatesFactory increasesRatio : Bool) : Bool :=
  existingIndustrialLand && (buildsFactory || renovatesFactory) && increasesRatio

theorem unchangedDensityDoesNotQualify (existingIndustrialLand buildsFactory renovatesFactory : Bool) :
    qualifiesForNoAdditionalPremium existingIndustrialLand buildsFactory renovatesFactory false = false := by
  simp [qualifiesForNoAdditionalPremium]

example : qualifiesForNoAdditionalPremium true false true true = true := rfl
example : qualifiesForNoAdditionalPremium false true false true = false := rfl

/- 原文
第三十四条　开发区管理机构对权限范围内的审批事项，应当简化审批流程，推行一个窗口受理、集中办理、限时办结，为企业、投资创业者提供一站式、代办制等优质、便捷服务。
开发区管理机构对受理的权限范围外的审批事项，负责统一向审批部门转报。
开发区可以经批准成立集中审批机构，集中承办审批事项。
-/

/- 受理审批事项的办理路径。管理机构对权限内事项简化审批流程，对已受理的权限外事项统一转报。 -/
inductive ApprovalRoute where
  | streamlined
  | forward
  deriving DecidableEq

def approvalRoute (accepted withinAuthority : Bool) : Option ApprovalRoute :=
  if accepted then
    some (if withinAuthority then .streamlined else .forward)
  else none

theorem acceptedApplicationHasProcessingRoute (withinAuthority : Bool) :
    approvalRoute true withinAuthority = some .streamlined ∨
      approvalRoute true withinAuthority = some .forward := by
  cases withinAuthority <;> simp [approvalRoute]

example : approvalRoute true false = some .forward := rfl
example : approvalRoute false false = none := rfl

end LocalLaw.«江苏省».«本级».«江苏省开发区条例»
