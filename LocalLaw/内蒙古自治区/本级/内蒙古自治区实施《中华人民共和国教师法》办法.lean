import Std

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-05-21，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国教师法》办法»

/- 原文
第五条　教师队伍建设坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，落实立德树人根本任务，健全师德师风建设长效机制。
教师应当忠诚于人民的教育事业，享有教师法规定的权利，履行教师法规定的义务，弘扬教育家精神，有理想信念、有道德情操、有扎实学识、有仁爱之心，做学生锤炼品格、学习知识、创新思维、奉献祖国的引路人。
-/

/- 教师队伍建设及师德师风机制。本模型检验队伍建设所列四项要求是否同时纳入。 -/
def teacherDevelopment (partyLeadership communityFocus moralEducation longTermEthics : Bool) : Bool :=
  partyLeadership && communityFocus && moralEducation && longTermEthics

theorem teacherDevelopmentNeedsEveryElement (a b c d : Bool) :
    teacherDevelopment a b c d = true ↔
      a = true ∧ b = true ∧ c = true ∧ d = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

example : teacherDevelopment true true true true = true := by decide
example : teacherDevelopment true true true false = false := by decide

/- 原文
第六条　全社会应当尊重教师、重视教育，减轻教师非教育教学负担，保障教师潜心教书、静心育人。
教师应当遵循教育规律，遵守职业道德，平等对待学生，不得体罚或者变相体罚学生，不得侮辱学生人格。
-/

/- 教师对待学生的行为要求。同时检验遵循教育规律、职业道德、平等对待以及三项禁止行为。 -/
def studentTreatment (educationRules professionalEthics equalTreatment
    corporalPunishment disguisedPunishment insults : Bool) : Bool :=
  educationRules && professionalEthics && equalTreatment &&
    !corporalPunishment && !disguisedPunishment && !insults

theorem disguisedPunishmentViolates (insults : Bool) :
    studentTreatment true true true false true insults = false := by
  cases insults <;> decide

example : studentTreatment true true true false false false = true := by decide
example : studentTreatment true true true false false true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国教师法》办法»
