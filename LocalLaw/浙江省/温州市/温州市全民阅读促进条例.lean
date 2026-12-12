import Std

/- 《温州市全民阅读促进条例》
温州市人民代表大会常务委员会 · 索引公布日 2021-12-06，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
-/

namespace LocalLaw.«浙江省».«温州市».«温州市全民阅读促进条例»

/- 原文
第二十七条　市、县(市、区)人民政府应当保障农村留守儿童、低收入家庭儿童、城市流动儿童等儿童群体的基本阅读需求,提供必要的阅读资源。外来务工人员随迁子女纳入当地全民阅读服务保障范围。
市、县(市、区)教育、财政主管部门应当对农村留守儿童、低收入家庭儿童或者城市流动儿童占比较高的幼儿园和中小学校给予阅读经费扶持。
-/

/- 第二款列举的幼儿园和中小学阅读经费扶持。列举的三类儿童中任一类占比较高时，教育、财政主管部门应当给予阅读经费扶持；不设具体占比阈值。 -/
def readingFundingEligible (kindergarten primaryOrSecondary ruralLeftBehind lowIncome urbanMigrant : Bool) : Bool :=
  (kindergarten || primaryOrSecondary) && (ruralLeftBehind || lowIncome || urbanMigrant)

theorem migrantChildrenShareQualifies (kindergarten primaryOrSecondary ruralLeftBehind lowIncome : Bool)
    (h : (kindergarten || primaryOrSecondary) = true) :
    readingFundingEligible kindergarten primaryOrSecondary ruralLeftBehind lowIncome true = true := by
  simp [readingFundingEligible, h]

example : readingFundingEligible false true false true false = true := by decide
example : readingFundingEligible false false true false false = false := by decide
example : readingFundingEligible true false false false false = false := by decide

/- 原文
第二十八条　政府设立的公共图书馆应当为老年人提供符合其特点和需求的阅读资源及设施,开展老年人阅读辅导和交流分享等活动。
老年学校、养老服务机构等以老年人为服务对象的单位,应当为老年人提供阅读服务或者阅读便利。
-/

/- 第二款以老年人为服务对象单位的义务。以老年人为服务对象的单位应当提供阅读服务或者阅读便利。 -/
def seniorReadingDutyMet (servesSeniors readingService readingConvenience : Bool) : Bool :=
  !servesSeniors || (readingService || readingConvenience)

theorem readingConvenienceSuffices (servesSeniors readingService : Bool) :
    seniorReadingDutyMet servesSeniors readingService true = true := by
  simp [seniorReadingDutyMet]

example : seniorReadingDutyMet true true false = true := by decide
example : seniorReadingDutyMet true false false = false := by decide

end LocalLaw.«浙江省».«温州市».«温州市全民阅读促进条例»
