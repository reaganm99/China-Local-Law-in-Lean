import Std

/- 《温州市“两个健康”先行区建设促进条例》
温州市人民代表大会常务委员会 · 索引公布日 2021-12-06，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
-/

namespace LocalLaw.«浙江省».«温州市».«温州市“两个健康”先行区建设促进条例»

/- 原文
第二十一条　有关部门办理政务服务事项，需要申请人提供评估、评价、论证、鉴定等报告的，推行多评合一、一评多用。申请人可以自行或者委托有关中介机构对具有关联性、能合并开展的事项内容整合编制报告，由有关部门开展联合审查，法律、法规另有规定的除外。
-/

/- 政务服务报告整合与联合审查。在办理事项要求申请人提供报告时，相关且可合并的事项可以整合编报，由有关部门联合审查，法律法规另有规定的除外 -/
def combinedReview (reportRequired related mergeable separateProvision : Bool) : Bool :=
  reportRequired && related && mergeable && !separateProvision

theorem separateProvisionBlocksCombinedReview (required related mergeable : Bool) :
    combinedReview required related mergeable true = false := by
  simp [combinedReview]

example : combinedReview true true true false = true := by decide
example : combinedReview true true false false = false := by decide
example : combinedReview true true true true = false := by decide

/- 原文
第四十六条　对新时代“两个健康”先行区建设工作探索中出现失误，但同时符合下列条件的，可以予以免责或者减轻责任：
（一）符合国家和省确定的改革方向；
（二）未违反法律、法规的禁止性、义务性规定；
（三）决策程序符合法律、法规规定；
（四）勤勉尽责、未牟取私利；
（五）主动挽回损失、消除不良影响或者有效阻止危害结果发生。
-/

/- 建设探索失误的免责或减责条件。探索中出现失误时，免责或减责须同时满足改革方向、禁止性和义务性规定、决策程序、勤勉且未牟私，以及三种补救结果之一 -/
def mayWaiveOrReduce (explorationError reformAligned noProhibitionBreach noDutyBreach
    lawfulProcedure diligent noPrivateGain recoveredLoss removedImpact preventedHarm : Bool) : Bool :=
  explorationError && reformAligned && noProhibitionBreach && noDutyBreach &&
    lawfulProcedure && diligent && noPrivateGain &&
    (recoveredLoss || removedImpact || preventedHarm)

theorem preventedHarmSatisfiesRemedy (recoveredLoss removedImpact : Bool) :
    mayWaiveOrReduce true true true true true true true recoveredLoss removedImpact true = true := by
  simp [mayWaiveOrReduce]

example : mayWaiveOrReduce true true true true true true true false true false = true := by decide
example : mayWaiveOrReduce true true true true true true true false false false = false := by decide
example : mayWaiveOrReduce true true true true false true true false false true = false := by decide

end LocalLaw.«浙江省».«温州市».«温州市“两个健康”先行区建设促进条例»
