import Std

/- 《成都市未成年人安全保护条例》
成都市人民代表大会常务委员会 · 施行日 2007-12-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
-/

namespace LocalLaw.«四川省».«成都市».«成都市未成年人安全保护条例»

/- 原文
第二条　本条例所称的"安全"，是指未成年人的生命、身体的人身安全。
-/

/- 安全定义。安全限于未成年人的生命和身体人身安全。 -/
inductive ProtectedInterest where
  | life | body | property
def coveredSafety (minor : Bool) (interest : ProtectedInterest) : Bool :=
  minor && (match interest with
    | .life | .body => true
    | .property => false)
theorem propertyOutsidePersonalSafety (minor : Bool) :
    coveredSafety minor .property = false := by
  cases minor <;> decide
example : coveredSafety true .body = true := by decide
example : coveredSafety false .life = false := by decide

/- 原文
第三条　未成年人的安全保护贯彻预防为主，教育和保护相结合的原则。
-/

/- 安全保护原则。以预防为主并将教育与保护结合。 -/
def protectionPrinciples (prevention education protection : Bool) : Bool :=
  prevention && (education && protection)
theorem preventionRequired (education protection : Bool) :
    protectionPrinciples false education protection = false := by
  rfl
example : protectionPrinciples true true true = true := by decide
example : protectionPrinciples true false true = false := by decide

/- 原文
第五十六条　未成年人的父母或者其他监护人，违反本条例第二章规定的，有关部门、单位依法给予批评教育。
-/

/- 监护人责任。未成年人的父母或其他监护人违反第二章规定的，由有关部门、单位依法给予批评教育。 -/
inductive CareRole where
  | parent | otherGuardian | thirdParty
def criticismAndEducationApplies (role : CareRole) (minor chapterTwoBreach : Bool) : Bool :=
  minor && chapterTwoBreach && (match role with
    | .parent | .otherGuardian => true
    | .thirdParty => false)
theorem chapterTwoBreachByGuardian :
    criticismAndEducationApplies .otherGuardian true true = true := by decide
example : criticismAndEducationApplies .parent true true = true := by decide
example : criticismAndEducationApplies .parent true false = false := by decide

end LocalLaw.«四川省».«成都市».«成都市未成年人安全保护条例»
