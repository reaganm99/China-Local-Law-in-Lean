import Std

/- 《合肥市拥军优属条例》
合肥市人民代表大会常务委员会 · 施行日 2002-07-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市拥军优属条例»

/- 原文
第一条　为了加强拥军优属工作，增强全民国防意识；促进国防建设，根据《中华人民共和国国防法》、《中华人民共和国兵役法》和《安徽省拥军优属条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的涵盖加强拥军优属工作和增强全民国防意识。。立法目的涵盖加强拥军优属工作和增强全民国防意识。 -/
def statedPurpose (supportsFamilies raisesAwareness : Bool) : Bool :=
  supportsFamilies && raisesAwareness
theorem statedPurposeRule : statedPurpose true true = true := by decide
example : statedPurpose true true = true := by decide
example : statedPurpose true false = false := by decide

/- 原文
第七条　部队在战备、训练和国防施工中需要征用土地或临时使用土地的，市、县（区）人民政府及其土地管理部门应依法优先予以办理。
部队用国防经费建造战备训练等基础设施，除法律、法规规定的税费外，不得收取其他费用。
-/

/- 市、县（区）政府及土地管理部门对符合条文条件的征用或临时用地依法优先办理。。市、县（区）政府及土地管理部门对符合条文条件的征用或临时用地依法优先办理。 -/
def priorityLandProcessing (qualifyingRequest lawfulProcessing : Bool) : Bool :=
  qualifyingRequest && lawfulProcessing
theorem priorityLandProcessingRule : priorityLandProcessing true true = true := by decide
example : priorityLandProcessing true true = true := by decide
example : priorityLandProcessing true false = false := by decide

/- 原文
第八条　各级人民政府及其有关部门应协助部队加强对军事设施的保护和管理。在城市规划、建设和开发中，涉及军事设施和部队房地产的，应严格按照有关规定办理。对军地、军民之间出现的矛盾和纠纷，应当及时协调，妥善处理。
-/

/- 军地、军民纠纷应及时协调并妥善处理。。军地、军民纠纷应及时协调并妥善处理。 -/
def properDisputeHandling (promptCoordination properResolution : Bool) : Bool :=
  promptCoordination && properResolution
theorem properDisputeHandlingRule : properDisputeHandling true true = true := by decide
example : properDisputeHandling true true = true := by decide
example : properDisputeHandling true false = false := by decide

/- 原文
第十三条　本市行政区域内的公路、公共停车场，对军用机动车辆免收通行费和停车费。
-/

/- 本市公路及公共停车场的军用机动车通行费和停车费免收。。本市公路及公共停车场的军用机动车通行费和停车费免收。 -/
def vehicleFeeExemption (withinCity militaryMotorVehicle : Bool) : Bool :=
  withinCity && militaryMotorVehicle
theorem vehicleFeeExemptionRule : vehicleFeeExemption true true = true := by decide
example : vehicleFeeExemption true true = true := by decide
example : vehicleFeeExemption true false = false := by decide

/- 原文
第十五条　现役军人、革命伤残军人、军队离休退休人员乘坐火车、轮船、飞机、长途汽车、缆车，优先购票；参观纪念馆、博物馆和游览公园、景点免购门票；在公共停车场停放自行车、摩托车等交通工具，免缴停车费。
现役军人、革命伤残军人、军队离休人员乘坐市区公共汽车免费。
-/

/- 现役、革命伤残及军队离退休人员乘坐市区公交车免费。。现役、革命伤残及军队离退休人员乘坐市区公交车免费。 -/
def cityBusExemption (eligiblePassenger cityBus : Bool) : Bool :=
  eligiblePassenger && cityBus
theorem cityBusExemptionRule : cityBusExemption true true = true := by decide
example : cityBusExemption true true = true := by decide
example : cityBusExemption true false = false := by decide

/- 原文
第十八条　分居两地的现役军人配偶，其所在单位在安排工种、班次等方面应给予照顾；对按规定探亲的，应安排假期、报销路费，其原有工资、福利等不得扣减。
-/

/- 分居两地现役军人配偶依规探亲时应获安排假期并报销路费。。分居两地现役军人配偶依规探亲时应获安排假期并报销路费。 -/
def familyVisitBenefits (separatelyResidentSpouse authorizedVisit : Bool) : Bool :=
  separatelyResidentSpouse && authorizedVisit
theorem familyVisitBenefitsRule : familyVisitBenefits true true = true := by decide
example : familyVisitBenefits true true = true := by decide
example : familyVisitBenefits true false = false := by decide

/- 原文
第十九条　企业事业单位在优化劳动组合时，对现役军人配偶、烈属、革命伤残军人应予以照顾；对企业在破产和改制过程中失业的现役军人配偶、烈属、革命伤残军人，有关部门应优先安排就业。
-/

/- 企业破产或改制中失业的法定优待对象应优先安排就业。。企业破产或改制中失业的法定优待对象应优先安排就业。 -/
def priorityPlacement (coveredPerson restructuringJobLoss : Bool) : Bool :=
  coveredPerson && restructuringJobLoss
theorem priorityPlacementRule : priorityPlacement true true = true := by decide
example : priorityPlacement true true = true := by decide
example : priorityPlacement true false = false := by decide

/- 原文
第二十条　对有职业随军家属的随调，劳动、人事部门实行计划安置；对无职业随军家属及失业现役军人配偶，劳动部门可免费对其进行技能培训，帮助其通过劳动力市场实现就业。
-/

/- 有职业的随军家属随调时，劳动、人事部门实行计划安置。。有职业的随军家属随调时，劳动、人事部门实行计划安置。 -/
def plannedTransfer (employedAccompanyingFamily transferRequest : Bool) : Bool :=
  employedAccompanyingFamily && transferRequest
theorem plannedTransferRule : plannedTransfer true true = true := by decide
example : plannedTransfer true true = true := by decide
example : plannedTransfer true false = false := by decide

/- 原文
第二十一条　现役军人和异地安置的转业军官子女，入托上学应予以优先就近安排，不得收取国家和省规定外的费用；现役军人子女报考普通高中，低于全市普高录取最低控制线的应适当照顾录取。
夫妻双方均为边、海防部队现役军人的子女，需到监护人所在地普通中小学借读的应免收借读费用。
革命烈士子女除享受前两款优待外，报考高等院校、中等学校的，教育部门在录取时应按规定予以加分照顾。
-/

/- 现役军人和异地安置转业军官子女入托上学优先就近安排。。现役军人和异地安置转业军官子女入托上学优先就近安排。 -/
def nearbyEnrollment (coveredChild enrollment : Bool) : Bool :=
  coveredChild && enrollment
theorem nearbyEnrollmentRule : nearbyEnrollment true true = true := by decide
example : nearbyEnrollment true true = true := by decide
example : nearbyEnrollment true false = false := by decide

/- 原文
第二十二条　革命伤残军人、在乡退伍红军老战士、军队离休退休人员享受国家规定的医疗待遇。
其他优抚对象因病医疗，有关部门在制定医疗收费项目和标准时，应当予以优待，或者根据实际予以减、免。
-/

/- 其他优抚对象因病就医，收费制定时予以优待或依实际减免。。其他优抚对象因病就医，收费制定时予以优待或依实际减免。 -/
def chargePreference (otherBeneficiary medicalCharges : Bool) : Bool :=
  otherBeneficiary && medicalCharges
theorem chargePreferenceRule : chargePreference true true = true := by decide
example : chargePreference true true = true := by decide
example : chargePreference true false = false := by decide

/- 原文
第二十四条　对义务兵家属实行普遍优待。义务兵家属优待金标准不低于当地平均生活水平。
农业户口：革命烈士家属、因公牺牲军人家属、病故军人家属和在乡老复员军人的优待面不低于三分之二，优待金标准不低于义务兵优待金的三分之二；革命伤残军人优待面不低于二分之一，优待金标准不低于义务兵优待金的二分之一；退伍军人优待面不低于1.5％，优待金标准不低于义务兵优待金的三分之一。
-/

/- 义务兵家属优待金至少达到当地平均生活水平。。比较待遇金额与当地平均生活水平。 -/
def conscriptAllowance (amount localAverage : Nat) : Bool :=
  decide (localAverage ≤ amount)
theorem conscriptAllowanceRule : conscriptAllowance 100 100 = true := by decide
example : conscriptAllowance 100 100 = true := by decide
example : conscriptAllowance 99 100 = false := by decide

/- 原文
第二十七条　对在部队获二等功以上奖励、因战因公致残、长期在边远艰苦地区工作以及从事飞行、舰艇工作的转业干部、退役士兵，在接收安置及分配工作时，应给予优先照顾。
-/

/- 获二等功以上奖励的转业干部或退役士兵接收安置和分配时优先。。获二等功以上奖励的转业干部或退役士兵接收安置和分配时优先。 -/
def priorityResettlement (coveredRetiree qualifyingAward : Bool) : Bool :=
  coveredRetiree && qualifyingAward
theorem priorityResettlementRule : priorityResettlement true true = true := by decide
example : priorityResettlement true true = true := by decide
example : priorityResettlement true false = false := by decide

/- 原文
第三十四条　拖欠、截留、挪用、贪污优抚经费的，侵犯军队、军人和优抚对象合法权益的，由有关部门依法追究行政责任；造成损失的，依法责令赔偿；构成犯罪的，依法追究刑事责任。
-/

/- 违法行为造成损失的，依法责令赔偿。。违法行为造成损失的，依法责令赔偿。 -/
def compensationOrder (coveredViolation lossCaused : Bool) : Bool :=
  coveredViolation && lossCaused
theorem compensationOrderRule : compensationOrder true true = true := by decide
example : compensationOrder true true = true := by decide
example : compensationOrder true false = false := by decide

end LocalLaw.«安徽省».«合肥市».«合肥市拥军优属条例»
