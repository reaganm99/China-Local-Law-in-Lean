import Std

/- 《凉山彝族自治州安宁河流域保护条例》
凉山彝族自治州人民代表大会常务委员会 · 索引公布日 2023-09-28，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
-/

namespace LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州安宁河流域保护条例»

/- 原文
第十九条　河道采砂应当依法取得安宁河流域县级以上地方人民政府水行政主管部门的许可。
安宁河流域县级以上地方人民政府依法划定禁止采砂区和禁止采砂期并由同级人民政府水行政主管部门定期公告，禁止在安宁河流域禁止采砂区和禁止采砂期从事采砂活动。
-/

/- 安宁河流域河道采砂。抽象许可、禁采区和禁采期三项限制。 -/
def satisfiesExtractionRestrictions
    (licensed inClosedArea inClosedSeason : Bool) : Bool :=
  licensed && !inClosedArea && !inClosedSeason

theorem closedSeasonBarsLicensedExtraction (inClosedArea : Bool) :
    satisfiesExtractionRestrictions true inClosedArea true = false := by
  cases inClosedArea <;> rfl

example : satisfiesExtractionRestrictions true false false = true := rfl
example : satisfiesExtractionRestrictions true true false = false := rfl
example : satisfiesExtractionRestrictions false false false = false := rfl

/- 原文
第三十七条　安宁河流域县级以上地方人民政府应当将地质灾害防治工作纳入国民经济和社会发展规划，保障地质灾害防治经费。
在安宁河流域地质灾害易发区内进行工程建设，应当在可行性研究阶段进行地质灾害危险性评估，并将评估结果作为可行性研究报告的组成部分；可行性研究报告未包含地质灾害危险性评估结果的，不得批准其可行性研究报告。
-/

/- 安宁河流域地质灾害易发区的工程建设可行性研究报告。报告审批受易发区内工程报告是否包含地质灾害危险性评估结果的限制。 -/
def approvalBarredByMissingAssessment
    (inHazardProneArea includesAssessmentResults : Bool) : Bool :=
  inHazardProneArea && !includesAssessmentResults

theorem missingAssessmentBarsApproval (includesAssessmentResults : Bool) :
    approvalBarredByMissingAssessment true includesAssessmentResults =
      !includesAssessmentResults := by
  cases includesAssessmentResults <;> rfl

example : approvalBarredByMissingAssessment true false = true := rfl
example : approvalBarredByMissingAssessment true true = false := rfl
example : approvalBarredByMissingAssessment false false = false := rfl

end LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州安宁河流域保护条例»
