import Std

/- 《曲靖市严重精神障碍患者救助保障条例》
曲靖市人民代表大会常务委员会 · 索引公布日 2023-09-27，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b458fd2e004c2
-/

namespace LocalLaw.«云南省».«曲靖市».«曲靖市严重精神障碍患者救助保障条例»

/- 原文
第三条　严重精神障碍患者救助保障工作坚持防治结合、及时救助、精准保障、属地管理的原则，实行政府组织领导、部门各负其责、家庭和单位尽力尽责、全社会共同参与的工作机制。
-/

/- 救助保障治理机制。政府组织领导，部门各负其责，家庭和单位尽力尽责，社会共同参与 -/
def assistanceGovernance (government departments families employersOrUnits society : Bool) : Bool :=
  government && departments && families && employersOrUnits && society

theorem assistanceGovernanceRule (society : Bool) : assistanceGovernance true true true true society = society := by
  simp [assistanceGovernance, *]

example : assistanceGovernance true true true true true = true := by decide
example : assistanceGovernance true true true true false = false := by decide

/- 原文
第五条　卫生健康部门统筹协调严重精神障碍患者救助工作，具体负责组织实施诊断、救治、鉴定、随访服务等事项，并会同公安、民政、医保、残联等有关部门建立严重精神障碍患者工作信息共享机制。
其他有关部门、人民团体、社会组织应当在各自职责范围内，做好严重精神障碍患者救助保障相关工作。
-/

/- 行政部门分工。卫生健康部门统筹协调救助工作，其他部门、人民团体及社会组织各按职责履行救助保障工作 -/
def assistanceAdministration (healthCoordinates otherDepartments publicGroups socialOrganizations : Bool) : Bool :=
  healthCoordinates && otherDepartments && publicGroups && socialOrganizations

theorem assistanceAdministrationRule (otherDepartments publicGroups socialOrganizations : Bool) : assistanceAdministration true otherDepartments publicGroups socialOrganizations = (otherDepartments && publicGroups && socialOrganizations) := by
  simp [assistanceAdministration, *]

example : assistanceAdministration true true true true = true := by decide
example : assistanceAdministration true true false true = false := by decide

/- 原文
第六条　乡（镇）人民政府、街道办事处应当组织基层公安、医疗卫生机构等部门，定期在辖区内开展疑似严重精神障碍患者筛查工作，对发现的疑似患者上报县级精神卫生防治技术管理机构，对确诊的严重精神障碍患者应当建档立卡，并配合医疗机构落实随访服务。
村（居）民委员会协助乡（镇）人民政府、街道办事处开展筛查、管理及救助保障工作。
-/

/- 村居行政协助。村（居）民委员会协助乡镇政府或街道办事处开展救助保障工作 -/
def localAssistanceSupport (villageOrResidentCommittee townshipOrSubdistrictProgram : Bool) : Bool :=
  villageOrResidentCommittee && townshipOrSubdistrictProgram

theorem localAssistanceSupportRule (townshipOrSubdistrictProgram : Bool) : localAssistanceSupport true townshipOrSubdistrictProgram = townshipOrSubdistrictProgram := by
  simp [localAssistanceSupport, *]

example : localAssistanceSupport true true = true := by decide
example : localAssistanceSupport true false = false := by decide

/- 原文
第七条　医保部门应当将符合本条例第二条第二款规定的严重精神障碍患者全员纳入基本医疗保险，做到应保尽保；对符合相关规定的严重精神障碍患者，纳入门诊特殊病管理，按规定支付医疗费用；对家庭经济困难的严重精神障碍患者参加居民基本医疗保险的个人缴费部分，按规定通过医疗救助实施分类资助参保；通过基本医疗保险支付医疗费用后仍有困难，或者不能通过基本医疗保险支付医疗费用的，应当优先给予医疗救助。
-/

/- 医疗保险与医疗救助待遇。符合参保条件的纳入基本医保；符合规定的给予特殊病门诊待遇和困难缴费者分类资助；医保支付后仍困难或医保无法支付者优先给予医疗救助 -/
def assistanceBenefits (eligible specialEligible qualifiedPremiumHardship unmetAfterPayment cannotPayThroughInsurance insured specialCoverage subsidized priorityAid : Bool) : Bool :=
  (!eligible || insured) && (!specialEligible || specialCoverage) && (!qualifiedPremiumHardship || subsidized) && (!(unmetAfterPayment || cannotPayThroughInsurance) || priorityAid)

theorem assistanceBenefitsRule (priorityAid : Bool) : assistanceBenefits false false false false true false false false priorityAid = priorityAid := by
  simp [assistanceBenefits, *]

example : assistanceBenefits true true true true false true true true true = true := by decide
example : assistanceBenefits false false false false true false false false false = false := by decide

/- 原文
第八条　民政部门应当将符合最低生活保障条件的严重精神障碍患者家庭纳入最低生活保障，对低收入家庭中的严重精神障碍患者按“单人户”纳入最低生活保障；对符合特困人员认定条件的严重精神障碍患者纳入特困供养救助；对其他社会救助制度暂时无法覆盖或者救助之后基本生活仍有严重困难的严重精神障碍患者家庭或者个人给予临时救助。
-/

/- 民政社会救助责任。符合条件家庭享有低保，低收入家庭患者适用单人户保障；符合特困条件的适用供养救助；其他制度暂不覆盖或救助后基本生活仍严重困难的适用临时救助 -/
def civilAssistance (householdEligible lowIncome extremeHardship temporarilyUncovered remainingHardship householdAid individualAid support temporaryAid : Bool) : Bool :=
  (!householdEligible || householdAid) && (!lowIncome || individualAid) && (!extremeHardship || support) && (!(temporarilyUncovered || remainingHardship) || temporaryAid)

theorem civilAssistanceRule (temporaryAid : Bool) : civilAssistance false false false false true false false false temporaryAid = temporaryAid := by
  simp [civilAssistance, *]

example : civilAssistance false false false false true false false false true = true := by decide
example : civilAssistance false false false false true false false false false = false := by decide

/- 原文
第九条　公安、城市综合管理等部门发现流浪乞讨人员中疑似严重精神障碍患者的，应当与民政部门联系，查找不到近亲属的，由民政部门帮助送往精神卫生医疗机构进行诊断。
-/

/- 发现情形时的部门联系。公安、城市综合管理等部门发现流浪乞讨人员中有疑似患者时，应联系民政部门 -/
def contactCivilAffairs (coveredDepartment coveredDiscovery contacted : Bool) : Bool :=
  (!(coveredDepartment && coveredDiscovery)) || contacted

theorem contactCivilAffairsRule (contacted : Bool) : contactCivilAffairs true true contacted = contacted := by
  simp [contactCivilAffairs, *]

example : contactCivilAffairs true true true = true := by decide
example : contactCivilAffairs true true false = false := by decide

/- 原文
第十四条　符合出院条件的严重精神障碍患者由其近亲属、负有监护职责的个人或者组织负责接收。严重精神障碍患者出院时，精神卫生医疗机构应当将患者信息和随访管理建议转介至其居住地的基层医疗卫生机构，基层医疗卫生机构应当及时接收并告知村（居）民委员会。
-/

/- 出院接收职责。符合出院条件的患者由近亲属或负有监护职责的人或组织负责接收 -/
def dischargeReception
    (eligibleForDischarge closeRelative individualGuardian organizationGuardian : Bool) : Bool :=
  eligibleForDischarge && (closeRelative || individualGuardian || organizationGuardian)

theorem dischargeReceptionRule (closeRelative individualGuardian organizationGuardian : Bool) :
    dischargeReception true closeRelative individualGuardian organizationGuardian =
      (closeRelative || individualGuardian || organizationGuardian) := by
  simp [dischargeReception]

example : dischargeReception true false false true = true := by decide
example : dischargeReception true false false false = false := by decide

/- 原文
第十八条　各级人民政府、有关部门及其工作人员在严重精神障碍患者救助保障工作中不履行或者不正确履行职责的，依法追究责任。
-/

/- 救助职责失当的责任。各级政府、有关部门和工作人员不履行或不正确履行救助保障职责的，依法追责 -/
def assistanceAccountability (omission improper accountability : Bool) : Bool :=
  (!(omission || improper) || accountability)

theorem assistanceAccountabilityRule (accountability : Bool) : assistanceAccountability false true accountability = accountability := by
  simp [assistanceAccountability, *]

example : assistanceAccountability false true true = true := by decide
example : assistanceAccountability false true false = false := by decide

end LocalLaw.«云南省».«曲靖市».«曲靖市严重精神障碍患者救助保障条例»
