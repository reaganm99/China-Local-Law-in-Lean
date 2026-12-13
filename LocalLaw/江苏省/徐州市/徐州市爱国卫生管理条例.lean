import Std

/- 《徐州市爱国卫生管理条例》
徐州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127cad1680b3b
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市爱国卫生管理条例»

/- 原文
第二十六条　爱国卫生执法人员执行公务时必须出示执法证件，爱国卫生监督员、检查员应当按照规定佩戴标志。
-/

/- 执法证件与监督检查标志。按人员角色和执行公务状态分别判断出示证件与佩戴标志义务 -/
def mustShowHealthEnforcementCard (isEnforcementOfficer onOfficialDuty : Bool) : Bool :=
  isEnforcementOfficer && onOfficialDuty

def mustWearHealthRoleSign (isSupervisor isInspector : Bool) : Bool :=
  isSupervisor || isInspector

theorem credentialsAndSignsByRole (officer onDuty supervisor inspector : Bool) :
    (mustShowHealthEnforcementCard officer onDuty = true ↔
      officer = true ∧ onDuty = true) ∧
    (mustWearHealthRoleSign supervisor inspector = true ↔
      supervisor = true ∨ inspector = true) := by
  simp [mustShowHealthEnforcementCard, mustWearHealthRoleSign]

example : mustShowHealthEnforcementCard true true = true ∧
    mustWearHealthRoleSign false true = true := by decide
example : mustShowHealthEnforcementCard true false = false ∧
    mustWearHealthRoleSign false false = false := by decide

/- 原文
第三十二条　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼，逾期不申请复议，也不提起诉讼又不履行行政处罚决定的，由作出行政处罚决定的机关申请人民法院强制执行。
-/

/- 行政处罚决定的强制执行申请。期限届满且当事人既未申请复议又未提起诉讼并且未履行处罚决定时，由作出处罚决定的机关申请人民法院强制执行 -/
def mustApplyForCourtEnforcement
    (deadlinePassed reviewRequested lawsuitFiled penaltyPerformed : Bool) : Bool :=
  deadlinePassed && !reviewRequested && !lawsuitFiled && !penaltyPerformed

theorem courtEnforcementApplicationConditions
    (expired reviewed sued performed : Bool) :
    mustApplyForCourtEnforcement expired reviewed sued performed = true ↔
      expired = true ∧ reviewed = false ∧ sued = false ∧ performed = false := by
  simp [mustApplyForCourtEnforcement, and_assoc]

example : mustApplyForCourtEnforcement true false false false = true := by decide
example : mustApplyForCourtEnforcement true false true false = false := by decide
example : mustApplyForCourtEnforcement false false false false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市爱国卫生管理条例»


/- 《徐州市爱国卫生管理条例》
徐州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127cad1680b3b
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市爱国卫生管理条例».Extra5

/- 原文
第五条　每年四月和每周周末为本市爱国卫生月和卫生日。
-/

/- 卫生月和卫生日。每年四月为爱国卫生月，每周周末为卫生日。 -/
def sanitationObservance (month : Nat) (weekend : Bool) : Bool × Bool :=
  (month == 4, weekend)

theorem sanitationObservanceSchedule (month : Nat) (weekend : Bool) :
    (sanitationObservance month weekend).1 = true ↔ month = 4 := by
  simp [sanitationObservance]

example : sanitationObservance 4 true = (true, true) := by decide
example : sanitationObservance 5 false = (false, false) := by decide
example : sanitationObservance 5 true = (false, true) := by decide

/- 原文
第六条　消杀老鼠、苍蝇、蚊子、蟑螂等病媒生物所需经费，公共无主地区由各级政府承担，其余的由单位和住户承担。
-/

/- 经费承担。公共无主地区的病媒生物防制经费由各级政府承担，其余由单位和住户承担。 -/
inductive VectorControlPayer where
  | governments | organizationsAndHouseholds
  deriving DecidableEq

def vectorControlPayer (publicArea withoutOwner : Bool) : VectorControlPayer :=
  if publicArea && withoutOwner then .governments else .organizationsAndHouseholds

theorem governmentFundingIff (publicArea withoutOwner : Bool) :
    vectorControlPayer publicArea withoutOwner = .governments ↔
      publicArea = true ∧ withoutOwner = true := by
  cases publicArea <;> cases withoutOwner <;> decide

example : vectorControlPayer true true = .governments := by decide
example : vectorControlPayer true false = .organizationsAndHouseholds := by decide

/- 原文
第十一条　爱国卫生工作实行目标管理责任制和爱卫会成员单位分工负责制。
-/

/- 工作责任制。工作实行目标管理责任制及爱卫会成员单位分工负责制。 -/
def sanitationAccountability (targetManagementResponsibility assignedCommitteeMemberResponsibilities : Bool) : Bool :=
  targetManagementResponsibility && assignedCommitteeMemberResponsibilities

theorem sanitationAccountabilityIff (targetManagementResponsibility assignedCommitteeMemberResponsibilities : Bool) :
    sanitationAccountability targetManagementResponsibility assignedCommitteeMemberResponsibilities = true ↔ targetManagementResponsibility = true ∧ assignedCommitteeMemberResponsibilities = true := by
  simp [sanitationAccountability, Bool.and_eq_true]

example : sanitationAccountability true true = true := by decide
example : sanitationAccountability false true = false := by decide
example : sanitationAccountability true false = false := by decide

/- 原文
第十八条　医院、疗养院、生物制品厂、化学制品厂及其他产生有毒、有害废弃物的单位必须对废弃物进行无害化处理，严禁随意倾倒。
-/

/- 废弃物处置义务。本条所列单位和其他产生有毒、有害废弃物的单位须对废弃物作无害化处理，严禁随意倾倒。 -/
def coveredWasteDisposal (covered harmlessTreatment arbitraryDumping : Bool) : Bool :=
  !covered || (harmlessTreatment && !arbitraryDumping)

theorem coveredWasteDisposalConditions (harmlessTreatment arbitraryDumping : Bool) :
    coveredWasteDisposal true harmlessTreatment arbitraryDumping = true ↔
    harmlessTreatment = true ∧ arbitraryDumping = false := by
  cases harmlessTreatment <;> cases arbitraryDumping <;> decide

example : coveredWasteDisposal true true false = true := by decide
example : coveredWasteDisposal true true true = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市爱国卫生管理条例».Extra5
