import Std

/- 《内蒙古自治区公安机关警务辅助人员条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-07-25，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区公安机关警务辅助人员条例»

/- 原文
第十八条　盟行政公署、设区的市以上人民政府公安机关应当会同有关部门，在核定的辅警用人额度内，制定辅警招聘计划，报同级人民政府批准。
盟行政公署、设区的市人民政府公安机关应当将辅警招聘使用情况向自治区人民政府公安机关备案。
-/

/- 第一款的招聘计划核定和报批。核对核定额度、会同有关部门制定计划和同级政府批准三个条件。 -/
def recruitmentPlanChecks (planned quota : Nat)
    (jointlyPrepared sameLevelGovernmentApproved : Bool) : Bool :=
  decide (planned ≤ quota) && jointlyPrepared && sameLevelGovernmentApproved

theorem overQuotaFailsRecruitmentPlan (planned quota : Nat) (h : quota < planned) :
    recruitmentPlanChecks planned quota true true = false := by
  simp [recruitmentPlanChecks, Nat.not_le_of_lt h]

example : recruitmentPlanChecks 3 3 true true = true := by decide
example : recruitmentPlanChecks 2 3 true false = false := by decide

/- 原文
第二十二条　招聘辅警，同等条件下优先聘用下列人员：
（一）烈士的遗属，因公牺牲军人、人民警察和辅警的遗属；
（二）退役军人、退出国家综合性消防救援队伍的救援人员；
（三）见义勇为人员；
（四）警察类院校或者政法类专业的毕业生；
（五）具有岗位所需专业资质或者专门技能的人员；
（六）国家和自治区规定优先聘用的其他情形。
对前款第一项、第二项可以单列计划，定向招聘。
-/

/- 第一款的同等条件优先聘用。同等条件与任一条列优先情形同时满足才触发优先聘用。 -/
def recruitmentPreference (equalConditions survivor formerService exemplaryAct
    relevantGraduate relevantQualification otherPriority : Bool) : Bool :=
  equalConditions &&
    (survivor || formerService || exemplaryAct ||
      relevantGraduate || relevantQualification || otherPriority)

theorem unequalConditionsDisablePreference
    (survivor formerService exemplaryAct relevantGraduate relevantQualification otherPriority : Bool) :
    recruitmentPreference false survivor formerService exemplaryAct
      relevantGraduate relevantQualification otherPriority = false := by
  rfl

example : recruitmentPreference true false false false false true false = true := by decide
example : recruitmentPreference true false false false false false false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区公安机关警务辅助人员条例»
