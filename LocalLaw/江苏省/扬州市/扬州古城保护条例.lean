import Std

/- 《扬州古城保护条例》
扬州市人民代表大会常务委员会 · 索引公布日 2016-12-10
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州古城保护条例»

/- 原文
第十八条　依法批准的规划，应当严格实施，不得擅自修改。确需修改的，规划的组织编制机关应当向原审批机关报告，经同意后方可修改。修改后的规划，应当按照原审批程序报送审批。
-/

/- 依法批准的扬州古城保护规划的实施和修改。严格实施依法批准的规划。确需修改时，组织编制机关先向原审批机关报告并取得同意。修改后的规划按原审批程序报送审批 -/
def approvedPlanCompliant
    (implemented modified necessary reported consentedBefore resubmitted : Prop) : Prop :=
  implemented ∧ (modified → necessary ∧ reported ∧ consentedBefore ∧ resubmitted)

theorem modifiedPlan_requires_original_approval_procedure
    {implemented modified necessary reported consentedBefore resubmitted : Prop}
    (h : approvedPlanCompliant implemented modified necessary reported consentedBefore resubmitted)
    (hModified : modified) : necessary ∧ reported ∧ consentedBefore ∧ resubmitted :=
  h.2 hModified

example : approvedPlanCompliant True False False False False False :=
  ⟨trivial, False.elim⟩

example : ¬ approvedPlanCompliant True True True True True False := by
  intro h
  exact (modifiedPlan_requires_original_approval_procedure h trivial).2.2.2

/- 原文
第三十三条　扬州古城街巷道路因公共基础设施建设需要挖掘的，建设单位应当提出开挖和修复方案，经相关部门批准后方可实施。
扬州古城内的供水、排水、燃气、电力、通讯等地下管网和有线电视等线网设施新建、改造应当与道路改造统一规划、同步实施、入地埋设。入地埋设确有困难的，架空线路及其附属设施应当规范有序。
-/

/- 扬州古城街巷道路因公共基础设施建设需要挖掘的审批。建设单位应提出开挖和修复方案，取得相关部门批准之后方可实施 -/
def roadExcavationCompliant
    (publicInfrastructure requiresExcavation excavationPlan restorationPlan priorApproval started : Prop) :
    Prop :=
  (publicInfrastructure ∧ requiresExcavation → excavationPlan ∧ restorationPlan) ∧
  (publicInfrastructure ∧ requiresExcavation ∧ started → priorApproval)

theorem roadExcavation_requires_both_plans_and_prior_approval
    {publicInfrastructure requiresExcavation excavationPlan restorationPlan priorApproval started : Prop}
    (h : roadExcavationCompliant publicInfrastructure requiresExcavation excavationPlan
      restorationPlan priorApproval started)
    (hApplicable : publicInfrastructure ∧ requiresExcavation) (hStarted : started) :
    excavationPlan ∧ restorationPlan ∧ priorApproval :=
  ⟨(h.1 hApplicable).1, (h.1 hApplicable).2, h.2 ⟨hApplicable.1, hApplicable.2, hStarted⟩⟩

example : roadExcavationCompliant True True True True False False :=
  ⟨fun _ => ⟨trivial, trivial⟩, fun h => h.2.2⟩

example : ¬ roadExcavationCompliant True True True False True True := by
  intro h
  exact (roadExcavation_requires_both_plans_and_prior_approval h ⟨trivial, trivial⟩ trivial).2.1

end LocalLaw.«江苏省».«扬州市».«扬州古城保护条例»


/- 《扬州古城保护条例》
扬州市人民代表大会常务委员会 · 索引公布日 2016-12-10
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州古城保护条例».Extra6

/- 原文
第六条　广陵区人民政府、邗江区人民政府和蜀冈-瘦西湖风景名胜区管理委员会，负责本区域的扬州古城保护工作。
-/

/- 古城保护属地职责。广陵区政府、邗江区政府和景区管委会分别负责本区域的扬州古城保护。 -/
inductive ProtectionAuthority where
  | guanglingGovernment | hanjiangGovernment | scenicAreaCommittee | other

inductive ProtectionArea where
  | guangling | hanjiang | scenicArea | other

def oldCityProtectionResponsibility (authority : ProtectionAuthority)
    (area : ProtectionArea) : Bool :=
  match authority, area with
  | .guanglingGovernment, .guangling => true
  | .hanjiangGovernment, .hanjiang => true
  | .scenicAreaCommittee, .scenicArea => true
  | _, _ => false

theorem scenicCommitteeResponsibleWithinArea :
    oldCityProtectionResponsibility .scenicAreaCommittee .scenicArea = true := rfl

example : oldCityProtectionResponsibility .hanjiangGovernment .hanjiang = true := rfl
example : oldCityProtectionResponsibility .guanglingGovernment .hanjiang = false := rfl

end LocalLaw.«江苏省».«扬州市».«扬州古城保护条例».Extra6
