import Std

/- 《内蒙古自治区家庭教育促进条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-12-27，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区家庭教育促进条例»

/- 原文
第八条　未成年人的父母或者其他监护人承担对未成年人实施家庭教育的主体责任,应当针对不同年龄段未成年人的身心发展特点，用正确思想、方法和行为教育未成年人养成良好思想、品行和习惯。
-/

/- 未成年人家庭教育。父母或其他监护人承担主体责任。所实施的教育应针对不同年龄段的身心发展特点，并使用正确思想、方法和行为。 -/
def familyEducationRequirements (ageAdjusted correctThinking correctMethods correctConduct : Bool) : Bool :=
  ageAdjusted && correctThinking && correctMethods && correctConduct

theorem ageAppropriateEducation (a t m c : Bool) :
    familyEducationRequirements a t m c = true ↔
      a = true ∧ t = true ∧ m = true ∧ c = true := by
  cases a <;> cases t <;> cases m <;> cases c <;> decide

example : familyEducationRequirements true true true true = true := by decide
example : familyEducationRequirements false true true true = false := by decide
example : familyEducationRequirements true true false true = false := by decide

/- 原文
第二十条　未成年人的父母或者其他监护人应当参加有关国家机关、医疗保健机构、群团组织、嘎查村民委员会、居民委员会、学校和幼儿园开展的家庭教育指导活动，接受家庭教育指导。
未成年人的父母或者其他监护人参加家庭教育指导活动，其所在单位应当予以支持。
-/

/- 家庭教育指导活动的单位支持。未成年人的父母或其他监护人参加家庭教育指导活动时，所在单位应当予以支持。 -/
def employerSupportTriggered
    (parent otherGuardian attendsGuidance : Bool) : Bool :=
  (parent || otherGuardian) && attendsGuidance

theorem otherGuardianTriggersEmployerSupport (parent attendsGuidance : Bool) :
    employerSupportTriggered parent true attendsGuidance = attendsGuidance := by
  simp [employerSupportTriggered]

example : employerSupportTriggered false true true = true := by decide
example : employerSupportTriggered true false false = false := by decide
example : employerSupportTriggered false false true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区家庭教育促进条例»
