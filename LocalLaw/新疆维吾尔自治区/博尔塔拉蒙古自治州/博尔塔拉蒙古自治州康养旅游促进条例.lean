import Std

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
博尔塔拉蒙古自治州人民代表大会常务委员会 · 索引公布日 2024-10-17，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
-/

namespace LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州康养旅游促进条例»

/- 原文
第八条　自治州、县（市）人民政府应当结合当地生态康养资源禀赋、特色历史文化、旅游发展产业现状等，按照资源整合、产业融合、全域联动的要求，组织编制本行政区域内康养旅游专项规划。并对康养旅游专项规划实施情况进行评估，评估结果向社会公布。
-/

/- 专项规划实施评估及结果公开。自治州、县市人民政府须对康养旅游专项规划的实施情况进行评估，并向社会公布结果。 -/
def article8MeetsEvaluationAndPublication (evaluated publiclyReleased : Bool) : Bool :=
  evaluated && publiclyReleased

theorem article8_announcement_required (evaluated : Bool) :
    article8MeetsEvaluationAndPublication evaluated false = false := by
  simp [article8MeetsEvaluationAndPublication]

example : article8MeetsEvaluationAndPublication true true = true := by decide
example : article8MeetsEvaluationAndPublication true false = false := by decide

/- 原文
第九条　新建、改建、扩建康养旅游项目、公共文化设施、公共服务设施和旅游设施，应当符合康养旅游专项规划，其建筑规模和风格应当与周围景观相协调，不得破坏康养旅游环境和生态环境。
-/

/- 相关新建、改建、扩建项目的规划与景观要求。相关建设活动应当符合专项规划，建筑规模和风格分别与周围景观协调。 -/
def article9MeetsPlanningAndLandscape (followsPlan scaleFits styleFits : Bool) : Bool :=
  followsPlan && scaleFits && styleFits

theorem article9_style_coordination_required (followsPlan scaleFits : Bool) :
    article9MeetsPlanningAndLandscape followsPlan scaleFits false = false := by
  simp [article9MeetsPlanningAndLandscape]

example : article9MeetsPlanningAndLandscape true true true = true := by decide
example : article9MeetsPlanningAndLandscape true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州康养旅游促进条例»
