import Std

/- 《上海市推进国际航运中心建设条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-02-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
-/

namespace LocalLaw.«上海市».«上海市推进国际航运中心建设条例»

/- 原文
第十四条　市人民政府根据上海国际航运中心建设总体目标，围绕枢纽门户功能升级、辐射引领能力增强、科技创新驱动有力、资源配置能级提升，制定上海国际航运中心发展规划，并纳入国民经济和社会发展规划。
上海国际航运中心发展规划应当明确推进建设的战略部署、发展目标、主要任务以及具体的工作措施和责任部门。
-/

/- 上海国际航运中心发展规划的内容要求。发展规划应同时明确战略部署、发展目标、主要任务、具体工作措施和责任部门 -/
def planningContents (strategy goals tasks measures departments : Bool) : Bool :=
  strategy && goals && tasks && measures && departments

theorem missingResponsibleDepartmentsFails (strategy goals tasks measures : Bool) :
    planningContents strategy goals tasks measures false = false := by
  simp [planningContents]

example : planningContents true true true true true = true := by decide

example : planningContents true true true true false = false := by decide

/- 原文
第十五条　市交通部门根据上海国际航运中心发展规划和世界级航运枢纽建设要求，按照布局合理、功能完善、资源节约、环境友好等原则，负责组织港口、航道、道路、轨道交通等交通设施专项规划的编制。
专项规划应当符合生态环境分区管控以及岸线分类保护与利用要求，并依法纳入相应的国土空间规划。
-/

/- 交通设施专项规划的合规与纳入要求。专项规划应符合生态环境分区管控和岸线分类保护与利用要求，并依法纳入相应的国土空间规划 -/
def specialPlanRequirements (ecologicalZoning shorelineRequirements lawfullyIncluded : Bool) : Bool :=
  ecologicalZoning && shorelineRequirements && lawfullyIncluded

theorem missingSpatialPlanInclusionFails (ecologicalZoning shorelineRequirements : Bool) :
    specialPlanRequirements ecologicalZoning shorelineRequirements false = false := by
  simp [specialPlanRequirements]

example : specialPlanRequirements true true true = true := by decide

example : specialPlanRequirements true true false = false := by decide

end LocalLaw.«上海市».«上海市推进国际航运中心建设条例»


/- 《上海市推进国际航运中心建设条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-02-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
-/

namespace LocalLaw.«上海市».«本级».«上海市推进国际航运中心建设条例».Extra21

/- 原文
第二十一条　本市发挥中国（上海）自由贸易试验区临港新片区制度创新优势，为“中国洋山港”国际船舶登记提供便利服务。
-/

/- 全文。依托临港制度创新便利中国洋山港国际船舶登记。 -/
def internationalShipRegistrationHelp21 (lingangNewArea chinaYangshanRegistration convenienceService : Bool) : Bool := lingangNewArea && chinaYangshanRegistration && convenienceService
theorem internationalShipRegistrationHelp21Positive : internationalShipRegistrationHelp21 true true true = true := rfl
example : internationalShipRegistrationHelp21 true true true = true := rfl
example : internationalShipRegistrationHelp21 true false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市推进国际航运中心建设条例».Extra21
