import Std

/- 《济宁市湿地保护条例》
济宁市人民代表大会常务委员会 · 索引公布日 2025-12-03，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市湿地保护条例»

/- 原文
第一条　为了加强湿地保护，维护湿地生态功能及生物多样性，持续提升国际湿地城市建设品质，保障生态安全，促进生态文明建设，根据《中华人民共和国湿地保护法》、《山东省湿地保护条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。加强湿地保护、维护生态功能及生物多样性等是明示目的。 -/
inductive PolicyGoal where
  | protectWetlands
  | maintainEcologicalFunction
  | maintainBiodiversity
  | expandAdministrativeBoundaries

def statedPolicyGoal : PolicyGoal → Bool
  | .protectWetlands => true
  | .maintainEcologicalFunction => true
  | .maintainBiodiversity => true
  | .expandAdministrativeBoundaries => false

theorem statedPolicyGoalIncludes : statedPolicyGoal .maintainEcologicalFunction = true := by decide

example : statedPolicyGoal .maintainEcologicalFunction = true := by decide
example : statedPolicyGoal .expandAdministrativeBoundaries = false := by decide

/- 原文
第三条　本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，主要包括滩涂、沼泽地、河流水面、湖泊水面、水库水面、坑塘水面、沟渠及采煤塌陷区新生湿地等。但是，水田以及用于养殖的人工的水域和滩涂除外。
-/

/- 湿地定义及明示排除。具有显著生态功能且常年或季节性积水的地带或水域，排除水田和用于养殖的人工水域及滩涂。 -/
def wetlandDefinition (significantEcology yearRoundWater seasonalWater ricePaddy artificialAquacultureWaterOrFlat : Bool) : Bool :=
  significantEcology && (yearRoundWater || seasonalWater) && !ricePaddy && !artificialAquacultureWaterOrFlat

theorem WetlandDefinitionApplies : wetlandDefinition true false true false false = true := by decide

example : wetlandDefinition true false true false false = true := by decide
example : wetlandDefinition true true false true false = false := by decide

/- 原文
第十二条　市、县（市、区）人民政府自然资源主管部门会同生态环境、农业农村等部门推进湿地生态智慧监测体系建设，加强湿地动态监测，并定期开展湿地资源调查评价工作，对本行政区域内湿地类型、分布、面积、生物多样性、保护和利用等情况进行调查，将调查结果纳入全省湿地资源数据库，发布相关信息，实现数据共享。
-/

/- 调查结果入库及公布。调查结果纳入全省湿地资源数据库，并发布相关信息。 -/
def surveyResultHandling (enteredProvincialDatabase publishedRelatedInformation : Bool) : Bool :=
  enteredProvincialDatabase && publishedRelatedInformation

theorem SurveyResultHandlingApplies : surveyResultHandling true true = true := by decide

example : surveyResultHandling true true = true := by decide
example : surveyResultHandling true false = false := by decide

/- 原文
第十八条　禁止任何单位和个人从事下列破坏湿地及其生态功能的行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）擅自向湿地引进和放生外来物种；
（六）擅自占用、破坏人工湿地水质净化工程；
（七）擅自移动、破坏保护标志、监测设备设施；
（八）其他破坏湿地及其生态功能的行为。
禁止破坏鸟类和水生生物的生存环境。禁止在以水鸟为保护对象的自然保护地及其他重要栖息地从事捕鱼、挖捕底栖生物、捡拾鸟蛋、破坏鸟巢等危及水鸟生存、繁衍的活动。
-/

/- 禁止擅自移动保护标志。未经许可移动湿地保护标志属于明示禁止行为。 -/
def unauthorizedSignMovement (movedProtectionSign authorized : Bool) : Bool :=
  movedProtectionSign && !authorized

theorem UnauthorizedSignMovementApplies : unauthorizedSignMovement true false = true := by decide

example : unauthorizedSignMovement true false = true := by decide
example : unauthorizedSignMovement true true = false := by decide

/- 原文
第二十条　对具备恢复条件的原有湿地、退化湿地等，市、县（市、区）人民政府应当组织科学评估论证，采取污染治理、土地整治、地貌修复、野生动植物生境修复、植被恢复、生态补水、有害生物防治等措施，恢复湿地生态功能。
一般湿地修复完成后，由所在地县（市、区）人民政府自然资源主管部门组织初验，报经市人民政府自然资源主管部门验收合格后，依法向社会公开修复情况。
-/

/- 一般湿地修复情况公开。一般湿地修复完成后经所在地县级自然资源主管部门组织初验，市自然资源主管部门验收合格后依法公开。 -/
def restorationDisclosureStage (generalWetland repairCompleted countyPreacceptanceHeld cityAcceptancePassed : Bool) : Bool :=
  generalWetland && repairCompleted && countyPreacceptanceHeld && cityAcceptancePassed

theorem RestorationDisclosureStageApplies : restorationDisclosureStage true true true true = true := by decide

example : restorationDisclosureStage true true true true = true := by decide
example : restorationDisclosureStage true true true false = false := by decide

/- 原文
第二十一条　市、县（市、区）人民政府应当在重点污染防治河段、污水处理厂尾水排放口等区域，规划建设必要的人工湿地水质净化工程，并确定运行维护单位。运行维护单位应当建立水质监测、现场巡查等管理制度，明确操作流程，并规范设置有关标志。
本条例所称人工湿地水质净化工程，是指使用财政水污染防治资金，模拟自然湿地结构与功能，人为建造的利用植物、土壤、填料、微生物等联合作用，以净化水质为主要目标的生态处理工程。
-/

/- 运行维护单位管理制度。运行维护单位建立水质监测与现场巡查管理制度，明确操作流程并规范设置标志。 -/
def operatingUnitAdministration (monitoringSystem inspectionSystem explicitProcedures standardSignage : Bool) : Bool :=
  monitoringSystem && inspectionSystem && explicitProcedures && standardSignage

theorem OperatingUnitAdministrationApplies : operatingUnitAdministration true true true true = true := by decide

example : operatingUnitAdministration true true true true = true := by decide
example : operatingUnitAdministration true true true false = false := by decide

end LocalLaw.«山东省».«济宁市».«济宁市湿地保护条例»
