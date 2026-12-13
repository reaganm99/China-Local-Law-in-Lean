import Std

/- 《呼和浩特市就业促进条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2025-12-05，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市就业促进条例»

/- 原文
第二十二条　市、旗县区人民政府人力资源和社会保障行政部门对离校两年内的高校毕业生、就业困难人员、返乡入乡农牧民工、退役军人等人员，首次创办小微企业或者从事个体经营的，根据正常运营时间和吸纳就业人数，按照规定给予创业补贴。
-/

/- 高校毕业生首次创业。将离校两年内和首次经营形态作为本条所列高校毕业生申请情形的条件，保留运营时间和吸纳就业人数供依规定评定。 -/
inductive BusinessForm where
  | microOrSmallEnterprise | individualBusiness | other

def graduateSubsidyBranch (yearsSinceLeaving : Nat) (firstBusiness : Bool)
    (form : BusinessForm) : Bool :=
  decide (yearsSinceLeaving ≤ 2) && firstBusiness &&
    (match form with
    | .microOrSmallEnterprise | .individualBusiness => true
    | .other => false)

theorem outsideGraduateWindow (years : Nat) (firstBusiness : Bool) (form : BusinessForm)
    (late : 2 < years) : graduateSubsidyBranch years firstBusiness form = false := by
  simp [graduateSubsidyBranch, Nat.not_le.mpr late]

example : graduateSubsidyBranch 2 true .individualBusiness = true := by decide
example : graduateSubsidyBranch 1 false .microOrSmallEnterprise = false := by decide

/- 原文
第四十八条　妇女依法享有与男子平等的劳动权利。保障妇女在就业创业、职业发展、技能培训、劳动报酬、职业健康与安全等方面的权益。
用人单位招用人员，除国家规定的不适合妇女的工种或者岗位外，不得以性别为由拒绝录用妇女或者提高对妇女的录用标准；不得以婚姻、生育状况作为录用条件；不得在劳动合同和规章制度中规定限制女职工结婚、生育的内容。
-/

/- 用人单位招用人员的性别与婚育条件。国家规定的不适合妇女的工种或者岗位例外仅用于性别拒录和提高录用标准两项。 -/
inductive HiringAction where
  | sexBasedRefusal | sexBasedHigherStandard | marriageCondition | birthCondition

def prohibitedHiringAction (nationalJobException : Bool) : HiringAction → Bool
  | .sexBasedRefusal | .sexBasedHigherStandard => !nationalJobException
  | .marriageCondition | .birthCondition => true

theorem exceptionPreservesMaritalAndBirthBan :
    prohibitedHiringAction true .marriageCondition = true ∧
      prohibitedHiringAction true .birthCondition = true := by decide

example : prohibitedHiringAction false .sexBasedHigherStandard = true := rfl
example : prohibitedHiringAction true .sexBasedRefusal = false := rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市就业促进条例»
