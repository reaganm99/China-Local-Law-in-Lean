import Std

/- 《淮南市拥军优属条例》
淮南市人民代表大会常务委员会 · 施行日 2014-01-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市拥军优属条例»

/- 原文
第一条　为了做好拥军优属工作，增进军政军民团结，维护优抚对象的合法权益，根据《中华人民共和国国防法》、《中华人民共和国兵役法》、《军人抚恤优待条例》、《烈士褒扬条例》和《退役士兵安置条例》等有关法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。维护优抚对象合法权益与增进军政军民团结均为明示目的。 -/
def statedSupportPurpose (protectRights strengthenUnity : Bool) : Bool :=
  protectRights || strengthenUnity

theorem statedSupportPurposeRule : statedSupportPurpose true false = true := rfl

example : statedSupportPurpose false true = true := by decide
example : statedSupportPurpose false false = false := by decide

/- 原文
第五条　春节和建军节期间，各级人民政府应当广泛开展拥军优属活动，不断增强全民国防观念，培育拥军优属的良好社会风尚。
-/

/- 政府活动时点。春节或建军节期间，各级政府应广泛开展拥军优属活动。 -/
def organizeSupportEvents (springFestival armyDay : Bool) : Bool :=
  springFestival || armyDay

theorem organizeSupportEventsRule : organizeSupportEvents false true = true := rfl

example : organizeSupportEvents true false = true := by decide
example : organizeSupportEvents false false = false := by decide

/- 原文
第九条　对部队作战、战备、训练、营房建设等所需用地，国土资源等有关部门应当按照规定及时办理审批手续、减免有关费用。
-/

/- 用地审批程序。符合所需用地条件时由相关部门按规定及时审批。 -/
def timelyLandApproval (requiredLand meetsRules : Bool) : Bool :=
  requiredLand && meetsRules

theorem timelyLandApprovalRule : ∀ b, timelyLandApproval false b = false := by intro b; rfl

example : timelyLandApproval true true = true := by decide
example : timelyLandApproval true false = false := by decide

/- 原文
第十一条　军用车辆在各公共场所停车场（点）停车，在收费公路、桥梁、渡口、隧道通行，除国家法律、法规规定外，免收停车费、通行费。
-/

/- 停车和通行费。军用车辆在列明的停车或通行场所适用费用免收规则，国家法律法规有规定的除外。 -/
def vehicleFeeExempt (militaryVehicle listedSite nationalException : Bool) : Bool :=
  militaryVehicle && listedSite && !nationalException

theorem vehicleFeeExemptRule : vehicleFeeExempt true true true = false := rfl

example : vehicleFeeExempt true true false = true := by decide
example : vehicleFeeExempt true true true = false := by decide

/- 原文
第十三条　家居农村的烈士遗属、因公牺牲军人遗属、病故军人遗属、在乡复员军人、残疾军人、带病回乡退伍军人按照有关规定标准享受优待金。
-/

/- 农村优待金。农村居住的列明对象依规定标准享受优待金。 -/
def ruralAllowance (ruralHome listedBeneficiary : Bool) : Bool :=
  ruralHome && listedBeneficiary

theorem ruralAllowanceRule : ∀ b, ruralAllowance false b = false := by intro b; rfl

example : ruralAllowance true true = true := by decide
example : ruralAllowance false true = false := by decide

/- 原文
第十四条　现役军人、残疾军人持证免费乘坐市内公共汽车,持证免费游览参观经营性的公园、景点、纪念馆、博物馆、艺术馆等。
-/

/- 持证免费使用。现役军人或残疾军人持证可免费乘坐市内公共汽车或参观列明经营性场所。 -/
def freeCertifiedAccess (activeDuty disabledVeteran certified listedService : Bool) : Bool :=
  (activeDuty || disabledVeteran) && certified && listedService

theorem freeCertifiedAccessRule : freeCertifiedAccess false true true true = true := rfl

example : freeCertifiedAccess true false true true = true := by decide
example : freeCertifiedAccess true false false true = false := by decide

/- 原文
第十五条　火车站和公路长途客运站应当设立现役军人、残疾军人售票窗口和候车室（区），或者设置标志，实行优先购票、优先乘车；对残疾军人，凭证按照规定减价售票。
-/

/- 客运站减价售票。在列明车站，对持证残疾军人按规定减价售票。 -/
def stationFareReduction (listedStation disabledVeteran certified : Bool) : Bool :=
  listedStation && disabledVeteran && certified

theorem stationFareReductionRule : stationFareReduction true true false = false := rfl

example : stationFareReduction true true true = true := by decide
example : stationFareReduction true true false = false := by decide

/- 原文
第十七条　烈士、因公牺牲军人、病故军人遗属中的孤老、孤儿，残疾军人、复员军人中的孤老，由当地光荣院、福利院供养。
-/

/- 供养对象范围。列明遗属中的孤老、孤儿及列明军人中的孤老由当地光荣院、福利院供养。 -/
def institutionalSupport (listedSurvivor listedVeteran isolatedElder orphan : Bool) : Bool :=
  (listedSurvivor && (isolatedElder || orphan)) || (listedVeteran && isolatedElder)

theorem institutionalSupportRule : institutionalSupport false true true false = true := rfl

example : institutionalSupport true false false true = true := by decide
example : institutionalSupport false true false true = false := by decide

/- 原文
第二十三条　退出现役的一级至六级残疾军人在参加城镇职工基本医疗保险的基础上享受医疗补助，其医疗费用按照国家、省、市的有关规定予以保障。
退出现役的七级至十级残疾军人旧伤复发的医疗费用，已经参加工伤保险的，由工伤保险基金支付。未参加工伤保险的，有工作单位的由工作单位解决；没有工作单位或者所在单位无力解决的，由其户籍所在地的县、区民政部门从优抚对象医疗补助资金中解决。旧伤复发以外的医疗费用，由县、区民政部门按照规定给予补助。
-/

/- 工伤保险基金支付。退役七至十级残疾军人旧伤复发且参加工伤保险的，费用由基金支付。 -/
def injuryFundPayer (retired : Bool) (grade : Nat) (oldInjury insured : Bool) : Bool :=
  retired && decide (7 ≤ grade ∧ grade ≤ 10) && oldInjury && insured

theorem injuryFundPayerRule : injuryFundPayer true 7 true true = true := by decide

example : injuryFundPayer true 10 true true = true := by decide
example : injuryFundPayer true 6 true true = false := by decide

/- 原文
第二十四条　退出现役的七级至十级残疾军人、享受抚恤金或者定期定量生活补助的优抚对象，在城镇就业的，参加城镇职工基本医疗保险，按照规定缴费，所在单位确有困难的，户籍所在地的县、区人民政府应当通过多种渠道筹资帮助其参加城镇职工基本医疗保险；不属于城镇职工基本医疗保险范围的，按照有关规定参加城镇居民基本医疗保险或者新型农村合作医疗，参保资金由优抚对象户籍所在地的县、区民政部门通过城乡医疗救助资金等帮助解决。
前款对象参加城镇职工基本医疗保险、城镇居民基本医疗保险或者新型农村合作医疗，医疗费用中个人负担部分较重的，按照省、市有关规定享受城乡医疗救助和医疗补助。
-/

/- 参保筹资职责。列明优抚对象在城镇就业且单位确有困难时，户籍地县区政府筹资协助参加职工医保。 -/
def countyEnrollmentHelp (listedBeneficiary urbanEmployment employerDifficulty : Bool) : Bool :=
  listedBeneficiary && urbanEmployment && employerDifficulty

theorem countyEnrollmentHelpRule : countyEnrollmentHelp true true false = false := rfl

example : countyEnrollmentHelp true true true = true := by decide
example : countyEnrollmentHelp true false true = false := by decide

/- 原文
第二十五条　优抚对象持《淮南市重点优抚对象医疗证》在定点医疗机构优先就医，并按照市有关规定享受减免医疗费用的待遇。
-/

/- 定点机构费用优待。优抚对象在定点机构持规定证件，按市有关规定享受费用减免。 -/
def designatedFeeBenefit (beneficiary designatedProvider holdsCertificate : Bool) : Bool :=
  beneficiary && designatedProvider && holdsCertificate

theorem designatedFeeBenefitRule : designatedFeeBenefit true true false = false := rfl

example : designatedFeeBenefit true true true = true := by decide
example : designatedFeeBenefit true false true = false := by decide

/- 原文
第二十七条　市人民政府成立部队离退休干部接收和退役士兵安置领导小组，领导小组办公室具体负责办理接收和安置工作。发展改革、人力资源和社会保障、公安、财政、教育等部门应当协助做好接收和安置工作。
接收安置退役士兵所需经费，列入财政预算。
-/

/- 预算列支。接收安置退役士兵所需经费列入财政预算。 -/
def placementExpenseBudget (placementExpense necessary : Bool) : Bool :=
  placementExpense && necessary

theorem placementExpenseBudgetRule : ∀ b, placementExpenseBudget false b = false := by intro b; rfl

example : placementExpenseBudget true true = true := by decide
example : placementExpenseBudget true false = false := by decide

/- 原文
第二十九条　建立以扶持就业为主，发给退役金后自主就业、政府安排工作、国家供养、退休以及继续完成学业等多种方式相结合、城乡一体化的退役士兵安置制度。完善创业就业、社会保险、职业技能培训、教育等优惠政策，促进退役士兵自主创业和参与劳动力市场竞争就业。
-/

/- 安置制度方式。发给退役金后自主就业和政府安排工作均属安置方式。 -/
def enumeratedPlacement (selfEmploymentAfterPayment governmentPlacement : Bool) : Bool :=
  selfEmploymentAfterPayment || governmentPlacement

theorem enumeratedPlacementRule : enumeratedPlacement false true = true := rfl

example : enumeratedPlacement true false = true := by decide
example : enumeratedPlacement false false = false := by decide

/- 原文
第三十一条　市部队离退休干部接收和退役士兵安置领导小组办公室负责对退役士兵进行职业教育和技能培训，提高退役士兵文化知识水平和技能素质，促进退役士兵通过市场化方式实现就业。
-/

/- 职业教育及技能培训职责。市有关领导小组办公室负责对退役士兵提供职业教育和技能培训。 -/
def officeTrainingDuty (retiredSoldier vocationalEducation skillsTraining : Bool) : Bool :=
  retiredSoldier && (vocationalEducation || skillsTraining)

theorem officeTrainingDutyRule : officeTrainingDuty true true false = true := rfl

example : officeTrainingDuty true false true = true := by decide
example : officeTrainingDuty false true true = false := by decide

/- 原文
第三十四条　现役军人死亡的，县、区民政部门向其家属发放一次性抚恤金；获得荣誉称号或者立功的烈士、因公牺牲军人、病故军人，按照奖励等级，增发一次性抚恤金。
-/

/- 一次性抚恤金发放。现役军人死亡时，县区民政部门向家属发放一次性抚恤金。 -/
def oneTimeFamilyPension (activeDutyDeath familyRecipient : Bool) : Bool :=
  activeDutyDeath && familyRecipient

theorem oneTimeFamilyPensionRule : ∀ b, oneTimeFamilyPension false b = false := by intro b; rfl

example : oneTimeFamilyPension true true = true := by decide
example : oneTimeFamilyPension true false = false := by decide

/- 原文
第三十八条　违反本条例第二十六条第二款规定，拖欠、截留、挪用优抚经费，侵犯部队、军人和优抚对象合法权益的，由有关部门依法追究责任；造成损失的，依法责令赔偿。
-/

/- 损失赔偿。违反所引规定侵害合法权益并造成损失的，依法责令赔偿。 -/
def compensationOrder (coveredViolation rightsInfringed loss : Bool) : Bool :=
  coveredViolation && rightsInfringed && loss

theorem compensationOrderRule : compensationOrder false true true = false := rfl

example : compensationOrder true true true = true := by decide
example : compensationOrder true true false = false := by decide

/- 原文
第三十九条　违反本条例第三十三条规定，拒绝接收安置退出现役的军人，未依法与退役士兵签订劳动合同或者聘用合同，与残疾退役士兵解除劳动关系或者人事关系的，由市、县、区民政部门责令限期改正；逾期不改正的，对国家机关、社会团体、事业单位主要负责人和直接责任人员依法给予处分，对企业按照涉及退役士兵人数乘以上年度城镇职工平均工资十倍的金额处以罚款，并对接收单位及其主要负责人予以通报批评。
-/

/- 接收单位企业罚款。相应违法接收单位属企业且逾期未改正时，罚款为人数、上年城镇职工平均工资与十的乘积。 -/
def enterprisePlacementFine (amount affected averageWage : Nat) (enterprise overdue : Bool) : Bool :=
  decide (amount = affected * averageWage * 10) && enterprise && overdue

theorem enterprisePlacementFineRule : enterprisePlacementFine 100 1 10 true false = false := by decide

example : enterprisePlacementFine 200 2 10 true true = true := by decide
example : enterprisePlacementFine 20 2 10 true true = false := by decide

/- 原文
第四十条　本条例所称优抚对象，是指中国人民解放军和中国人民武装警察部队的现役军人、退出现役的残疾军人、复员军人、退伍军人、烈士遗属、因公牺牲军人遗属、病故军人遗属、现役军人家属。
本条例所称家属、遗属，是指现役军人、烈士、因公牺牲军人、病故军人的父母、配偶、子女，依靠军人生活的十八周岁以下的弟妹，以及军人自幼曾依靠其抚养长大现在又必须依靠军人生活的其他亲属。
-/

/- 未成年弟妹。依靠军人生活且未满十八周岁的弟妹属于所称家属、遗属。 -/
def dependentYoungerSibling (dependent youngerSibling : Bool) (age : Nat) : Bool :=
  dependent && youngerSibling && decide (age < 18)

theorem dependentYoungerSiblingRule : dependentYoungerSibling false true 17 = false := rfl

example : dependentYoungerSibling true true 17 = true := by decide
example : dependentYoungerSibling true true 18 = false := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市拥军优属条例»
