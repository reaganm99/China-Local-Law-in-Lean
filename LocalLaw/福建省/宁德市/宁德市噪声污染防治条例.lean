import Std

/- 《宁德市噪声污染防治条例》
宁德市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
-/

namespace LocalLaw.«福建省».«宁德市».«宁德市噪声污染防治条例»

/- 原文
第二十三条　在噪声敏感建筑物集中区域内，禁止使用高音广播喇叭，但有下列情形之一的除外：
（一）市、县（市、区）人民政府组织或批准的庆祝、宣传活动以及大型文体活动；
（二）各类学校举办运动会、升旗仪式，以及开展广播体操、眼保健操等活动；
（三）抢险救灾等紧急情况；
（四）市、县（市、区）人民政府规定的其他特殊情形。
-/

/- 噪声敏感建筑物集中区域内使用高音广播喇叭。区域内使用高音广播喇叭原则上禁止，四类法定情形排除该条禁止 -/
def loudspeakerProhibited
    (sensitiveArea usingLoudspeaker governmentEvent schoolEvent emergency specialCase : Bool) :
    Bool :=
  sensitiveArea && usingLoudspeaker &&
    !(governmentEvent || schoolEvent || emergency || specialCase)

theorem prohibition_excludes_all_listed_exceptions
    (governmentEvent schoolEvent emergency specialCase : Bool)
    (h : loudspeakerProhibited true true governmentEvent schoolEvent emergency specialCase =
      true) :
    governmentEvent = false ∧ schoolEvent = false ∧ emergency = false ∧
      specialCase = false := by
  cases governmentEvent <;> cases schoolEvent <;> cases emergency <;> cases specialCase <;>
    simp_all [loudspeakerProhibited]

example : loudspeakerProhibited true true false false false false = true := by decide
example : loudspeakerProhibited true true false false true false = false := by decide
example : loudspeakerProhibited false true false false false false = false := by decide

end LocalLaw.«福建省».«宁德市».«宁德市噪声污染防治条例»
