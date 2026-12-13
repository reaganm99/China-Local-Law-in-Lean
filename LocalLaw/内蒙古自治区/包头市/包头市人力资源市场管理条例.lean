import Std

/- 《包头市人力资源市场管理条例》
包头市人民代表大会常务委员会 · 索引公布日 2014-08-18，施行日 2014-08-18
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市人力资源市场管理条例»

/- 原文
第九条　劳动和社会保障部门所属的公共职业介绍机构为下列人员无偿提供职业介绍、职业培训、职业指导等服务：
（一）残疾人；
（二）享受最低生活保障的人员；
（三）退役军人和随军家属；
（四）市和旗县级人民政府确定的其他就业困难人员。
以上规定的无偿服务项目所需经费从同级财政安排的劳动保障培训就业经费中列支。
-/

/- 首款。劳动和社会保障部门所属的公共职业介绍机构对列举对象提供无偿服务。 -/
def freeEmploymentService (departmentAffiliatedPublicAgency disabled minimumLivingAllowance
    veteran militaryFamily designatedEmploymentDifficulty : Bool) : Bool :=
  departmentAffiliatedPublicAgency &&
    (disabled || minimumLivingAllowance || veteran || militaryFamily || designatedEmploymentDifficulty)

theorem minimumLivingAllowanceQualifies (disabled veteran militaryFamily designated : Bool) :
    freeEmploymentService true disabled true veteran militaryFamily designated = true := by
  simp [freeEmploymentService]

example : freeEmploymentService true false false false true false = true := by decide
example : freeEmploymentService false true true false false false = false := by decide

/- 原文
第十五条　公共职业介绍机构和职业中介机构举办大型用人单位参加的劳动力、人才交流洽谈会，应当经同级劳动和社会保障、人事行政主管部门审查批准，主管部门应当在二十日之内作出是否许可的决定。
-/

/- 许可决定期限。对规定机构举办有大型用人单位参加的交流洽谈会的许可决定，记录二十日时限。 -/
def timelyFairDecision (coveredOrganizer largeEmployerParticipates : Prop) (elapsedDays : Nat) : Prop :=
  coveredOrganizer ∧ largeEmployerParticipates ∧ elapsedDays ≤ 20

theorem permitDecisionDeadline (days : Nat) :
    timelyFairDecision True True days ↔ days ≤ 20 := by
  simp [timelyFairDecision]

example : timelyFairDecision True True 20 := by unfold timelyFairDecision; decide
example : ¬ timelyFairDecision True True 21 := by unfold timelyFairDecision; decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市人力资源市场管理条例»


/- 《包头市人力资源市场管理条例》
包头市人民代表大会常务委员会 · 索引公布日 2014-08-18，施行日 2014-08-18
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市人力资源市场管理条例».Extra13

/- 原文
第十三条　劳动者择业求职，不因民族、种族、性别、地域、户籍、宗教信仰不同而受歧视。
-/

/- 劳动者择业求职平等。禁止以民族种族性别地域户籍宗教为由歧视择业求职者 -/
def jobSearchDiscriminationProhibited (workerSeekingEmployment discriminatoryTreatment ethnicity race sex region householdRegistration religion : Bool) : Bool :=
  workerSeekingEmployment && discriminatoryTreatment && (ethnicity || race || sex || region || householdRegistration || religion)

theorem jobSearchDiscriminationProhibitedBoundary :
    jobSearchDiscriminationProhibited true true true true true true true true = true ∧ jobSearchDiscriminationProhibited true false true true true true true true = false := by decide

example : jobSearchDiscriminationProhibited true true true true true true true true = true := by decide
example : jobSearchDiscriminationProhibited true false true true true true true true = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市人力资源市场管理条例».Extra13
