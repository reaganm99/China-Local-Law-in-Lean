import Std

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2015-05-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区巴马盘阳河流域生态环境保护条例»

/- 原文
第二十三条　水能资源开发利用项目应当严格按照自治区水能资源开发利用规划进行。不符合水能资源开发利用规划的项目，任何单位和个人不得开发利用，有关部门不得审批、核准或者备案。
巴马盘阳河流域已建成的蓄水工程，应当兼顾上、下游河流水质以及生态保护需要，避免蓄水工程所控制河道中的垃圾集中下泄。
-/

/- 第一款，流域水能资源开发利用项目。项目不符合自治区水能资源开发利用规划的，禁止开发利用，有关部门不得审批、核准或备案。 -/
def hydropowerPlanRestrictionMet
    (matchesPlan develops approves ratifies files : Bool) : Bool :=
  matchesPlan || !(develops || approves || ratifies || files)

theorem offPlanHydropowerFailsIfFiled (develops approves ratifies : Bool) :
    hydropowerPlanRestrictionMet false develops approves ratifies true = false := by
  simp [hydropowerPlanRestrictionMet]

example : hydropowerPlanRestrictionMet false false false false false = true := by decide
example : hydropowerPlanRestrictionMet false false false true false = false := by decide

/- 原文
第二十六条　巴马盘阳河流域水污染物排放单位应当按照国家和自治区的规定设置排污口，并安装标志牌。不符合排污口设置技术规范、标准和要求的，应当在规定的期限内完成整改。
列为重点污染源的排污单位应当在排污口安装自动监测设备，并确保监测设备正常运行。
-/

/- 第二款，流域内排污单位的自动监测义务。列为重点污染源的单位应在排污口安装自动监测设备，并确保设备正常运行。 -/
def automaticMonitoringDutyMet
    (keySource installedAtOutlet operatingNormally : Bool) : Bool :=
  !keySource || (installedAtOutlet && operatingNormally)

theorem keyPollutionSourceFailsWithInoperativeMonitor (installedAtOutlet : Bool) :
    automaticMonitoringDutyMet true installedAtOutlet false = false := by
  simp [automaticMonitoringDutyMet]

example : automaticMonitoringDutyMet true true true = true := by decide
example : automaticMonitoringDutyMet true false true = false := by decide
example : automaticMonitoringDutyMet false false false = true := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区巴马盘阳河流域生态环境保护条例»
