import Std

/- 《泰安市献血条例》
泰安市人民代表大会常务委员会 · 索引公布日 2021-07-31，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38
-/

namespace LocalLaw.«山东省».«泰安市».«泰安市献血条例»

/- 原文
第一条　为了规范献血、用血工作，发扬救死扶伤的人道主义精神，保证医疗临床用血需要和安全，保障献血者和用血者身体健康，促进献血事业健康发展，根据《中华人民共和国献血法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。规范献血工作及促进献血事业发展均为条例目的。 -/
def donationOrdinanceObjective (regulateDonation developDonationServices : Bool) : Bool :=
  regulateDonation || developDonationServices

theorem donationOrdinanceObjective_rule (regulateDonation developDonationServices : Bool) (h : regulateDonation = true) :
    donationOrdinanceObjective regulateDonation developDonationServices = true := by
  simp [donationOrdinanceObjective, h]

example : donationOrdinanceObjective true false = true := by decide
example : donationOrdinanceObjective false false = false := by decide

/- 原文
第二条　本市[行政区域](https://baike.so.com/doc/5407734-5645671.html)内的[献血](https://baike.so.com/doc/5377902-5614065.html)、采血、供血、用血及相关监督管理活动，适用本条例。
-/

/- 地域适用。本市行政区域内的献血相关监督管理活动适用条例。 -/
def donationSupervisionCovered (withinCity donationSupervision : Bool) : Bool :=
  withinCity && donationSupervision

theorem donationSupervisionCovered_rule (withinCity donationSupervision : Bool) (h₁ : withinCity = true) (h₂ : donationSupervision = true) :
    donationSupervisionCovered withinCity donationSupervision = true := by
  simp [donationSupervisionCovered, h₁, h₂]

example : donationSupervisionCovered true true = true := by decide
example : donationSupervisionCovered true false = false := by decide

/- 原文
第十条　市、县（市、区）人民政府应当建立医疗临床用血应急保障机制，制定应急预案，组织应急献血预备队，建立流动血库，公民可以自愿报名参加。在库存血液不足或者临床急需用血时，经本级卫生健康部门批准，启动流动血库，组织预备队人员自愿献血。
鼓励符合条件的国家机关、国有企业事业单位工作人员、现役军人、大中专院校教职工及在校学生和社会团体成员、社会组织从业人员加入应急献血预备队。
发生自然灾害、重大事故等突发事件，出现需要大量用血的紧急情况，事发地人民政府可以指定有关部门、单位组织应急献血，但采血量以突发事件的用血需求为限。
-/

/- 应急预案。市、县（市、区）人民政府应当制定医疗临床用血应急预案。 -/
def emergencyPlanDuty (cityOrCountyGovernment clinicalSupplyPreparedness : Bool) : Bool :=
  cityOrCountyGovernment && clinicalSupplyPreparedness

theorem emergencyPlanDuty_rule (cityOrCountyGovernment clinicalSupplyPreparedness : Bool) (h₁ : cityOrCountyGovernment = true) (h₂ : clinicalSupplyPreparedness = true) :
    emergencyPlanDuty cityOrCountyGovernment clinicalSupplyPreparedness = true := by
  simp [emergencyPlanDuty, h₁, h₂]

example : emergencyPlanDuty true true = true := by decide
example : emergencyPlanDuty true false = false := by decide

/- 原文
第十一条　市、县（市、区）人民政府应当根据本行政区域人口资源和临床用血需求状况编制献血规划，卫生健康部门应当根据献血规划制定年度献血计划并组织实施。
市、县（市）人民政府应当按照城乡统筹、规范便利、科学合理的原则，综合考虑人口流量、献血人次、年采供血量等因素，按照实际需要在本行政区域内规划建设固定献血屋。
市、县（市）卫生健康部门应当做好献血屋设置的协调工作，公安、财政、自然资源和规划、住房城乡建设、城市管理、行政审批服务等部门应当予以配合。
-/

/- 年度献血计划。卫生健康部门根据献血规划制定年度献血计划并组织实施。 -/
def annualDonationPlanDuty (healthDepartment basedOnDonationPlan : Bool) : Bool :=
  healthDepartment && basedOnDonationPlan

theorem annualDonationPlanDuty_rule (healthDepartment basedOnDonationPlan : Bool) (h₁ : healthDepartment = true) (h₂ : basedOnDonationPlan = true) :
    annualDonationPlanDuty healthDepartment basedOnDonationPlan = true := by
  simp [annualDonationPlanDuty, h₁, h₂]

example : annualDonationPlanDuty true true = true := by decide
example : annualDonationPlanDuty true false = false := by decide

/- 原文
第十四条　血站是依法设立的采集、提供医疗临床用血，不以营利为目的的公益性组织，履行下列职责：
1.  按照省卫生健康部门的要求，在规定范围内开展献血者的招募、血液的采集与制备、临床用血供应以及医疗用血的业务指导等工作。
2.  承担供血区域范围内血液储存的质量控制。
3.  按照规定定期向社会公布采供血量、血液库存量、临床用血费用报销政策以及对所接受捐赠财物的使用情况等信息。
4.  对献血者的献血信息、血液检测结果以及使用情况等进行登记，建立献血者资料库，并依法予以保密。
5.  法律、法规规定的其他职责。
-/

/- 信息公开。按规定定期向社会公布费用报销政策和受赠财物使用情况。 -/
def periodicDisclosureDuty (reimbursementPolicy useOfDonatedAssets : Bool) : Bool :=
  reimbursementPolicy || useOfDonatedAssets

theorem periodicDisclosureDuty_rule (reimbursementPolicy useOfDonatedAssets : Bool) (h : reimbursementPolicy = true) :
    periodicDisclosureDuty reimbursementPolicy useOfDonatedAssets = true := by
  simp [periodicDisclosureDuty, h]

example : periodicDisclosureDuty true false = true := by decide
example : periodicDisclosureDuty false false = false := by decide

/- 原文
第十六条　血站采集血液应当严格遵守有关操作规程和制度，规范采血，对采集的血液应当进行检测，检测不合格的，应当及时告知献血者检测情况。
血站不得向医疗机构提供未经检测或者检测不合格的血液。
-/

/- 告知义务。血站检测发现结果不合格的，应当及时告知献血者检测情况。 -/
def donorNotificationDuty (bloodStation nonqualifyingResult : Bool) : Bool :=
  bloodStation && nonqualifyingResult

theorem donorNotificationDuty_rule (bloodStation nonqualifyingResult : Bool) (h₁ : bloodStation = true) (h₂ : nonqualifyingResult = true) :
    donorNotificationDuty bloodStation nonqualifyingResult = true := by
  simp [donorNotificationDuty, h₁, h₂]

example : donorNotificationDuty true true = true := by decide
example : donorNotificationDuty true false = false := by decide

/- 原文
第十八条　公民医疗临床用血时，只交付用于血液的采集、储存、分离、检验等费用。具体收费标准按照国家有关规定执行。实行献血者及其符合规定的亲属医疗临床用血费用直接减免制度，按照省有关规定减免相关用血费用。
-/

/- 费用减免。献血者及其符合规定的亲属实行直接减免，减免依省有关规定。 -/
def directFeeRelief (eligibleDonorOrRelative meetsProvincialRules : Bool) : Bool :=
  eligibleDonorOrRelative && meetsProvincialRules

theorem directFeeRelief_rule (eligibleDonorOrRelative meetsProvincialRules : Bool) (h₁ : eligibleDonorOrRelative = true) (h₂ : meetsProvincialRules = true) :
    directFeeRelief eligibleDonorOrRelative meetsProvincialRules = true := by
  simp [directFeeRelief, h₁, h₂]

example : directFeeRelief true true = true := by decide
example : directFeeRelief true false = false := by decide

/- 原文
第二十条　公民自愿无偿献血和捐献造血干细胞的，所在单位应当给予支持，可以给予适当补贴或者补休。
-/

/- 所在单位支持。公民自愿无偿献血的，所在单位应当给予支持。 -/
def employerSupportDuty (employer voluntaryUnpaidDonation : Bool) : Bool :=
  employer && voluntaryUnpaidDonation

theorem employerSupportDuty_rule (employer voluntaryUnpaidDonation : Bool) (h₁ : employer = true) (h₂ : voluntaryUnpaidDonation = true) :
    employerSupportDuty employer voluntaryUnpaidDonation = true := by
  simp [employerSupportDuty, h₁, h₂]

example : employerSupportDuty true true = true := by decide
example : employerSupportDuty true false = false := by decide

/- 原文
第二十一条　对下列单位和个人，市、县（市、区）人民政府和红十字会应当按照有关规定给予表彰和奖励：
1.  献血累计二千毫升以上的个人。
2.  成功捐献造血干细胞的个人。
3.  献血宣传、教育、动员、组织工作成绩显著的单位和个人。
4.  医疗临床用血新技术研究和推广成绩显著的单位和个人。
5.  其他对献血事业作出突出贡献的单位和个人。
-/

/- 表彰奖励。对献血宣传、教育、动员、组织工作成绩显著的人员或单位按规定表彰奖励。 -/
def donationOutreachRecognition (donationOutreach notableAchievement : Bool) : Bool :=
  donationOutreach && notableAchievement

theorem donationOutreachRecognition_rule (donationOutreach notableAchievement : Bool) (h₁ : donationOutreach = true) (h₂ : notableAchievement = true) :
    donationOutreachRecognition donationOutreach notableAchievement = true := by
  simp [donationOutreachRecognition, h₁, h₂]

example : donationOutreachRecognition true true = true := by decide
example : donationOutreachRecognition true false = false := by decide

/- 原文
第二十三条　任何单位、组织或者个人不得有下列行为：
1.  非法采集血液。
2.  出售无偿献血的血液。
3.  非法组织他人出卖血液。
4.  伪造、涂改、出租、买卖、转借无偿献血证，或者利用他人的无偿献血证牟利。
5.  雇佣他人献血、冒名献血。
6.  其他违法行为。
-/

/- 无偿献血证管理。伪造或买卖无偿献血证属于禁止行为。 -/
def certificateMisuseProhibited (forgedCertificate tradedCertificate : Bool) : Bool :=
  forgedCertificate || tradedCertificate

theorem certificateMisuseProhibited_rule (forgedCertificate tradedCertificate : Bool) (h : forgedCertificate = true) :
    certificateMisuseProhibited forgedCertificate tradedCertificate = true := by
  simp [certificateMisuseProhibited, h]

example : certificateMisuseProhibited true false = true := by decide
example : certificateMisuseProhibited false false = false := by decide

end LocalLaw.«山东省».«泰安市».«泰安市献血条例»
