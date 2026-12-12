import Std

/- 《宁夏回族自治区测绘管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2021-11-30，施行日 2021-11-30
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区测绘管理条例»

/- 原文
第十三条　县级以上人民政府应当把本行政区域内基础测绘工作纳入国民经济和社会发展年度计划，并将基础测绘经费列入本级财政预算。
基础测绘的具体管理办法，由自治区人民政府制定。
-/

/- 第一款，已确定为县级以上政府辖区内的基础测绘工作。基础测绘工作须纳入年度计划，经费须列入本级财政预算。 -/
def basicSurveyPlanning (annualPlan localBudget : Bool) : Bool :=
  annualPlan && localBudget

theorem basicSurveyPlanningRequiresBoth (annualPlan localBudget : Bool) :
    basicSurveyPlanning annualPlan localBudget = true ↔
      annualPlan = true ∧ localBudget = true := by
  cases annualPlan <;> cases localBudget <;> decide

example : basicSurveyPlanning true true = true := by decide
example : basicSurveyPlanning true false = false := by decide

/- 原文
第二十条　自治区人民政府自然资源主管部门负责全区基础测绘成果的接收、搜集、整理、储存，定期编制自治区测绘成果目录并向社会公布。
使用财政资金的测绘项目和使用财政资金的建设工程测绘项目，有关部门在批准立项前，应当征求自然资源主管部门的意见，有适宜测绘成果的，应当充分利用已有的测绘成果，避免重复测绘。
-/

/- 第二款，财政资金测绘项目或财政资金建设工程测绘项目。批准立项前须征求自然资源主管部门意见，有适宜成果时须充分利用。 -/
def publicSurveyApproval (consultedBefore suitableExisting fullyReused : Bool) : Bool :=
  consultedBefore && (!suitableExisting || fullyReused)

theorem suitableResultsRequireReuseAndConsultation (consultedBefore fullyReused : Bool) :
    publicSurveyApproval consultedBefore true fullyReused = true ↔
      consultedBefore = true ∧ fullyReused = true := by
  cases consultedBefore <;> cases fullyReused <;> decide

example : publicSurveyApproval true false false = true := by decide
example : publicSurveyApproval true true false = false := by decide
example : publicSurveyApproval false true true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区测绘管理条例»
