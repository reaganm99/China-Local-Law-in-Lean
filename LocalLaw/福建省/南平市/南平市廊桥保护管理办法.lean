import Std

/- 《南平市廊桥保护管理办法》
南平市人民代表大会常务委员会 · 索引公布日 2026-05-27，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
-/

namespace LocalLaw.«福建省».«南平市».«南平市廊桥保护管理办法»

/- 原文
第十二条　廊桥保护范围内不得进行除廊桥保护工程外的其他工程建设或者爆破、钻探、挖掘等作业。
因特殊情况需要在廊桥保护范围内进行前款规定的工程建设或者作业的，不得破坏廊桥安全。
-/

/- 保护范围内的非廊桥保护工程建设。该工程建设原则上禁止，因特殊情况确有需要时不得破坏廊桥安全 -/
def meetsArt12ConstructionRestriction
    (inside protectionWork specialNeed preservesSafety : Bool) : Bool :=
  !inside || protectionWork || (specialNeed && preservesSafety)

theorem unsafeExceptionalConstructionFails (preservesSafety : Bool) :
    meetsArt12ConstructionRestriction true false true preservesSafety = preservesSafety := by
  rfl

example : meetsArt12ConstructionRestriction true false true true = true := by decide
example : meetsArt12ConstructionRestriction true false false true = false := by decide
example : meetsArt12ConstructionRestriction true false true false = false := by decide

end LocalLaw.«福建省».«南平市».«南平市廊桥保护管理办法»
