import Std

/- 《邢台市家庭教育促进条例》
邢台市人民代表大会常务委员会 · 索引公布日 2026-06-15，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市家庭教育促进条例»

/- 原文
第三十七条　中小学校、幼儿园应当重点关注留守未成年人和困境未成年人的特殊需求，帮助、指导其父母或者其他监护人实施家庭教育。
-/

/- 特定未成年人的家庭教育支持。在中小学校和幼儿园中，留守或困境任一情形触发重点关注及向父母或其他监护人提供帮助指导的要求 -/
def needsTargetedFamilyEducationSupport
    (primaryOrSecondarySchool kindergarten leftBehind inDifficulty : Bool) : Bool :=
  (primaryOrSecondarySchool || kindergarten) && (leftBehind || inDifficulty)

theorem targetedFamilyEducationSupportConditions
    (school kindergarten leftBehind inDifficulty : Bool) :
    needsTargetedFamilyEducationSupport school kindergarten leftBehind inDifficulty = true ↔
      (school = true ∨ kindergarten = true) ∧ (leftBehind = true ∨ inDifficulty = true) := by
  cases school <;> cases kindergarten <;> cases leftBehind <;> cases inDifficulty <;> decide

example : needsTargetedFamilyEducationSupport false true false true = true := by decide
example : needsTargetedFamilyEducationSupport true false false false = false := by decide

/- 原文
第三十九条　具备条件的中小学校、幼儿园应当在教育行政部门的指导下，为家庭教育指导服务站点开展公益性家庭教育指导服务提供师资、课程等支持。
-/

/- 公益性家庭教育指导服务支持。具备条件的中小学校和幼儿园在教育行政部门指导下为站点开展公益指导服务提供师资、课程等支持 -/
def publicFamilyEducationSupportSatisfied
    (school kindergarten capable underEducationGuidance providesSupport : Bool) : Bool :=
  !((school || kindergarten) && capable) || (underEducationGuidance && providesSupport)

theorem publicFamilyEducationSupportRequirements (guidance support : Bool) :
    publicFamilyEducationSupportSatisfied false true true guidance support = true ↔
      guidance = true ∧ support = true := by
  cases guidance <;> cases support <;> decide

example : publicFamilyEducationSupportSatisfied true false true true true = true := by decide
example : publicFamilyEducationSupportSatisfied false true true false true = false := by decide
example : publicFamilyEducationSupportSatisfied false true false true false = true := by decide

end LocalLaw.«河北省».«邢台市».«邢台市家庭教育促进条例»
