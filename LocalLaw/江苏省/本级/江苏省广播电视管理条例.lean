import Std

/- 《江苏省广播电视管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2018-01-24，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
-/

namespace LocalLaw.«江苏省».«本级».«江苏省广播电视管理条例»

/- 原文
第十七条　新建、改建、扩建住宅区以及公共设施，应当按照国家和省有关规定，规划和建设配套的广播电视播出传输覆盖设施，并与主体工程同时施工和验收。
没有广播电视配套设施的已建住宅区、办公楼、商住楼及其他建筑物，需要接入广播电视信号的，应当按照规定标准进行广播电视配套设施建设。
-/

/- 既有建筑广播电视配套设施。既有建筑没有配套设施且需要接入广播电视信号时，应当依规定标准建设配套设施。 -/
def mustInstallBroadcastFacilities (existing hasFacilities needsSignal : Bool) : Bool :=
  existing && !hasFacilities && needsSignal

theorem existingFacilitiesExcludeRetrofit (needsSignal : Bool) :
    mustInstallBroadcastFacilities true true needsSignal = false := by
  cases needsSignal <;> decide

example : mustInstallBroadcastFacilities true false true = true := by decide
example : mustInstallBroadcastFacilities true false false = false := by decide

/- 原文
第二十四条　信息网络传播视听节目服务单位应当履行对用户的承诺，保护用户信息，不得进行虚假宣传或者误导用户，不得做出对用户不公平不合理的规定。
信息网络传播视听节目服务单位提供有偿服务时，应当以显著方式公布所提供服务的种类、范围、资费标准和时限，并告知用户中止或者取消服务的条件和方式。
-/

/- 有偿视听服务告知。信息网络传播视听节目服务单位提供有偿服务时，须显著公布种类、范围、资费和时限，并告知中止或取消条件及方式。 -/
def meetsPaidServiceDisclosure (paid typesShown scopeShown ratesShown durationShown
    exitConditionsNotified exitMethodsNotified : Bool) : Bool :=
  !paid || (typesShown && scopeShown && ratesShown && durationShown &&
    exitConditionsNotified && exitMethodsNotified)

theorem paidServiceWithoutPublishedRates :
    meetsPaidServiceDisclosure true true true false true true true = false := by decide

example : meetsPaidServiceDisclosure true true true true true true true = true := by decide
example : meetsPaidServiceDisclosure true true true true true true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省广播电视管理条例»
