import Std

/- 《大连港口条例》
大连市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f8a2483942
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
-/

namespace LocalLaw.«辽宁省».«大连市».«大连港口条例»

/- 原文
第十条　使用港口岸线的单位或者个人，应当采取措施防止和减少地质灾害、环境污染和生态破坏，依法履行港口岸线环境保护和恢复治理义务。
-/

/- 港口岸线环境保护和恢复治理。港口岸线使用单位或个人应采取三类防减措施，并依法履行环境保护和恢复治理义务 -/
def shorelineUserComplies (preventsAndMitigatesGeologicalHazards
    preventsAndMitigatesPollution preventsAndMitigatesEcologicalDamage
    fulfillsEnvironmentalProtection fulfillsRestoration : Bool) : Bool :=
  preventsAndMitigatesGeologicalHazards && preventsAndMitigatesPollution &&
    preventsAndMitigatesEcologicalDamage && fulfillsEnvironmentalProtection &&
    fulfillsRestoration

theorem shorelineUseRequiresRestoration (hazards pollution ecology protection : Bool) :
    shorelineUserComplies hazards pollution ecology protection false = false := by
  simp [shorelineUserComplies]

example : shorelineUserComplies true true true true true = true := by decide
example : shorelineUserComplies true true true true false = false := by decide

/- 原文
第二十一条　对在本市从事铁海联运、中转运输、航线开发等活动的单位或者个人给予政策扶持，鼓励并帮助企业建设内陆集疏运体系。
-/

/- 首句对交通运输活动的政策扶持。在大连市从事铁海联运、中转运输、航线开发等活动的单位或个人属于政策扶持范围 -/
def receivesPortPolicySupport (operatesInDalian railSeaIntermodal transferTransport
    routeDevelopment otherCoveredActivity : Bool) : Bool :=
  operatesInDalian &&
    (railSeaIntermodal || transferTransport || routeDevelopment || otherCoveredActivity)

theorem portPolicySupportIffLocalCoveredActivity (localActivity intermodal transfer route other : Bool) :
    receivesPortPolicySupport localActivity intermodal transfer route other = true ↔
      localActivity = true ∧
        (intermodal = true ∨ transfer = true ∨ route = true ∨ other = true) := by
  cases localActivity <;> cases intermodal <;> cases transfer <;> cases route <;> cases other <;> decide

example : receivesPortPolicySupport true false true false false = true := by decide
example : receivesPortPolicySupport false true false false false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连港口条例»
