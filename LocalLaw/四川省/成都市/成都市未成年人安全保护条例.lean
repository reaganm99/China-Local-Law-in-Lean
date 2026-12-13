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


/- 《成都市未成年人安全保护条例》
成都市人民代表大会常务委员会 · 施行日 2007-12-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
-/

namespace LocalLaw.«四川省».«成都市».«成都市未成年人安全保护条例».Extra24

/- 原文
第二十四条　学校应当教育学生远离具有易燃、易爆、剧毒、弧光、放射性物质等可能危及人身安全的场所，不得组织和同意学生参加可能接触易燃、易爆、剧毒、弧光、放射性物质等对人身健康有害的活动。
-/

/- 学校教育和组织限制。学校应教育远离危险场所，不得组织或同意参加可能接触有害物质等活动。 -/
def schoolHazardPrevention (schoolResponsibleForStudents educatesAwayFromHazardousPlaces doesNotOrganizeHazardousActivity doesNotApproveHazardousActivity : Bool) : Bool :=
  !(schoolResponsibleForStudents) || (educatesAwayFromHazardousPlaces && doesNotOrganizeHazardousActivity && doesNotApproveHazardousActivity)
theorem schoolHazardPreventionRequired (educatesAwayFromHazardousPlaces doesNotOrganizeHazardousActivity doesNotApproveHazardousActivity : Bool) :
    schoolHazardPrevention true educatesAwayFromHazardousPlaces doesNotOrganizeHazardousActivity doesNotApproveHazardousActivity = true ↔ educatesAwayFromHazardousPlaces = true ∧ doesNotOrganizeHazardousActivity = true ∧ doesNotApproveHazardousActivity = true := by
  simp [schoolHazardPrevention, Bool.and_eq_true, and_assoc]
example : schoolHazardPrevention true true true true = true := by decide
example : schoolHazardPrevention true false true true = false := by decide

/- 原文
第五十五条　学校周边200米以内不得设置有毒、有害、易燃、易爆等具有高度危险性的设施设备。
5.  法律责任
-/

/- 高度危险设施的学校周边限制。学校周边二百米以内不得设置高度危险性设施。米为距离单位。 -/
def dangerousFacilityBanned (distanceMetres : Nat) (highlyHazardous : Bool) : Bool :=
  highlyHazardous && decide (distanceMetres ≤ 200)
theorem schoolDangerFacilityBoundary (distanceMetres : Nat) :
    dangerousFacilityBanned distanceMetres true = true ↔ distanceMetres ≤ 200 := by simp [dangerousFacilityBanned]
example : dangerousFacilityBanned 200 true = true := by decide
example : dangerousFacilityBanned 201 true = false := by decide

end LocalLaw.«四川省».«成都市».«成都市未成年人安全保护条例».Extra24
