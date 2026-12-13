import Std

/- 《七台河市机动车停车条例》
七台河市人民代表大会常务委员会 · 索引公布日 2022-08-30，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
-/

namespace LocalLaw.«黑龙江省».«七台河市».«七台河市机动车停车条例»

/- 原文
第十四条　住宅小区周边道路在不影响通行的条件下，公安机关交通管理部门应当施划设置免费道路停车泊位。
住宅小区周边道路具备夜间、法定节假日等时段性停车条件的，公安机关交通管理部门可以施划设置限时段免费道路停车泊位，明示临时停放时段。
-/

/- 住宅小区周边道路的免费停车泊位。不影响通行时应当施划免费泊位，具备时段性停车条件时可设置限时段免费泊位，并明示临时停放时段。 -/
def article14OrdinaryBaysRequired (residentialAdjacent trafficUnaffected : Bool) : Bool :=
  residentialAdjacent && trafficUnaffected

def article14TimedBaysCompliant
    (residentialAdjacent timeSuitable installed periodDisplayed : Bool) : Bool :=
  !installed || (residentialAdjacent && timeSuitable && periodDisplayed)

theorem article14_timed_bay_requires_notice :
    article14TimedBaysCompliant true true true false = false := by decide

example : article14TimedBaysCompliant true true true true = true := by decide
example : article14OrdinaryBaysRequired true false = false := by decide

/- 原文
第十六条　城市管理主管部门会同自然资源、住房和城乡建设、公安机关交通管理等部门，在征得相关权利人同意后，可以利用待建土地、桥下空间、边角空地等闲置场所，依法设置临时停车场。
-/

/- 利用闲置场所设置临时停车场。城市管理主管部门会同相关部门，征得权利人同意后，可依法利用闲置场所设置临时停车场。 -/
def article16MayEstablish (idleSite coordinated holderConsent lawful : Bool) : Bool :=
  idleSite && coordinated && holderConsent && lawful

theorem article16_parking_site_requires_consent :
    article16MayEstablish true true false true = false := by decide

example : article16MayEstablish true true true true = true := by decide
example : article16MayEstablish true false true true = false := by decide

/- 原文
第二十七条　违反本条例第二十二条第三项规定，占用医院、学校、商场等公众聚集场所或者城市主干路免费停车泊位持续停车超过四十八小时的，由公安机关交通管理部门和城市管理主管部门按照各自职责责令改正，拒不改正的，处一百元罚款。
-/

/- 指定免费泊位持续停车违规的处理。违反第二十二条第三项并在所列免费泊位连续停车超过48小时的，先责令改正，拒不改正处100元罚款。 -/
def article27CorrectionRequired (coveredFreeBay violatesArticle22 : Bool) (hours : Nat) : Bool :=
  coveredFreeBay && violatesArticle22 && decide (48 < hours)

def article27Fine (coveredFreeBay violatesArticle22 : Bool) (hours : Nat)
    (refusedCorrection : Bool) : Nat :=
  if article27CorrectionRequired coveredFreeBay violatesArticle22 hours && refusedCorrection
  then 100 else 0

theorem article27_exactly_48_no_fine :
    article27Fine true true 48 true = 0 := by decide

example : article27Fine true true 49 true = 100 := by decide
example : article27Fine true true 49 false = 0 := by decide

end LocalLaw.«黑龙江省».«七台河市».«七台河市机动车停车条例»
