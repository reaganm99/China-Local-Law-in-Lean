import Std

/- 《大同市建筑安全生产监督管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
-/

namespace LocalLaw.«山西省».«大同市».«大同市建筑安全生产监督管理条例»

/- 原文
第十六条　建筑施工企业应按规定设立安全管理机构或者配备专职安全生产管理人员。
工程项目专职安全管理人员应持证上岗，对本工程项目的安全生产进行监督管理。
建筑施工企业主要负责人和安全生产管理人员必须具备与本单位所从事的建筑施工活动相应的安全生产知识和管理能力。
-/

/- 建筑施工企业安全生产管理的组织配置。企业应按规定设立安全管理机构或配备专职安全生产管理人员。本模型仅检查组织配置。 -/
def meetsOrganizationRequirement (managementBody dedicatedStaff : Bool) : Bool :=
  managementBody || dedicatedStaff

theorem dedicatedStaffMeetsOrganizationRequirement (managementBody : Bool) :
    meetsOrganizationRequirement managementBody true = true := by
  simp [meetsOrganizationRequirement]

example : meetsOrganizationRequirement true false = true := by decide
example : meetsOrganizationRequirement false false = false := by decide

/- 原文
第三十七条　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼，逾期不申请复议，又不起诉也不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。
-/

/- 作出处罚决定的机关申请人民法院强制执行的条件。当事人逾期，且未申请复议、未起诉、未履行处罚决定时，由作出决定的机关申请人民法院强制执行。 -/
def requiresEnforcementApplication
    (overdue reconsideration lawsuit complied : Bool) : Bool :=
  overdue && !reconsideration && !lawsuit && !complied

theorem compliancePrecludesEnforcementApplication
    (overdue reconsideration lawsuit : Bool) :
    requiresEnforcementApplication overdue reconsideration lawsuit true = false := by
  simp [requiresEnforcementApplication]

example : requiresEnforcementApplication true false false false = true := by decide
example : requiresEnforcementApplication true true false false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市建筑安全生产监督管理条例»
