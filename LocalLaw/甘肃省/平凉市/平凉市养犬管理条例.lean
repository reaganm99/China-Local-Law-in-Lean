import Std

/- 《平凉市养犬管理条例》
平凉市人民代表大会常务委员会 · 索引公布日 2022-10-20，施行日 2023-02-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
-/

namespace LocalLaw.«甘肃省».«平凉市».«平凉市养犬管理条例»

/- 原文
第二条　本市行政区域内犬只的饲养、经营以及相关管理活动，适用本条例。
军事机关、公安机关以及动物园、科研机构等单位因特定工作需要饲养犬只的，不适用本条例。
-/

/- 地域范围和特定工作用犬排除。本市养犬活动中的特定工作用犬情形排除适用。 -/
def appliesToDogActivityRule (localActivity specialWorkDog : Bool) : Bool :=
  localActivity && !specialWorkDog

theorem appliesToDogActivity (localActivity : Bool) : appliesToDogActivityRule localActivity true = false := by cases localActivity <;> rfl

example : appliesToDogActivityRule true false = true := by decide
example : appliesToDogActivityRule true true = false := by decide

/- 原文
第十二条　公安机关是养犬管理工作的行政主管部门，履行下列职责:
（一）组织、协调本辖区养犬管理工作；
（二）办理养犬登记和年度审验;
（三）建立养犬管理电子信息系统，提供养犬信息服务；
（四）查处违法养犬行为；
（五）法律法规规定的其他职责。
-/

/- 公安登记及年度审验职责。公安机关办理养犬登记和年度审验。 -/
def completesPoliceProcessingRule (registrationHandled annualReviewHandled : Bool) : Bool :=
  registrationHandled && annualReviewHandled

theorem completesPoliceProcessing (annualReviewHandled : Bool) : completesPoliceProcessingRule false annualReviewHandled = false := by rfl

example : completesPoliceProcessingRule true true = true := by decide
example : completesPoliceProcessingRule false true = false := by decide

/- 原文
第十四条　农业农村或者畜牧兽医部门履行下列职责:
（一）负责犬只狂犬病免疫、检疫和电子标识的植入，建立免疫档案;
（二）建立犬只疫情监测网络，对狂犬病等人畜共患病进行预警;
（三）对犬只养殖、诊疗等活动监督管理;
（四）法律法规规定的其他职责。
-/

/- 农业农村或畜牧兽医部门的监督职责。农业农村或者畜牧兽医部门对养殖与诊疗活动开展监督管理。 -/
def coversSectorOversightRule (breedingOversight practiceOversight : Bool) : Bool :=
  breedingOversight && practiceOversight

theorem coversSectorOversight (practiceOversight : Bool) : coversSectorOversightRule false practiceOversight = false := by rfl

example : coversSectorOversightRule true true = true := by decide
example : coversSectorOversightRule false true = false := by decide

/- 原文
第十六条　卫生健康部门履行下列职责:
（一）负责狂犬病等疾病的预防宣传，狂犬病疫情的监测；
（二）人用狂犬病疫苗的供应、运输、保存、使用和患者的诊治工作；
（三）法律法规规定的其他职责。
3.  犬只免疫与登记
-/

/- 卫生健康部门的公共卫生职责。卫生健康部门开展预防宣传和疫情监测。 -/
def coversPublicHealthDutiesRule (preventionOutreach surveillance : Bool) : Bool :=
  preventionOutreach && surveillance

theorem coversPublicHealthDuties (surveillance : Bool) : coversPublicHealthDutiesRule false surveillance = false := by rfl

example : coversPublicHealthDutiesRule true true = true := by decide
example : coversPublicHealthDutiesRule false true = false := by decide

/- 原文
第十七条　严格管理区实行养犬登记、年度审验和免疫制度;一般管理区实行犬只免疫制度。
-/

/- 严格管理区的登记和审验。严格管理区同时实行登记和年度审验。 -/
def meetsStrictAreaAdministrationRule (registration annualReview : Bool) : Bool :=
  registration && annualReview

theorem meetsStrictAreaAdministration (annualReview : Bool) : meetsStrictAreaAdministrationRule false annualReview = false := by rfl

example : meetsStrictAreaAdministrationRule true true = true := by decide
example : meetsStrictAreaAdministrationRule false true = false := by decide

/- 原文
第十八条　养犬人应当按照法律法规规定对犬只定期接种狂犬病疫苗，并在养犬登记前植入电子标识，取得犬只免疫证明和电子标识植入证明。
犬只的免疫和电子标识植入费用由养犬人自行负担。
-/

/- 费用负担。养犬人自行负担免疫和电子标识植入费用。 -/
def ownerBearsBothCostsRule (immunizationCost identificationCost : Bool) : Bool :=
  immunizationCost && identificationCost

theorem ownerBearsBothCosts (identificationCost : Bool) : ownerBearsBothCostsRule false identificationCost = false := by rfl

example : ownerBearsBothCostsRule true true = true := by decide
example : ownerBearsBothCostsRule false true = false := by decide

/- 原文
第二十三条　养犬人违反本条例规定，一年内被行政处罚累计达三次，或者被没收犬只、注销犬只登记证的，自最后一次行政处罚决定作出之日起两年内不予办理养犬登记。
-/

/- 两年登记限制及其触发条件。以一年内因违反本条例被行政处罚的次数为输入。没收犬只、注销登记证这一分支是否成立由外部核实，限制期从最后一次处罚决定作出之日起算。 -/
def dogRegistrationBar (annualPenalties : Nat) (otherGroundConfirmed : Bool)
    (completedYearsFromLastDecision : Nat) : Bool :=
  decide (completedYearsFromLastDecision < 2) &&
    (decide (3 ≤ annualPenalties) || otherGroundConfirmed)

theorem threePenaltiesBlockRegistration (other : Bool) (years : Nat) (h : years < 2) :
    dogRegistrationBar 3 other years = true := by simp [dogRegistrationBar,h]

example : dogRegistrationBar 2 true 1 = true := by decide
example : dogRegistrationBar 2 false 1 = false := by decide
example : dogRegistrationBar 3 false 2 = false := by decide

/- 原文
第二十九条　养犬人不得有下列行为:
（一）在集体宿舍和合租屋内饲养犬只;
（二）饲养犬只干扰他人正常生活;
（三）放任、驱使犬只恐吓、伤害他人;
（四）组织、参与"斗犬"活动;
（五）遗弃、虐待或者擅自处死犬只;
（六）擅自掩埋或者随意抛弃犬只尸体;
（七）放任犬只在道路上影响交通秩序和安全;
（八）携带禁养犬只进入严格管理区;
（九）伪造、变造、涂改、冒用、转让、买卖养犬管理相关证件;
（十）法律法规禁止的其他行为。
-/

/- 养犬行为禁止中的住处与生活干扰。在集体宿舍或合租屋内养犬及干扰他人正常生活的饲养行为属于禁止项。 -/
def hasSelectedDogKeepingViolationRule (prohibitedSharedResidence disruptsNormalLife : Bool) : Bool :=
  prohibitedSharedResidence || disruptsNormalLife

theorem hasSelectedDogKeepingViolation (disruptsNormalLife : Bool) : hasSelectedDogKeepingViolationRule true disruptsNormalLife = true := by rfl

example : hasSelectedDogKeepingViolationRule false true = true := by decide
example : hasSelectedDogKeepingViolationRule false false = false := by decide

/- 原文
第三十条　携带犬只外出时，在严格管理区应当遵守下列规定:
（一）不得由无民事行为能力人或者限制民事行为能力人单独携带犬只;
（二）用犬绳牵领，小型犬只应当用长度为一点五米以下的犬绳;大中型犬应当用长度为一米以下的犬绳;
（三）在楼道、电梯及其他拥挤场合，应当收紧犬绳、贴身携带犬只、为犬只佩戴嘴套;
（四）主动避让行人;
（五）携带清洁用具，即时清理犬只排泄物;
（六）有效制止犬只持续吠叫、追咬等攻击行人的行为;
（七）单位饲养的犬只应当拴养或者圈养，确因需要离开饲养场所的，应当将犬只装入犬笼;
（八）不得乘坐除出租汽车以外的公共交通工具，乘坐出租汽车的，应当征得驾驶人员同意。
-/

/- 严格管理区外出乘坐公共交通。出租汽车须经驾驶人员同意，其他公共交通工具不得乘坐。 -/
def mayUsePublicTransportRule (taxi consentMissing : Bool) : Bool :=
  taxi && !consentMissing

theorem mayUsePublicTransport (taxi : Bool) : mayUsePublicTransportRule taxi true = false := by cases taxi <;> rfl

example : mayUsePublicTransportRule true false = true := by decide
example : mayUsePublicTransportRule true true = false := by decide

/- 原文
第三十二条　本条例第三十条第八项、第三十一条不适用于携带导盲犬的盲人和携带扶助犬的肢体重残人。
-/

/- 两项规定的辅助犬例外。携带导盲犬的盲人及携带扶助犬的肢体重残人适用例外。 -/
def hasAssistanceDogExceptionRule (blindWithGuideDog severelyDisabledWithAssistanceDog : Bool) : Bool :=
  blindWithGuideDog || severelyDisabledWithAssistanceDog

theorem hasAssistanceDogException (severelyDisabledWithAssistanceDog : Bool) : hasAssistanceDogExceptionRule true severelyDisabledWithAssistanceDog = true := by rfl

example : hasAssistanceDogExceptionRule false true = true := by decide
example : hasAssistanceDogExceptionRule false false = false := by decide

/- 原文
第三十九条　犬只伤害他人的，养犬人应当在二十四小时内将伤人犬只送至犬只留检所进行传染病检验，并将检验情况报送公安机关载入养犬登记电子档案。
-/

/- 检验情况报送与登记档案。将检验情况报送公安机关并载入电子登记档案。 -/
def completesIncidentRecordRule (reportedToPolice enteredInElectronicFile : Bool) : Bool :=
  reportedToPolice && enteredInElectronicFile

theorem completesIncidentRecord (enteredInElectronicFile : Bool) : completesIncidentRecordRule false enteredInElectronicFile = false := by rfl

example : completesIncidentRecordRule true true = true := by decide
example : completesIncidentRecordRule false true = false := by decide

/- 原文
第四十条　从事犬只经营活动，应当符合国家规定的动物防疫条件和经营条件，依法办理相关许可、登记，并接受市场监督管理和农业农村或者畜牧兽医管理部门的监督检查。
从事犬只诊疗活动，应当依法取得农业农村或者畜牧兽医管理部门发放的动物诊疗许可证，诊疗人员应当具有相应的兽医资格。
犬只救助机构不得从事犬只繁殖、经营活动。
-/

/- 犬只经营手续。犬只经营依法办理相关许可和登记。 -/
def completesBusinessFormalitiesRule (permitObtained registrationCompleted : Bool) : Bool :=
  permitObtained && registrationCompleted

theorem completesBusinessFormalities (registrationCompleted : Bool) : completesBusinessFormalitiesRule false registrationCompleted = false := by rfl

example : completesBusinessFormalitiesRule true true = true := by decide
example : completesBusinessFormalitiesRule false true = false := by decide

/- 原文
第四十三条　县（市、区）人民政府应当按照国家规定的动物防疫条件设置犬只交易市场。
犬只交易应当在犬只交易市场内进行，不得流动交易或者占道交易。
-/

/- 犬只市场交易场所。犬只交易在犬只交易市场内进行，不得流动交易或占道交易。 -/
def meetsDogMarketVenueRuleRule (atDogMarket mobileOrRoadside : Bool) : Bool :=
  atDogMarket && !mobileOrRoadside

theorem meetsDogMarketVenueRule (atDogMarket : Bool) : meetsDogMarketVenueRuleRule atDogMarket true = false := by cases atDogMarket <;> rfl

example : meetsDogMarketVenueRuleRule true false = true := by decide
example : meetsDogMarketVenueRuleRule true true = false := by decide

/- 原文
第四十四条　进入市场交易的犬只，应当具备有效的犬只免疫、检疫合格证明和电子标识植入证明。
未按照规定对适龄犬只进行狂犬病免疫的，禁止交易。
犬只出生不满三个月交易的可以不受本条第一款中有关电子标识植入证明的限制。
-/

/- 证件与未满三月标识例外。交易犬只有有效免疫和检疫证明，未满三个月可免电子标识证明。 -/
def meetsMarketDocumentRequirementsRule (requiredHealthDocuments identificationOrYoungPuppyException : Bool) : Bool :=
  requiredHealthDocuments && identificationOrYoungPuppyException

theorem meetsMarketDocumentRequirements (identificationOrYoungPuppyException : Bool) : meetsMarketDocumentRequirementsRule false identificationOrYoungPuppyException = false := by rfl

example : meetsMarketDocumentRequirementsRule true true = true := by decide
example : meetsMarketDocumentRequirementsRule false true = false := by decide

/- 原文
第四十五条　犬只交易市场应当实行定期休市消毒或者市场区域轮休消毒制度。
-/

/- 交易市场制度选项。交易市场可实行定期休市消毒或市场区域轮休消毒。 -/
def hasMarketSanitationScheduleRule (periodicClosure rotatingZoneClosure : Bool) : Bool :=
  periodicClosure || rotatingZoneClosure

theorem hasMarketSanitationSchedule (rotatingZoneClosure : Bool) : hasMarketSanitationScheduleRule true rotatingZoneClosure = true := by rfl

example : hasMarketSanitationScheduleRule false true = true := by decide
example : hasMarketSanitationScheduleRule false false = false := by decide

/- 原文
第四十六条　养犬人违反本条例第十八条第一款规定，不按期接种狂犬病疫苗、植入电子标识的，由农业农村或者畜牧兽医管理部门依照相关法律法规的规定处理。
-/

/- 违规处理的主管部门。对所列违反第十八条的行为由农业农村或者畜牧兽医部门依法处理。 -/
def triggersSectorHandlingRule (listedViolation competentSectorDepartment : Bool) : Bool :=
  listedViolation && competentSectorDepartment

theorem triggersSectorHandling (competentSectorDepartment : Bool) : triggersSectorHandlingRule false competentSectorDepartment = false := by rfl

example : triggersSectorHandlingRule true true = true := by decide
example : triggersSectorHandlingRule false true = false := by decide

end LocalLaw.«甘肃省».«平凉市».«平凉市养犬管理条例»
