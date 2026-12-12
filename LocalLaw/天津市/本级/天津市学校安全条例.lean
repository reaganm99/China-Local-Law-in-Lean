import Std

/- 《天津市学校安全条例》
天津市人民代表大会常务委员会 · 索引公布日 2020-09-25，施行日 2020-09-25
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
-/

namespace LocalLaw.«天津市».«天津市学校安全条例»

/- 原文
第十九条　提供学生住宿的学校应当建立健全宿舍管理制度，配备专职人员负责学生宿舍管理，落实值班、巡查责任。提供的宿舍必须符合国家有关规定，并根据男生、女生的不同特点加强对宿舍的安全管理。
-/

/- 学校提供学生住宿时的宿舍管理与住宿条件。提供住宿的学校须建立健全宿舍管理制度，配备专职管理人员，落实值班和巡查责任，保证宿舍符合国家有关规定，并根据男生、女生的不同特点加强安全管理。 -/
def dormitoryRequirementsMet (providesHousing hasRules hasDedicatedStaff
    hasDutyCoverage hasPatrol meetsNationalRules tailoredManagement : Bool) : Bool :=
  !providesHousing ||
    (hasRules && hasDedicatedStaff && hasDutyCoverage && hasPatrol &&
      meetsNationalRules && tailoredManagement)

theorem missingPatrolFails (rules staff duty national tailored : Bool) :
    dormitoryRequirementsMet true rules staff duty false national tailored = false := by
  cases rules <;> cases staff <;> cases duty <;> rfl

example : dormitoryRequirementsMet true true true true true true true = true := by decide
example : dormitoryRequirementsMet true true false true true true true = false := by decide
example : dormitoryRequirementsMet false false false false false false false = true := by decide

end LocalLaw.«天津市».«天津市学校安全条例»
