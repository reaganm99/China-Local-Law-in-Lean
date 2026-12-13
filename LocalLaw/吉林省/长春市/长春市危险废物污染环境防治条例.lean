import Std

/- 《长春市危险废物污染环境防治条例》
长春市人民代表大会常务委员会 · 索引公布日 2026-04-02，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a339ea5078
-/

namespace LocalLaw.«吉林省».«长春市».«长春市危险废物污染环境防治条例»

/- 原文
第一条　为了保护和改善生态环境，加强危险废物管理，防治危险废物污染环境，保障公众健康，维护生态安全，推进生态文明建设，促进经济社会可持续发展，根据有关法律、法规规定，结合本市实际，制定本条例。
-/

/- 立法目的。条例旨在加强危险废物管理并防治危险废物污染环境。 -/
def hazardousWastePurposeRule (strengthensWasteManagement preventsAndControlsPollution : Bool) : Bool :=
  strengthensWasteManagement && preventsAndControlsPollution

theorem hazardousWastePurpose (strengthensWasteManagement : Bool) :
    hazardousWastePurposeRule strengthensWasteManagement false = false := by
  simp [hazardousWastePurposeRule]

example : hazardousWastePurposeRule true true = true := by decide
example : hazardousWastePurposeRule true false = false := by decide
example : hazardousWastePurposeRule false true = false := by decide

/- 原文
第四条　市、县（市）区人民政府应当加强对本行政区域内危险废物污染环境防治工作的领导，将危险废物污染环境防治工作纳入国民经济和社会发展规划、生态环境保护规划。按照事权划分原则，安排必要的危险废物污染环境防治工作经费和重大传染病疫情等突发事件产生的医疗废物等危险废物应急处置经费。
开发区管理机构根据授权，负责本辖区内危险废物污染环境防治工作。
-/

/- 规划纳入。市、县（市）区人民政府应将危险废物污染环境防治工作纳入国民经济和社会发展规划以及生态环境保护规划。 -/
def planningIntegrationRule (includedInDevelopmentPlan includedInEnvironmentalPlan : Bool) : Bool :=
  includedInDevelopmentPlan && includedInEnvironmentalPlan

theorem planningIntegration (includedInDevelopmentPlan : Bool) :
    planningIntegrationRule includedInDevelopmentPlan false = false := by
  simp [planningIntegrationRule]

example : planningIntegrationRule true true = true := by decide
example : planningIntegrationRule true false = false := by decide
example : planningIntegrationRule false true = false := by decide

/- 原文
第八条　任何单位和个人均有权对违反危险废物管理的行为进行举报，有关部门按照相关规定对举报人给予奖励。
市、县（市）区人民政府应当对危险废物污染环境防治工作中做出显著成绩的单位和个人，按照国家规定给予表彰、奖励。
-/

/- 政府表彰奖励。单位和个人做出显著成绩的，市、县（市）区人民政府按国家规定给予表彰、奖励。 -/
def recognitionDutyRule (hasOutstandingAchievements recognizedAndRewardedUnderNationalRules : Bool) : Bool :=
  !hasOutstandingAchievements || recognizedAndRewardedUnderNationalRules

theorem recognitionDuty (recognizedAndRewardedUnderNationalRules : Bool) :
    recognitionDutyRule true recognizedAndRewardedUnderNationalRules = recognizedAndRewardedUnderNationalRules := by
  simp [recognitionDutyRule]

example : recognitionDutyRule true true = true := by decide
example : recognitionDutyRule true false = false := by decide
example : recognitionDutyRule false false = true := by decide

/- 原文
第十条　建设产生、贮存、利用、处置危险废物的项目，应当依法进行生态环境影响评价，并遵守国家有关建设项目生态环境保护管理的规定。
利用、处置危险废物的建设项目，其生态环境影响评价文件内容中还应当包括原材料来源分析。
-/

/- 评价文件内容。危险废物利用或处置建设项目的生态环境影响评价文件应包括原材料来源分析。 -/
def rawMaterialAnalysisRule (utilizationOrDisposalProject assessmentAnalyzesRawMaterialSources : Bool) : Bool :=
  !utilizationOrDisposalProject || assessmentAnalyzesRawMaterialSources

theorem rawMaterialAnalysis (assessmentAnalyzesRawMaterialSources : Bool) :
    rawMaterialAnalysisRule true assessmentAnalyzesRawMaterialSources = assessmentAnalyzesRawMaterialSources := by
  simp [rawMaterialAnalysisRule]

example : rawMaterialAnalysisRule true true = true := by decide
example : rawMaterialAnalysisRule true false = false := by decide
example : rawMaterialAnalysisRule false false = true := by decide

/- 原文
第十六条　危险废物运输单位应当依法取得相应资质，在运输危险废物的专用车辆上安装卫星定位装置并确保其正常运行，采取防扬散、防流失、防渗漏或者其他防止污染环境的措施，不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧危险废物。
市交通运输主管部门应当依法公开本市取得危险废物运输资质的单位和车辆信息。
-/

/- 运输资质信息公开。市交通运输主管部门公开本市取得危险废物运输资质的单位和车辆信息。 -/
def transportDisclosureRule (disclosesQualifiedOperators disclosesQualifiedVehicles : Bool) : Bool :=
  disclosesQualifiedOperators && disclosesQualifiedVehicles

theorem transportDisclosure (disclosesQualifiedOperators : Bool) :
    transportDisclosureRule disclosesQualifiedOperators false = false := by
  simp [transportDisclosureRule]

example : transportDisclosureRule true true = true := by decide
example : transportDisclosureRule true false = false := by decide
example : transportDisclosureRule false true = false := by decide

/- 原文
第二十条　动物诊疗机构、乡村兽医和畜禽养殖场、养殖专业户，应当将为防治动物传染病而需要收集和处置的诊疗过程产生的废弃物交由医疗废物集中处置单位进行处置。
-/

/- 废弃物交接。有关责任主体应将条文纳入收集处置范围的诊疗废弃物交医疗废物集中处置单位处置。 -/
def wasteHandoffRule (coveredVeterinaryWaste deliveredToCentralDisposalUnit : Bool) : Bool :=
  !coveredVeterinaryWaste || deliveredToCentralDisposalUnit

theorem wasteHandoff (deliveredToCentralDisposalUnit : Bool) :
    wasteHandoffRule true deliveredToCentralDisposalUnit = deliveredToCentralDisposalUnit := by
  simp [wasteHandoffRule]

example : wasteHandoffRule true true = true := by decide
example : wasteHandoffRule true false = false := by decide
example : wasteHandoffRule false false = true := by decide

/- 原文
第二十二条　设立实验室的企业、学校、科研机构及其他相关单位应当建立健全实验室产生的危险废物管理制度，加强对危险废物的管理，按照国家有关规定和环境保护标准要求贮存、利用、处置危险废物，不得擅自倾倒、堆放。实验室应当建立危险废物管理台账，危险废物管理人员应当定期对贮存设施、场所进行检查。
-/

/- 实验室管理制度与台账。设立实验室的相关单位应建立健全危险废物管理制度，实验室应建立管理台账。 -/
def laboratoryWasteRecordsRule (hasManagementSystem hasLedger : Bool) : Bool :=
  hasManagementSystem && hasLedger

theorem laboratoryWasteRecords (hasManagementSystem : Bool) :
    laboratoryWasteRecordsRule hasManagementSystem false = false := by
  simp [laboratoryWasteRecordsRule]

example : laboratoryWasteRecordsRule true true = true := by decide
example : laboratoryWasteRecordsRule true false = false := by decide
example : laboratoryWasteRecordsRule false true = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市危险废物污染环境防治条例»
