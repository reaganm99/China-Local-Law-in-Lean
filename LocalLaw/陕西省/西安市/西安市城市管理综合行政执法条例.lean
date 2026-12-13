import Std

/- 《西安市城市管理综合行政执法条例》
西安市人民代表大会常务委员会 · 索引公布日 2021-01-18，施行日 2021-01-18
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
-/

namespace LocalLaw.«陕西省».«西安市».«西安市城市管理综合行政执法条例»

/- 原文
第二条　本条例适用于本市的城市管理综合行政执法（以下简称城管执法）工作。
-/

/- 适用地域与执法类型。适用于西安市的城市管理综合行政执法工作 -/
def article2Rule (inCity urbanManagementEnforcement : Bool) : Bool := inCity && urbanManagementEnforcement

theorem article2Criterion (covered : Bool) : article2Rule false covered = false := rfl

example : article2Rule true true = true := by decide
example : article2Rule true false = false := by decide

/- 原文
第十一条　已相对集中行使的行政处罚权，原行政管理部门不再行使；仍行使已相对集中的行政处罚权的，作出的行政处罚决定无效。
行政管理部门不因行政处罚权的相对集中而改变其他行政管理及监督职责。
-/

/- 原部门的处罚决定无效条件。原行政管理部门仍行使已经相对集中的处罚权时，其处罚决定无效 -/
def article11Rule (concentrated priorDepartmentExercised : Bool) : Bool := concentrated && priorDepartmentExercised

theorem article11Criterion (exercised : Bool) : article11Rule false exercised = false := rfl

example : article11Rule true true = true := by decide
example : article11Rule true false = false := by decide

/- 原文
第二十七条　当事人逾期不履行行政处罚决定的，城管执法部门可依法强制执行或者申请人民法院强制执行。
-/

/- 逾期不履行行政处罚后的执行途径。逾期未履行的，城管执法部门可依法自行强制执行或者申请法院执行 -/
def article27Rule (overdueNoncompliance lawfulAgencyEnforcement lawfulCourtApplication : Bool) : Bool :=
  overdueNoncompliance && (lawfulAgencyEnforcement || lawfulCourtApplication)

theorem article27Criterion (agency court : Bool) : article27Rule false agency court = false := rfl

example : article27Rule true false true = true := by decide
example : article27Rule true false false = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市城市管理综合行政执法条例»
