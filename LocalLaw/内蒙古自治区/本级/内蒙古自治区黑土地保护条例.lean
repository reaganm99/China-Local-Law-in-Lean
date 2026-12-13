import Std

/- 《内蒙古自治区黑土地保护条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区黑土地保护条例»

/- 原文
第二十七条　农业投入品生产者、经营者和使用者应当依法对农药、肥料、农用薄膜等农业投入品的包装物、废弃物进行回收以及资源化利用或者无害化处理，不得随意丢弃，防止黑土地污染。
旗县级人民政府应当采取措施，支持农药、肥料、农用薄膜等农业投入品包装物、废弃物的回收以及资源化利用或者无害化处理。
-/

/- 第一款回收及处理。适格主体应依法回收，并资源化利用或无害化处理，且不得随意丢弃。 -/
def packagingCompliant (recovered reused harmlesslyTreated discarded : Bool) : Bool :=
  recovered && (reused || harmlesslyTreated) && !discarded

theorem discardingDefeatsCompliance (recovered reused harmlesslyTreated : Bool) :
    packagingCompliant recovered reused harmlesslyTreated true = false := by
  cases recovered <;> cases reused <;> cases harmlesslyTreated <;> decide

example : packagingCompliant true false true false = true := by decide
example : packagingCompliant true false true true = false := by decide
example : packagingCompliant false true false false = false := by decide

/- 原文
第四十一条　旗县级以上人民政府自然资源、农牧、水行政等有关部门按照职责，依法对黑土地保护和质量建设情况联合开展监督检查。
旗县级以上人民政府自然资源主管部门应当会同农牧、水行政、公安机关、交通运输、市场监督管理、民政等部门按照国家要求建立健全保护黑土地资源监督管理制度，提高对盗挖、滥挖、非法买卖黑土和其他破坏黑土地资源、生态环境行为的综合治理能力。
-/

/- 第一款联合监督检查。对旗县级以上自然资源、农牧、水行政等有关部门，且任务依职责涵盖黑土地保护或质量建设，标记联合监督检查的适用范围。 -/
def jointInspectionApplies (countyOrAbove competentDepartment withinDuties
    blackSoilProtection qualityDevelopment : Bool) : Bool :=
  countyOrAbove && competentDepartment && withinDuties &&
    (blackSoilProtection || qualityDevelopment)

theorem noCoveredSubject (countyOrAbove competentDepartment withinDuties : Bool) :
    jointInspectionApplies countyOrAbove competentDepartment withinDuties false false =
      false := by
  cases countyOrAbove <;> cases competentDepartment <;> cases withinDuties <;> decide

example : jointInspectionApplies true true true false true = true := by decide
example : jointInspectionApplies true true false true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区黑土地保护条例»
