import Std

/- 《徐州市青年发展促进条例》
徐州市人民代表大会常务委员会 · 索引公布日 2026-10-20，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市青年发展促进条例»

/- 原文
第二条　本市行政区域内青年发展促进工作适用本条例。
本条例所称青年，年龄范围在十四周岁以上、三十五周岁以下。涉及婚姻家庭、未成年人保护、就业创业等领域时，法律、法规、规章和政策另有规定的，适用其规定。
-/

/- 适用范围与年龄。市内青年发展促进工作按十四至三十五周岁（含两端）认定青年，相应领域另有规定时适用该规定 -/
def youthAgeUnderArticle2 (age : Nat) (specialRule : Option Bool) : Bool :=
  specialRule.getD (decide (14 ≤ age ∧ age ≤ 35))

theorem ordinaryYouthAgeIncludesBothBounds :
    youthAgeUnderArticle2 14 none = true ∧ youthAgeUnderArticle2 35 none = true := by
  decide

example : youthAgeUnderArticle2 13 none = false := by decide
example : youthAgeUnderArticle2 36 none = false := by decide
example : youthAgeUnderArticle2 16 (some false) = false := by decide

/- 原文
第四十一条　共产主义青年团应当会同有关部门和单位加强青年服务平台建设，整合教育培训、就业创业、社会生活等场景，提升检索功能，及时发布青年发展政策信息。
-/

/- 青年服务平台。共青团会同有关部门和单位建设平台，整合教育培训、就业创业、社会生活等场景，并提升检索功能、及时发布政策信息 -/
def youthPlatformRequirementsMet
    (jointConstruction education employment social search timelyPublication : Bool) : Bool :=
  jointConstruction && education && employment && social && search && timelyPublication

theorem youthPlatformRequiresSearchImprovement (search : Bool) :
    youthPlatformRequirementsMet true true true true search true = search := by
  cases search <;> rfl

example : youthPlatformRequirementsMet true true true true true true = true := by decide
example : youthPlatformRequirementsMet true true true true false true = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市青年发展促进条例»
