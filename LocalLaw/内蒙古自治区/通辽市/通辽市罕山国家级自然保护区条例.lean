import Std

/- 《通辽市罕山国家级自然保护区条例》
通辽市人民代表大会常务委员会 · 索引公布日 2025-04-10，施行日 2025-04-10
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市罕山国家级自然保护区条例»

/- 原文
第十一条　实验区可以从事科学研究、教学实习、参观考察、旅游以及驯化、繁殖珍稀、濒危野生动植物等活动。
合法持有草原承包经营权证或者依法取得草原经营权的单位和个人，按照保护区管理机构的规定，可以在实验区割草。
-/

/- 实验区割草。在实验区内，合法持有草原承包经营权证或者依法取得草原经营权的单位和个人，按照保护区管理机构的规定，可以割草。 -/
def mayMowInExperimentalZone
    (inExperimentalZone compliesWithAuthorityRules holdsLawfulCertificate hasLawfulOperatingRight : Bool) : Bool :=
  inExperimentalZone && compliesWithAuthorityRules && (holdsLawfulCertificate || hasLawfulOperatingRight)

theorem mow_with_either_lawful_basis (certificate operatingRight : Bool)
    (basis : certificate = true ∨ operatingRight = true) :
    mayMowInExperimentalZone true true certificate operatingRight = true := by
  rcases basis with h | h
  · simp [mayMowInExperimentalZone, h]
  · simp [mayMowInExperimentalZone, h]

example : mayMowInExperimentalZone true true true false = true := rfl
example : mayMowInExperimentalZone true true false true = true := rfl
example : mayMowInExperimentalZone true true false false = false := rfl
example : mayMowInExperimentalZone true false true false = false := rfl
example : mayMowInExperimentalZone false true false true = false := rfl

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市罕山国家级自然保护区条例»
