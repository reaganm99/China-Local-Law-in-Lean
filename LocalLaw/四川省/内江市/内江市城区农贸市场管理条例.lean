import Std

/- 《内江市城区农贸市场管理条例》
内江市人民代表大会常务委员会 · 索引公布日 2024-12-11，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
-/

namespace LocalLaw.«四川省».«内江市».«内江市城区农贸市场管理条例»

/- 原文
第十一条　市场开办者抽检发现食用农产品不符合食品安全标准的应当要求经营者立即停止销售，及时销毁或者无害化处理不合格食用农产品，如实记录不合格食用农产品数量、产地、供货者、销毁方式等信息，留存不合格食用农产品销毁或者无害化处理影像信息，并向所在地县（市、区）市场监督管理部门报告。
-/

/- 抽检发现不合格后的市场开办者记录及报告义务。市场开办者抽检发现食用农产品不符合食品安全标准后，须如实记录并向所在地县（市、区）市场监督管理部门报告。 -/
def article11RecordsAndReportsSatisfied
    (samplingFoundNoncompliance truthfulRecord reportedToLocalRegulator : Bool) : Bool :=
  !samplingFoundNoncompliance || (truthfulRecord && reportedToLocalRegulator)

theorem article11_reporting_required_after_failed_sampling :
    article11RecordsAndReportsSatisfied true true false = false := rfl

example : article11RecordsAndReportsSatisfied true true true = true := rfl
example : article11RecordsAndReportsSatisfied true false true = false := rfl

/- 原文
第十六条　市场开办者应当落实传染病疫情防控等管理工作，发生疑似传染病疫情等公共卫生事件时，在有关部门指导下及时采取关闭市场等控制措施，并配合开展防控工作。经营者和其他入场人员应当配合和服从市场开办者采取的卫生防疫措施。
-/

/- 公共卫生事件发生时市场开办者采取控制措施的行政程序。发生本条所指公共卫生事件时，核对措施是否在有关部门指导下及时采取。 -/
def article16ResponseProcedureSatisfied
    (publicHealthIncident departmentGuidance timelyMeasures : Bool) : Bool :=
  !publicHealthIncident || (departmentGuidance && timelyMeasures)

theorem article16_requires_department_guidance (timelyMeasures : Bool) :
    article16ResponseProcedureSatisfied true false timelyMeasures = false := rfl

example : article16ResponseProcedureSatisfied true true true = true := rfl
example : article16ResponseProcedureSatisfied true true false = false := rfl

end LocalLaw.«四川省».«内江市».«内江市城区农贸市场管理条例»
