import Std

/- 《湖州市生态文明典范城市建设促进条例》
湖州市人民代表大会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市生态文明典范城市建设促进条例»

/- 原文
第十二条　市、区县人民政府应当根据生态保护红线、环境质量底线、资源利用上线，确定生态环境管控单元，编制生态环境准入清单，落实生态环境分区管控要求。
市、区县人民政府应当对生态保护红线内现有项目进行调查评估，对不符合准入要求的项目提出处置方案并依法稳妥实施。
-/

/- 第十二条第二款。生态保护红线内的现有项目应进行调查评估；不符合准入要求的，应提出处置方案并依法稳妥实施。 -/
def investigateRedlineProject (existing insideRedline : Bool) : Bool :=
  existing && insideRedline

def needsRedlineDisposition (existing insideRedline meetsAccess : Bool) : Bool :=
  investigateRedlineProject existing insideRedline && !meetsAccess

theorem redline_requires_disposition (meetsAccess : Bool) :
    needsRedlineDisposition true true meetsAccess = !meetsAccess := by
  cases meetsAccess <;> rfl

example : needsRedlineDisposition true true false = true := rfl
example : needsRedlineDisposition true true true = false := rfl
example : needsRedlineDisposition true false false = false := rfl

/- 原文
第六十五条　市、区县人民代表大会及其常务委员会加强对生态文明典范城市建设工作的监督，定期对本条例以及与生态文明相关法律、法规实施情况进行检查。
市、区县人民政府应当向同级人民代表大会或者其常务委员会报告生态文明典范城市建设有关情况。
-/

/- 第六十五条第二款。市、区县政府应向同级人大或者其常务委员会报告。 -/
inductive ConstructionReportRecipient where
  | peoplesCongress
  | standingCommittee
  | other

def properConstructionReportRecipient (sameLevel : Bool)
    (recipient : ConstructionReportRecipient) : Bool :=
  match recipient with
  | .peoplesCongress | .standingCommittee => sameLevel
  | .other => false

theorem standing_committee_requires_same_level (sameLevel : Bool) :
    properConstructionReportRecipient sameLevel .standingCommittee = true ↔
      sameLevel = true := by
  rfl

example : properConstructionReportRecipient true .peoplesCongress = true := rfl
example : properConstructionReportRecipient false .standingCommittee = false := rfl
example : properConstructionReportRecipient true .other = false := rfl

end LocalLaw.«浙江省».«湖州市».«湖州市生态文明典范城市建设促进条例»


/- 《湖州市生态文明典范城市建设促进条例》
湖州市人民代表大会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市生态文明典范城市建设促进条例».Extra9

/- 原文
第九条　本市以生态文明典范城市建设纲要为统领，发挥规划体系的引领、指导和约束作用，以高品质生态环境支撑高质量发展，绘就“在湖州看见美丽中国”的幸福图景。
-/

/- 建设纲要和规划体系。以建设纲要统领，并发挥规划体系的引领、指导和约束作用。 -/
def planningFramework (outlineLeadership leads guides constrains : Bool) : Bool :=
  outlineLeadership && leads && guides && constrains

theorem planningRequiresOutline (outlineLeadership : Bool) :
    planningFramework outlineLeadership true true true = true ↔ outlineLeadership = true := by
  cases outlineLeadership <;> decide

example : planningFramework true true true true = true := rfl
example : planningFramework true true true false = false := rfl

def ecologicalDevelopmentObjective (qualityEnvironmentSupportsDevelopment realizesVision : Bool) : Bool :=
  qualityEnvironmentSupportsDevelopment && realizesVision

theorem ecologicalObjectiveIncludesSupport (realizesVision : Bool) :
    ecologicalDevelopmentObjective false realizesVision = false := by
  rfl

example : ecologicalDevelopmentObjective true true = true := rfl
example : ecologicalDevelopmentObjective false true = false := rfl

end LocalLaw.«浙江省».«湖州市».«湖州市生态文明典范城市建设促进条例».Extra9
