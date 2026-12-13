import Std

/- 《贵港市烟花爆竹燃放管理条例》
贵港市人民代表大会常务委员会 · 索引公布日 2019-04-15，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016add6698460e9d
-/

namespace LocalLaw.«广西壮族自治区».«贵港市».«贵港市烟花爆竹燃放管理条例»

/- 原文
第一条　为了减少环境污染，保障公共安全和人身、财产安全，根据《中华人民共和国大气污染防治法》和《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。目的包括减少污染并保障公共、人身和财产安全。 -/
def fireworksPurposes (pollution publicSafety personalSafety propertySafety : Bool) : Bool :=
  pollution && publicSafety && personalSafety && propertySafety

theorem fireworksPurposesPositive : fireworksPurposes true true true true = true := by decide

example : fireworksPurposes true true true true = true := by decide
example : fireworksPurposes true true true false = false := by decide

/- 原文
第二条　本市行政区域内烟花爆竹的燃放及相关监督管理工作适用本条例。
-/

/- 适用范围。辖区内的燃放及相关监督管理适用本条例。 -/
def fireworksScope (withinCity discharge supervision : Bool) : Bool :=
  withinCity && (discharge || supervision)

theorem fireworksScopePositive : fireworksScope true false true = true := by decide

example : fireworksScope true false true = true := by decide
example : fireworksScope false false true = false := by decide

/- 原文
第三条　对燃放烟花爆竹的监督管理，遵循教育引导、严格管控、安全环保的原则。
-/

/- 监督管理原则。监督管理遵循教育引导、严格管控和安全环保原则。 -/
def supervisionPrinciples (education strictControl safeAndGreen : Bool) : Bool :=
  education && strictControl && safeAndGreen

theorem supervisionPrinciplesPositive : supervisionPrinciples true true true = true := by decide

example : supervisionPrinciples true true true = true := by decide
example : supervisionPrinciples true false true = false := by decide

/- 原文
第四条　市、县（市、区）人民政府应当加强对烟花爆竹燃放管理工作的组织领导，建立烟花爆竹燃放管理工作协调机制，解决烟花爆竹燃放管理工作中的重大问题。
乡镇人民政府、街道办事处结合本辖区的实际组织开展烟花爆竹燃放管理的相关工作。
居民委员会、村民委员会、产业园区管理机构、物业服务企业等应当协助做好本管理服务区域内烟花爆竹燃放管理的相关工作。
-/

/- 市县政府职责。市县政府加强组织领导、建立协调机制、解决重大问题。 -/
def governmentCoordination (organizes coordinates resolvesMajorIssues : Bool) : Bool :=
  organizes && coordinates && resolvesMajorIssues

theorem governmentCoordinationPositive : governmentCoordination true true true = true := by decide

example : governmentCoordination true true true = true := by decide
example : governmentCoordination true false true = false := by decide

/- 原文
第六条　各级人民政府及有关部门应当加强依法燃放烟花爆竹的宣传教育，引导公众在禁止燃放烟花爆竹区域、地点之外的其他区域、地点不放、少放烟花爆竹。
国家机关、社会团体、企业事业单位和其他组织应当对本单位工作人员进行依法燃放烟花爆竹的宣传教育。
广播、电视、报刊、网络等媒体应当开展依法燃放烟花爆竹的公益宣传。
学校和未成年人的监护人应当对未成年人开展依法燃放烟花爆竹的宣传教育。
鼓励环境保护等社会组织和志愿者参与烟花爆竹燃放管理志愿服务活动。
-/

/- 学校和监护人职责。学校和监护人应当对未成年人开展依法燃放的宣传教育。 -/
def minorEducationRequired (school guardian minorAudience : Bool) : Bool :=
  (school || guardian) && minorAudience

theorem minorEducationRequiredPositive : minorEducationRequired false true true = true := by decide

example : minorEducationRequired false true true = true := by decide
example : minorEducationRequired false true false = false := by decide

/- 原文
第七条　任何单位和个人有权对违法燃放、经营烟花爆竹的行为向公安机关、应急管理主管部门举报，接受举报的部门应当及时处理；对不属于职责范围内的，应当及时移交有权处理的部门。
-/

/- 举报移交。接报部门对超出职责范围的事项应当及时移交有权部门。 -/
def reportReferralRequired (received withinAuthority : Bool) : Bool :=
  received && !withinAuthority

theorem reportReferralRequiredPositive : reportReferralRequired true false = true := by decide

example : reportReferralRequired true false = true := by decide
example : reportReferralRequired true true = false := by decide

/- 原文
第八条　禁止在本市城区东环路、南环路、西环路、北环路以内的区域燃放烟花爆竹。
桂平市、平南县禁止燃放烟花爆竹的区域由当地县级人民政府确定并公告。
市、县（市）人民政府可以根据烟花爆竹燃放管理的需要，调整禁止燃放烟花爆竹的区域，并向社会公告。
-/

/- 禁放区调整的公告义务。市、县（市）人民政府根据需要调整禁放区域时，应向社会公告。 -/
def adjustmentNoticeSatisfied (adjusted announced : Bool) : Bool :=
  !adjusted || announced

theorem adjustmentRequiresPublicNotice (announced : Bool) :
    adjustmentNoticeSatisfied true announced = announced := by rfl

example : adjustmentNoticeSatisfied true true = true := by decide
example : adjustmentNoticeSatisfied true false = false := by decide

/- 原文
第九条　在本条例第八条规定区域以外的下列地点，禁止燃放烟花爆竹:
（一）文物保护单位；
（二）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区内；
（三）易燃易爆物品生产、储存单位和石油、天然气输送管道的安全保护区内；
（四）输变电设施安全保护区内；
（五）医疗机构、幼儿园、学校、敬老院；
（六）山林、草原等重点防火区；
（七）国家机关和事业单位办公区、产业园区、粮食储备仓库；
（八）公共文化场所、宗教活动场所等人员密集场所；
（九）市、县(市、区)人民政府规定的禁止燃放烟花爆竹的其他地点。
前款规定禁止燃放烟花爆竹的地点，公安机关应当设置明显的禁止燃放烟花爆竹警示标志。
-/

/- 警示标志职责。公安机关应对本条已认定的禁放地点设置明显警示标志。 -/
def warningSignSatisfied (designated visible : Bool) : Bool :=
  !designated || visible

theorem warningSignSatisfiedPositive : warningSignSatisfied true true = true := by decide

example : warningSignSatisfied true true = true := by decide
example : warningSignSatisfied true false = false := by decide

/- 原文
第十条　重污染天气期间，本市行政区域内一律禁止燃放烟花爆竹。
市人民政府应当及时发布重污染天气预警信息，并提示公众在此期间禁止燃放烟花爆竹。
本条例未规定禁止燃放烟花爆竹的区域、地点，在中度污染天气期间需要禁止燃放烟花爆竹的，由市人民政府决定并公告。
-/

/- 重污染天气预警。市政府应及时发布重污染预警，同时提示期间禁放。 -/
def pollutionNoticeSatisfied (severe timely warning : Bool) : Bool :=
  !severe || (timely && warning)

theorem pollutionNoticeSatisfiedPositive : pollutionNoticeSatisfied true true true = true := by decide

example : pollutionNoticeSatisfied true true true = true := by decide
example : pollutionNoticeSatisfied true true false = false := by decide

/- 原文
第十二条　在禁止燃放烟花爆竹的区域内不得从事烟花爆竹经营活动。
-/

/- 禁止经营。已划定的禁止燃放区域内不得从事烟花爆竹经营。 -/
def prohibitedFireworksBusiness (restrictedZone fireworksBusiness : Bool) : Bool :=
  restrictedZone && fireworksBusiness

theorem prohibitedFireworksBusinessPositive : prohibitedFireworksBusiness true true = true := by decide

example : prohibitedFireworksBusiness true true = true := by decide
example : prohibitedFireworksBusiness true false = false := by decide

/- 原文
第十三条　从事烟花爆竹销售的经营者在销售过程中应当告知购买者不得在禁止燃放区域、地点、时段燃放烟花爆竹。
-/

/- 零售告知。销售经营者应告知购买者关于区域、地点、时段的禁放要求。 -/
def salesNoticeSatisfied (selling area place time : Bool) : Bool :=
  !selling || (area && place && time)

theorem salesNoticeSatisfiedPositive : salesNoticeSatisfied true true true true = true := by decide

example : salesNoticeSatisfied true true true true = true := by decide
example : salesNoticeSatisfied true true false true = false := by decide

/- 原文
第十四条　在禁止燃放烟花爆竹区域内，从事婚丧喜庆礼仪服务的经营者应当告知服务对象禁止燃放烟花爆竹的有关规定，并不得为其提供燃放烟花爆竹服务。
-/

/- 礼仪服务职责。禁放区域内礼仪服务经营者应告知禁放规定且不得提供燃放服务。 -/
def ceremonyServiceSatisfied (restricted ceremony informed providesDischarge : Bool) : Bool :=
  !(restricted && ceremony) || (informed && !providesDischarge)

theorem ceremonyServiceSatisfiedPositive : ceremonyServiceSatisfied true true true false = true := by decide

example : ceremonyServiceSatisfied true true true false = true := by decide
example : ceremonyServiceSatisfied true true true true = false := by decide

/- 原文
第二十二条　本条例自2019年11月1日起施行。
- 6 -
- 5 -
-/

/- 施行日。按年月日编码比较，条例自2019年11月1日起施行。 -/
def fireworksInForce (date : Nat) : Bool :=
  decide (20191101 ≤ date)

theorem fireworksInForcePositive : fireworksInForce 20191101 = true := by decide

example : fireworksInForce 20191101 = true := by decide
example : fireworksInForce 20191031 = false := by decide

end LocalLaw.«广西壮族自治区».«贵港市».«贵港市烟花爆竹燃放管理条例»
