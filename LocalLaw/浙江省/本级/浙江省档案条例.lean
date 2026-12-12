import Std

/- 《浙江省档案条例》
浙江省人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
-/

namespace LocalLaw.«浙江省».«本级».«浙江省档案条例»

/- 原文
第十一条　机关、团体、企业事业单位以及其他组织应当确定档案机构或者指定档案工作人员，具体负责指导本单位相关材料的形成、积累、整理和归档，统一管理本单位的档案，按照规定向有关档案馆移交档案，并监督和指导所属单位的档案工作。
省级机关根据档案管理需要，在职责范围内指导本系统的档案业务工作。
-/

/- 档案机构或工作人员的确定。组织应当确定档案机构或指定档案工作人员，由其负责指导材料归档、统一管理档案、按规定移交档案，并监督指导所属单位档案工作。 -/
def archiveResponsibilityAssigned (officeEstablished staffDesignated : Bool) : Bool :=
  officeEstablished || staffDesignated

theorem staff_designation_suffices_without_archive_office (staff : Bool) :
    archiveResponsibilityAssigned false staff = true ↔ staff = true := by
  cases staff <;> decide

example : archiveResponsibilityAssigned true false = true := by decide
example : archiveResponsibilityAssigned false false = false := by decide

/- 原文
第十六条　按照国家规定应当形成档案的机关、团体、企业事业单位以及其他组织，应当建立档案工作责任制，完善单位主要负责人承担档案完整与安全第一责任人职责相关制度，建立健全档案管理制度，明确档案收集、整理、保护、利用工作责任，提高本单位档案管理水平。
-/

/- 应当形成档案的单位的内部管理制度。有法定档案形成要求的组织须建立档案工作责任制，完善主要负责人承担完整与安全第一责任的相关制度，健全档案管理制度，明确收集、整理、保护、利用责任。 -/
def archiveSystemRequirementsMet (mustCreateArchives responsibilitySystem headResponsibility
    managementSystem collection sorting protection use : Bool) : Bool :=
  !mustCreateArchives || (responsibilitySystem && headResponsibility && managementSystem &&
    collection && sorting && protection && use)

theorem archive_system_requires_all_four_work_assignments
    (collection sorting protection use : Bool) :
    archiveSystemRequirementsMet true true true true collection sorting protection use = true ↔
      collection = true ∧ sorting = true ∧ protection = true ∧ use = true := by
  cases collection <;> cases sorting <;> cases protection <;> cases use <;> decide

example : archiveSystemRequirementsMet true true true true true true true true = true := by decide
example : archiveSystemRequirementsMet true true true true true true true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省档案条例»
