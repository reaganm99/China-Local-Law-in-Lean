import Std

/- 《马鞍山市气象灾害防御规定》
马鞍山市人民代表大会常务委员会 · 索引公布日 2024-12-03，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8
-/

namespace LocalLaw.«安徽省».«马鞍山市».«马鞍山市气象灾害防御规定»

/- 原文
第一条　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，根据《中华人民共和国气象法》、国务院《气象灾害防御条例》和有关法律、行政法规，结合本市实际，制定本规定。
-/

/- 立法目的中的减灾与生命财产保障。加强气象灾害防御以减轻灾害损失、保障生命财产安全。 -/
def coversWeatherProtectionPurposes (reducesDisasterLoss protectsLivesAndProperty : Bool) : Bool :=
  reducesDisasterLoss && protectsLivesAndProperty

theorem coversWeatherProtectionPurposesPositive : coversWeatherProtectionPurposes true true = true := by decide

example : coversWeatherProtectionPurposes true true = true := by decide
example : coversWeatherProtectionPurposes true false = false := by decide

/- 原文
第四条　市、县气象主管机构负责本行政区域内气象灾害的监测、预报、预警，以及人工影响天气作业、气候可行性论证、雷电灾害防御等管理、服务和监督工作，协同有关部门依法做好气象衍生、次生灾害的防御工作。
未设立气象主管机构的区人民政府、开发区（园区）管委会应当指定有关部门或者安排有关人员配合市气象主管机构做好气象灾害防御工作。
应急管理部门负责指导气象灾害引发的安全生产类、自然灾害类应急救援，依法核查和统一发布灾情。
教育、公安、民政、住房和城乡建设、交通运输、农业农村、水利、自然资源和规划、通信、电力等部门和单位按照职责分工做好气象灾害防御工作。
-/

/- 无气象主管机构的区政府和园区管委会。相关机关无气象主管机构的，应指定部门或安排人员配合。 -/
def requiresWeatherLiaisonAssignment (isDistrictOrParkAuthority lacksMeteorologicalAuthority : Bool) : Bool :=
  isDistrictOrParkAuthority && lacksMeteorologicalAuthority

theorem requiresWeatherLiaisonAssignmentPositive : requiresWeatherLiaisonAssignment true true = true := by decide

example : requiresWeatherLiaisonAssignment true true = true := by decide
example : requiresWeatherLiaisonAssignment true false = false := by decide

/- 原文
第十五条　各级人民政府及其有关部门应当根据气象灾害的危害程度，依法采取下列应急处置措施：
（一）标明危险区域，划定警戒区，实行交通管制；
（二）组织人员撤离、疏散，转移重要财产；
（三）关闭或者限制使用易受气象灾害危害的场所；
（四）决定停工、停业、停课；
（五）启用应急救援物资储备和避难场所，实施医疗救护和卫生防疫等；
（六）开展气象因素引发的衍生、次生灾害监测；
（七）法律、法规规定的其他措施。
-/

/- 灾害应急处置中的关闭或限用场所。政府和有关部门根据危害程度依法关闭或限用易受危害场所。 -/
def siteClosureOrRestrictionApplies (isVulnerableSite hazardSeverityWarrantsAction : Bool) : Bool :=
  isVulnerableSite && hazardSeverityWarrantsAction

theorem siteClosureOrRestrictionAppliesPositive : siteClosureOrRestrictionApplies true true = true := by decide

example : siteClosureOrRestrictionApplies true true = true := by decide
example : siteClosureOrRestrictionApplies true false = false := by decide

end LocalLaw.«安徽省».«马鞍山市».«马鞍山市气象灾害防御规定»
