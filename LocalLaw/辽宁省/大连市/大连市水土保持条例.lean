import Std

/- 《大连市水土保持条例》
大连市人民代表大会常务委员会 · 索引公布日 2021-08-04，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市水土保持条例»

/- 原文
第十六条　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设等土地开发整理方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中设置水土保持篇章，提出水土流失防治的对策和措施，并在规划论证时征求同级人民政府水行政主管部门意见。
未提出水土流失预防和治理的专项对策和措施，或者提出的专项对策和措施不符合要求的，规划审批机关应当要求其补充或者修改；不补充或者修改的，规划审批机关不予批准。
3.  预防
-/

/- 水土流失防治专项对策和措施的审批补正。缺少专项措施或措施不符合要求时应要求补正，未补正则不批准 -/
def requiresPlanCorrection (submitted meetsRequirements : Bool) : Bool :=
  !submitted || !meetsRequirements

def mustRefusePlan (submitted meetsRequirements corrected : Bool) : Bool :=
  requiresPlanCorrection submitted meetsRequirements && !corrected

theorem deficientUncorrectedPlanMustBeRefused (submitted : Bool) :
    mustRefusePlan submitted false false = true := by
  simp [mustRefusePlan, requiresPlanCorrection]

example : mustRefusePlan false false false = true := by decide
example : mustRefusePlan true false true = false := by decide
example : mustRefusePlan true true false = false := by decide

/- 原文
第二十九条　确需在批准的水土保持方案确定的专门存放地外新设弃渣场的，生产建设单位可以在征得有关区（市）县人民政府水行政主管部门同意后先行使用，同步做好防护措施，确保不产生水土流失危害，并及时向原审批部门办理变更审批手续。
4.  治理
-/

/- 已批准方案存放地外的新弃渣场。确需新设且得到有关区县主管部门同意后才可先行使用，先行使用还应同步防护并及时办理变更审批 -/
def mayUseNewSiteEarly (necessaryOutsideApprovedSite authorityConsent : Bool) : Bool :=
  necessaryOutsideApprovedSite && authorityConsent

def earlyUseMeetsConditions (necessaryOutsideApprovedSite authorityConsent
    concurrentProtection preventsErosionHarm timelyAmendmentProcedure : Bool) : Bool :=
  mayUseNewSiteEarly necessaryOutsideApprovedSite authorityConsent &&
    concurrentProtection && preventsErosionHarm && timelyAmendmentProcedure

theorem noEarlyUseWithoutConsent (necessaryOutsideApprovedSite : Bool) :
    mayUseNewSiteEarly necessaryOutsideApprovedSite false = false := by
  simp [mayUseNewSiteEarly]

example : earlyUseMeetsConditions true true true true true = true := by decide
example : earlyUseMeetsConditions true true true true false = false := by decide
example : mayUseNewSiteEarly true false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市水土保持条例»
