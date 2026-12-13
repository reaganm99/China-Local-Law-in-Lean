import Std

/- 《昌都市城市绿化条例》
昌都市人民代表大会常务委员会 · 索引公布日 2020-09-30，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
-/

namespace LocalLaw.«西藏自治区».«昌都市».«昌都市城市绿化条例»

/- 原文
第一条　为了促进昌都市城市绿化事业的发展，改善生态环境、美化生活环境、增进人民身心健康，根据《中华人民共和国城乡规划法》《城市绿化条例》等法律法规,结合本市实际制定本条例。
-/

/- 立法目的。列举本条例旨在实现的目标 -/
inductive GreeningPurpose where
  | developUrbanGreening | improveEcology | beautifyLivingEnvironment | improveHealth | regulateTax
  deriving DecidableEq
def isGreeningPurpose (purpose : GreeningPurpose) : Bool :=
  purpose != .regulateTax
theorem ecologicalImprovementIsPurpose : isGreeningPurpose .improveEcology = true := by decide
example : isGreeningPurpose .improveHealth = true := by decide
example : isGreeningPurpose .regulateTax = false := by decide

/- 原文
第三十二条　百年以上树龄的树木，稀有、珍贵树木，具有历史价值或重要纪念意义的树木，均属古树名木。
五十年至一百年树龄的树木属于古树后续资源。
-/

/- 古树名木及后续资源。按树龄与特殊价值区分保护对象 -/
def ancientOrNotableTree (age : Nat) (rare precious historical commemorative : Bool) : Bool :=
  decide (100 ≤ age) || rare || precious || historical || commemorative
def futureAncientTree (age : Nat) : Bool := decide (50 ≤ age ∧ age ≤ 100)
theorem centenarianTreeQualifies (age : Nat) (h : 100 ≤ age) :
    ancientOrNotableTree age false false false false = true := by
  simp [ancientOrNotableTree, h]
example : futureAncientTree 50 = true := by decide
example : futureAncientTree 49 = false := by decide
example : ancientOrNotableTree 20 false false true false = true := by decide
example : ancientOrNotableTree 99 false false false false = false := by decide

end LocalLaw.«西藏自治区».«昌都市».«昌都市城市绿化条例»
