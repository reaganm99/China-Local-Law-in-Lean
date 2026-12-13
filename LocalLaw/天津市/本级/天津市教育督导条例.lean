import Std

/- 《天津市教育督导条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-11-29，施行日 2021-11-29
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
-/

namespace LocalLaw.«天津市».«本级».«天津市教育督导条例»

/- 原文
第六条　市、区人民政府任命的专职督学和教育督导委员会聘任的兼职督学，受教育督导委员会指派实施教育督导。
教育督导委员会聘任的首席督学、督学顾问，负责督导活动的专业指导工作。
-/

/- 受指派督导及专业指导的人员分工。受任命专职督学或受聘兼职督学由督导委员会指派实施督导，受聘首席督学及顾问负责专业指导 -/
def supervisoryAssignment (appointedFullTime recruitedPartTime assignedByCommittee : Bool) : Bool :=
  (appointedFullTime || recruitedPartTime) && assignedByCommittee

theorem supervisoryAssignmentBoundary :
    supervisoryAssignment true true true = true ∧ supervisoryAssignment true true false = false := by decide

example : supervisoryAssignment true true true = true := by decide
example : supervisoryAssignment true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市教育督导条例»
