import Std

/- 《山西省外商投资企业工会条例》
山西省人民代表大会常务委员会 · 索引公布日 1997-07-30，施行日 1997-07-30
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
-/

namespace LocalLaw.«山西省».«本级».«山西省外商投资企业工会条例»

/- 原文
第十二条　外商投资企业职工人数在二百人以上的，配备专职工会工作人员;不足二百人的，根据工作需要配备专职或兼职工会工作人员。
-/

/- 专职及兼职工会工作人员配备。职工达到二百人的外商投资企业须配备专职工会工作人员。不足二百人的，根据工作需要配备专职或兼职人员。 -/
def unionStaffingMeetsArticle12 (employees : Nat)
    (workRequiresStaff fullTimeAssigned partTimeAssigned : Bool) : Prop :=
  if 200 ≤ employees then fullTimeAssigned = true
  else workRequiresStaff = false ∨ fullTimeAssigned = true ∨ partTimeAssigned = true

theorem partTimeAloneFailsAtThreshold {employees : Nat} (h : 200 ≤ employees) :
    ¬ unionStaffingMeetsArticle12 employees true false true := by
  simp [unionStaffingMeetsArticle12, h]

example : unionStaffingMeetsArticle12 199 true false true := by
  unfold unionStaffingMeetsArticle12
  decide

example : unionStaffingMeetsArticle12 200 true true false := by
  unfold unionStaffingMeetsArticle12
  decide

example : ¬ unionStaffingMeetsArticle12 200 true false true :=
  partTimeAloneFailsAtThreshold (Nat.le_refl 200)

/- 原文
第三十五条　外商投资企业工会组织职工开展活动，一般应当在生产时间以外进行;特殊情况需要占用生产时间的，应当事先征得企业的同意。
经企业同意参加工会活动的职工和企业工会兼职工作人员的工资、奖金及各种津贴，由企业照发，其他待遇不受影响。
-/

/- 占用生产时间开展工会活动。一般在生产时间以外组织活动。特殊情况需要占用生产时间时，须事先征得企业同意。 -/
def unionActivitySchedulingMeetsArticle35
    (usesProductionTime specialNeed priorEnterpriseConsent : Bool) : Prop :=
  usesProductionTime = false ∨ (specialNeed = true ∧ priorEnterpriseConsent = true)

theorem productionTimeNeedsBothConditions {specialNeed priorEnterpriseConsent : Bool}
    (h : unionActivitySchedulingMeetsArticle35 true specialNeed priorEnterpriseConsent) :
    specialNeed = true ∧ priorEnterpriseConsent = true := by
  simpa [unionActivitySchedulingMeetsArticle35] using h

example : unionActivitySchedulingMeetsArticle35 true true true := by
  unfold unionActivitySchedulingMeetsArticle35
  decide

example : unionActivitySchedulingMeetsArticle35 false false false := by
  unfold unionActivitySchedulingMeetsArticle35
  decide

example : ¬ unionActivitySchedulingMeetsArticle35 true true false := by
  unfold unionActivitySchedulingMeetsArticle35
  decide

end LocalLaw.«山西省».«本级».«山西省外商投资企业工会条例»
