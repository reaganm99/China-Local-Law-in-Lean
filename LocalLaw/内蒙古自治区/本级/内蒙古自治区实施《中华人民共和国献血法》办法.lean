import Std

/- 《内蒙古自治区实施《中华人民共和国献血法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国献血法》办法»

/- 原文
第五条　旗县级以上人民政府领导本行政区域内的公民献血工作，统一规划并负责组织、协调有关部门共同做好献血工作，其职责是：
（一）下达本行政区域内的献血工作计划并监督实施；
（二）保障本地区实行无偿献血工作所需经费；
（三）将血液应急保障纳入应急体系，建设符合本地区情况的应急献血队伍；
（四）采取措施，广泛宣传献血的意义，普及献血科学知识，开展预防和控制经血液途径传播疾病的教育。
-/

/- 第一项和第二项。旗县级以上人民政府下达本行政区域的工作计划，监督实施并保障所需经费 -/
def governmentPlanDuties (atOrAboveBannerCounty inLocalJurisdiction issued supervised funded : Bool) : Bool :=
  !(atOrAboveBannerCounty && inLocalJurisdiction) || (issued && supervised && funded)

theorem planOversightRequired (issued funded : Bool) :
    governmentPlanDuties true true issued false funded = false := by
  cases issued <;> cases funded <;> decide

example : governmentPlanDuties true true true true true = true := by decide
example : governmentPlanDuties true true true false true = false := by decide

/- 原文
第六条　旗县级以上人民政府卫生健康主管部门监督管理本行政区域内的献血和输血工作，其职责是：
（一）统一规划、设置采供血机构；
（二）拟订本辖区年度献血计划；
（三）对各单位完成献血工作计划的情况进行监督检查；
（四）负责采血、供血、用血的监督管理工作，保证血液质量；
（五）预防和控制经血液途径传播的疾病；
（六）鼓励和支持医疗临床用血新技术的推广应用。
-/

/- 第二项和第三项。旗县级以上卫生健康主管部门拟订本辖区年度计划并监督检查单位完成计划情况 -/
def healthDepartmentPlanDuties (atOrAboveBannerCounty inLocalJurisdiction drafted reviewed : Bool) : Bool :=
  !(atOrAboveBannerCounty && inLocalJurisdiction) || (drafted && reviewed)

theorem annualPlanReviewRequired (drafted : Bool) :
    healthDepartmentPlanDuties true true drafted false = false := by
  cases drafted <;> decide

example : healthDepartmentPlanDuties true true true true = true := by decide
example : healthDepartmentPlanDuties true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国献血法》办法»
