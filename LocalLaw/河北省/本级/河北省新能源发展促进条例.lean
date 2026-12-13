import Std

/- 《河北省新能源发展促进条例》
河北省人民代表大会常务委员会 · 索引公布日 2023-09-21，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
-/

namespace LocalLaw.«河北省».«本级».«河北省新能源发展促进条例»

/- 原文
第十二条　新能源发展相关规划应当纳入国土空间规划，符合生态环境保护规划。电力规划、电网规划等专项规划应当与新能源发展相关规划衔接。
-/

/- 新能源发展相关规划及电力、电网专项规划。新能源发展相关规划应纳入国土空间规划并符合生态环境保护规划，电力和电网规划应与其衔接 -/
def planningCoordination
    (spatialInclusion ecologicalConformity powerAlignment gridAlignment : Bool) : Bool :=
  spatialInclusion && ecologicalConformity && powerAlignment && gridAlignment

theorem spatialInclusionRequired (ecologicalConformity powerAlignment gridAlignment : Bool) :
    planningCoordination false ecologicalConformity powerAlignment gridAlignment = false := by
  simp [planningCoordination]

example : planningCoordination true true true true = true := by decide
example : planningCoordination true true true false = false := by decide

/- 原文
第十七条　新能源开发建设应当做好规划选址、资源测评、建设条件论证、市场需求分析等相关准备，符合用地、用林、用草、用海等规定以及河湖和湿地管理、生态环境保护等有关要求。
-/

/- 新能源开发建设的四项列明准备。开发建设应做好规划选址、资源测评、建设条件论证和市场需求分析 -/
def listedPreparationsComplete
    (siteSelection resourceAssessment constructionStudy marketAnalysis : Bool) : Bool :=
  siteSelection && resourceAssessment && constructionStudy && marketAnalysis

theorem resourceAssessmentCompletesListedPreparation (resourceAssessment : Bool) :
    listedPreparationsComplete true resourceAssessment true true = resourceAssessment := by
  simp [listedPreparationsComplete]

example : listedPreparationsComplete true true true true = true := by decide
example : listedPreparationsComplete true true false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省新能源发展促进条例»
