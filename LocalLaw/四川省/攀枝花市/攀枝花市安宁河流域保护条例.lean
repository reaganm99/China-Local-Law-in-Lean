import Std

/- 《攀枝花市安宁河流域保护条例》
攀枝花市人民代表大会常务委员会 · 索引公布日 2023-09-28，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
-/

namespace LocalLaw.«四川省».«攀枝花市».«攀枝花市安宁河流域保护条例»

/- 原文
第六条　市人民政府生态环境主管部门负责安宁河流域环境污染防治的监督管理，组织实施安宁河流域污染防治管理制度，监督指导生态环境建设和生态破坏恢复工作，依法查处生态环境违法行为。
安宁河流域县级以上地方人民政府水行政主管部门负责安宁河流域水资源、河道、水域岸线和水利设施的管理、保护与综合利用，根据职责做好安宁河流域水资源开发利用、水生态修复、水土保持、河湖生态流量管理等工作，依法查处破坏水资源、河道、水域岸线和水利设施等违法行为。
安宁河流域县级以上地方人民政府农业农村主管部门负责安宁河流域水生生物保护和管理，指导流域畜禽、水产养殖的污染防治，管理化肥、农药、兽药等农业投入品的使用，依法查处违法水产养殖、捕捞等行为。
安宁河流域县级以上地方人民政府林业和草原主管部门负责安宁河流域森林、草原以及职责范围内的陆生野生动植物资源的监督管理、保护和生态修复工作，依法查处相关违法行为。
安宁河流域县级以上地方人民政府发展改革、经济和信息化、公安、自然资源、住房城乡建设、交通运输、文广旅、卫生健康、应急管理、市场监督管理、综合行政执法等有关部门在各自职责范围内，做好安宁河流域保护相关监督管理工作。
安宁河流域的水库、自然保护地等管理单位依据职权做好管理范围内安宁河流域保护相关工作。
-/

/- 生态环境监督管理职责。市人民政府生态环境主管部门负责安宁河流域环境污染防治的监督管理。 -/
def pollutionOversightAssignment (municipalGovernmentDepartment ecologyEnvironmentAuthority withinBasin : Bool) : Bool :=
  municipalGovernmentDepartment && ecologyEnvironmentAuthority && withinBasin

theorem pollutionOversightAssignmentRule (withinBasin : Bool) :
    pollutionOversightAssignment true false withinBasin = false := by
  simp [pollutionOversightAssignment]

example : pollutionOversightAssignment true true true = true := by decide
example : pollutionOversightAssignment true false true = false := by decide

/- 原文
第二十六条　安宁河流域县级以上地方人民政府及其有关部门、乡（镇）人民政府应当加强农业面源污染防治工作，推广有机肥使用，实施化肥农药减量增效行动，促进农作物秸秆综合利用，推进畜禽粪污资源化利用、病死畜禽无害化处理体系建设，改造提升粪污处理设施，探索建立农业面源污染治理激励或者补偿机制，促进农业全面绿色转型。
-/

/- 农业面源污染防治主体。安宁河流域县级以上地方人民政府及其有关部门、乡（镇）人民政府应加强农业面源污染防治。 -/
def agriculturalPollutionDuty (inBasin countyOrHigherGovernmentOrDepartment townshipGovernment : Bool) : Bool :=
  inBasin && (countyOrHigherGovernmentOrDepartment || townshipGovernment)

theorem agriculturalPollutionDutyRule (countyOrHigherGovernmentOrDepartment : Bool) :
    agriculturalPollutionDuty true countyOrHigherGovernmentOrDepartment true = true := by
  simp [agriculturalPollutionDuty]

example : agriculturalPollutionDuty true false true = true := by decide
example : agriculturalPollutionDuty false true true = false := by decide

/- 原文
第三十四条　安宁河流域县级以上地方人民政府及其有关部门、乡（镇）人民政府以及可能发生水污染事故的企业事业单位，应当做好突发水污染事故的风险管控、应急准备、应急处置和事后恢复等工作。
可能发生水污染事故的企业事业单位，应当制定有关水污染事故应急方案，完善应急措施，消除风险隐患，储备应急物资，定期组织演练。突发事件发生后，及时组织开展应急处置、救援和恢复工作。
生产、经营、储存、运输危险化学品的企业事业单位，应当采取措施，防止在处理生产安全事故过程中产生的可能严重污染水体的消防废水、废液直接排入水体。
-/

/- 企业事业单位的水污染事故应急职责。可能发生水污染事故的企业事业单位，应当制定水污染事故应急方案并定期组织演练。 -/
def waterPollutionPreparation (accidentPossible hasResponsePlan regularDrills : Bool) : Bool :=
  !accidentPossible || (hasResponsePlan && regularDrills)

theorem waterPollutionPreparationRule (hasResponsePlan : Bool) :
    waterPollutionPreparation true hasResponsePlan false = false := by
  simp [waterPollutionPreparation, Bool.and_false]

example : waterPollutionPreparation true true true = true := by decide
example : waterPollutionPreparation true true false = false := by decide

/- 原文
第三十五条　安宁河流域县级以上地方人民政府应当加强森林草原资源保护和修复，严禁非法占用和破坏林地、草地资源，禁止毁林毁草开垦，确保林地保有量不减少，提升森林草原质量，因地制宜开展防火隔离带建设，增强森林草原生态系统稳定性和防灾减灾能力。加强林业草原基础设施建设，应用先进适用的科技手段，提高森林草原防灭火、林业草原有害生物防治等森林草原管护能力。组织林业和草原、公安、应急管理等部门依法做好森林草原火灾的预防和科学处置工作。
-/

/- 禁止非法占用或破坏林地草地。安宁河流域森林草原资源保护包括禁止非法占用和破坏林地、草地资源。 -/
def forestGrasslandViolation (forestOrGrassland illegalOccupation illegalDamage : Bool) : Bool :=
  forestOrGrassland && (illegalOccupation || illegalDamage)

theorem forestGrasslandViolationRule (illegalDamage : Bool) :
    forestGrasslandViolation true true illegalDamage = true := by
  simp [forestGrasslandViolation]

example : forestGrasslandViolation true true false = true := by decide
example : forestGrasslandViolation true false false = false := by decide

/- 原文
第三十九条　安宁河流域县级以上地方人民政府规划和建设引调水工程、调蓄储能工程应当遵循确有需要、生态安全、可以持续的原则，与自然河湖、地下水共同构建系统完备、绿色安全、集约高效的水网体系，保障生态安全，增强水资源战略储备、统筹调配和供水保障能力。
-/

/- 确有需要、生态安全、可以持续。安宁河流域县级以上地方人民政府规划和建设引调水工程、调蓄储能工程应遵循三项原则。 -/
def projectPlanningPrinciples (genuineNeed ecologicalSafety sustainability : Bool) : Bool :=
  genuineNeed && ecologicalSafety && sustainability

theorem projectPlanningPrinciplesRule (genuineNeed ecologicalSafety : Bool) :
    projectPlanningPrinciples genuineNeed ecologicalSafety false = false := by
  simp [projectPlanningPrinciples, Bool.and_false]

example : projectPlanningPrinciples true true true = true := by decide
example : projectPlanningPrinciples true true false = false := by decide

end LocalLaw.«四川省».«攀枝花市».«攀枝花市安宁河流域保护条例»
