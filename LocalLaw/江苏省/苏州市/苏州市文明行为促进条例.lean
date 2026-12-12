import Std

/- 《苏州市文明行为促进条例》
苏州市人民代表大会常务委员会 · 索引公布日 2022-01-24，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市文明行为促进条例»

/- 原文
第二十二条　本市实行不文明行为重点治理清单制度。
市、县级市（区）精神文明建设指导委员会办公室应当根据本行政区域内文明行为促进工作的现状和目标，结合需要重点治理的不文明行为，制定重点治理清单和年度工作方案，定期向社会公开治理情况。
-/

/- 不文明行为重点治理清单及年度方案。市、县级市（区）精神文明建设指导委员会办公室须制定重点治理清单和年度工作方案，考虑辖区现状、目标和需要重点治理的行为，并定期向社会公开治理情况。 -/
def priorityListDutyMet
    (responsibleOffice usedLocalStatusAndGoals consideredPriorityConduct
      madeList madeAnnualPlan publishedRegularly : Bool) : Bool :=
  !responsibleOffice ||
    (usedLocalStatusAndGoals && consideredPriorityConduct && madeList &&
      madeAnnualPlan && publishedRegularly)

theorem priorityListRequiresPriorityConduct :
    priorityListDutyMet true true false true true true = false := by
  decide

example : priorityListDutyMet true true true true true true = true := by decide
example : priorityListDutyMet true true true true true false = false := by decide

/- 原文
第四十条　建立健全见义勇为人员权益保护和优抚制度。市、县级市（区）人民政府及其有关部门、见义勇为基金会应当按照规定对见义勇为人员给予奖励和保护。
对无偿献血、捐献造血干细胞、捐献人体器官（组织）、捐献遗体的志愿者，市、县级市（区）人民政府及其有关部门、红十字会应当按照规定给予捐献者或者近亲属表彰和奖励。
-/

/- 人民政府及其有关部门对见义勇为人员的奖励和保护。市、县级市（区）人民政府及其有关部门应当按照规定对见义勇为人员给予奖励和保护。本模型限于第一款的行政主体和个案给付、保护义务。 -/
def braveryDutyMet
    (responsibleAuthority recognizedBravery prescribedAward prescribedProtection : Bool) : Bool :=
  !(responsibleAuthority && recognizedBravery) ||
    (prescribedAward && prescribedProtection)

theorem braveryAwardStillRequiresProtection :
    braveryDutyMet true true true false = false := by
  decide

example : braveryDutyMet true true true true = true := by decide
example : braveryDutyMet true true false true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市文明行为促进条例»
