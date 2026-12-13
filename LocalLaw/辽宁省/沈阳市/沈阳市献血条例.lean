import Std

/- 《沈阳市献血条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2024-12-12，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市献血条例»

/- 原文
第一条　为了保证医疗临床用血的需要和安全，保障献血者和用血者的身体健康，弘扬社会主义核心价值观，根据《中华人民共和国献血法》《辽宁省实施〈中华人民共和国献血法〉办法》等法律、法规的规定，结合本市实际，制定本条例。
-/

/- 制定依据。记录条文明列的两项制定依据。 -/
def namedBasesPresent (bloodDonationLaw provincialImplementationMeasures : Bool) : Bool :=
  bloodDonationLaw && provincialImplementationMeasures

theorem NamedBasesPresent : namedBasesPresent true true = true := by decide

example : namedBasesPresent true true = true := by decide
example : namedBasesPresent true false = false := by decide

/- 原文
第二条　本市行政区域内的献血、采血、供血、医疗临床用血及其相关监督管理活动，适用本条例。
-/

/- 属地监督管理。本市行政区域内相关监督管理活动纳入适用范围。 -/
def localSupervisionCovered (insideCity relatedSupervision : Bool) : Bool :=
  insideCity && relatedSupervision

theorem LocalSupervisionCovered : localSupervisionCovered true true = true := by decide

example : localSupervisionCovered true true = true := by decide
example : localSupervisionCovered false true = false := by decide

/- 原文
第六条　沈阳中心血站（以下简称血站）是采集、提供临床用血的机构，是不以营利为目的的公益性组织，负责本市行政区域内献血者的招募、血液的采集与制备、临床用血供应、医疗用血的业务指导以及血液储存的质量控制等工作。
-/

/- 机构属性与行政区域。中心血站在本市行政区域内招募献血者，作为非营利公益组织。 -/
def centerRecruitmentRemit (centralStation nonprofitPublicInterest insideCity : Bool) : Bool :=
  centralStation && nonprofitPublicInterest && insideCity

theorem CenterRecruitmentRemit : centerRecruitmentRemit true true true = true := by decide

example : centerRecruitmentRemit true true true = true := by decide
example : centerRecruitmentRemit true true false = false := by decide

/- 原文
第十条　本市将献血工作纳入精神文明建设内容，作为评选文明单位的重要条件。
-/

/- 文明单位评选。将献血工作纳入精神文明建设内容及文明单位评选条件。 -/
def donationRecognitionIncluded (inCivilizationWork inUnitSelection : Bool) : Bool :=
  inCivilizationWork && inUnitSelection

theorem DonationRecognitionIncluded : donationRecognitionIncluded true true = true := by decide

example : donationRecognitionIncluded true true = true := by decide
example : donationRecognitionIncluded true false = false := by decide

/- 原文
第十一条　本市加强与其他城市的献血工作合作，推动信息互联互通，强化在献血宣传动员、血液质量管理、输血医学研究、血液应急保障等方面的协同。
-/

/- 城市间合作。与其他城市开展献血工作合作并推动信息互通。 -/
def intercityInformationCooperation (intercityCooperation informationSharing : Bool) : Bool :=
  intercityCooperation && informationSharing

theorem IntercityInformationCooperation : intercityInformationCooperation true true = true := by decide

example : intercityInformationCooperation true true = true := by decide
example : intercityInformationCooperation true false = false := by decide

/- 原文
第十六条　血站采血前应当对献血者身份进行核对并进行登记。
血站采血前对献血者必须免费进行必要的健康检查并开展健康征询；身体状况不符合献血条件的，血站应当向其说明情况，不得采集血液。
-/

/- 献血者身份登记。对献血者须提前核对身份并登记。 -/
def donorIdentityRecorded (verified registered completedBeforeCollection : Bool) : Bool :=
  verified && registered && completedBeforeCollection

theorem DonorIdentityRecorded : donorIdentityRecorded true true true = true := by decide

example : donorIdentityRecorded true true true = true := by decide
example : donorIdentityRecorded true true false = false := by decide

/- 原文
第二十条　血站应当根据血液库存情况，结合采血量和临床用血需求量等因素，预测血液库存供应风险，并及时向市卫生健康主管部门报告。
-/

/- 风险报告。血站应当及时向市卫生健康主管部门报告供应风险。 -/
def supplyRiskReportProper (timely toMunicipalHealthDepartment : Bool) : Bool :=
  timely && toMunicipalHealthDepartment

theorem SupplyRiskReportProper : supplyRiskReportProper true true = true := by decide

example : supplyRiskReportProper true true = true := by decide
example : supplyRiskReportProper true false = false := by decide

/- 原文
第二十六条　献血者和造血干细胞捐献者用血享受下列待遇：
（一）献血者自献血之日起五年内无偿使用血液，五年后无偿使用献血量等量的血液；
（二）累计献血八百毫升以上的献血者，终生无偿使用血液；
（三）单采血小板的献血者，终生无偿使用血液；
（四）造血干细胞捐献者，终生无偿使用血液。
-/

/- 献血者费用待遇。累计献血达到条文明示门槛的献血者享受终生无偿用血待遇。 -/
def lifetimeFeeBenefitByVolume (totalDonatedMl : Nat) : Bool :=
  800 ≤ totalDonatedMl

theorem LifetimeFeeBenefitByVolume : lifetimeFeeBenefitByVolume 800 = true := by decide

example : lifetimeFeeBenefitByVolume 800 = true := by decide
example : lifetimeFeeBenefitByVolume 799 = false := by decide

/- 原文
第二十七条　献血者的配偶和直系亲属，自献血之日起三个月后五年内无偿使用献血量等量的血液，如超出其献血用血，只收取用于血液采集、储存、分离、检验等费用。
造血干细胞捐献者的配偶、父母、子女，终生无偿使用合计不超过八百毫升的血液。
-/

/- 造血干细胞捐献者亲属费用待遇。配偶、父母、子女享受终生合计八百毫升以内的无偿待遇。 -/
def relativeFeeBenefitWithinLimit (eligibleRelative : Bool) (familyTotalMl : Nat) : Bool :=
  eligibleRelative && decide (familyTotalMl ≤ 800)

theorem RelativeFeeBenefitWithinLimit : relativeFeeBenefitWithinLimit true 800 = true := by decide

example : relativeFeeBenefitWithinLimit true 800 = true := by decide
example : relativeFeeBenefitWithinLimit true 801 = false := by decide

/- 原文
第二十八条　本市对献血者和造血干细胞捐献者给予以下优待：
（一）献血达二十次以上的献血者，免费游览市和区、县（市）人民政府定价管理的公园、景区；
（二）献血达三十次以上的献血者，除享受前项优待外，免交市和区、县（市）人民政府举办的医疗机构普通门诊挂号费；
（三）献血达四十次以上的献血者，除享受前两项优待外，免费乘坐市内线路的公共汽车和城市轨道交通工具；
（四）荣获国家无偿献血奉献奖终身荣誉奖的献血者、造血干细胞捐献者，除享受前三项优待外，给予指定项目免费体检。
捐献全血每二百毫升或者单采血小板每一个治疗单位，按无偿献血一次计算。
-/

/- 市内公共交通优待。一般献血次数达到四十次时取得免费乘坐市内公交及城市轨道交通工具的资格。 -/
def localTransitBenefitByCount (donationCount : Nat) : Bool :=
  40 ≤ donationCount

theorem LocalTransitBenefitByCount : localTransitBenefitByCount 40 = true := by decide

example : localTransitBenefitByCount 40 = true := by decide
example : localTransitBenefitByCount 39 = false := by decide

/- 原文
第二十九条　除临床急救用血外，同等条件下医疗机构应当优先保障献血者及其配偶、直系亲属临床用血。
-/

/- 临床用血优先资格。非急救且同等条件下优先保障献血者及其配偶、直系亲属。 -/
def donorFamilyPriorityApplies (eligiblePerson equalConditions emergency : Bool) : Bool :=
  eligiblePerson && equalConditions && !emergency

theorem DonorFamilyPriorityApplies : donorFamilyPriorityApplies true true false = true := by decide

example : donorFamilyPriorityApplies true true false = true := by decide
example : donorFamilyPriorityApplies true true true = false := by decide

/- 原文
第三十条　献血者及其配偶、直系亲属的临床用血费用，凭有效身份证明、无偿献血证书、用血收费凭据和相关证明材料，由医疗机构通过用血费用减免平台直接核销。医疗机构暂不具备直接核销条件的，到血站进行核销。
-/

/- 费用核销途径。证件和凭据齐备且医疗机构具备直接核销条件时，通过平台核销。 -/
def directFeeSettlementAvailable (identity donationCertificate paymentReceipt supportingMaterials institutionCanSettle : Bool) : Bool :=
  identity && donationCertificate && paymentReceipt && supportingMaterials && institutionCanSettle

theorem DirectFeeSettlementAvailable : directFeeSettlementAvailable true true true true true = true := by decide

example : directFeeSettlementAvailable true true true true true = true := by decide
example : directFeeSettlementAvailable true true true true false = false := by decide

/- 原文
第三十二条　血站违反有关操作规程和制度采集血液，由市卫生健康主管部门责令改正；给献血者健康造成损害的，应当依法赔偿，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
-/

/- 主管部门责令改正。血站违反规定时由市卫生健康主管部门责令改正。 -/
def collectionCorrectionOrderApplies (violation municipalHealthDepartment : Bool) : Bool :=
  violation && municipalHealthDepartment

theorem CollectionCorrectionOrderApplies : collectionCorrectionOrderApplies true true = true := by decide

example : collectionCorrectionOrderApplies true true = true := by decide
example : collectionCorrectionOrderApplies true false = false := by decide

/- 原文
第三十四条　市和区、县（市）卫生健康主管部门及其工作人员在献血、采血、供血、用血监督管理工作中，玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
-/

/- 监督管理失职处分。卫生健康主管部门及工作人员在相关监督中存在所列失职等行为时依法处分。 -/
def supervisoryDisciplineApplies (coveredActor coveredSupervision specifiedMisconduct : Bool) : Bool :=
  coveredActor && coveredSupervision && specifiedMisconduct

theorem SupervisoryDisciplineApplies : supervisoryDisciplineApplies true true true = true := by decide

example : supervisoryDisciplineApplies true true true = true := by decide
example : supervisoryDisciplineApplies true false true = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市献血条例»
