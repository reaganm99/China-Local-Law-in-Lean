import Std

/- 《浙江省义务教育条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-09-30，施行日 2021-09-30
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
-/

namespace LocalLaw.«浙江省».«本级».«浙江省义务教育条例»

/- 原文
第四十六条　县级以上人民政府未依法履行义务教育经费保障职责，或者未按照国家和省规定制定、调整学校设置规划的，由上级人民政府责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 县级以上人民政府未履行义务教育经费保障或学校设置规划职责。两种违法情形任一触发上级人民政府责令限期改正，情节严重时并触发责任人员处分 -/
def art46Consequences (fundingFailure planningFailure serious : Bool) : Bool × Bool :=
  let violation := fundingFailure || planningFailure
  (violation, violation && serious)

theorem fundingFailureRequiresCorrection (planningFailure serious : Bool) :
    (art46Consequences true planningFailure serious).1 = true := rfl

example : art46Consequences false true true = (true, true) := by decide
example : art46Consequences false false true = (false, false) := by decide
example : art46Consequences true false false = (true, false) := by decide

/- 原文
第四十七条　县级以上人民政府教育主管部门将学校分为重点学校和非重点学校，或者以学科考试成绩、升学率作为考评学校、教师的单一标准的，由本级人民政府或者上级人民政府教育主管部门责令限期改正、通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 县级以上人民政府教育主管部门对学校分类或以单一标准考评学校和教师。划分重点与非重点学校、单以学科考试成绩考评或单以升学率考评的，触发责令限期改正与通报批评。情节严重的，触发责任人员处分 -/
def art47Consequences
    (keySchoolDivision soleExamCriterion soleAdmissionCriterion serious : Bool) :
    Bool × Bool × Bool :=
  let violation := keySchoolDivision || soleExamCriterion || soleAdmissionCriterion
  (violation, violation, violation && serious)

theorem seriousSoleAdmissionCriterionTriggersAllConsequences
    (division exams : Bool) :
    art47Consequences division exams true true = (true, true, true) := by
  cases division <;> cases exams <;> decide

example : art47Consequences false true false false = (true, true, false) := by decide
example : art47Consequences false false false true = (false, false, false) := by decide

end LocalLaw.«浙江省».«本级».«浙江省义务教育条例»
