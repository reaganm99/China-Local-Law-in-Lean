import Std

/- 《梧州市烟花爆竹燃放管理条例》
梧州市人民代表大会常务委员会 · 索引公布日 2019-10-10，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6df2fd24d18
-/

namespace LocalLaw.«广西壮族自治区».«梧州市».«梧州市烟花爆竹燃放管理条例»

/- 原文
第一条　为了加强烟花爆竹燃放管理，改善环境质量，保障公共安全和人身、财产安全，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。条例同时规定燃放管理、环境质量与公共及人身财产安全方面的目标。 -/
def fireworksPurposeCoverage
    (dischargeManagement environmentalQuality publicSafety personalSafety propertySafety : Bool) : Bool :=
  dischargeManagement && environmentalQuality && publicSafety && personalSafety && propertySafety
theorem fireworksPurposesAreCumulative : fireworksPurposeCoverage false true false false false = false := by decide
example : fireworksPurposeCoverage true true true true true = true := by decide
example : fireworksPurposeCoverage true true true true false = false := by decide

/- 原文
第五条　本市下列区域禁止燃放烟花爆竹：
环城高速倒水互通至城东互通、城东互通至苍郁高速河步互通、河步互通至包茂高速保村互通、保村互通至倒水互通路段围合以内万秀区、长洲区、龙圩区、苍梧县的城乡区域。
前款规定区域以外的粤桂合作特别试验区广西片区主体区、县级人民政府所在地镇建成区。
市、县（市、区）人民政府可以根据烟花爆竹燃放管理的需要，调整本辖区内禁止燃放烟花爆竹的区域，并向社会公布。
-/

/- 禁放区域及调整公告。围合指定辖区、特定试验区主体区、县级政府驻地镇建成区受区域禁放规则约束，市县级政府可按需要调整并公布。 -/
def statutoryFireworksZone
    (insideCircuit namedJurisdiction cooperationCore countySeatBuiltUp : Bool) : Bool :=
  (insideCircuit && namedJurisdiction) || (!insideCircuit && (cooperationCore || countySeatBuiltUp)) ||
    (insideCircuit && !namedJurisdiction && (cooperationCore || countySeatBuiltUp))
def fireworksZoneAdjustment (localJurisdiction managementNeed published : Bool) : Bool :=
  localJurisdiction && managementNeed && published
theorem zoneAdjustmentNeedsPublication : fireworksZoneAdjustment true true false = false := by decide
example : fireworksZoneAdjustment true true true = true := by decide
example : statutoryFireworksZone false false true false = true := by decide

/- 原文
第六条　本条例第五条规定区域以外的下列地点，禁止燃放烟花爆竹：
（一）国家机关、事业单位办公场所；
（二）文物保护单位、展览馆、体育馆、博物馆、图书馆、档案馆等公共文化场所；
（三）幼儿园、学校、医疗机构、养老机构、福利机构；
（四）车站、码头、机场等交通枢纽，铁路线路安全保护区；
（五）风景名胜区、公园、广场、饮用水水源保护区；
（六）山林、草原等重点防火区；
（七）易燃易爆物品生产、储存单位和经营场所，石油、天然气输送管道安全保护区；
（八）架空电力线和通讯线路、有线广播线下方，输变电设施以及环境监测设施安全保护区；
（九）市、县（市、区）人民政府规定的禁止燃放烟花爆竹的其他地点。
-/

/- 区域外行政场所禁放。第五条划定区域之外的机关事业单位办公场所、公共文化场所等仍适用地点禁放。 -/
def siteFireworksBan (inArticleFiveZone publicOffice publicCulture otherArticleSixSite : Bool) : Bool :=
  !inArticleFiveZone && (publicOffice || publicCulture || otherArticleSixSite)
theorem officeOutsideZoneStillProhibited : siteFireworksBan false true false false = true := by decide
example : siteFireworksBan false false false false = false := by decide
example : siteFireworksBan false false true false = true := by decide

/- 原文
第七条　在禁止燃放烟花爆竹的区域或者地点，市、县（市、区）公安机关应当组织设置明显的禁止燃放烟花爆竹警示标识。
-/

/- 警示标识。区域禁放及地点禁放均由市县级公安机关组织设置明显标识。 -/
def fireworksSignDuty (areaBan siteBan : Bool) : Bool := areaBan || siteBan
theorem signDutyForEitherBan :
    fireworksSignDuty true false = true ∧ fireworksSignDuty false true = true := by decide
example : fireworksSignDuty false false = false := by decide
example : fireworksSignDuty true true = true := by decide

/- 原文
第八条　在禁止燃放烟花爆竹的区域或者地点，任何单位或者个人不得经营烟花爆竹。
-/

/- 禁放区域和地点的经营禁止。在禁放区域或地点经营烟花爆竹均为本条所禁。 -/
def prohibitedFireworksBusiness (doingBusiness areaBan siteBan : Bool) : Bool :=
  doingBusiness && (areaBan || siteBan)
theorem siteBanBarsSales : prohibitedFireworksBusiness true false true = true := by decide
example : prohibitedFireworksBusiness true false false = false := by decide
example : prohibitedFireworksBusiness false true false = false := by decide

/- 原文
第九条　在禁止燃放烟花爆竹的区域，从事婚丧喜庆、文体娱乐等事项的单位或者个人应当告知服务对象禁止燃放烟花爆竹的相关规定，不得提供烟花爆竹燃放服务。
-/

/- 活动服务的告知及禁止。禁放区域内承办相关活动应告知服务对象禁放规定并不得提供燃放服务。 -/
def fireworksEventCompliance
    (prohibitedArea coveredEvent informedCustomer offeredDischarge : Bool) : Bool :=
  !(prohibitedArea && coveredEvent) || (informedCustomer && !offeredDischarge)
theorem notificationDoesNotPermitDischargeService :
    fireworksEventCompliance true true true true = false := by decide
example : fireworksEventCompliance true true true false = true := by decide
example : fireworksEventCompliance true true false false = false := by decide

/- 原文
第十三条　市、县（市、区）人民政府及其有关部门应当组织开展烟花爆竹燃放管理的宣传教育。
广播、电视、报刊、网络等媒体应当做好依法燃放烟花爆竹的公益宣传。
居民委员会、村民委员会、业主委员会、物业服务企业应当加强对居民、村民、业主依法燃放烟花爆竹的宣传教育。
未成年人的监护人应当对未成年人开展烟花爆竹燃放安全知识的教育。
-/

/- 宣传教育职责。政府及有关部门组织宣传教育，媒体开展公益宣传，基层及物业加强面向居民等主体的教育，监护人负责未成年人安全知识教育。 -/
inductive FireworksPublicityActor where
  | government | media | communityOrProperty | guardian
inductive FireworksPublicityDuty where
  | organizeEducation | publicInterestMessaging | communityEducation | educateMinors
  deriving DecidableEq
def fireworksPublicityDuty : FireworksPublicityActor → FireworksPublicityDuty
  | .government => .organizeEducation
  | .media => .publicInterestMessaging
  | .communityOrProperty => .communityEducation
  | .guardian => .educateMinors
theorem fireworksPublicityRoles :
    fireworksPublicityDuty .media = .publicInterestMessaging ∧
    fireworksPublicityDuty .guardian = .educateMinors := by decide
example : fireworksPublicityDuty .government = .organizeEducation := by decide
example : fireworksPublicityDuty .guardian ≠ .communityEducation := by decide

end LocalLaw.«广西壮族自治区».«梧州市».«梧州市烟花爆竹燃放管理条例»
