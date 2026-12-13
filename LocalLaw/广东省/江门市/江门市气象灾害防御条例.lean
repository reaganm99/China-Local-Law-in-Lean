import Std

/- 《江门市气象灾害防御条例》
江门市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
-/

namespace LocalLaw.«广东省».«江门市».«江门市气象灾害防御条例»

/- 原文
第一条　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命和财产安全，根据《中华人民共和国气象法》、《气象灾害防御条例》、《广东省气象灾害防御条例》等有关法律法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的。以防御气象灾害、避免或减轻损失、保障生命财产安全为列明的目的。 -/
def weatherProtectionPurposesRule (prevention lossReduction lifeAndProperty : Bool) : Bool :=
  prevention && lossReduction && lifeAndProperty

theorem weatherProtectionPurposes : weatherProtectionPurposesRule true true true = true := by decide

example : weatherProtectionPurposesRule true true true = true := by decide
example : weatherProtectionPurposesRule true true false = false := by decide

/- 原文
第三条　气象灾害防御应当坚持人民至上、生命至上，遵循以人为本、科学防御、统筹规划、社会参与的原则，实行政府主导、部门联动、分级负责的工作机制。
-/

/- 工作机制。政府主导、部门联动、分级负责。 -/
def weatherCoordinationMechanismRule (governmentLead agencyCoordination tieredResponsibility : Bool) : Bool :=
  governmentLead && agencyCoordination && tieredResponsibility

theorem weatherCoordinationMechanism : weatherCoordinationMechanismRule true true true = true := by decide

example : weatherCoordinationMechanismRule true true true = true := by decide
example : weatherCoordinationMechanismRule true true false = false := by decide

/- 原文
第二十条　下列建设项目应当依照国家和省有关规定开展雷电灾害风险评估：
（一）大型建设工程、重点工程；
（二）各类体育场馆、医院、学校、影剧院、大型城市综合体、旅游饭店、汽车站、火车站等人员密集场所；
（三）油库、气库、弹药库、化学品仓库和烟花爆竹、石化、非煤矿山等爆炸和火灾危险环境场所。
区域雷电灾害风险评估应当依照国家和省有关规定执行。
从事雷电灾害风险评估工作的单位开展雷电灾害风险评估时，应当使用气象主管机构所属气象台站依法提供或者通过其他合法渠道获得的气象资料，评估报告内容应当符合国家和省有关标准。
-/

/- 评估报告与资料。风险评估所用气象资料须经合法渠道获得，报告内容须符合国家和省有关标准。 -/
def weatherAssessmentRequirementsRule (lawfulWeatherData nationalReportStandards provincialReportStandards : Bool) : Bool :=
  lawfulWeatherData && nationalReportStandards && provincialReportStandards

theorem weatherAssessmentRequirements : weatherAssessmentRequirementsRule true true true = true := by decide

example : weatherAssessmentRequirementsRule true true true = true := by decide
example : weatherAssessmentRequirementsRule true true false = false := by decide

/- 原文
第二十四条　各级人民政府应当根据气象灾害防御的需要，在应急避难场所以及学校、养老服务机构、儿童福利机构、医院、车站、公用客货运码头、渡口、旅游景区、大型商场、广场、易燃易爆场所、危险化学品仓库、江河湖泊、交通干线、工（农）业园区、城市易涝点等人口密集区域和气象灾害易发区域或者场所，建立灾害性天气警报、气象灾害预警信号接收和播发设施，并确保有关设施的正常运行。
-/

/- 预警设施运行。各级政府在有防御需要的相关场所建立警报和预警信号接收、播发设施，并保证正常运行。 -/
def warningFacilitiesComply (needed receiving broadcasting operational : Bool) : Bool :=
  !needed || (receiving && broadcasting && operational)

theorem outageFailsWhenFacilitiesNeeded (receiving broadcasting : Bool) :
    warningFacilitiesComply true receiving broadcasting false = false := by
  cases receiving <;> cases broadcasting <;> decide

example : warningFacilitiesComply true true true true = true := by decide
example : warningFacilitiesComply true true false true = false := by decide

end LocalLaw.«广东省».«江门市».«江门市气象灾害防御条例»
