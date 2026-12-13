import Std

/- 《池州市燃放经营烟花爆竹管理条例》
池州市人民代表大会常务委员会 · 索引公布日 2018-10-18，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f626f41b1369
-/

namespace LocalLaw.«安徽省».«池州市».«池州市燃放经营烟花爆竹管理条例»

/- 原文
第一条　为了保障公共安全和人身、财产安全，减少环境污染，根据《烟花爆竹安全管理条例》和有关法律、行政法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的。条例旨在保障公共安全和人身、财产安全，并减少环境污染。 -/
def servesStatedPurposes (publicSafety personalSafety propertySafety reducesPollution : Bool) : Bool :=
  publicSafety && personalSafety && propertySafety && reducesPollution

theorem servesStatedPurposesPositive : servesStatedPurposes true true true true = true := by decide

example : servesStatedPurposes true true true true = true := by decide
example : servesStatedPurposes true true true false = false := by decide

/- 原文
第二条　本条例适用于本行政区域内燃放和经营烟花爆竹的活动。
-/

/- 适用范围。本市行政区域内燃放或经营烟花爆竹的活动适用本条例。 -/
def appliesToFireworksActivity (withinMunicipality discharge business : Bool) : Bool :=
  withinMunicipality && (discharge || business)

theorem appliesToFireworksActivityPositive : appliesToFireworksActivity true false true = true := by decide

example : appliesToFireworksActivity true false true = true := by decide
example : appliesToFireworksActivity false true true = false := by decide

/- 原文
第五条　以下区域禁止燃放烟花爆竹：长江以南，九华河以西，沪渝高速公路和白洋河、宁安铁路以北，秋浦河以东的中心城区区域。包括老城区、经济技术开发区、高新区，以及江南产业集中区、教育园区、平天湖风景区管委会所辖区域、杏花村文化旅游区一期等建成区。具体范围是池阳街道、秋浦街道、清风街道、杏花村街道、江口街道所辖的全部区域，清溪街道、马衙街道、梅龙街道所辖的部分区域。
-/

/- 法定禁放区域。列明的五个街道全域及另外三个街道纳入中心城区禁放范围的部分为禁放区域。 -/
def isStatutoryRestrictedArea (entireStreetListed withinListedPartOfOtherStreet : Bool) : Bool :=
  entireStreetListed || withinListedPartOfOtherStreet

theorem isStatutoryRestrictedAreaPositive : isStatutoryRestrictedArea false true = true := by decide

example : isStatutoryRestrictedArea false true = true := by decide
example : isStatutoryRestrictedArea false false = false := by decide

/- 原文
第六条　禁放区域外，下列场所禁止燃放烟花爆竹：
（一）国家机关办公场所；
（二）文物保护单位；
（三）车站、码头、机场等交通枢纽以及城市主干道、铁路线路安全保护区；
（四）易燃易爆物品生产、储存单位；
（五）输变电设施安全保护区；
（六）军事设施安全保护区；
（七）医疗机构、幼儿园、学校、养老机构；
（八）风景名胜区、公园；
（九）山林、绿地、苗圃等重点防火区；
（十）商场、集贸市场、公共文化活动场所、宗教活动场所等人员密集场所；
（十一）殡仪馆、公墓等公共祭扫场所非指定地点。
-/

/- 禁放场所。在第五条禁放区域之外，国家机关办公场所、文物保护单位等法定场所同样禁放。本模型取其中两类。 -/
def prohibitedAtSelectedSites (outsideRestrictedArea governmentOffice protectedHeritageSite : Bool) : Bool :=
  outsideRestrictedArea && (governmentOffice || protectedHeritageSite)

theorem prohibitedAtSelectedSitesPositive : prohibitedAtSelectedSites true false true = true := by decide

example : prohibitedAtSelectedSites true false true = true := by decide
example : prohibitedAtSelectedSites true false false = false := by decide

/- 原文
第七条　市和县、区人民政府可以根据本行政区域的实际情况，在第五条和第六条规定的禁放区域和场所外，确定限制或者禁止燃放烟花爆竹的区域、时间、场所，并向社会公告。
有关单位应当在禁放场所设置明显的禁止燃放烟花爆竹警示标志。
-/

/- 增设限制公告。市和县、区人民政府在既有法定范围外确定新增禁限放措施的，应向社会公告。 -/
def additionalRestrictionNoticeRequired (competentGovernment outsideExistingAreas addedRestriction : Bool) : Bool :=
  competentGovernment && outsideExistingAreas && addedRestriction

theorem additionalRestrictionNoticeRequiredPositive : additionalRestrictionNoticeRequired true true true = true := by decide

example : additionalRestrictionNoticeRequired true true true = true := by decide
example : additionalRestrictionNoticeRequired true false true = false := by decide

/- 原文
第八条　重污染天气预警期间，本市行政区域内全面禁止燃放烟花爆竹。
市人民政府应当通过多种形式及时发布重污染天气预警，提示在此期间禁止燃放烟花爆竹。
-/

/- 重污染预警。重污染天气预警期间本市全域禁放。 -/
def pollutionWarningBan (insideMunicipality warningInEffect : Bool) : Bool :=
  insideMunicipality && warningInEffect

theorem pollutionWarningBanPositive : pollutionWarningBan true true = true := by decide

example : pollutionWarningBan true true = true := by decide
example : pollutionWarningBan true false = false := by decide

/- 原文
第九条　燃放烟花爆竹应当遵守下列安全规定：
（一）不得向行人、车辆、建筑物、构筑物等投掷烟花爆竹；
（二）不得妨碍行人、车辆安全通行和影响交通秩序；
（三）不得在建筑物、构筑物内燃放或者从阳台、窗户向外抛掷烟花爆竹；
（四）未经许可不得燃放专业燃放类烟花爆竹；
（五）不得采用其他危害公共安全和人身、财产安全的方式燃放。
-/

/- 专业类燃放许可。未经许可不得燃放专业燃放类烟花爆竹。 -/
def professionalPermitConditionMet (professionalCategory permitHeld : Bool) : Bool :=
  !professionalCategory || permitHeld

theorem professionalPermitConditionMetPositive : professionalPermitConditionMet true true = true := by decide

example : professionalPermitConditionMet true true = true := by decide
example : professionalPermitConditionMet true false = false := by decide

/- 原文
第十条　经营烟花爆竹应当依法取得许可，经营的烟花爆竹应当符合国家或者行业标准。
禁止在禁放区域和禁放场所经营烟花爆竹。
-/

/- 经营条件。经营烟花爆竹须有许可、产品符合国家或行业标准且地点不在禁放区域或场所。 -/
def fireworksBusinessComplies (licensed nationalStandard industryStandard prohibitedArea prohibitedSite : Bool) : Bool :=
  licensed && (nationalStandard || industryStandard) && !prohibitedArea && !prohibitedSite

theorem fireworksBusinessCompliesPositive : fireworksBusinessComplies true false true false false = true := by decide

example : fireworksBusinessComplies true false true false false = true := by decide
example : fireworksBusinessComplies true true false false true = false := by decide

/- 原文
第十一条　禁止经营者在烟花爆竹经营许可证载明的场所以外储存烟花爆竹。
烟花爆竹零售经营者存放的烟花爆竹数量不得超过零售许可证载明的数量。
-/

/- 经营储存条件。储存地点须载明于许可证，零售经营者存放量还不得超过零售许可证载明的数量。 -/
def fireworksStorageComplies (listedSite retail : Bool) (quantity licensedLimit : Nat) : Bool :=
  listedSite && (!retail || decide (quantity ≤ licensedLimit))

theorem fireworksStorageCompliesPositive : fireworksStorageComplies true true 10 10 = true := by decide

example : fireworksStorageComplies true true 10 10 = true := by decide
example : fireworksStorageComplies true true 11 10 = false := by decide

/- 原文
第十二条　烟花爆竹的批发企业、零售经营者应当如实记录烟花爆竹经营信息。
-/

/- 如实记录。批发企业和零售经营者应如实记录经营信息。 -/
def businessRecordingComplies (wholesaler retailer truthfulRecord : Bool) : Bool :=
  !(wholesaler || retailer) || truthfulRecord

theorem businessRecordingCompliesPositive : businessRecordingComplies false true true = true := by decide

example : businessRecordingComplies false true true = true := by decide
example : businessRecordingComplies false true false = false := by decide

/- 原文
第十三条　本市各级人民政府及有关部门、街道办事处、居民委员会、村民委员会，以及企事业单位、社会团体等单位，应当开展烟花爆竹管理的宣传教育活动，并在重大节日期间加大对烟花爆竹管理的宣传力度。
广播、电视、报刊、互联网等媒体，应当开展烟花爆竹安全管理公益性宣传工作。
监护人应当对无民事行为能力人、限制民事行为能力人进行燃放烟花爆竹的教育和监管。
-/

/- 公益宣传。广播、电视、报刊和互联网等媒体承担烟花爆竹安全管理公益宣传工作。 -/
def publicityDutyComplies (mediaOutlet publicInterestEducation : Bool) : Bool :=
  !mediaOutlet || publicInterestEducation

theorem publicityDutyCompliesPositive : publicityDutyComplies true true = true := by decide

example : publicityDutyComplies true true = true := by decide
example : publicityDutyComplies true false = false := by decide

/- 原文
第二十二条　本条例自2019年1月1日起施行。
PAGE
— 2 —
-/

/- 施行日。以年月日编码核验2019年1月1日及其前一日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def hasReachedFireworksCommencement (date : Nat) : Bool :=
  decide (20190101 ≤ date)

theorem hasReachedFireworksCommencementPositive : hasReachedFireworksCommencement 20190101 = true := by decide

example : hasReachedFireworksCommencement 20190101 = true := by decide
example : hasReachedFireworksCommencement 20181231 = false := by decide

end LocalLaw.«安徽省».«池州市».«池州市燃放经营烟花爆竹管理条例»
