import Std

/- 《上海市气象条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
-/

namespace LocalLaw.«上海市».«本级».«上海市气象条例»

/- 原文
第四十条　本条例所称的地方气象事业包括为当地服务的气象设施建设和管理、气象预报预警、气象灾害防御、气象科学技术研究和知识普及、气候资源利用、公共气象数据开放和应用等。
-/

/- 全文。地方气象事业覆盖服务当地的设施、预警、防灾、科研普及、气候资源及公共数据。 -/
def localMeteorologicalFunctions40 (servesLocalArea meteorologicalFacilities forecastWarnings disasterPrevention scienceAndEducation climateResources publicData : Bool) : Bool := servesLocalArea && (meteorologicalFacilities || forecastWarnings || disasterPrevention || scienceAndEducation || climateResources || publicData)
theorem localMeteorologicalFunctions40Positive : localMeteorologicalFunctions40 true false false false false false true = true := rfl
example : localMeteorologicalFunctions40 true false false false false false true = true := rfl
example : localMeteorologicalFunctions40 false false false false false false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市气象条例»
