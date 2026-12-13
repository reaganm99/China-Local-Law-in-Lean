import Std

/- 《白山市燃放烟花爆竹管理条例》
白山市人民代表大会常务委员会 · 索引公布日 2022-05-12，施行日 2022-05-12
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b355d76a1156
-/

namespace LocalLaw.«吉林省».«白山市».«白山市燃放烟花爆竹管理条例»

/- 原文
第一条　为了加强燃放烟花爆竹管理，减少大气、噪声和环境卫生等污染，保障公共安全和人身财产安全，根据国务院《烟花爆竹安全管理条例》等法律法规，结合实际，制定本条例。
-/

/- 立法目的。减少污染并保障公共安全。 -/
def servesPublicObjectives (reducesPollution protectsPublicSafety : Bool) : Bool :=
  reducesPollution && protectsPublicSafety
theorem servesPublicObjectivesCheck (protectsPublicSafety : Bool) : servesPublicObjectives false protectsPublicSafety = false := by rfl
example : servesPublicObjectives true true = true := by decide
example : servesPublicObjectives false false = false := by decide

/- 原文
第二条　浑江区、江源区城市中心区内燃放烟花爆竹及其相关管理活动，适用本条例。城市中心区具体范围由市人民政府确定并公布。
各县（市）可以参照本条例的规定执行。
依法应当由公安机关许可举办的焰火晚会、其他大型焰火燃放活动，不受本条例第七条、第八条限制。
-/

/- 中心区范围公布。中心区范围由市人民政府确定并公布。 -/
def completesScopePublication (municipalityDetermined published : Bool) : Bool :=
  municipalityDetermined && published
theorem completesScopePublicationCheck (published : Bool) : completesScopePublication false published = false := by rfl
example : completesScopePublication true true = true := by decide
example : completesScopePublication false false = false := by decide

/- 原文
第三条　燃放烟花爆竹管理，应当坚持禁限结合、安全环保的原则。
-/

/- 管理原则。管理坚持安全环保。 -/
def meetsManagementPrinciple (protectsSafety protectsEnvironment : Bool) : Bool :=
  protectsSafety && protectsEnvironment
theorem meetsManagementPrincipleCheck (protectsEnvironment : Bool) : meetsManagementPrinciple false protectsEnvironment = false := by rfl
example : meetsManagementPrinciple true true = true := by decide
example : meetsManagementPrinciple false false = false := by decide

/- 原文
第五条　国家机关、社会团体、企业事业单位、学校和其他组织，应当开展依法、文明、安全燃放烟花爆竹的宣传教育活动。
广播电视、报刊、网络等信息传播媒体，应当做好燃放烟花爆竹安全管理的宣传教育工作。
-/

/- 宣传教育。组织开展依法和文明燃放宣传教育。 -/
def coversLawfulAndCivilConduct (coversLawfulness coversCivilConduct : Bool) : Bool :=
  coversLawfulness && coversCivilConduct
theorem coversLawfulAndCivilConductCheck (coversCivilConduct : Bool) : coversLawfulAndCivilConduct false coversCivilConduct = false := by rfl
example : coversLawfulAndCivilConduct true true = true := by decide
example : coversLawfulAndCivilConduct false false = false := by decide

/- 原文
第六条　下列区域和地点禁止燃放烟花爆竹：
（一）文物保护单位（点）、历史建筑保护范围；
（二）车站、机场等交通枢纽以及铁路线路安全保护区；
（三）易燃易爆物品生产、经营、储存、运输单位；
（四）输变电设施安全防护区；
（五）医疗机构、幼儿园、学校、养老场所；
（六）商场、市场、影院、广场等人员密集场所；
（七）停车场、城市桥梁、地下空间；
（八）山林、草原等重点防火区；
（九）法律法规规定的其他区域和地点。
-/

/- 文物及历史建筑保护范围。文物保护单位（点）保护范围与历史建筑保护范围均属于禁止燃放地点。 -/
def heritageProhibition (relicSiteRange historicBuildingRange : Bool) : Bool :=
  relicSiteRange || historicBuildingRange
theorem heritageProhibitionCheck (historicBuildingRange : Bool) : heritageProhibition true historicBuildingRange = true := by rfl
example : heritageProhibition true true = true := by decide
example : heritageProhibition false false = false := by decide

/- 原文
第七条　在城市中心区内，除第六条规定禁止燃放烟花爆竹的区域和地点外，其他区域为限制燃放区。
在限制燃放区内，下列时间段可以燃放烟花爆竹，其他时间段不得燃放烟花爆竹：
（一）除夕的八时至正月初一零时三十分；
（二）正月初一至正月初六的八时至二十三时；
（三）正月十五的八时至二十三时。
-/

/- 认定限制燃放区。城市中心区内第六条禁止地点以外的区域为限制燃放区。 -/
def belongsToRestrictedArea (urbanCenter outsideProhibitedSites : Bool) : Bool :=
  urbanCenter && outsideProhibitedSites
theorem belongsToRestrictedAreaCheck (outsideProhibitedSites : Bool) : belongsToRestrictedArea false outsideProhibitedSites = false := by rfl
example : belongsToRestrictedArea true true = true := by decide
example : belongsToRestrictedArea false false = false := by decide

/- 原文
第八条　在限制燃放区内，允许燃放符合《烟花爆竹安全与质量》规定的C级、D级个人燃放类烟花爆竹制品。
-/

/- 产品合规条件。限制区内个人燃放制品须符合所引质量标准和法定类别。 -/
def meetsRestrictedAreaProductCondition (compliesWithStandard eligiblePersonalCategory : Bool) : Bool :=
  compliesWithStandard && eligiblePersonalCategory

theorem failsProductConditionWithoutStandard (eligiblePersonalCategory : Bool) :
    meetsRestrictedAreaProductCondition false eligiblePersonalCategory = false := by rfl

example : meetsRestrictedAreaProductCondition true true = true := by decide
example : meetsRestrictedAreaProductCondition false true = false := by decide

/- 原文
第九条　城市居民委员会、村民委员会、物业服务企业可以依据本条例规定，通过文明公约，约定其管理区域内禁止燃放烟花爆竹的区域、地点，或者C级、D级个人燃放类中需要禁止燃放的烟花爆竹种类。
-/

/- 文明公约地理范围。依据条例以公约约定本管理区域的禁止地点。 -/
def siteCovenantWithinAuthority (inOwnManagementArea consistentWithOrdinance : Bool) : Bool :=
  inOwnManagementArea && consistentWithOrdinance
theorem siteCovenantWithinAuthorityCheck (consistentWithOrdinance : Bool) : siteCovenantWithinAuthority false consistentWithOrdinance = false := by rfl
example : siteCovenantWithinAuthority true true = true := by decide
example : siteCovenantWithinAuthority false false = false := by decide

/- 原文
第十条　六级以上大风、中度以上污染、重污染天气及其预警期间，禁止燃放烟花爆竹。
-/

/- 污染天气。中度以上污染或重污染天气预警期间禁止燃放。 -/
def pollutionProhibition (moderateOrWorse heavyPollutionWarning : Bool) : Bool :=
  moderateOrWorse || heavyPollutionWarning
theorem pollutionProhibitionCheck (heavyPollutionWarning : Bool) : pollutionProhibition true heavyPollutionWarning = true := by rfl
example : pollutionProhibition true true = true := by decide
example : pollutionProhibition false false = false := by decide

/- 原文
第十七条　本条例自2021年1月1日起施行。
-/

/- 施行日。按原文规定的日期起算。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def inCommencementPeriod (date : Nat) : Bool := decide (20210101 ≤ date)
theorem commencesOnSourceDate : inCommencementPeriod 20210101 = true := by decide
example : inCommencementPeriod 20210101 = true := by decide
example : inCommencementPeriod 20201231 = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市燃放烟花爆竹管理条例»
