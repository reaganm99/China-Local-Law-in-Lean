import Std

/- 《上海市献血条例》
上海市人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
-/

namespace LocalLaw.«上海市».«本级».«上海市献血条例»

/- 原文
第一条　为保证本市医疗临床用血需要和安全，保障献血者和用血者身体健康，发扬人道主义精神，促进社会主义物质文明和精神文明建设，根据《中华人民共和国献血法》和其他法律、行政法规的规定，结合本市实际情况，制定本条例。
-/

/- 立法目的与依据。条例根据献血法和其他法律、行政法规制定，并结合本市实际情况。 -/
inductive DonationBasis where
  | nationalDonationLaw
  | localCircumstances

def isNamedDonationBasis : DonationBasis → Bool
  | .localCircumstances => false
  | _ => true

theorem DonationNamed : isNamedDonationBasis .nationalDonationLaw = true := by decide

example : isNamedDonationBasis .nationalDonationLaw = true := by decide
example : isNamedDonationBasis .localCircumstances = false := by decide

/- 原文
第八条　市和区卫生健康部门设立的血液管理机构，承担管辖范围内献血、采血、供血和医疗临床用血的日常管理工作。
-/

/- 日常管理机构职责。市、区卫生健康部门设立的血液管理机构承担管辖范围内的日常管理。 -/
def bloodManagementJurisdiction (designatedManagementInstitution withinJurisdiction dailyManagement : Bool) : Bool :=
  designatedManagementInstitution && withinJurisdiction && dailyManagement

theorem bloodManagementJurisdictionApplies : bloodManagementJurisdiction true true true = true := by decide

example : bloodManagementJurisdiction true true true = true := by decide
example : bloodManagementJurisdiction true false true = false := by decide

/- 原文
第十条　本市各级红十字会依法参与推动献血工作。
-/

/- 红十字会参与。本市各级红十字会依法参与推动献血工作。 -/
def redCrossDonationParticipation (localRedCross promotingDonation : Bool) : Bool :=
  localRedCross && promotingDonation

theorem redCrossDonationParticipationApplies : redCrossDonationParticipation true true = true := by decide

example : redCrossDonationParticipation true true = true := by decide
example : redCrossDonationParticipation false true = false := by decide

/- 原文
第十一条　市卫生健康部门根据全市的医疗临床用血需求量和适龄公民人数，拟订本市年度献血计划，报市人民政府批准后下达至区人民政府。
区卫生健康部门根据市人民政府下达的年度献血计划，拟订本区的年度献血实施计划，报同级人民政府批准后，下达至各单位（包括中央和外省、市、自治区在本市的单位，下同）和乡、镇人民政府、街道办事处。
-/

/- 年度计划批准和下达。市级计划和区级实施计划均须报同级政府批准后下达。 -/
def annualDonationPlanRelease (annualPlan approvedBySameLevel : Bool) : Bool :=
  annualPlan && approvedBySameLevel

theorem annualDonationPlanReleaseApplies : annualDonationPlanRelease true true = true := by decide

example : annualDonationPlanRelease true true = true := by decide
example : annualDonationPlanRelease true false = false := by decide

/- 原文
第二十条　本市实行采血、供血许可制度。
未经市卫生健康部门批准，任何单位和个人不得从事采血、供血活动。
-/

/- 采供血行政许可。从事采血或供血须经市卫生健康部门批准。 -/
def bloodActivityBarredForNoLicense (collectsBlood suppliesBlood approvedByCityHealth : Bool) : Bool :=
  (collectsBlood || suppliesBlood) && !approvedByCityHealth

theorem bloodActivityBarredForNoLicenseApplies : bloodActivityBarredForNoLicense true false false = true := by decide

example : bloodActivityBarredForNoLicense true false false = true := by decide
example : bloodActivityBarredForNoLicense true false true = false := by decide

/- 原文
第二十一条　采供血机构是不以营利为目的的公益性组织。
设置采供血机构，必须向市卫生健康部门提出申请，由市卫生健康部门按照国家有关规定审批。对符合执业条件的，发给采供血机构执业许可证。
采供血机构必须按照采供血机构执业许可证核定的执业范围从事采血、供血活动，并为献血者提供各种安全、卫生、便利的条件。采供血机构在执业场所以外设置采血点或者配备流动采血车，应当报市卫生健康部门备案。
-/

/- 场外安排备案。采供血机构在执业场所以外设置采血点或配备流动采血车，须向市卫生健康部门备案。 -/
def offsiteFilingRequired (licensedInstitution offsite collectionPoint mobileVehicle : Bool) : Bool :=
  licensedInstitution && offsite && (collectionPoint || mobileVehicle)

theorem offsiteFilingRequiredApplies : offsiteFilingRequired true true false true = true := by decide

example : offsiteFilingRequired true true false true = true := by decide
example : offsiteFilingRequired true false true false = false := by decide

/- 原文
第二十二条　采供血机构采血时应当核对献血公民的有效身份证件和献血健康检查合格证明。
采供血机构采集血液必须严格遵守有关操作规程和制度，采血必须由具有采血资格的医务人员进行，并使用符合国家标准的一次性采血器材，用后必须销毁。
采供血机构应当根据国家和本市规定的标准，保证血液质量。采供血机构对采集的血液必须进行检测，未经检测或者检测不合格的血液，不得向医疗机构提供；对血液的检测、分离、包装、储存、运输，必须符合国家规定的卫生标准和要求。
采供血机构应当按照市血液管理机构批准的医疗临床用血计划，及时向医疗机构供血。
-/

/- 证件与证明的核对。采血时须核对献血人的有效身份证件与健康检查合格证明。 -/
def donorDocumentChecksComplete (validIdentityChecked healthCertificateChecked : Bool) : Bool :=
  validIdentityChecked && healthCertificateChecked

theorem donorDocumentChecksCompleteApplies : donorDocumentChecksComplete true true = true := by decide

example : donorDocumentChecksComplete true true = true := by decide
example : donorDocumentChecksComplete true false = false := by decide

/- 原文
第二十三条　采供血机构无法及时提供急救所需血液的，必须向市卫生健康部门报告。实施急救的医疗机构可以临时采集血液，但必须严格遵守采血操作规程和制度，确保采血、用血安全。
-/

/- 急救供血情况报告。采供血机构无法及时提供急救所需血液时须向市卫生健康部门报告。 -/
def emergencySupplyReportRequired (neededForEmergency timelySupplyPossible : Bool) : Bool :=
  neededForEmergency && !timelySupplyPossible

theorem emergencySupplyReportRequiredApplies : emergencySupplyReportRequired true false = true := by decide

example : emergencySupplyReportRequired true false = true := by decide
example : emergencySupplyReportRequired true true = false := by decide

/- 原文
第二十四条　无偿献血的血液必须用于临床，不得买卖。采供血机构和医疗机构不得将无偿献血的血液出售给单采血浆站或者血液制品生产单位。
-/

/- 无偿献血血液禁止买卖。涉及无偿献血血液的买卖属于本条禁止行为。 -/
def donatedBloodSaleForbidden (voluntaryDonation sale : Bool) : Bool :=
  voluntaryDonation && sale

theorem donatedBloodSaleForbiddenApplies : donatedBloodSaleForbidden true true = true := by decide

example : donatedBloodSaleForbidden true true = true := by decide
example : donatedBloodSaleForbidden true false = false := by decide

/- 原文
第二十六条　公民医疗临床用血时，医疗机构按照国家规定的标准收取用于血液的采集、储存、分离、检验等费用。
本市献血者及其近亲属、配偶的父母按照下列规定，减免上款规定的费用：
（一）本市献血者自献血之日起五年内医疗临床用血的，按献血量的五倍免费用血；自献血之日起五年后医疗临床用血的，按献血量等量免费用血；
（二）本市献血者自献血之日起五年内，其近亲属、配偶的父母需要医疗临床用血的，按献血量等量免费用血。
-/

/- 费用减免额度。五年内本市献血者按五倍献血量，五年后按等量。五年内其近亲属、配偶父母按等量。 -/
inductive BloodFeeRecipient where
  | donor
  | closeRelativeOrSpousesParent
  | other

def bloodFeeAllowance (recipient : BloodFeeRecipient)
    (withinFiveYears : Bool) (donationAmount : Nat) : Nat :=
  match recipient, withinFiveYears with
  | .donor, true => 5 * donationAmount
  | .donor, false | .closeRelativeOrSpousesParent, true => donationAmount
  | _, _ => 0

theorem donorWithinFiveYearsAllowance (amount : Nat) :
    bloodFeeAllowance .donor true amount = 5 * amount := rfl

example : bloodFeeAllowance .closeRelativeOrSpousesParent true 2 = 2 := by decide
example : bloodFeeAllowance .closeRelativeOrSpousesParent false 2 = 0 := by decide

/- 原文
第四十条　本条例施行前在本市无偿献血的公民，本人需要医疗临床用血的，按照本条例的规定减免相关费用。
-/

/- 施行前的无偿献血。施行前在本市无偿献血的公民本人需要临床用血时，依据本条例减免费用。 -/
def priorDonationFeeRule (priorToStart localVoluntaryDonation donorNeedsClinicalBlood : Bool) : Bool :=
  priorToStart && localVoluntaryDonation && donorNeedsClinicalBlood

theorem priorDonationFeeRuleApplies : priorDonationFeeRule true true true = true := by decide

example : priorDonationFeeRule true true true = true := by decide
example : priorDonationFeeRule true false true = false := by decide

end LocalLaw.«上海市».«本级».«上海市献血条例»
