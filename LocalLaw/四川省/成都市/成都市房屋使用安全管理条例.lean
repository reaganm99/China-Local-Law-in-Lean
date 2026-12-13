import Std

/- 《成都市房屋使用安全管理条例》
成都市人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-07-30
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
-/

namespace LocalLaw.«四川省».«成都市».«成都市房屋使用安全管理条例»

/- 原文
第十一条　业主和国有、集体所有房屋的所有权行使人，可以与房屋实际使用人约定房屋使用安全责任，但不得以此为由拒不承担房屋使用安全责任。
-/

/- 所有权义务与使用人约定。业主和国有集体房屋所有权行使人可与实际使用人约定，但不得据此拒绝自身义务 -/
def housingSafetyResponsibilityPersists (ownerOrPublicCollectiveRightsHolder statutoryHousingSafetyResponsibility : Bool) : Bool :=
  ownerOrPublicCollectiveRightsHolder && statutoryHousingSafetyResponsibility

theorem housingSafetyResponsibilityPersistsBoundary :
    housingSafetyResponsibilityPersists true true = true ∧ housingSafetyResponsibilityPersists true false = false := by decide

example : housingSafetyResponsibilityPersists true true = true := by decide
example : housingSafetyResponsibilityPersists true false = false := by decide

/- 原文
第十七条　自建房屋的使用安全监督管理，不适用本章规定。
-/

/- 自建房安全监管排除本章。自建房使用安全监督管理不适用本章 -/
def selfBuiltHousingChapterExclusion (selfBuiltHouse useSafetyOversight : Bool) : Bool :=
  selfBuiltHouse && useSafetyOversight

theorem selfBuiltHousingChapterExclusionBoundary :
    selfBuiltHousingChapterExclusion true true = true ∧ selfBuiltHousingChapterExclusion true false = false := by decide

example : selfBuiltHousingChapterExclusion true true = true := by decide
example : selfBuiltHousingChapterExclusion true false = false := by decide

end LocalLaw.«四川省».«成都市».«成都市房屋使用安全管理条例»
