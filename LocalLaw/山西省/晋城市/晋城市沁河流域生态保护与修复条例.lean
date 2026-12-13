import Std

/- 《晋城市沁河流域生态保护与修复条例》
晋城市人民代表大会常务委员会 · 索引公布日 2024-10-14，施行日 2024-10-14
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市沁河流域生态保护与修复条例»

/- 原文
第三十二条　市、县（市、区）生态环境主管部门应当加强农业面源污染治理工作的监督管理。市、县（市、区）农业农村主管部门应当指导农产品产地环境管理和农业清洁生产，积极推广测土配方施肥等技术以及低毒低残留农药，组织开展病虫害绿色防控，实施农药、化肥减量工程。
-/

/- 农业面源污染治理分工。生态环境主管部门负责监督管理，农业农村主管部门承担产地环境管理和农业清洁生产指导以及推广、绿色防控和减量职责。 -/
def agriculturalPollutionDuties
    (supervision guidance promotion greenControl reduction : Bool) : Bool :=
  supervision && guidance && promotion && greenControl && reduction

theorem agriculturalPollutionDutiesIncludeSupervision (g p c r : Bool) :
    agriculturalPollutionDuties false g p c r = false := by
  rfl

example : agriculturalPollutionDuties true true true true true = true := by decide
example : agriculturalPollutionDuties true true true true false = false := by decide

/- 原文
第四十九条　市、县（市、区）人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况时，报告内容应当包括沁河流域生态保护与修复的相关情况，并向社会公开。
-/

/- 年度环境报告范围。市、县（市、区）政府向本级人大或其常委会作年度环境报告时，应包括沁河流域生态保护与修复相关情况并向社会公开。 -/
def annualQinReport (toCongress toStandingCommittee includesQin publicReport : Bool) : Bool :=
  (toCongress || toStandingCommittee) && includesQin && publicReport

theorem annualReportToStandingCommittee (includesQin publicReport : Bool) :
    annualQinReport false true includesQin publicReport = (includesQin && publicReport) := by
  cases includesQin <;> rfl

example : annualQinReport false true true true = true := by decide
example : annualQinReport true false true false = false := by decide

end LocalLaw.«山西省».«晋城市».«晋城市沁河流域生态保护与修复条例»
