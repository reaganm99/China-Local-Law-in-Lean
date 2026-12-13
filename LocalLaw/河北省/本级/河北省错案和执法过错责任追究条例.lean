import Std

/- 《河北省错案和执法过错责任追究条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f8ff8939a6
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
-/

namespace LocalLaw.«河北省».«本级».«河北省错案和执法过错责任追究条例»

/- 原文
第二十五条　追究错案和执法过错责任人的责任，应当自调查之日起三个月内处理完毕；有特殊情况的，经决定追究责任的机关批准可延长一个月。
-/

/- 自调查之日起的处理期限。一般为三个月；特殊情况且经决定追究责任的机关批准时可延长一个月 -/
def handlingDeadline (specialSituation approvedExtension : Bool) : Nat :=
  if specialSituation && approvedExtension then 4 else 3

theorem approvedSpecialDeadline :
    handlingDeadline true true = 4 := by decide

example : handlingDeadline true true = 4 := by decide
example : handlingDeadline true false = 3 := by decide
example : handlingDeadline false true = 3 := by decide

/- 原文
第二十九条　上级司法、行政执法机关对其下级机关实行错案和执法过错责任追究的情况负有检查监督的责任，发现下级机关有错不纠时，责令其纠正并追究有关人员的责任；对于有争议的错案和执法过错，上级机关可以直接调查，提出处理意见，交下级机关执行。
-/

/- 上级司法、行政执法机关发现下级机关有错不纠。上级机关应责令纠正，并追究有关人员的责任 -/
def supervisoryResponse (detectedUncorrectedError : Bool) : Bool × Bool :=
  if detectedUncorrectedError then (true, true) else (false, false)

theorem detectedUncorrectedErrorRequiresBoth (detected : Bool)
    (h : detected = true) : supervisoryResponse detected = (true, true) := by
  subst detected
  rfl

example : supervisoryResponse true = (true, true) := by decide
example : supervisoryResponse false = (false, false) := by decide

end LocalLaw.«河北省».«本级».«河北省错案和执法过错责任追究条例»
