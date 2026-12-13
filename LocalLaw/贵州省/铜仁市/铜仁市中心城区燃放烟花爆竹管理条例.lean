import Std

/- 《铜仁市中心城区燃放烟花爆竹管理条例》
铜仁市人民代表大会常务委员会 · 索引公布日 2019-12-04，施行日 2020-01-10
https://flk.npc.gov.cn/detail?id=ff808081720827070172177d1980069d
-/

namespace LocalLaw.«贵州省».«铜仁市».«铜仁市中心城区燃放烟花爆竹管理条例»

/- 原文
第一条　为了加强中心城区燃放烟花爆竹管理，防治环境污染，保障公共安全和人身、财产安全，根据有关法律、法规的规定，结合实际，制定本条例。
-/

/- 立法目的。列明中心城区燃放管理、环境污染防治、公共安全、人身安全和财产安全 -/
inductive PollutionPreventionIsPurposeItem where
  | strengthenUrbanDischargeManagement | preventEnvironmentalPollution | protectPublicSafety | protectPersonalSafety | protectProperty | expandSales
  deriving DecidableEq

def pollutionPreventionIsPurposeListed (item : PollutionPreventionIsPurposeItem) : Prop :=
  item ∈ ([.strengthenUrbanDischargeManagement, .preventEnvironmentalPollution, .protectPublicSafety, .protectPersonalSafety, .protectProperty] : List PollutionPreventionIsPurposeItem)

theorem pollutionPreventionIsPurpose : pollutionPreventionIsPurposeListed .preventEnvironmentalPollution ∧ ¬ pollutionPreventionIsPurposeListed .expandSales := by
  unfold pollutionPreventionIsPurposeListed
  decide

example : pollutionPreventionIsPurposeListed .preventEnvironmentalPollution := by unfold pollutionPreventionIsPurposeListed; decide
example : ¬ pollutionPreventionIsPurposeListed .expandSales := by unfold pollutionPreventionIsPurposeListed; decide

/- 原文
第三条　中心城区燃放烟花爆竹管理应当坚持综合治理、属地管理、禁限结合、安全环保的原则。
-/

/- 管理原则。并列规定综合治理、属地管理、禁限结合和安全环保 -/
inductive TerritorialManagementIsPrincipleItem where
  | comprehensiveGovernance | territorialManagement | combineProhibitionsAndRestrictions | safetyAndEnvironmentalProtection | salesGrowth
  deriving DecidableEq

def territorialManagementIsPrincipleListed (item : TerritorialManagementIsPrincipleItem) : Prop :=
  item ∈ ([.comprehensiveGovernance, .territorialManagement, .combineProhibitionsAndRestrictions, .safetyAndEnvironmentalProtection] : List TerritorialManagementIsPrincipleItem)

theorem territorialManagementIsPrinciple : territorialManagementIsPrincipleListed .territorialManagement ∧ ¬ territorialManagementIsPrincipleListed .salesGrowth := by
  unfold territorialManagementIsPrincipleListed
  decide

example : territorialManagementIsPrincipleListed .territorialManagement := by unfold territorialManagementIsPrincipleListed; decide
example : ¬ territorialManagementIsPrincipleListed .salesGrowth := by unfold territorialManagementIsPrincipleListed; decide

/- 原文
第四条　中心城区的下列场所禁止燃放烟花爆竹:
（一）国家机关、科研机构、重要军事设施保护区等；
（二）文物保护单位；
（三）易燃易爆物品生产、储存和销售场所；
（四）学校、医疗机构、养老机构、商贸集市、旅游景区、娱乐场所等人员密集场所；
（五）机场、车站、码头、隧道等交通设施以及铁路线路安全保护区；
（六）停车场、地下通道、人防设施、人行天桥、城市桥梁、地下管网等市政设施；
（七）燃油、燃气、输变电等能源供应设施安全保护区；
（八）法律、法规规定的其他场所。
-/

/- 禁止场所。中心城区中第四条所列或法律法规规定的其他场所实行禁放 -/
def dischargeProhibitedAtSite (centralUrbanArea listedSite otherStatutorySite : Bool) : Bool :=
  centralUrbanArea && (listedSite || otherStatutorySite)

theorem otherStatutorySiteIsProhibited (listed : Bool) : dischargeProhibitedAtSite true listed true = true := by cases listed <;> rfl

example : dischargeProhibitedAtSite true false true = true := by decide
example : dischargeProhibitedAtSite true false false = false := by decide

/- 原文
第五条　在中心城区内，除本条例第四条规定禁止燃放烟花爆竹的场所外，下列区域限制燃放烟花爆竹：
（一）碧江区：市中街道；环北街道清水社区、两板桥社区、板桥社区、北门社区、北关社区、响塘龙社区、桂花塘社区、桐梓巷社区；灯塔街道灯塔社区、龙田社区、滨江社区、矮屯社区、白岩溪社区、打角冲社区、正光社区；锦江街道梵净山社区、铜江社区、熊家屯社区；滑石乡三寨村、芭蕉村;河西街道双江社区，文笔峰社区，大江坪社区，广场社区，花果山社区，凉水井社区，新华社区湾头组、凉水井组、杨家湾组、大土湾组、桐木坪组、长岩坡组、韩新区组、浅滩组、枫木坪一组和二组、坝地岗一组和二组、韩家坪一组和二组；川硐街道坞坭社区，川硐社区大坳组、木秀坪组、格落坡组、姚家庄组、新寨组、洋麻塘组、龙凤场组、街上组、云盘组、广场组、堰边组、坝关组、蛤蟆口组及凉湾村；
（二）万山区：仁山街道仁山社区、唐家寨社区、贵苑社区、木杉河社区；谢桥街道谢桥社区、冲广坪社区、城南驿社区；丹都街道河坪社区、楚溪社区、旺家社区、龙生社区、龙都社区、丹苑社区;
（三）铜仁高新区：工业园区。
除前款确定的区域外，市人民政府可以根据实际，确定并公布限制燃放烟花爆竹的区域。
-/

/- 限放区域及增列。中心城区禁放场所排除适用限放规则，区域由条文直接列明或由市政府另行确定并公布 -/
def restrictedZone (inCenter prohibited listed cityDesignated cityPublished : Bool) : Bool :=
  inCenter && !prohibited && (listed || (cityDesignated && cityPublished))

theorem prohibitedSiteExcludedFromRestrictedZone (listed designated published : Bool) : restrictedZone true true listed designated published = false := by rfl

example : restrictedZone true false false true true = true := by decide
example : restrictedZone true false false true false = false := by decide

/- 原文
第六条　在中心城区限制燃放烟花爆竹区域内，允许燃放烟花爆竹的时间为农历除夕12时至正月初一24时、正月十五12时至次日凌晨1时；除上述时间外，其他时间禁止燃放烟花爆竹。
-/

/- 限制区域内的允许时段。区分农历除夕、正月初一、正月十五及其翌日，按每日本地分钟检验条文所列时段 -/
inductive FestivalDay where
  | eve | first | fifteenth | sixteenth | other

def permittedMinute (day : FestivalDay) (minute : Nat) : Prop :=
  minute < 1440 ∧
    match day with
    | .eve | .fifteenth => 720 ≤ minute
    | .first => True
    | .sixteenth => minute < 60
    | .other => False

theorem eveNoonStartsWindow :
    permittedMinute .eve 720 ∧ ¬ permittedMinute .eve 719 := by
  unfold permittedMinute
  decide

example : permittedMinute .first 1439 := by unfold permittedMinute; decide
example : ¬ permittedMinute .sixteenth 60 := by unfold permittedMinute; decide

/- 原文
第九条　广播、电视、报刊、网络媒体等应当做好燃放烟花爆竹管理的公益宣传，引导公众自觉遵守燃放烟花爆竹管理的有关规定。
-/

/- 公益宣传职责。媒体公益宣传与引导公众自觉守规 -/
inductive ComplianceGuidanceIsMediaDutyItem where
  | publicInterestPromotion | encouragePublicCompliance | issuePermits
  deriving DecidableEq

def complianceGuidanceIsMediaDutyListed (item : ComplianceGuidanceIsMediaDutyItem) : Prop :=
  item ∈ ([.publicInterestPromotion, .encouragePublicCompliance] : List ComplianceGuidanceIsMediaDutyItem)

theorem complianceGuidanceIsMediaDuty : complianceGuidanceIsMediaDutyListed .encouragePublicCompliance ∧ ¬ complianceGuidanceIsMediaDutyListed .issuePermits := by
  unfold complianceGuidanceIsMediaDutyListed
  decide

example : complianceGuidanceIsMediaDutyListed .encouragePublicCompliance := by unfold complianceGuidanceIsMediaDutyListed; decide
example : ¬ complianceGuidanceIsMediaDutyListed .issuePermits := by unfold complianceGuidanceIsMediaDutyListed; decide

/- 原文
第十四条　物业服务企业、酒店、宾馆等经营管理者，应当向服务对象告知燃放烟花爆竹管理的有关规定，对经营管理范围内的违法燃放行为予以劝阻；经劝阻无效的，及时向公安机关报告。
-/

/- 经营管理者报告。经营管理范围内违法燃放经劝阻无效，应及时向公安机关报告 -/
def reportToPublicSecurityRequired (inManagedArea illegalDischarge discouragementFailed : Bool) : Bool :=
  inManagedArea && illegalDischarge && discouragementFailed

theorem successfulDiscouragementDoesNotTriggerReport (inArea illegal : Bool) : reportToPublicSecurityRequired inArea illegal false = false := by cases inArea <;> cases illegal <;> rfl

example : reportToPublicSecurityRequired true true true = true := by decide
example : reportToPublicSecurityRequired true true false = false := by decide

/- 原文
第十五条　重大公共节庆活动需要举办焰火晚会或者其他大型焰火燃放活动的，主办单位应当按照规定向公安机关申请，依法取得燃放许可后，在指定的时间和地点燃放。
-/

/- 重大公共节庆燃放许可。主办单位须向公安机关申请，依法取得许可后在指定时间、地点燃放 -/
def festivalDischargeRequirementsMet (appliedToPublicSecurity lawfullyLicensed designatedTime designatedVenue : Bool) : Bool :=
  appliedToPublicSecurity && lawfullyLicensed && designatedTime && designatedVenue

theorem specifiedVenueRemainsRequired : festivalDischargeRequirementsMet true true true false = false := by rfl

example : festivalDischargeRequirementsMet true true true true = true := by decide
example : festivalDischargeRequirementsMet true true false true = false := by decide

/- 原文
第十七条　烟花爆竹销售者应当在销售场所的醒目位置张贴烟花爆竹管理的有关规定，并遵照执行。
确因公共安全管理需要，对烟花爆竹购买者实行实名登记的，销售者应当如实记录销售信息；购买者不能提供相关身份信息的，销售者不得售予。
-/

/- 实名登记情形下的拒售。公共安全管理确需实名登记而购买者不能提供相关身份信息的，销售者不得售予 -/
def saleBarredForMissingIdentification (realNameRegistrationRequired identificationSupplied : Bool) : Bool :=
  realNameRegistrationRequired && !identificationSupplied

theorem identificationAvoidsThisSalesBan (required : Bool) : saleBarredForMissingIdentification required true = false := by cases required <;> rfl

example : saleBarredForMissingIdentification true false = true := by decide
example : saleBarredForMissingIdentification false false = false := by decide

/- 原文
第二十四条　国家机关及公职人员违反本条例规定，在烟花爆竹管理工作中不履行职责或者不正确履行职责，造成不良影响，情节较轻的，责令改正，并给予通报批评；情节较重或者滥用职权、玩忽职守、徇私舞弊尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 较轻失职的责任。在管理工作中不履行或不正确履职，造成不良影响且情节较轻的，责令改正并通报批评 -/
def correctionAndCriticismRequired (failedOrImproperPerformance adverseEffect relativelyMinor : Bool) : Bool :=
  failedOrImproperPerformance && adverseEffect && relativelyMinor

theorem adverseEffectRequiredForMinorBreachResponse (failure minor : Bool) : correctionAndCriticismRequired failure false minor = false := by cases failure <;> rfl

example : correctionAndCriticismRequired true true true = true := by decide
example : correctionAndCriticismRequired true false true = false := by decide

end LocalLaw.«贵州省».«铜仁市».«铜仁市中心城区燃放烟花爆竹管理条例»
