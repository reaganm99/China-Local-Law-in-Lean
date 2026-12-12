import Std

/- 《丽水市大窑龙泉窑遗址保护条例》
丽水市人民代表大会常务委员会 · 索引公布日 2019-12-18，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市大窑龙泉窑遗址保护条例»

/- 原文
第十条　大窑龙泉窑遗址保护范围、建设控制地带和环境控制区根据遗址保护规划，由所在地县（市）人民政府依法竖立标志碑和界桩，并向社会公布。禁止任何单位和个人刻划、涂污或者擅自移动、拆除标志碑和界桩。
大窑龙泉窑遗址保护范围、建设控制地带、环境控制区四至范围根据考古发现或者研究成果需要进行调整时，按原批准程序报批。
-/

/- 保护分区四至调整报批。针对三类分区的四至，因考古发现或研究成果需要调整时，按原批准程序报批 -/
def originalProcedureSubmissionDue (coveredZone needsAdjustment archaeologicalBasis researchBasis : Bool) : Bool :=
  coveredZone && needsAdjustment && (archaeologicalBasis || researchBasis)

theorem boundaryAdjustmentSubmissionByEitherBasis (archaeologicalBasis researchBasis : Bool) :
    originalProcedureSubmissionDue true true archaeologicalBasis researchBasis = true ↔
      archaeologicalBasis = true ∨ researchBasis = true := by
  cases archaeologicalBasis <;> cases researchBasis <;> decide

example : originalProcedureSubmissionDue true true false true = true := by decide
example : originalProcedureSubmissionDue true false true true = false := by decide

/- 原文
第十二条　大窑龙泉窑遗址保护范围是指对大窑龙泉窑遗址本体及周围一定范围实施重点保护的区域。
在遗址保护范围内，除符合遗址保护规划并经依法批准外，不得进行工程建设或者爆破、钻探、挖掘等作业。
-/

/- 遗址保护范围内的工程建设和有关作业。在保护范围内实施条文所列建设或作业，须同时符合遗址保护规划并经依法批准，方可排除本款禁止 -/
def prohibitedProtectedWorks (inProtectedRange coveredWorks planConforming lawfullyApproved : Bool) : Bool :=
  inProtectedRange && coveredWorks && !(planConforming && lawfullyApproved)

theorem protectedWorksExceptionRequiresBoth (planConforming lawfullyApproved : Bool) :
    prohibitedProtectedWorks true true planConforming lawfullyApproved = false ↔
      planConforming = true ∧ lawfullyApproved = true := by
  cases planConforming <;> cases lawfullyApproved <;> decide

example : prohibitedProtectedWorks true true true true = false := by decide
example : prohibitedProtectedWorks true true true false = true := by decide

end LocalLaw.«浙江省».«丽水市».«丽水市大窑龙泉窑遗址保护条例»
