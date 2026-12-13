import Std

/- 《海北藏族自治州生态环境保护与修复条例》
海北藏族自治州人民代表大会 · 索引公布日 2023-08-30，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
-/

namespace LocalLaw.«青海省».«海北藏族自治州».«海北藏族自治州生态环境保护与修复条例»

/- 原文
第三条　生态环境保护与修复坚持尊重自然、顺应自然、保护自然；坚持生态保护优先、自然恢复为主；坚持山水林田湖草沙冰一体化保护修复和系统治理；坚持政府主导、科学规划、合理利用、综合治理、公众参与、损害担责的原则。
-/

/- 生态保护修复原则。生态保护优先且以自然恢复为主。 -/
def restorationPriority (protectionFirst : Bool) (naturalRestoration : Bool) : Bool :=
  protectionFirst && naturalRestoration

theorem restorationPriorityRequiresNaturalRestoration (protectionFirst : Bool) (naturalRestoration : Bool)
    (h : restorationPriority protectionFirst naturalRestoration = true) : naturalRestoration = true := by
  simp [restorationPriority, Bool.and_eq_true] at h
  grind

example : restorationPriority true true = true := by decide
example : restorationPriority true false = false := by decide

/- 原文
第十五条　全面实行林（草）长制。加强对门源仙米、祁连林场、黑河大峡谷等林区的保护与修复，落实天然林、公益林保护制度，加强森林火灾和有害生物防控，科学推进国土绿化，保持森林生态稳定。
-/

/- 林草保护制度。全面实行林草长制并落实天然林、公益林保护制度。 -/
def forestInstitutions (chiefSystem : Bool) (naturalForestProtection : Bool) (publicForestProtection : Bool) : Bool :=
  chiefSystem && naturalForestProtection && publicForestProtection

theorem forestInstitutionsRequiresNaturalForestProtection (chiefSystem : Bool) (naturalForestProtection : Bool) (publicForestProtection : Bool)
    (h : forestInstitutions chiefSystem naturalForestProtection publicForestProtection = true) : naturalForestProtection = true := by
  simp [forestInstitutions, Bool.and_eq_true] at h
  grind

example : forestInstitutions true true true = true := by decide
example : forestInstitutions true false true = false := by decide

/- 原文
第十六条　健全基本草原保护制度和草原调查制度，实行禁牧休牧和草畜平衡制度；禁止开垦草原，禁止在严重退化、沙化、盐碱化、石漠化、水土流失的草原和生态脆弱区的草原上采挖植物和从事破坏草原植被的其他活动。
-/

/- 草原开垦和管理。所选草原管理要求包括实行草畜平衡及禁止开垦。 -/
def grasslandManagement (stockBalanced : Bool) (notReclaimed : Bool) : Bool :=
  stockBalanced && notReclaimed

theorem grasslandManagementRequiresNotReclaimed (stockBalanced : Bool) (notReclaimed : Bool)
    (h : grasslandManagement stockBalanced notReclaimed = true) : notReclaimed = true := by
  simp [grasslandManagement, Bool.and_eq_true] at h
  grind

example : grasslandManagement true true = true := by decide
example : grasslandManagement true false = false := by decide

/- 原文
第二十七条　州、县人民政府应当统筹推进生物多样性保护与生态保护修复，组织编制生物多样性保护工作方案，实施生物多样性本底调查，系统开展生态系统多样性、物种多样性和遗传多样性保护工作。
-/

/- 州县政府的工作方案。政府统筹推进保护修复并组织编制生物多样性保护工作方案。 -/
def conservationPlanning (coordinated : Bool) (workPlanPrepared : Bool) : Bool :=
  coordinated && workPlanPrepared

theorem conservationPlanningRequiresWorkPlanPrepared (coordinated : Bool) (workPlanPrepared : Bool)
    (h : conservationPlanning coordinated workPlanPrepared = true) : workPlanPrepared = true := by
  simp [conservationPlanning, Bool.and_eq_true] at h
  grind

example : conservationPlanning true true = true := by decide
example : conservationPlanning true false = false := by decide

/- 原文
第三十条　州、县人民政府林业和草原主管部门应当建立野生动植物疫源疫病监测防控体系，完善疫源疫病防控应急制度；加强动物疫病和植物病虫害预防控治。
-/

/- 应急制度的行政职责。州、县人民政府林业和草原主管部门承担完善应急制度的职责。 -/
def emergencyPolicyDuty (prefectureOrCounty forestryDepartment : Bool) : Bool :=
  prefectureOrCounty && forestryDepartment

theorem emergencyPolicyDutyRequiresForestryDepartment
    (prefectureOrCounty forestryDepartment : Bool)
    (h : emergencyPolicyDuty prefectureOrCounty forestryDepartment = true) :
    forestryDepartment = true := by
  simp [emergencyPolicyDuty, Bool.and_eq_true] at h
  exact h.2

example : emergencyPolicyDuty true true = true := by decide
example : emergencyPolicyDuty true false = false := by decide

/- 原文
第四十二条　州、县人民政府生态环境主管部门和其他负有生态环境保护与修复及其监督管理职责的部门，应当与公安机关、人民检察院、人民法院加强协调配合，建立健全生态环境行政执法与刑事司法、公益诉讼检察衔接机制。
-/

/- 生态环境执法与司法衔接。有关部门应当加强司法协调，健全刑事司法和公益诉讼检察衔接机制。 -/
def environmentalJusticeLinkage (coordinated : Bool) (criminalJusticeLink : Bool) (publicInterestLink : Bool) : Bool :=
  coordinated && criminalJusticeLink && publicInterestLink

theorem environmentalJusticeLinkageRequiresPublicInterestLink (coordinated : Bool) (criminalJusticeLink : Bool) (publicInterestLink : Bool)
    (h : environmentalJusticeLinkage coordinated criminalJusticeLink publicInterestLink = true) : publicInterestLink = true := by
  simp [environmentalJusticeLinkage, Bool.and_eq_true] at h
  grind

example : environmentalJusticeLinkage true true true = true := by decide
example : environmentalJusticeLinkage true true false = false := by decide

end LocalLaw.«青海省».«海北藏族自治州».«海北藏族自治州生态环境保护与修复条例»
