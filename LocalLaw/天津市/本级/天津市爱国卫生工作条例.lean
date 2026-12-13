import Std

/- 《天津市爱国卫生工作条例》
天津市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2018-12-14
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
-/

namespace LocalLaw.«天津市».«本级».«天津市爱国卫生工作条例»

/- 原文
第十八条　医院、宾馆、饭店、单位食堂、集体宿舍、商场、娱乐场所、机场、港口、车站、公园等人员集中的场所，食品生产经营单位、建筑工地、农贸市场、粮库、养殖场、废品收购站、垃圾转运站、垃圾处理场、公厕等容易孳生或者栖息病媒生物的场所，应当建立健全病媒生物预防控制制度，设置病媒生物防治设施，进行经常性病媒生物杀灭工作。
-/

/- 重点场所的病媒生物管理义务。人员集中或易孳生栖息的条列场所应当建立防治制度并落实法定措施 -/
def venueVectorAdministration (listedCrowdedVenue listedVectorProneVenue preventionManagementSystem statutoryMeasuresImplemented : Bool) : Bool :=
  (listedCrowdedVenue || listedVectorProneVenue) && preventionManagementSystem && statutoryMeasuresImplemented

theorem venueVectorAdministrationBoundary :
    venueVectorAdministration true true true true = true ∧ venueVectorAdministration true true true false = false := by decide

example : venueVectorAdministration true true true true = true := by decide
example : venueVectorAdministration true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市爱国卫生工作条例»
