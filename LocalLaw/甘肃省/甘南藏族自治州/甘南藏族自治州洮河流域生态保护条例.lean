import Std

/- 《甘南藏族自治州洮河流域生态保护条例》
甘南藏族自治州人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
-/

namespace LocalLaw.«甘肃省».«甘南藏族自治州».«甘南藏族自治州洮河流域生态保护条例»

/- 原文
第十四条　自治州人民政府自然资源主管部门应当会同有关部门按照国土空间规划，对洮河流域国土空间实施分区、分类用途管制。
洮河流域国土空间开发利用活动应当符合国土空间用途管制要求，并依法取得规划许可，对不符合国土空间用途管制要求的，不得办理规划许可。
-/

/- 第二款国土空间开发利用条件。洮河流域内国土空间开发利用须符合用途管制，并依法取得规划许可。 -/
def developmentMeetsPlanningConditions (useConforms lawfulPermit : Bool) : Bool :=
  useConforms && lawfulPermit

theorem permitDoesNotReplaceUseControl (lawfulPermit : Bool) :
    developmentMeetsPlanningConditions false lawfulPermit = false := by rfl

example : developmentMeetsPlanningConditions true true = true := by decide
example : developmentMeetsPlanningConditions true false = false := by decide

/- 原文
第三十五条　洮河流域建设项目水污染防治设施应当与主体工程同时设计、同时施工、同时投入使用。已建成的防治污染设施不得擅自拆除、闲置或者停运，因事故、自然灾害停运的，排污单位应当立即采取应急措施，并报告所在地生态环境主管部门。
-/

/- 事故或者自然灾害停运时的排污单位义务。已建成防治污染设施因事故或者自然灾害停运时，排污单位须立即采取应急措施，并报告所在地生态环境主管部门。 -/
def shutdownResponseMet (accident naturalDisaster immediateMeasures localReport : Bool) :
    Bool :=
  !(accident || naturalDisaster) || (immediateMeasures && localReport)

theorem accidentResponseNeedsReport (naturalDisaster : Bool) :
    shutdownResponseMet true naturalDisaster true false = false := by rfl

example : shutdownResponseMet false true true true = true := by decide
example : shutdownResponseMet false true false true = false := by decide

end LocalLaw.«甘肃省».«甘南藏族自治州».«甘南藏族自治州洮河流域生态保护条例»
