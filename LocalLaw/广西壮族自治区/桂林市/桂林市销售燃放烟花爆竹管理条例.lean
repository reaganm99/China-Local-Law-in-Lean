import Std

/- 《桂林市销售燃放烟花爆竹管理条例》
桂林市人民代表大会常务委员会 · 索引公布日 2019-04-15，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade63ace70ed1
-/

namespace LocalLaw.«广西壮族自治区».«桂林市».«桂林市销售燃放烟花爆竹管理条例»

/- 原文
第一条　为了减少燃放烟花爆竹对大气环境的危害，保护和改善环境，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 条例表述的环境目标。目的覆盖包括减少大气危害、保护环境和改善环境。 -/
def environmentalAimCoverage (airHarmReduction protection improvement : Bool) : Bool :=
  airHarmReduction && protection && improvement
theorem fireworksEnvironmentalAims (airHarmReduction protection : Bool) :
    environmentalAimCoverage airHarmReduction protection false = false := by
  cases airHarmReduction <;> cases protection <;> rfl
example : environmentalAimCoverage true true true = true := by decide
example : environmentalAimCoverage true true false = false := by decide

/- 原文
第五条　本市下列区域禁止燃放烟花爆竹：
（一）泉南高速公路粟家互通至庙岭互通、包茂高速公路庙岭互通至池头互通、包茂高速公路池头互通至马面互通、桂林绕城高速公路粟家互通至马面互通路段组成的环道以内象山区、秀峰区、叠彩区、七星区、临桂区、雁山区、灵川县的城乡区域；
（二）前项规定区域以外的县级人民政府所在地镇建成区。
-/

/- 禁止燃放区域。环道内须属所列区县，环道外须为县级政府所在地镇建成区。 -/
def banByAreaRule (inside listed countySeatBuiltUp : Bool) : Bool :=
  (inside && listed) || (!inside && countySeatBuiltUp)
theorem banByArea (listed : Bool) : banByAreaRule false listed true = true := by
  cases listed <;> rfl
example : banByAreaRule true true false = true := by decide
example : banByAreaRule true false true = false := by decide

/- 原文
第六条　本条例第五条规定区域以外的下列地点，禁止燃放烟花爆竹：
（一）国家机关办公场所；
（二）文物保护单位；
（三）车站、码头、飞机场等交通枢纽，轨道交通设施，以及铁路线路安全保护区内、高速公路用地及建筑控制区内；
（四）易燃易爆物品生产、经营、储存单位；
（五）山林、草原等重点防火区；
（六）医疗机构、幼儿园、学校、养老机构、旅馆、商场、市场、文化娱乐体育场馆等；
（七）输变电设施以及环境自动监测设施安全保护区内；
（八）市、县级人民政府规定的禁止燃放烟花爆竹的其他地点。
-/

/- 第五条以外的地点。位于第五条区域外且属于所列地点时，适用本条禁放。 -/
def banBySiteRule (outsideArea listedSite : Bool) : Bool :=
  outsideArea && listedSite
theorem banBySite (outsideArea : Bool) : banBySiteRule outsideArea false = false := by
  cases outsideArea <;> rfl
example : banBySiteRule true true = true := by decide
example : banBySiteRule true false = false := by decide

/- 原文
第七条　在本条例第五条、第六条规定禁止燃放烟花爆竹的区域或者地点以外，市、县级人民政府可以根据需要确定限制燃放烟花爆竹的时间、区域、地点和种类，并向社会公布。在限制或者禁止燃放烟花爆竹的时间、区域、地点以外，可以燃放烟花爆竹。
在限制或者禁止燃放烟花爆竹的时间、区域、地点，市、县（县级市）人民政府可以在法定节日和重大活动期间举办焰火晚会以及其他大型焰火燃放活动，并指定主办单位按照分级管理的规定向公安机关提出申请，取得《焰火燃放许可证》，按照焰火燃放安全规程和经许可的燃放作业方案燃放。市、县（县级市）人民政府应当将焰火燃放的时间、地点向社会公布。
-/

/- 第一款限制公告。市、县级政府可在禁放区域和地点之外按需要设限，并向社会公布。 -/
def restrictionAnnouncementRule (outsideBan restrictionSet : Bool) : Bool :=
  outsideBan && restrictionSet
theorem restrictionAnnouncement (outsideBan : Bool) : restrictionAnnouncementRule outsideBan false = false := by
  cases outsideBan <;> rfl
example : restrictionAnnouncementRule true true = true := by decide
example : restrictionAnnouncementRule true false = false := by decide

/- 原文
第八条　在禁止燃放烟花爆竹的区域或者地点，任何单位或者个人不得销售烟花爆竹。
在禁止燃放烟花爆竹的区域或者地点，应急管理部门不得新增烟花爆竹批发或者零售经营行政许可；本条例施行前已经作出、尚在有效期内的烟花爆竹批发或者零售经营行政许可，由原作出行政许可的应急管理部门依法撤回，给烟花爆竹批发企业或者零售经营者造成财产损失的，依法给予补偿。
-/

/- 既有销售许可撤回。禁放区域或者地点中，条例施行前作出且仍有效的许可由原机关依法撤回。 -/
def withdrawExistingLicenseRule (prohibitedSite priorLicenseStillValid : Bool) : Bool :=
  prohibitedSite && priorLicenseStillValid
theorem withdrawExistingLicense (prohibitedSite : Bool) : withdrawExistingLicenseRule prohibitedSite false = false := by
  cases prohibitedSite <;> rfl
example : withdrawExistingLicenseRule true true = true := by decide
example : withdrawExistingLicenseRule true false = false := by decide

/- 原文
第九条　在禁止燃放烟花爆竹的区域或者地点，市、县级人民政府应当组织设置禁止燃放烟花爆竹的警示标识。
-/

/- 警示标识设置。禁放区域或禁放地点触发市、县级政府组织设置警示标识的义务。 -/
def warningSignsRule (prohibitedArea prohibitedSite : Bool) : Bool :=
  prohibitedArea || prohibitedSite
theorem warningSigns (prohibitedSite : Bool) : warningSignsRule true prohibitedSite = true := by
  rfl
example : warningSignsRule false true = true := by decide
example : warningSignsRule false false = false := by decide

/- 原文
第十条　市、县级人民政府及其有关部门应当组织开展禁止燃放烟花爆竹的宣传教育。
广播、电视、报刊、网络等媒体应当开展禁止燃放烟花爆竹的宣传教育。
学校应当对学生、未成年人的监护人应当对未成年人开展禁止燃放烟花爆竹的宣传教育。
居民委员会、村民委员会、业主委员会、物业服务企业应当配合有关部门开展禁止燃放烟花爆竹工作，加强对居民、村民、业主的宣传教育。
-/

/- 学校和监护人宣传教育义务。对学生的学校和对未成年人的监护人各承担宣传教育义务。 -/
def educationDutyRule (schoolForStudent guardianForMinor : Bool) : Bool :=
  schoolForStudent || guardianForMinor
theorem educationDuty (guardianForMinor : Bool) : educationDutyRule true guardianForMinor = true := by
  rfl
example : educationDutyRule false true = true := by decide
example : educationDutyRule false false = false := by decide

/- 原文
第十一条　任何单位或者个人发现违反本条例规定的行为，有权进行劝阻，或者向公安机关、应急管理部门举报。
-/

/- 劝阻举报资格。单位或者个人发现违反本条例的行为，有权劝阻或者举报。 -/
def mayReportViolationRule (unitOrPerson observedViolation : Bool) : Bool :=
  unitOrPerson && observedViolation
theorem mayReportViolation (unitOrPerson : Bool) : mayReportViolationRule unitOrPerson false = false := by
  cases unitOrPerson <;> rfl
example : mayReportViolationRule true true = true := by decide
example : mayReportViolationRule true false = false := by decide

/- 原文
第十三条　在禁止燃放烟花爆竹的区域或者地点，从事婚丧喜庆服务的单位或者个人应当告知服务对象禁止燃放烟花爆竹的相关规定，不得提供烟花爆竹燃放服务。
-/

/- 婚丧喜庆服务义务。禁放区域或者地点中的婚丧喜庆服务提供者应告知禁放规定。 -/
def notificationDutyRule (prohibitedSite ceremonyProvider : Bool) : Bool :=
  prohibitedSite && ceremonyProvider
theorem notificationDuty (prohibitedSite : Bool) : notificationDutyRule prohibitedSite false = false := by
  cases prohibitedSite <;> rfl
example : notificationDutyRule true true = true := by decide
example : notificationDutyRule true false = false := by decide

end LocalLaw.«广西壮族自治区».«桂林市».«桂林市销售燃放烟花爆竹管理条例»
