import Std

/- 《合肥市献血条例》
合肥市人民代表大会常务委员会 · 索引公布日 2019-10-16，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市献血条例»

/- 原文
第一条　为了保证医疗临床用血的需要和安全，保障献血者和用血者身体健康，发扬人道主义精神，促进献血工作健康发展，根据《中华人民共和国献血法》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法目的包括发扬人道主义精神与促进献血工作发展。。立法目的包括发扬人道主义精神与促进献血工作发展。 -/
def statedPurpose (humanitarianSpirit donationProgramDevelopment : Bool) : Bool :=
  humanitarianSpirit && donationProgramDevelopment
theorem statedPurposeRule : statedPurpose true true = true := by decide
example : statedPurpose true true = true := by decide
example : statedPurpose true false = false := by decide

/- 原文
第五条　市、县（市）区人民政府卫生健康行政部门是献血工作的行政主管部门，负责指导、协调、监督、管理本行政区域内的献血工作。
市人民政府卫生健康行政主管部门应当做好下列工作：
（一）加强献血宣传，将献血知识纳入公共卫生健康教育；
（二）制定年度献血工作计划；
（三）指导应急献血队伍的管理；
（四）加强采血专业队伍建设；
（五）做好流动采血车停放地点设置规划；
（六）法律、法规规定的其他职责。
教育部门应当将献血知识纳入健康教育内容，指导学校开展献血知识宣传教育。
司法行政部门、科学技术部门以及科学技术协会应当将献血知识纳入普法、科普教育内容。
城市管理部门应当为献血屋建设、采血车停放、献血公益广告设置提供支持。
发展改革、财政、自然资源和规划、公安、教育、医疗保障、应急管理等部门，应当按照各自职责，共同做好献血相关工作。
红十字会和工会、共青团、妇联等群团组织应当积极开展献血宣传、动员活动。
-/

/- 市卫生健康主管部门须制定年度献血工作计划。。市卫生健康主管部门须制定年度献血工作计划。 -/
def annualPlanDuty (municipalHealthAuthority annualDonationPlan : Bool) : Bool :=
  municipalHealthAuthority && annualDonationPlan
theorem annualPlanDutyRule : annualPlanDuty true true = true := by decide
example : annualPlanDuty true true = true := by decide
example : annualPlanDuty true false = false := by decide

/- 原文
第九条　公安机关交通管理等部门，应当保障送血车优先通行，为流动采血车的通行、停放提供便利条件。
-/

/- 公安交管等部门应保障送血车辆优先通行。。公安交管等部门应保障送血车辆优先通行。 -/
def trafficPriorityDuty (competentTrafficDepartment bloodTransportVehicle : Bool) : Bool :=
  competentTrafficDepartment && bloodTransportVehicle
theorem trafficPriorityDutyRule : trafficPriorityDuty true true = true := by decide
example : trafficPriorityDuty true true = true := by decide
example : trafficPriorityDuty true false = false := by decide

/- 原文
第十条　市中心血站是依法设立、不以营利为目的，负责采集、制备、提供临床用血的公益性组织，应当做好下列工作：
（一）建立采血、供血信息公开制度和信息管理系统，公开献血屋、流动采血车的服务时间、地址和联系方式以及血液库存等信息；
（二）按照规定的标准和技术规范采血、供血，保证血液质量；
（三）为献血者提供安全、卫生、便利的条件，并依法保护个人信息；
（四）提供献血预约等服务；
（五）开展医疗用血的业务指导；
（六）开展血液相关的科研工作；
（七）法律、法规规定的其他职责。
-/

/- 中心血站应公开服务时间、地址及联系方式。。中心血站应公开服务时间、地址及联系方式。 -/
def serviceDisclosureDuty (centralBloodStation serviceInformation : Bool) : Bool :=
  centralBloodStation && serviceInformation
theorem serviceDisclosureDutyRule : serviceDisclosureDuty true true = true := by decide
example : serviceDisclosureDuty true true = true := by decide
example : serviceDisclosureDuty true false = false := by decide

/- 原文
第十一条　中心血站应当告知献血者献血的注意事项和献血者享有的权利，为献血者做好采血检测服务保障等工作，并依法向献血者颁发无偿献血证。
献血者不得将本人献血享受待遇的相关凭证转借给他人使用。
-/

/- 禁止出借本人享受待遇的献血凭证供他人使用。。禁止出借本人享受待遇的献血凭证供他人使用。 -/
def certificateLendingBar (personalBenefitCertificate lentForOthersUse : Bool) : Bool :=
  personalBenefitCertificate && lentForOthersUse
theorem certificateLendingBarRule : certificateLendingBar true true = true := by decide
example : certificateLendingBar true true = true := by decide
example : certificateLendingBar true false = false := by decide

/- 原文
第十二条　对于捐献血小板、造血干细胞和稀有血型血液的献血者，中心血站可以给予适当补贴。
中心血站可以通过购买意外伤害保险、爱心助学等方式，对献血者给予帮助。
-/

/- 中心血站可通过意外伤害保险或爱心助学帮助献血者。。中心血站可通过意外伤害保险或爱心助学帮助献血者。 -/
def supportPermission (centralBloodStation insuranceOrEducationAid : Bool) : Bool :=
  centralBloodStation && insuranceOrEducationAid
theorem supportPermissionRule : supportPermission true true = true := by decide
example : supportPermission true true = true := by decide
example : supportPermission true false = false := by decide

/- 原文
第十四条　在本市献血的献血者及其配偶和直系亲属，在同等条件下，医疗机构应当保障其享有优先用血权利。
-/

/- 本地献血者及其配偶直系亲属在同等条件下享有优先权。。本地献血者及其配偶直系亲属在同等条件下享有优先权。 -/
def equalConditionsPriority (eligibleDonorOrRelative equalConditions : Bool) : Bool :=
  eligibleDonorOrRelative && equalConditions
theorem equalConditionsPriorityRule : equalConditionsPriority true true = true := by decide
example : equalConditionsPriority true true = true := by decide
example : equalConditionsPriority true false = false := by decide

/- 原文
第二十八条　违反本条例第八条第二款规定，单位、组织或者个人阻止流动采血车停放、干扰和妨碍流动采血车正常工作的，由公安机关责令改正，依法予以处罚。
-/

/- 阻止采血车停放或妨碍其正常工作时，公安机关依法责令改正。。阻止采血车停放或妨碍其正常工作时，公安机关依法责令改正。 -/
def correctiveAuthority (policeAuthority coveredObstruction : Bool) : Bool :=
  policeAuthority && coveredObstruction
theorem correctiveAuthorityRule : correctiveAuthority true true = true := by decide
example : correctiveAuthority true true = true := by decide
example : correctiveAuthority true false = false := by decide

end LocalLaw.«安徽省».«合肥市».«合肥市献血条例»


/- 《合肥市献血条例》
合肥市人民代表大会常务委员会 · 索引公布日 2019-10-16，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市献血条例».Extra31

/- 原文
第三十一条　本条例所称献血次数，以全血两百毫升或者单采血小板一个治疗单位为一次计算。
-/

/- 计数规则。次数以200毫升全血或一个治疗单位单采血小板为一次。 -/
def donationCount31 (wholeBloodMilliliters plateletTreatmentUnits : Nat) : Nat :=
  wholeBloodMilliliters / 200 + plateletTreatmentUnits
theorem donationCountConversion31 : donationCount31 200 0 = 1 := by decide
example : donationCount31 0 1 = 1 := by decide
example : donationCount31 100 0 ≠ 1 := by decide

end LocalLaw.«安徽省».«合肥市».«合肥市献血条例».Extra31
