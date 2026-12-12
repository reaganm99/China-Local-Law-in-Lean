import Std

/- 《上海市历史文化名镇保护条例》
上海市人民代表大会常务委员会 · 索引公布日 2025-12-30，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
-/

namespace LocalLaw.«上海市».«上海市历史文化名镇保护条例»

/- 原文
第十三条　在历史文化名镇核心保护范围内不得进行新建、扩建活动，但新建、扩建必要的基础设施和公共服务设施除外；新建、扩建必要的基础设施和公共服务设施，应当按照国家和本市规定办理相关手续。
历史文化名镇建设控制地带内新建、改建、扩建建筑物、构筑物的，应当符合保护规划确定的建设控制要求；建筑物、构筑物的高度、体量、色彩等，应当与核心保护范围传统格局、历史风貌相协调。
-/

/- 第一款，核心保护范围内的新建、扩建活动。原则上禁止新建、扩建，必要的基础设施或者公共服务设施适用例外，但仍需办理相关手续。 -/
def coreConstructionCompliant
    (necessaryInfrastructure necessaryPublicService proceduresCompleted : Bool) : Bool :=
  (necessaryInfrastructure || necessaryPublicService) && proceduresCompleted

theorem coreConstructionFailsWithoutProcedure
    (necessaryInfrastructure necessaryPublicService : Bool) :
    coreConstructionCompliant necessaryInfrastructure necessaryPublicService false = false := by
  cases necessaryInfrastructure <;> cases necessaryPublicService <;> rfl

example : coreConstructionCompliant false true true = true := by decide
example : coreConstructionCompliant false false true = false := by decide
example : coreConstructionCompliant true false false = false := by decide

end LocalLaw.«上海市».«上海市历史文化名镇保护条例»
