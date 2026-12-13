import Std

/- 《辽宁省水土保持条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-04-01，施行日 2020-04-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省水土保持条例»

/- 原文
第九条　下列区域应当划入水土流失重点预防区：
（一）一、二级饮用水水源保护区，水源涵养区，河流源头区；
（二）水库库区，湖泊、湿地保护区；
（三）自然保护区、风景名胜区以及地质公园、森林公园；
（四）其他水土流失潜在危险较大，对区域防洪安全、水资源安全、生态安全或者人居环境等有重大影响的区域。
-/

/- 第四项。其他区域同时具有较大的潜在水土流失危险和所列重大影响时，应当划入重点预防区。 -/
structure PreventionAreaFacts where
  highPotentialErosionRisk : Bool
  majorFloodSafetyImpact : Bool
  majorWaterResourceImpact : Bool
  majorEcologicalSafetyImpact : Bool
  majorLivingEnvironmentImpact : Bool
  otherMajorImpact : Bool

def classifyOtherPreventionArea (facts : PreventionAreaFacts) : Bool :=
  facts.highPotentialErosionRisk &&
    (facts.majorFloodSafetyImpact || facts.majorWaterResourceImpact ||
     facts.majorEcologicalSafetyImpact || facts.majorLivingEnvironmentImpact ||
     facts.otherMajorImpact)

theorem livingEnvironmentImpactQualifies (facts : PreventionAreaFacts)
    (risk : facts.highPotentialErosionRisk = true)
    (impact : facts.majorLivingEnvironmentImpact = true) :
    classifyOtherPreventionArea facts = true := by
  simp [classifyOtherPreventionArea, risk, impact]

example : classifyOtherPreventionArea ⟨true, false, false, true, false, false⟩ = true := by decide
example : classifyOtherPreventionArea ⟨false, true, true, true, true, true⟩ = false := by decide

/- 原文
第十条　下列区域应当划入水土流失重点治理区：
（一）水土流失严重的荒山、荒沟、荒丘、荒滩；
（二）侵蚀沟道密集、森林植被严重退化、土地沙化严重的区域；
（三）崩塌、滑坡危险区和泥石流易发区；
（四）矿山开采等人为活动造成严重水土流失的区域；
（五）其他水土流失严重、对经济社会发展产生严重影响的区域。
-/

/- 第四、五项。人为活动造成严重水土流失的区域和其他水土流失严重并对经济社会发展产生严重影响的区域应当划入重点治理区。 -/
def classifyErosionControlAreaUnderLastTwoItems
    (severeErosion humanCaused seriousDevelopmentImpact : Bool) : Bool :=
  severeErosion && (humanCaused || seriousDevelopmentImpact)

theorem humanCausedSevereErosionQualifies (seriousDevelopmentImpact : Bool) :
    classifyErosionControlAreaUnderLastTwoItems true true seriousDevelopmentImpact = true := by
  simp [classifyErosionControlAreaUnderLastTwoItems]

example : classifyErosionControlAreaUnderLastTwoItems true false true = true := by decide
example : classifyErosionControlAreaUnderLastTwoItems true false false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省水土保持条例»
