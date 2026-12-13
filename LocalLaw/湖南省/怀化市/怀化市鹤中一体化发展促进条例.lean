import Std

/- 《怀化市鹤中一体化发展促进条例》
怀化市人民代表大会常务委员会 · 索引公布日 2024-01-30，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4521d7106d1
-/

namespace LocalLaw.«湖南省».«怀化市».«怀化市鹤中一体化发展促进条例»

/- 原文
第一条　怀化市鹤中一体化发展，是指《怀化市鹤中一体化发展规划》明确的鹤城区、中方县、怀化高新技术产业开发区、怀化国际陆港经济开发区以及相关毗邻区域，通过规划编制、基础设施建设、产业布局、城市管理、营商环境优化、公共服务、生态环境保护等相互协调与统一，推动形成基础设施和公共服务共建共享，城市功能合理布局、城乡深度融合、产业协同发展、要素有序自由流动、资源优势互补的区域高质量发展新格局。
-/

/- 规划区域与协调。规划明确的区域通过跨领域协调推动一体化。 -/
def coveredIntegration (inPlan coordinatesDevelopment : Bool) : Bool :=
  inPlan && coordinatesDevelopment

theorem outsidePlanExcluded (coordinatesDevelopment : Bool) :
    coveredIntegration false coordinatesDevelopment = false := rfl

example : coveredIntegration true true = true := rfl
example : coveredIntegration true false = false := rfl

/- 原文
第八条　市、规划区域内县级人民政府（管理委员会）应当引入优质公共服务资源，创新公共服务供给机制，高标准统筹建设教育、医疗、文化、体育、社会保障等公共服务设施，逐步推进区域内公共服务均衡化。
-/

/- 公共服务行政协调。市及规划区域内的县级政府或管委会统筹公共服务设施建设。 -/
def coordinatesPublicFacilities (isCity isCountyLevel inPlanningArea : Bool) : Bool :=
  isCity || (isCountyLevel && inPlanningArea)

theorem outsideCountyExcluded :
    coordinatesPublicFacilities false true false = false := rfl

example : coordinatesPublicFacilities false true true = true := rfl
example : coordinatesPublicFacilities false true false = false := rfl

end LocalLaw.«湖南省».«怀化市».«怀化市鹤中一体化发展促进条例»
