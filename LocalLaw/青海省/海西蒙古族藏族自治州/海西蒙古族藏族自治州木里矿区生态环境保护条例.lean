import Std

/- 《海西蒙古族藏族自治州木里矿区生态环境保护条例》
海西蒙古族藏族自治州人民代表大会常务委员会 · 索引公布日 2023-08-28，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde
-/

namespace LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州木里矿区生态环境保护条例»

/- 原文
第四条　自治州、天峻县人民政府应当将木里矿区生态环境保护纳入国民经济和社会发展规划，制定木里矿区年度生态环境保护工作计划，将木里矿区生态环境保护工作经费纳入本级财政预算，建立常态化、长效化保护和修复工作机制。
自治州人民政府应当将木里矿区生态环境保护目标完成情况纳入本级人民政府负有生态环境保护监督管理职责的部门、天峻县人民政府和州木里煤田生态环境保护局年度目标责任考核的内容。
-/

/- 自治州、天峻县人民政府的规划和经费职责。生态环境保护须纳入发展规划，同时制定年度计划、列入同级财政预算并建立长效保护和修复机制 -/
def protectionPlanningCompliance (developmentPlan annualPlan fiscalBudget longTermMechanism : Bool) : Bool :=
  developmentPlan && annualPlan && fiscalBudget && longTermMechanism

theorem planningRequiresAnnualPlanAndBudget {development annual budget mechanism : Bool}
    (h : protectionPlanningCompliance development annual budget mechanism = true) :
    annual = true ∧ budget = true := by
  cases annual <;> cases budget <;> simp_all [protectionPlanningCompliance]

example : protectionPlanningCompliance true true true true = true := by decide
example : protectionPlanningCompliance true true false true = false := by decide

/- 原文
第十二条　自治州、天峻县人民政府自然资源、生态环境、林业和草原、水利、气象等部门及州木里煤田生态环境保护局应当建立健全生态环境监测、信息传输、预警服务、技术保障、评价服务系统，对木里矿区生态保护修复与利用实行专项监测。
-/

/- 有关部门和州木里煤田生态环境保护局的监测职责。须建全五项服务保障系统并对生态保护修复与利用实行专项监测 -/
def ecologicalMonitoringCompliance (monitoring transmission warning technical evaluation specialMonitoring : Bool) : Bool :=
  monitoring && transmission && warning && technical && evaluation && specialMonitoring

theorem systemsAloneDoNotMeetMonitoringRule (monitoring transmission warning technical evaluation : Bool) :
    ecologicalMonitoringCompliance monitoring transmission warning technical evaluation false = false := by
  simp [ecologicalMonitoringCompliance]

example : ecologicalMonitoringCompliance true true true true true true = true := by decide
example : ecologicalMonitoringCompliance true true true true true false = false := by decide

end LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州木里矿区生态环境保护条例»
