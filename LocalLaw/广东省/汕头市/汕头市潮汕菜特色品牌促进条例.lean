import Std

/- 《汕头市潮汕菜特色品牌促进条例》
汕头市人民代表大会常务委员会 · 索引公布日 2023-04-04，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市潮汕菜特色品牌促进条例»

/- 原文
第一条　为了发挥潮汕菜特色品牌的引领作用，拓宽就业创业渠道，推进乡村振兴和"粤菜师傅"人才培养，促进潮汕菜产业发展，弘扬潮汕优秀饮食文化，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。宗旨包括就业创业、乡村振兴、产业发展及饮食文化传承。 -/
def cuisineObjectives (jobs rural industry heritage : Bool) : Bool :=
  jobs && rural && industry && heritage

theorem CuisineObjectivesRule (rural industry : Bool) : cuisineObjectives true rural industry false = false := by
  simp [cuisineObjectives]

example : cuisineObjectives true true true true = true := by decide
example : cuisineObjectives true false true true = false := by decide

/- 原文
第十条　市、区（县）人民政府应当组织农业农村、工业和信息化、商务、文化广电旅游体育等部门，规划建设"菜篮子"基地、预制菜产业园、品牌园区、电子商务产业园、直播带货孵化基地、美食街、文化旅游平台等潮汕菜集聚区，引导和支持潮汕菜经营者创建潮汕菜特色品牌，推动潮汕菜特色品牌集群化发展。
-/

/- 集聚区规划。市及区县政府承担组织有关部门规划建设潮汕菜集聚区的职责。 -/
def clusterPlanning (municipal districtOrCounty : Bool) : Bool :=
  municipal || districtOrCounty

theorem ClusterPlanningRule (municipal : Bool) : clusterPlanning municipal true = true := by
  simp [clusterPlanning]

example : clusterPlanning false true = true := by decide
example : clusterPlanning false false = false := by decide

end LocalLaw.«广东省».«汕头市».«汕头市潮汕菜特色品牌促进条例»
