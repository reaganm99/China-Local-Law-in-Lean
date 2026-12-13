import Std

/- 《金昌市乡村清洁条例》
金昌市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
-/

namespace LocalLaw.«甘肃省».«金昌市».«金昌市乡村清洁条例»

/- 原文
第三条　乡村清洁工作遵循政府主导、村民主体、社会参与、多元投入、因地制宜的原则。
-/

/- 乡村清洁工作的原则。将政府主导、村民主体、社会参与、多元投入、因地制宜作为共同原则。 -/
def followsRuralCleaningPrinciples (governmentLed villagerCentered publicParticipation diversifiedFunding locallyAdapted : Bool) : Bool :=
  governmentLed && villagerCentered && publicParticipation && diversifiedFunding && locallyAdapted

theorem followsRuralCleaningPrinciples_rule (governmentLed villagerCentered publicParticipation diversifiedFunding locallyAdapted : Bool) : followsRuralCleaningPrinciples governmentLed villagerCentered publicParticipation diversifiedFunding locallyAdapted = (governmentLed && villagerCentered && publicParticipation && diversifiedFunding && locallyAdapted) := by rfl

example : followsRuralCleaningPrinciples true true true true true = true := by decide
example : followsRuralCleaningPrinciples true false true true true = false := by decide

/- 原文
第十九条　乡村畜禽养殖场应当按照国家有关规定配套建设粪污收集处置设施，并正常运转。
畜禽养殖户应当及时对畜禽粪污、畜禽尸体等进行收集、贮存、清运，不得污染环境。
畜禽散养密集区所在地县（区）、乡（镇）人民政府应当组织对畜禽粪污进行分户收集、集中处理利用。县（区）人民政府组织确定本行政区域的畜禽散养密集区。
染疫畜禽以及染疫畜禽排泄物、染疫畜禽产品、病死或者死因不明的畜禽尸体等病害畜禽养殖废弃物，应当依照有关规定进行无害化处理。
鼓励采取粪肥还田、种养结合等方式消纳利用畜禽养殖废弃物，促进畜禽粪污等废弃物就地就近资源化利用。
鼓励乡村畜禽养殖实行圈养，做到人畜禽分离。
鼓励社会经济组织建设病死畜禽无害化处理中心。
-/

/- 畜禽散养密集区的行政组织职责。县区政府确定本行政区域的畜禽散养密集区。 -/
def determinesLocalConcentratedArea (countyGovernment withinJurisdiction : Bool) : Bool :=
  countyGovernment && withinJurisdiction

theorem determinesLocalConcentratedArea_rule (countyGovernment withinJurisdiction : Bool) : determinesLocalConcentratedArea countyGovernment withinJurisdiction = (countyGovernment && withinJurisdiction) := by rfl

example : determinesLocalConcentratedArea true true = true := by decide
example : determinesLocalConcentratedArea true false = false := by decide

end LocalLaw.«甘肃省».«金昌市».«金昌市乡村清洁条例»
