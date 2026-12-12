import Std

/- 《天津市促进智能制造发展条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-09-27，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
-/

namespace LocalLaw.«天津市».«天津市促进智能制造发展条例»

/- 原文
第六条　市工业和信息化部门应当组织编制本市智能制造发展规划，明确智能制造发展的总体目标、主要任务、工作重点和保障措施，报市人民政府批准后实施。
区人民政府可以组织编制本行政区域智能制造发展规划，并与本市智能制造发展规划相衔接。
-/

/- 第一款市级智能制造发展规划。规划应明确总体目标、主要任务、工作重点和保障措施，实施前须经市人民政府批准 -/
def implementationCheck (goals tasks priorities safeguards approved : Bool) : Bool :=
  goals && tasks && priorities && safeguards && approved

theorem approvalRequired (goals tasks priorities safeguards : Bool) :
    implementationCheck goals tasks priorities safeguards false = false := by
  simp [implementationCheck]

example : implementationCheck true true true true true = true := by decide
example : implementationCheck true true true false true = false := by decide

end LocalLaw.«天津市».«天津市促进智能制造发展条例»
