import Std

/- 《宁夏回族自治区征兵工作条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2024-08-01，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区征兵工作条例»

/- 原文
第三十二条　县级以上人民政府可以采取购买人身意外伤害保险等措施，为应征公民提供相应的权益保障。应征公民按照兵役机关通知，返乡、返校参加应征的，应征地县级人民政府兵役机关可以按照有关规定给予差旅费补助。
-/

/- 第二款差旅费补助。应征公民依通知返乡或返校参加应征的，应征地县级人民政府兵役机关可以按照有关规定给予差旅费补助。 -/
def travelSubsidyConditions
    (followedNotice returnedHome returnedToSchool participated meetsRules : Bool) : Bool :=
  followedNotice && (returnedHome || returnedToSchool) && participated && meetsRules

theorem travelSubsidyForNotifiedReturnToSchool (returnedHome : Bool) :
    travelSubsidyConditions true returnedHome true true true = true := by
  cases returnedHome <;> rfl

example : travelSubsidyConditions true true false true true = true := by decide
example : travelSubsidyConditions false true true true true = false := by decide
example : travelSubsidyConditions true false false true true = false := by decide

/- 原文
第三十三条　普通高等学校学生被征集服现役，享有复学升学、考研加分、学费资助和减免、就业创业扶持等优惠政策；学校可以结合实际，制定本校鼓励学生应征入伍的优待措施。
-/

/- 普通高校学生教育及就业待遇。普通高校学生被征集服现役的，享有复学升学、考研加分、学费资助和减免及就业创业扶持等政策待遇。 -/
inductive StudentPolicy where
  | continuedEducation
  | graduateExamBonus
  | tuitionSupport
  | employmentSupport

def studentPolicyCovered
    (ordinaryHigherEducationStudent qualifyingStatus : Bool) (_policy : StudentPolicy) : Bool :=
  ordinaryHigherEducationStudent && qualifyingStatus

theorem coveredStudentReceivesAllListedPolicyCategories
    (policy : StudentPolicy) : studentPolicyCovered true true policy = true := by
  rfl

example : studentPolicyCovered true true .tuitionSupport = true := by decide
example : studentPolicyCovered false true .continuedEducation = false := by decide
example : studentPolicyCovered true false .employmentSupport = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区征兵工作条例»
