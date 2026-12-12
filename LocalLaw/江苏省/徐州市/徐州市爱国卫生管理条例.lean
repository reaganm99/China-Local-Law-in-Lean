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
