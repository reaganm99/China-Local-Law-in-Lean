import Std

/- 《泰安市烟花爆竹燃放管理条例》
泰安市人民代表大会常务委员会 · 索引公布日 2018-12-04，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fff7b8312ee
-/

namespace LocalLaw.«山东省».«泰安市».«泰安市烟花爆竹燃放管理条例»

/- 原文
第一条　为了保障公共安全和人身、财产安全，改善环境质量，减少污染，推进泰安文明城市建设，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。保障公共安全和改善环境质量均为条例目的。 -/
def fireworksOrdinanceObjective (publicSafety environmentalQuality : Bool) : Bool :=
  publicSafety || environmentalQuality

theorem fireworksOrdinanceObjective_rule (publicSafety environmentalQuality : Bool) (h : publicSafety = true) :
    fireworksOrdinanceObjective publicSafety environmentalQuality = true := by
  simp [fireworksOrdinanceObjective, h]

example : fireworksOrdinanceObjective true false = true := by decide
example : fireworksOrdinanceObjective false false = false := by decide

/- 原文
第七条　下列区域内禁止燃放烟花爆竹：
（一）泰安城区：桃花源路暨G3高速公路以东，博阳路以西（含博阳路与碧霞大街交叉口向北延伸线至唐家庄村、刘家庄村、饲马峪村、沙家岭村、亓家滩村、王家庄行政村），环山路以南，高新区一天门大街以北；
（二）徂徕山国家森林公园；
（三）泰山景区管委会划定的泰山景区禁火区；
-/

/- 禁燃区域。徂徕山国家森林公园和划定的泰山景区禁火区属于禁燃区域。 -/
def protectedAreaDischargeBan (forestPark scenicFireExclusionZone : Bool) : Bool :=
  forestPark || scenicFireExclusionZone

theorem protectedAreaDischargeBan_rule (forestPark scenicFireExclusionZone : Bool) (h : forestPark = true) :
    protectedAreaDischargeBan forestPark scenicFireExclusionZone = true := by
  simp [protectedAreaDischargeBan, h]

example : protectedAreaDischargeBan true false = true := by decide
example : protectedAreaDischargeBan false false = false := by decide

/- 原文
第八条　本条例第七条规定的区域之外的下列场所，禁止燃放烟花爆竹：
（一）机关、事业单位办公场所；
（二）文物保护单位；
（三）车站、码头、飞机场等交通枢纽，高速公路、隧道、立交桥、高架桥（路）、过街天桥、地下通道及铁路线路安全保护区内；
（四）烟花爆竹生产、经营和存储场所；
（五）加油（气）站、液化气供应站（点）、油库、重要物资仓库等易燃易爆物品生产、经营和储存单位（场所）及输油（气）管道安全保护区；
（六）变电站、高压线等输变电设施安全保护区；
（七）医疗机构、幼儿园、学校、养老机构、福利院等；
（八）风景区、山林、绿地、公园、苗圃、湿地等；
（九）银行、停车场（库）、商场、影（剧）院、集贸市场、公共娱乐场所、公共文化设施（场所）、宗教活动场所等人员密集的公共场所；
（十）建筑物的公共走廊、楼梯、屋顶、阳(凉)台及在建建筑物施工现场；
（十一）市、县（市）人民政府划定并公布的其他场所。
前款所列场所，经营管理单位或者产权单位应当设置禁止燃放烟花爆竹的警示标识，并做好安全提示和防范工作。
-/

/- 办公场所禁燃。第七条区域外的机关、事业单位办公场所禁止燃放。 -/
def officeDischargeBan (outsideArticleSeven publicInstitutionOffice : Bool) : Bool :=
  outsideArticleSeven && publicInstitutionOffice

theorem officeDischargeBan_rule (outsideArticleSeven publicInstitutionOffice : Bool) (h₁ : outsideArticleSeven = true) (h₂ : publicInstitutionOffice = true) :
    officeDischargeBan outsideArticleSeven publicInstitutionOffice = true := by
  simp [officeDischargeBan, h₁, h₂]

example : officeDischargeBan true true = true := by decide
example : officeDischargeBan true false = false := by decide

/- 原文
第九条　下列时间内，本市行政区域内任何单位和个人不得燃放烟花爆竹、举办焰火晚会以及其他大型焰火燃放活动：
（一）重污染天气黄色以上预警期间；
（二）中考、高考期间；
（三）市、县（市）人民政府依法发布的其他禁燃时间。
-/

/- 全市禁燃时间。重污染天气黄色以上预警期间和中考、高考期间执行全市禁燃。 -/
def citywideDischargeBan (qualifyingPollutionAlert entranceExamPeriod : Bool) : Bool :=
  qualifyingPollutionAlert || entranceExamPeriod

theorem citywideDischargeBan_rule (qualifyingPollutionAlert entranceExamPeriod : Bool) (h : qualifyingPollutionAlert = true) :
    citywideDischargeBan qualifyingPollutionAlert entranceExamPeriod = true := by
  simp [citywideDischargeBan, h]

example : citywideDischargeBan true false = true := by decide
example : citywideDischargeBan false false = false := by decide

/- 原文
第十条　除本条例第七条、第八条、第九条规定外，其他禁止燃放烟花爆竹的区域、场所和时间由市、县（市）人民政府根据实际情况确定，并向社会公布。
禁止燃放烟花爆竹的范围应当合理调整。
-/

/- 增列禁燃范围。其他禁燃范围由市、县（市）人民政府确定并向社会公布。 -/
def additionalBanPublished (governmentDetermined publiclyAnnounced : Bool) : Bool :=
  governmentDetermined && publiclyAnnounced

theorem additionalBanPublished_rule (governmentDetermined publiclyAnnounced : Bool) (h₁ : governmentDetermined = true) (h₂ : publiclyAnnounced = true) :
    additionalBanPublished governmentDetermined publiclyAnnounced = true := by
  simp [additionalBanPublished, h₁, h₂]

example : additionalBanPublished true true = true := by decide
example : additionalBanPublished true false = false := by decide

/- 原文
第十一条　在禁止燃放烟花爆竹的区域、场所内，禁止生产、经营（储存）烟花爆竹。
-/

/- 禁燃场所经营管理。在禁燃区域、场所内禁止经营烟花爆竹。 -/
def fireworksBusinessProhibited (noDischargeArea fireworksBusiness : Bool) : Bool :=
  noDischargeArea && fireworksBusiness

theorem fireworksBusinessProhibited_rule (noDischargeArea fireworksBusiness : Bool) (h₁ : noDischargeArea = true) (h₂ : fireworksBusiness = true) :
    fireworksBusinessProhibited noDischargeArea fireworksBusiness = true := by
  simp [fireworksBusinessProhibited, h₁, h₂]

example : fireworksBusinessProhibited true true = true := by decide
example : fireworksBusinessProhibited true false = false := by decide

/- 原文
第十二条　在禁止燃放烟花爆竹的区域、场所内，从事婚丧喜庆服务的单位和个人以及酒店、宾馆等承办婚庆、典礼的单位不得提供燃放烟花爆竹的相关服务。
-/

/- 庆典服务。禁燃区域、场所内婚庆承办单位不得提供燃放相关服务。 -/
def celebrationServiceProhibited (noDischargeArea weddingHostOffersDischargeService : Bool) : Bool :=
  noDischargeArea && weddingHostOffersDischargeService

theorem celebrationServiceProhibited_rule (noDischargeArea weddingHostOffersDischargeService : Bool) (h₁ : noDischargeArea = true) (h₂ : weddingHostOffersDischargeService = true) :
    celebrationServiceProhibited noDischargeArea weddingHostOffersDischargeService = true := by
  simp [celebrationServiceProhibited, h₁, h₂]

example : celebrationServiceProhibited true true = true := by decide
example : celebrationServiceProhibited true false = false := by decide

/- 原文
第十三条　在本条例第七条、第八条、第九条规定的禁燃区域、场所、时间之外燃放烟花爆竹的，应当确保安全，不得有下列行为：
1.  向人群、车辆、建筑物等抛掷；
2.  从建筑物屋顶、阳（凉）台、窗户等向外抛掷；
3.  妨碍行人、车辆安全通行；
（四）其他危害公共安全和人身、财产安全的燃放方式。
-/

/- 安全通行。在第七至九条规定之外燃放时不得妨碍行人、车辆安全通行。 -/
def passageInterferenceProhibited (outsideArticlesSevenToNine obstructsSafePassage : Bool) : Bool :=
  outsideArticlesSevenToNine && obstructsSafePassage

theorem passageInterferenceProhibited_rule (outsideArticlesSevenToNine obstructsSafePassage : Bool) (h₁ : outsideArticlesSevenToNine = true) (h₂ : obstructsSafePassage = true) :
    passageInterferenceProhibited outsideArticlesSevenToNine obstructsSafePassage = true := by
  simp [passageInterferenceProhibited, h₁, h₂]

example : passageInterferenceProhibited true true = true := by decide
example : passageInterferenceProhibited true false = false := by decide

/- 原文
第十五条　鼓励和倡导开发、研制、使用无污染、噪声小的烟花爆竹替代品。
鼓励在禁止燃放烟花爆竹的区域、场所之外，少放或者不放烟花爆竹，鼓励开展禁止燃放烟花爆竹志愿服务活动。
-/

/- 替代品倡导。鼓励开发、研制、使用无污染、噪声小的替代品。 -/
def encouragedAlternative (pollutionFree lowNoise : Bool) : Bool :=
  pollutionFree && lowNoise

theorem encouragedAlternative_rule (pollutionFree lowNoise : Bool) (h₁ : pollutionFree = true) (h₂ : lowNoise = true) :
    encouragedAlternative pollutionFree lowNoise = true := by
  simp [encouragedAlternative, h₁, h₂]

example : encouragedAlternative true true = true := by decide
example : encouragedAlternative true false = false := by decide

/- 原文
第二十一条　本条例所列行政机构名称及其职能，在本市行政机构改革完成后根据实际情况相应调整。
-/

/- 机构改革后调整。本市机构改革完成后，机构名称及职能按实际情况相应调整。 -/
def institutionalAdjustment (reformCompleted actualCircumstancesRequireChange : Bool) : Bool :=
  reformCompleted && actualCircumstancesRequireChange

theorem institutionalAdjustment_rule (reformCompleted actualCircumstancesRequireChange : Bool) (h₁ : reformCompleted = true) (h₂ : actualCircumstancesRequireChange = true) :
    institutionalAdjustment reformCompleted actualCircumstancesRequireChange = true := by
  simp [institutionalAdjustment, h₁, h₂]

example : institutionalAdjustment true true = true := by decide
example : institutionalAdjustment true false = false := by decide

/- 原文
第二十二条　泰安高新区、泰山景区、泰安旅游经济开发区(高铁新区）等各类功能区的烟花爆竹燃放及监督管理活动，参照本条例执行。
-/

/- 功能区参照执行。泰安高新区和泰山景区的燃放与监督管理活动参照本条例执行。 -/
def functionalZoneReference (highTechZone mountTaiScenicArea : Bool) : Bool :=
  highTechZone || mountTaiScenicArea

theorem functionalZoneReference_rule (highTechZone mountTaiScenicArea : Bool) (h : highTechZone = true) :
    functionalZoneReference highTechZone mountTaiScenicArea = true := by
  simp [functionalZoneReference, h]

example : functionalZoneReference true false = true := by decide
example : functionalZoneReference false false = false := by decide

end LocalLaw.«山东省».«泰安市».«泰安市烟花爆竹燃放管理条例»
