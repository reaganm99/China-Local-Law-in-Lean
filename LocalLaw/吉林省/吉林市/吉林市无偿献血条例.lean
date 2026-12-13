import Std

/- 《吉林市无偿献血条例》
吉林市人民代表大会常务委员会 · 索引公布日 2023-06-28，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf9ba50024d7
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市无偿献血条例»

/- 原文
第一条　为动员和组织公民无偿献血，保证医疗临床用血需要和献血者、用血者身体健康，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。动员、组织公民无偿献血并保障临床用血需求是条例所列目的。 -/
def servesDonationAndDemand (organizesDonation meetsClinicalDemand : Bool) : Bool :=
  organizesDonation && meetsClinicalDemand

theorem servesDonationAndDemandWhen (meetsClinicalDemand : Bool) : servesDonationAndDemand true meetsClinicalDemand = meetsClinicalDemand := by
  simp [servesDonationAndDemand]

example : servesDonationAndDemand true true = true := by decide
example : servesDonationAndDemand true false = false := by decide

/- 原文
第四条　市卫生健康主管部门是本市献血工作的主管部门，负责血液采集、使用和血液质量安全的监督管理以及血液调剂的管理。
县（市）、区卫生健康主管部门按照职责分工负责本辖区的献血相关工作。
-/

/- 第二款职责分工。县（市）、区卫生健康主管部门依职责分工负责辖区献血工作。 -/
def localHealthAuthorityAssignment (withinJurisdiction withinAssignedDuties : Bool) : Bool :=
  withinJurisdiction && withinAssignedDuties

theorem localHealthAuthorityAssignmentWhen (withinAssignedDuties : Bool) : localHealthAuthorityAssignment true withinAssignedDuties = withinAssignedDuties := by
  simp [localHealthAuthorityAssignment]

example : localHealthAuthorityAssignment true true = true := by decide
example : localHealthAuthorityAssignment true false = false := by decide

/- 原文
第五条　市、县（市）、区人民政府有关部门和有关单位应当按照各自职责，协同做好献血相关工作：
（一）财政部门应当按照预算安排保障献血工作的日常和专项经费；
（二）规划和自然资源主管部门应当将固定献血点的设置纳入城乡规划体系，并符合规定的交通便利、人流密集等条件；
（三）城市管理行政执法部门和公安交通管理部门应当保障流动献血点设置在交通便利、人流密集的区域，并为采血、取血车辆停靠提供便利条件；
（四）市政公用设施主管部门应当配合做好固定献血点相关配套设施建设工作；
（五）教育主管部门和学校应当将献血的科学知识纳入学生健康卫生教育内容；
（六）工会、共产主义青年团、妇女联合会、红十字会等团体、社区居民（村民）委员会和企业事业单位应当依法积极参与、推动献血工作；
（七）广播、电视、报刊、网络等媒体和公共场所的广告媒介和宣传栏应当开展献血的社会公益性宣传，及时发布相关信息。
-/

/- 第一项经费保障。财政部门按预算安排保障日常和专项经费。 -/
def fundingBudgetCoverage (dailyFunds specialFunds : Bool) : Bool :=
  dailyFunds && specialFunds

theorem fundingBudgetCoverageWhen (specialFunds : Bool) : fundingBudgetCoverage true specialFunds = specialFunds := by
  simp [fundingBudgetCoverage]

example : fundingBudgetCoverage true true = true := by decide
example : fundingBudgetCoverage true false = false := by decide

/- 原文
第八条　公民的献血年龄、献血间隔、献血数量按照国家和省有关规定执行。
-/

/- 国家和省规定的适用项目。献血年龄、间隔、数量均适用国家和省有关规定。 -/
def donationRequirementsCompliant (ageComplies intervalComplies quantityComplies : Bool) : Bool :=
  ageComplies && intervalComplies && quantityComplies

theorem donationRequirementsCompliantWhen (quantityComplies : Bool) : donationRequirementsCompliant true true quantityComplies = quantityComplies := by
  simp [donationRequirementsCompliant]

example : donationRequirementsCompliant true true true = true := by decide
example : donationRequirementsCompliant true true false = false := by decide

/- 原文
第十条　在本市献血的献血者及其配偶、父母、子女临床用血的，按照下列规定免费用血，免费用血量累计计算：
（一）全血献血量累计不足1000毫升或者单采血小板不足5个治疗量的，献血者可享受献血量2倍的免费用血，其配偶、父母、子女可享受献血量等量的免费用血；
（二）全血献血量累计1000毫升至2000毫升或者单采血小板5至10个治疗量（均含本数）的，献血者可享受献血量3倍的免费用血，其配偶、父母、子女可享受献血量等量的免费用血；
（三）献血累计10次以上的，献血者可终生免费用血，其配偶、父母、子女可享受献血量2倍的免费用血；
（四）献血者死亡的，不影响其配偶、父母、子女享受的免费用血量；
全血和单采血小板可累计计算，1个治疗量单采血小板按200毫升全血计算。
-/

/- 第四项额度维持。捐献者死亡时维持其配偶、父母、子女的免费用血额度。 -/
def survivingFamilyAllowanceProtected (donorDeceased isListedRelative : Bool) : Bool :=
  donorDeceased && isListedRelative

theorem survivingFamilyAllowanceProtectedWhen (isListedRelative : Bool) : survivingFamilyAllowanceProtected true isListedRelative = isListedRelative := by
  simp [survivingFamilyAllowanceProtected]

example : survivingFamilyAllowanceProtected true true = true := by decide
example : survivingFamilyAllowanceProtected true false = false := by decide

/- 原文
第十一条　吉林市红十字中心血站（以下称市中心血站）是本市行政区域内唯一法定的采供血机构。其主要职责是：
（一）按照相关规划和要求在市、县（市）、区设置固定、流动献血点，为献血者提供安全、卫生的环境和符合相关标准的采血设施设备；
（二）按照上级卫生健康主管部门的要求，在规定范围内开展献血者的招募、血液的采集与制备、储存、临床用血供应以及用血的业务指导等工作；
（三）承担吉林市中心血站桦甸分站（以下简称桦甸分站）和储血分库的质量控制以及业务培训和指导；
（四）承担采集血液的集中检测。
桦甸分站负责本辖区的血液采集、制备、储存、临床用血供应工作。
其他单位和个人不得从事采供血活动。
-/

/- 第三款禁止规定。其他单位和个人不得从事采供血活动。 -/
def otherSupplierProhibited (isOtherSupplier undertakesSupply : Bool) : Bool :=
  isOtherSupplier && undertakesSupply

theorem otherSupplierProhibitedWhen (undertakesSupply : Bool) : otherSupplierProhibited true undertakesSupply = undertakesSupply := by
  simp [otherSupplierProhibited]

example : otherSupplierProhibited true true = true := by decide
example : otherSupplierProhibited true false = false := by decide

/- 原文
第十二条　从事采供血工作的人员和储血分库的专业技术人员必须具备相应的执业资格并符合从业规定。
-/

/- 从业资格。相关人员同时须具备相应执业资格并符合从业规定。 -/
def staffQualificationCompliant (hasLicense meetsPracticeRules : Bool) : Bool :=
  hasLicense && meetsPracticeRules

theorem staffQualificationCompliantWhen (meetsPracticeRules : Bool) : staffQualificationCompliant true meetsPracticeRules = meetsPracticeRules := by
  simp [staffQualificationCompliant]

example : staffQualificationCompliant true true = true := by decide
example : staffQualificationCompliant true false = false := by decide

/- 原文
第十三条　市中心血站及其桦甸分站、储血分库必须根据国家规定的标准进行血液采集、检测、制备、储存、运输，保障临床用血安全。
禁止向医疗机构提供不符合国家规定标准的血液。
-/

/- 第二款供应禁止。禁止向医疗机构提供未达到国家规定标准的血液。 -/
def supplyToMedicalFacilityProhibited (medicalFacility failsNationalStandard : Bool) : Bool :=
  medicalFacility && failsNationalStandard

theorem supplyToMedicalFacilityProhibitedWhen (failsNationalStandard : Bool) : supplyToMedicalFacilityProhibited true failsNationalStandard = failsNationalStandard := by
  simp [supplyToMedicalFacilityProhibited]

example : supplyToMedicalFacilityProhibited true true = true := by decide
example : supplyToMedicalFacilityProhibited true false = false := by decide

/- 原文
第十四条　市中心血站及其桦甸分站应当对符合献血条件的有献血意愿人员登记相关信息，建立全血、成分血捐献者信息数据库，并为献血者保密。
未经许可，任何单位和个人不得擅自采集和传播他人的采血、供血、用血信息。
-/

/- 第二款信息保护。未经许可擅自采集或传播他人采血、供血、用血信息受禁止。 -/
def unauthorizedInformationActionProhibited (unauthorized collectsOrSharesOthersData : Bool) : Bool :=
  unauthorized && collectsOrSharesOthersData

theorem unauthorizedInformationActionProhibitedWhen (collectsOrSharesOthersData : Bool) : unauthorizedInformationActionProhibited true collectsOrSharesOthersData = collectsOrSharesOthersData := by
  simp [unauthorizedInformationActionProhibited]

example : unauthorizedInformationActionProhibited true true = true := by decide
example : unauthorizedInformationActionProhibited true false = false := by decide

/- 原文
第十六条　医疗机构开展自身输血工作必须符合相关技术规范要求，其血液不得用于他人。
-/

/- 他人使用禁止。自身输血所用血液不得用于他人。 -/
def bloodUseProhibited (fromAutologousTransfusion intendedForAnotherPerson : Bool) : Bool :=
  fromAutologousTransfusion && intendedForAnotherPerson

theorem bloodUseProhibitedWhen (intendedForAnotherPerson : Bool) : bloodUseProhibited true intendedForAnotherPerson = intendedForAnotherPerson := by
  simp [bloodUseProhibited]

example : bloodUseProhibited true true = true := by decide
example : bloodUseProhibited true false = false := by decide

/- 原文
第十七条　在本市献血的献血者及其配偶、父母、子女在本地或者异地临床用血的，可按照本条例第十条规定的免费用血量，到市中心血站报销用血费用。报销时应当提供下列材料：
（一）献血者本人用血的，提供献血者身份证、献血证和医疗机构临床用血收据的原件及复印件；
（二）献血者配偶、父母、子女用血的，提供献血者身份证、用血者身份证、献血证、户口簿或者公安机关出具的亲属关系证明和医疗机构临床用血收据的原件及复印件。献血者死亡的，用血者须提供死亡证明材料。
按照前款规定，献血者异地用血无法提供医疗机构临床用血收据原件的，应当提供加盖报销单位印章的复印件及报销情况证明材料。
禁止冒用、借用、租用他人献血证。
-/

/- 第一项本人报销材料。本人申请报销时提交身份证、献血证和医疗机构临床用血收据原件和复印件。 -/
def selfReimbursementDocumentsComplete (hasId hasDonationCertificate hasClinicalReceipt : Bool) : Bool :=
  hasId && hasDonationCertificate && hasClinicalReceipt

theorem selfReimbursementDocumentsCompleteWhen (hasClinicalReceipt : Bool) : selfReimbursementDocumentsComplete true true hasClinicalReceipt = hasClinicalReceipt := by
  simp [selfReimbursementDocumentsComplete]

example : selfReimbursementDocumentsComplete true true true = true := by decide
example : selfReimbursementDocumentsComplete true true false = false := by decide

/- 原文
第十八条　临床用血时，医疗机构应当为用血者提供单独的用血收据。
-/

/- 单独出具用血收据。医疗机构在临床用血时须单独向用血者提供用血收据。 -/
def receiptDutyApplies (medicalFacility clinicalBloodUse : Bool) : Bool :=
  medicalFacility && clinicalBloodUse

theorem receiptDutyAppliesWhen (clinicalBloodUse : Bool) : receiptDutyApplies true clinicalBloodUse = clinicalBloodUse := by
  simp [receiptDutyApplies]

example : receiptDutyApplies true true = true := by decide
example : receiptDutyApplies true false = false := by decide

/- 原文
第二十条　违反本条例规定，有下列行为的，由市卫生健康主管部门予以处罚；同一个违法行为违反多个法律规范应当给予罚款处罚的，按照罚款数额高的规定处罚；涉嫌犯罪的，移交司法机关处理：
（一）违反第九条第二款、第十一条第三款规定，买卖无偿献血的血液或者擅自从事采供血活动的，没收违法所得，并处以50000元至100000元的罚款。
（二）违反第十五条第一款规定，医疗临床用血运输、储存不符合国家规定标准的，责令改正，并处以5000元至10000元的罚款。
（三）违反第十七条第三款规定，冒用、借用、租用他人献血证的，没收违法所得，并处以1000元的罚款。
违反第九条第三款、第四款规定，冒名顶替献血造成严重后果或者恶意献血的，依法承担法律责任。
违反第十四条第二款规定，擅自采集他人献血相关信息的，由市卫生健康主管部门责令改正；传播他人献血相关信息的，依法承担相应的法律责任。
违反第十五条第三款规定，医疗机构临床用血擅自调剂造成严重后果的，依法承担相应的法律责任。
-/

/- 第一款移交司法机关。条例所涉违法行为涉嫌犯罪的，移交司法机关。 -/
def referSuspectedViolation (coveredViolation suspectedCrime : Bool) : Bool :=
  coveredViolation && suspectedCrime

theorem referSuspectedViolationWhen (suspectedCrime : Bool) : referSuspectedViolation true suspectedCrime = suspectedCrime := by
  simp [referSuspectedViolation]

example : referSuspectedViolation true true = true := by decide
example : referSuspectedViolation true false = false := by decide

/- 原文
第二十一条　卫生健康主管部门、市中心血站及其工作人员违反本条例有关规定的，依据有关法律、法规予以处罚；涉嫌犯罪的，移交司法机关处理。
-/

/- 涉嫌犯罪时移交。所列机关、机构或工作人员违反条例且涉嫌犯罪的，须移交司法机关。 -/
def referSuspectedStaffViolation (coveredActorViolation suspectedCrime : Bool) : Bool :=
  coveredActorViolation && suspectedCrime

theorem referSuspectedStaffViolationWhen (suspectedCrime : Bool) : referSuspectedStaffViolation true suspectedCrime = suspectedCrime := by
  simp [referSuspectedStaffViolation]

example : referSuspectedStaffViolation true true = true := by decide
example : referSuspectedStaffViolation true false = false := by decide

/- 原文
第二十二条　本条例下列用语的含义是：
（一）高危行为献血者，是指具有静脉药瘾史、男男性行为或者具有经血液传播疾病（艾滋病、丙型肝炎、乙型肝炎、梅毒等）风险的献血者；
（二）单采血小板，是指使用血细胞分离机在全封闭的条件下自动将符合要求的献血者血液中的血小板分离并去除白细胞后悬浮于一定量的血浆内的单采成分血；
（三）免费用血，是指累计临床用血量在本条例第十条规定数量内，无偿献血者及其配偶、父母、子女用血时，不承担采供血机构血液采集、储存、分离、检验等成本费用，但承担医疗机构配血、储血等相关费用。
（四）自身输血，是指采用患者自身的血液或者血液成分，以满足本人手术或者紧急情况需要的一种输血治疗。
-/

/- 第三项费用范围。无偿献血者和列明亲属在第十条额度内免负担采供血机构所列成本。 -/
def collectionCostsWaived (coveredBeneficiary withinAllowance : Bool) : Bool :=
  coveredBeneficiary && withinAllowance

theorem collectionCostsWaivedWhen (withinAllowance : Bool) : collectionCostsWaived true withinAllowance = withinAllowance := by
  simp [collectionCostsWaived]

example : collectionCostsWaived true true = true := by decide
example : collectionCostsWaived true false = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市无偿献血条例»
