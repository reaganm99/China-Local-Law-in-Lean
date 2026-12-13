import Std

/- 《银川市学生校外就餐休息场所卫生管理条例》
银川市人民代表大会常务委员会 · 索引公布日 2021-09-28，施行日 2021-09-28
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6d6636626512
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市学生校外就餐休息场所卫生管理条例»

/- 原文
第一条　为加强我市学生校外就餐休息场所卫生管理，保障学生的饮食安全和身体健康，根据《中华人民共和国食品安全法》、《中华人民共和国传染病防治法》以及国务院《公共场所卫生管理条例》等法律、法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的中保障学生的两项利益。饮食安全、身体健康均应满足。 -/
def studentProtectionObjectives (dietarySafety physicalHealth : Bool) : Bool :=
  dietarySafety && physicalHealth

theorem studentProtectionObjectives_iff (dietarySafety physicalHealth : Bool) :
    studentProtectionObjectives dietarySafety physicalHealth = true ↔ dietarySafety = true ∧ physicalHealth = true := by
  simp [studentProtectionObjectives, Bool.and_eq_true]

example : studentProtectionObjectives true true = true := by decide
example : studentProtectionObjectives false true = false := by decide

/- 原文
第七条　学生校外就餐休息场所应当建立并执行从业人员健康管理制度。每年进行健康检查，取得健康证明后方可从事经营活动。患有痢疾、伤寒、甲型病毒性肝炎、戊型病毒性肝炎等消化道传染病的人员，以及患有活动性肺结核、化脓性或者渗出性皮肤病等疾病的人员，治愈前不得从事学生校外就餐休息经营活动和服务工作。经营者和从业人员出现发热、咳嗽、腹泻、呕吐等病症时，应立即离开工作岗位，待治愈后方可重新上岗。
-/

/- 从业人员健康管理与凭证手续。建立健康管理制度、执行健康管理制度、年度检查、经营活动前取得健康证明均应满足。 -/
def workerHealthAdministration (systemEstablished systemImplemented annualCheck certificateObtained : Bool) : Bool :=
  systemEstablished && systemImplemented && annualCheck && certificateObtained

theorem workerHealthAdministration_iff (systemEstablished systemImplemented annualCheck certificateObtained : Bool) :
    workerHealthAdministration systemEstablished systemImplemented annualCheck certificateObtained = true ↔ systemEstablished = true ∧ systemImplemented = true ∧ annualCheck = true ∧ certificateObtained = true := by
  simp [workerHealthAdministration, Bool.and_eq_true, and_assoc]

example : workerHealthAdministration true true true true = true := by decide
example : workerHealthAdministration false true true true = false := by decide

/- 原文
第十条　从业人员应当养成良好的个人卫生习惯，在加工食品时应当遵守下列规定：
（一）穿戴清洁的工作衣、帽，佩戴口罩，头发置于帽内;
（二）不得留长指甲、涂指甲油、戴戒指;
（三）禁止在校外就餐场所吸烟；
（四）接触直接入口食品前、处理食品原料后、便后应用流动水洗手及消毒；
（五）不得有面对食品打喷嚏、咳嗽以及其他有碍食品卫生的行为。
-/

/- 加工时工衣、帽、口罩和饰物要求。清洁工衣、清洁工帽、佩戴口罩、头发置于帽内、不留长指甲、不涂指甲油、不戴戒指均应满足。 -/
def foodHandlerAttire (cleanClothes cleanCap mask hairInsideCap shortNails noPolish noRings : Bool) : Bool :=
  cleanClothes && cleanCap && mask && hairInsideCap && shortNails && noPolish && noRings

theorem foodHandlerAttire_iff (cleanClothes cleanCap mask hairInsideCap shortNails noPolish noRings : Bool) :
    foodHandlerAttire cleanClothes cleanCap mask hairInsideCap shortNails noPolish noRings = true ↔ cleanClothes = true ∧ cleanCap = true ∧ mask = true ∧ hairInsideCap = true ∧ shortNails = true ∧ noPolish = true ∧ noRings = true := by
  simp [foodHandlerAttire, Bool.and_eq_true, and_assoc]

example : foodHandlerAttire true true true true true true true = true := by decide
example : foodHandlerAttire false true true true true true true = false := by decide

/- 原文
第十一条　有专人负责采购符合食品安全标准的食品，并索要凭证，做好记录。
-/

/- 食品采购责任和记录。专人负责、符合食品安全标准、索要凭证、做好记录均应满足。 -/
def foodProcurement (assignedBuyer meetsFoodSafetyStandards documentsRequested recordsKept : Bool) : Bool :=
  assignedBuyer && meetsFoodSafetyStandards && documentsRequested && recordsKept

theorem foodProcurement_iff (assignedBuyer meetsFoodSafetyStandards documentsRequested recordsKept : Bool) :
    foodProcurement assignedBuyer meetsFoodSafetyStandards documentsRequested recordsKept = true ↔ assignedBuyer = true ∧ meetsFoodSafetyStandards = true ∧ documentsRequested = true ∧ recordsKept = true := by
  simp [foodProcurement, Bool.and_eq_true, and_assoc]

example : foodProcurement true true true true = true := by decide
example : foodProcurement false true true true = false := by decide

/- 原文
第十二条　禁止采购和加工以下食品：
（一）腐败变质、油脂酸败、霉变生虫、污秽不洁、混有异物、掺假掺杂或者感官性状异常的食品；
（二）致病性微生物、农药残留、兽药残留、重金属、污染物质以及其他危害人体健康的物质含量超过食品安全标准限量的食品；
（三）未经动物卫生监督机构检疫或者检疫不合格的肉类，肉类制品；
（四）病死、毒死或者死因不明的禽、畜、水产动物及其制品食品；
（五）超过保质期限的食品；
（六）无食品生产经营许可证和食品出厂检验合格证或者其他合格证明的生产经营者供应的食品；
（七）其他不符合食品安全标准和卫生要求的。
-/

/- 第五项保质期限门槛。食品超过保质期限时，须停止采购和加工该食品。 -/
def foodShelfLife (expired neitherProcuredNorProcessed : Bool) : Bool :=
  !expired || neitherProcuredNorProcessed

theorem foodShelfLife_required (neitherProcuredNorProcessed : Bool) :
    foodShelfLife true neitherProcuredNorProcessed = true ↔ neitherProcuredNorProcessed = true := by
  simp [foodShelfLife]

example : foodShelfLife true true = true := by decide
example : foodShelfLife true false = false := by decide

/- 原文
第十四条　学生校外就餐休息场所应当建立食物中毒及其他食源性疾患、公共场所危害事故、传染病暴发流行等报告制度。发现以上情况应及时向当地卫生健康主管部门、市场监督管理部门和疾病预防控制机构报告，协助医疗机构救治病人，保留造成食物中毒的食品及其原料、工具、设备和现场，配合卫生健康等相关部门的调查。
-/

/- 发现所列情况时的及时报告对象。及时报告当地卫生健康主管部门、及时报告市场监督管理部门、及时报告疾病预防控制机构均应满足。 -/
def incidentReports (healthDepartmentNotified marketRegulatorNotified diseaseControlNotified : Bool) : Bool :=
  healthDepartmentNotified && marketRegulatorNotified && diseaseControlNotified

theorem incidentReports_iff (healthDepartmentNotified marketRegulatorNotified diseaseControlNotified : Bool) :
    incidentReports healthDepartmentNotified marketRegulatorNotified diseaseControlNotified = true ↔ healthDepartmentNotified = true ∧ marketRegulatorNotified = true ∧ diseaseControlNotified = true := by
  simp [incidentReports, Bool.and_eq_true, and_assoc]

example : incidentReports true true true = true := by decide
example : incidentReports false true true = false := by decide

end LocalLaw.«宁夏回族自治区».«银川市».«银川市学生校外就餐休息场所卫生管理条例»
