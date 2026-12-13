import Std

/- 《兰州市养犬管理条例》
兰州市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612805195646c1
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市养犬管理条例»

/- 原文
第二条　本市行政区域内犬只的饲养、经营以及相关管理活动，适用本条例。
军事机关、公安机关以及动物园、科研机构等单位因特定工作需要饲养犬只的，按照有关法律、法规的规定执行。
-/

/- 本市犬只饲养、经营、管理以及特定工作饲养的适用规则。本市犬只饲养、经营、管理以及特定工作饲养的适用规则 -/
def ordinaryDogRegulationApplies (inCity coveredActivity specialWorkingDog : Bool) : Bool := inCity && coveredActivity && !specialWorkingDog
theorem ordinaryDogRegulationAppliesExamples : ordinaryDogRegulationApplies true true false = true ∧ ordinaryDogRegulationApplies true true true = false := by decide
example : ordinaryDogRegulationApplies true true false = true := by decide
example : ordinaryDogRegulationApplies true true true = false := by decide

/- 原文
第十五条　卫生计生行政部门负责狂犬病等疾病的预防宣传教育，人患狂犬病等疫情的监测，人用狂犬病等疫苗的供应、运输、保存、使用和患者的诊治工作。
人用狂犬病等免疫点的设置和服务应当方便群众、及时有效。
-/

/- 疾病预防宣传教育列为卫生计生部门职能。疾病预防宣传教育列为卫生计生部门职能 -/
def hasPreventionEducationDuty (healthFamilyPlanningDepartment preventionEducation : Bool) : Bool := healthFamilyPlanningDepartment && preventionEducation
theorem hasPreventionEducationDutyExamples : hasPreventionEducationDuty true true = true ∧ hasPreventionEducationDuty false true = false := by decide
example : hasPreventionEducationDuty true true = true := by decide
example : hasPreventionEducationDuty false true = false := by decide

/- 原文
第十八条　严格管理区实行犬只登记、年审和免疫制度；一般管理区实行免疫制度。
犬只的免疫费用由养犬人自行负担。
-/

/- 严格管理区实行犬只登记及年审。严格管理区实行犬只登记及年审 -/
def requiresRegistrationAndReview (strictZone dogKept : Bool) : Bool := strictZone && dogKept
theorem requiresRegistrationAndReviewExamples : requiresRegistrationAndReview true true = true ∧ requiresRegistrationAndReview false true = false := by decide
example : requiresRegistrationAndReview true true = true := by decide
example : requiresRegistrationAndReview false true = false := by decide

/- 原文
第二十九条　养犬人应当遵守下列规定:
（一）按照本条例规定，按时携带犬只进行免疫、电子标识植入和登记；
（二）不得在集体宿舍和合租屋内饲养犬只；
（三）不得因犬吠影响他人正常生活；
（四）不得放任、驱使犬只恐吓、伤害他人；
（五）不得组织、参与"斗犬"活动；
（六）不得遗弃、虐待或者擅自处死犬只；
（七）不得擅自掩埋或者随意抛弃犬只尸体；
（八）不得放任犬只在道路上乱跑影响交通秩序和安全；
（九）不得携带禁养犬进入严格管理区；
（十）不得伪造、变造、涂改、冒用、转让、买卖养犬管理相关证件；
（十一）法律、法规的有关规定。
-/

/- 集体宿舍和合租屋禁止饲养犬只。集体宿舍和合租屋禁止饲养犬只 -/
def prohibitedDogHousing (keepsDog dormitory sharedRental : Bool) : Bool := keepsDog && (dormitory || sharedRental)
theorem prohibitedDogHousingExamples : prohibitedDogHousing true false true = true ∧ prohibitedDogHousing true false false = false := by decide
example : prohibitedDogHousing true false true = true := by decide
example : prohibitedDogHousing true false false = false := by decide

/- 原文
第三十二条　本条例第三十条第（八）项、第三十一条不适用于携带导盲犬的盲人和携带扶助犬的肢体重残人。
-/

/- 导盲犬随盲人或扶助犬随肢体重残人时适用指定条款例外。导盲犬随盲人或扶助犬随肢体重残人时适用指定条款例外 -/
def hasAssistanceDogException (blind guideDog significantPhysicalDisability assistanceDog : Bool) : Bool := (blind && guideDog) || (significantPhysicalDisability && assistanceDog)
theorem hasAssistanceDogExceptionExamples : hasAssistanceDogException false false true true = true ∧ hasAssistanceDogException true false false true = false := by decide
example : hasAssistanceDogException false false true true = true := by decide
example : hasAssistanceDogException true false false true = false := by decide

/- 原文
第三十四条　养犬人未遵守携带犬只外出规定,致使犬只伤亡的，由养犬人自行承担损失。
-/

/- 未遵守外出规定致犬伤亡时由养犬人自行承担损失。未遵守外出规定致犬伤亡时由养犬人自行承担损失 -/
def ownerBearsOutingLoss (violatedOutingRules causedDogInjuryOrDeath : Bool) : Bool := violatedOutingRules && causedDogInjuryOrDeath
theorem ownerBearsOutingLossExamples : ownerBearsOutingLoss true true = true ∧ ownerBearsOutingLoss false true = false := by decide
example : ownerBearsOutingLoss true true = true := by decide
example : ownerBearsOutingLoss false true = false := by decide

/- 原文
第三十五条　携带外地犬只进入本市养犬严格管理区的，应当携带犬只免疫、检疫证明和养犬登记证书；未办理犬只免疫、检疫证明和养犬登记证书的，应当到本市有关部门办理相关证明。
-/

/- 外地犬进入严格管理区而缺所需证书时须向本市有关部门办理。外地犬进入严格管理区而缺所需证书时须向本市有关部门办理 -/
def mustObtainCityDocuments (nonLocal entersStrictZone immunizationCertificate quarantineCertificate registration : Bool) : Bool := nonLocal && entersStrictZone && !(immunizationCertificate && quarantineCertificate && registration)
theorem mustObtainCityDocumentsExamples : mustObtainCityDocuments true true true false true = true ∧ mustObtainCityDocuments true true true true true = false := by decide
example : mustObtainCityDocuments true true true false true = true := by decide
example : mustObtainCityDocuments true true true true true = false := by decide

/- 原文
第三十九条　犬只死亡的，养犬人或者犬只诊疗机构应当将犬只尸体送往犬只留检所，由犬只留检所对犬只尸体进行无害化处理。
-/

/- 犬只死亡后送交犬只留检所的主体范围。犬只死亡后送交犬只留检所的主体范围 -/
def mustSendToHoldingFacility (dogDied keeper veterinaryFacility : Bool) : Bool := dogDied && (keeper || veterinaryFacility)
theorem mustSendToHoldingFacilityExamples : mustSendToHoldingFacility true false true = true ∧ mustSendToHoldingFacility false true false = false := by decide
example : mustSendToHoldingFacility true false true = true := by decide
example : mustSendToHoldingFacility false true false = false := by decide

/- 原文
第四十条　犬只伤害他人的，养犬人应当在二十四小时内将伤人犬只送到犬只留检所，进行传染病检验，并将检验情况报送公安机关载入犬只登记电子档案。
-/

/- 伤人犬由养犬人在二十四小时内送交犬只留检所。伤人犬由养犬人在二十四小时内送交犬只留检所 -/
def meetsHoldingDeliveryDeadline (injuredPerson deliveredToHoldingFacility : Bool) (elapsedHours : Nat) : Bool := injuredPerson && deliveredToHoldingFacility && decide (elapsedHours ≤ 24)
theorem meetsHoldingDeliveryDeadlineExamples : meetsHoldingDeliveryDeadline true true 24 = true ∧ meetsHoldingDeliveryDeadline true true 25 = false := by decide
example : meetsHoldingDeliveryDeadline true true 24 = true := by decide
example : meetsHoldingDeliveryDeadline true true 25 = false := by decide

/- 原文
第四十一条　从事犬只经营活动的，应当符合国家规定的动物防疫条件和经营条件，依法办理相关许可、登记、证明，并接受工商和畜牧兽医管理部门的监督检查。
从事犬只诊疗活动的，还应当依法取得畜牧兽医部门发放的动物诊疗许可证，诊疗人员应当具有相应的兽医资格。
犬只救助机构不得从事犬只繁殖、经营活动。
-/

/- 犬只救助机构不得从事繁殖和经营。犬只救助机构不得从事繁殖和经营 -/
def prohibitsRescueBusinessActivity (rescueInstitution breeding business : Bool) : Bool := rescueInstitution && (breeding || business)
theorem prohibitsRescueBusinessActivityExamples : prohibitsRescueBusinessActivity true false true = true ∧ prohibitsRescueBusinessActivity true false false = false := by decide
example : prohibitsRescueBusinessActivity true false true = true := by decide
example : prohibitsRescueBusinessActivity true false false = false := by decide

/- 原文
第四十五条　进入市场交易的犬只，应当具备有效的犬只免疫、检疫合格证明和电子标识植入的证明。
未按照规定对适龄犬只进行狂犬病免疫的，禁止用于经营销售。
犬只出生不满三个月交易的可以不受本条第一款中有关电子标识植入证明的限制。
-/

/- 犬只交易中电子标识证明的三个月年龄界限。犬只交易中电子标识证明的三个月年龄界限 -/
def requiresMarketIdentificationProof (marketTransaction : Bool) (ageMonths : Nat) : Bool := marketTransaction && decide (3 ≤ ageMonths)
theorem requiresMarketIdentificationProofExamples : requiresMarketIdentificationProof true 3 = true ∧ requiresMarketIdentificationProof true 2 = false := by decide
example : requiresMarketIdentificationProof true 3 = true := by decide
example : requiresMarketIdentificationProof true 2 = false := by decide

/- 原文
第四十六条　犬只交易市场应当实行定期休市消毒或者市场区域轮休消毒制度。
-/

/- 犬只交易市场可采用定期休市消毒或区域轮休消毒制度。犬只交易市场可采用定期休市消毒或区域轮休消毒制度 -/
def hasRequiredMarketArrangement (market periodicClosure rotatingAreas : Bool) : Bool := market && (periodicClosure || rotatingAreas)
theorem hasRequiredMarketArrangementExamples : hasRequiredMarketArrangement true false true = true ∧ hasRequiredMarketArrangement true false false = false := by decide
example : hasRequiredMarketArrangement true false true = true := by decide
example : hasRequiredMarketArrangement true false false = false := by decide

/- 原文
第五十二条　本条例中的养犬人是指饲养犬只的个人或者单位。
本条例中的犬只电子标识，俗称"电子芯片"，
大小约为半个大米粒，由犬只医疗机构的专业人员用专用器具植入犬只耳后脖颈部位的皮下，一次植入，终身携带，内有只读和可改写的犬只身份编号，用于犬只管理具有安全、科学、方便的功能。该电子标识是养犬管理和服务电子信息系统的组成部分。
本条例中的黄河风情线是指位于黄河城区段两岸，南至南滨河路非机动车道北边缘线，北至北滨河路非机动车道南边缘线，实际已经建成的供市民休闲游览的区域。
-/

/- 养犬人包括实际饲养犬只的个人或单位。养犬人包括实际饲养犬只的个人或单位 -/
def isDogKeeper (keepsDog individual organization : Bool) : Bool := keepsDog && (individual || organization)
theorem isDogKeeperExamples : isDogKeeper true false true = true ∧ isDogKeeper false true false = false := by decide
example : isDogKeeper true false true = true := by decide
example : isDogKeeper false true false = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市养犬管理条例»
