import Std

/- 《宁夏回族自治区大气污染防治条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区大气污染防治条例»

/- 原文
第四条　县级以上人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，加大对大气污染防治的财政投入。
-/

/- 第四条规划和财政投入职责。县级以上政府应将大气污染防治纳入国民经济和社会发展规划，并加大财政投入。 -/
def planningAndFundingMet (atLeastCounty inDevelopmentPlan increasedFunding : Bool) : Bool :=
  !atLeastCounty || (inDevelopmentPlan && increasedFunding)

theorem planningAndFundingRequired (inPlan increased : Bool) :
    planningAndFundingMet true inPlan increased = true ↔
      inPlan = true ∧ increased = true := by
  cases inPlan <;> cases increased <;> decide

example : planningAndFundingMet true true true = true := rfl
example : planningAndFundingMet true false true = false := rfl

/- 原文
第四十三条　县级以上人民政府每年在向本级人民代表大会或者人大常务委员会报告生态环境状况和生态环境保护目标完成情况时，应当报告大气环境质量限期达标规划执行情况，并向社会公开，接受监督。
-/

/- 第四十三条年度报告和公开职责。县级以上人民政府每年向本级人大或其常委会报告生态环境事项时，应报告限期达标规划执行情况并向社会公开。 -/
def attainmentReportingMet (atLeastCounty annualReportToLocalLegislature
    reportedImplementation disclosedPublicly : Bool) : Bool :=
  !(atLeastCounty && annualReportToLocalLegislature) ||
    (reportedImplementation && disclosedPublicly)

theorem reportWithoutPublicationInsufficient :
    attainmentReportingMet true true true false = false := rfl

example : attainmentReportingMet true true true true = true := rfl
example : attainmentReportingMet true true false true = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区大气污染防治条例»
