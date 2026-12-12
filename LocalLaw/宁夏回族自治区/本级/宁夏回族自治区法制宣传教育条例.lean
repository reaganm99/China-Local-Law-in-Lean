import Std

/- 《宁夏回族自治区法制宣传教育条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2005-01-10
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区法制宣传教育条例»

/- 原文
第十七条　教育行政部门应当将法制宣传教育的内容列入教学大纲，并组织实施，做到计划、教材、课时、师资落实。
各类学校应当根据教学大纲和教育特点，保证完成法制教育课时教学任务，组织参加社会实践活动，提高青少年的法律素质。
国家机关、社会团体和其他组织应当结合各自的职能，加强对青少年的法制宣传教育工作，健全和完善学校、家庭、社会共同参与、齐抓共管的工作制度。
-/

/- 教育行政部门的教学实施保障。把内容列入教学大纲并组织实施，同时落实计划、教材、课时和师资。 -/
def teachingReady (inSyllabus implemented plan materials hours teachers : Bool) : Bool :=
  inSyllabus && implemented && plan && materials && hours && teachers

theorem teachingHoursRequired (inSyllabus implemented plan materials teachers : Bool) :
    teachingReady inSyllabus implemented plan materials false teachers = false := by
  simp [teachingReady]

example : teachingReady true true true true true true = true := by decide
example : teachingReady true true true true false true = false := by decide

/- 原文
第二十四条　行政执法人员应当经法律知识考试或者考核合格后，方可授予执法资格；考试、考核由有关主管部门组织实施。
-/

/- 行政执法资格的法律知识测评前置条件。法律知识考试合格或考核合格，满足授予资格的测评前置条件。 -/
def assessmentPassed (examPassed evaluationPassed : Bool) : Bool :=
  examPassed || evaluationPassed

theorem eitherAssessmentSuffices (examPassed evaluationPassed : Bool)
    (passed : examPassed = true ∨ evaluationPassed = true) :
    assessmentPassed examPassed evaluationPassed = true := by
  rcases passed with h | h <;> simp [assessmentPassed, h]

example : assessmentPassed false true = true := by decide
example : assessmentPassed false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区法制宣传教育条例»
