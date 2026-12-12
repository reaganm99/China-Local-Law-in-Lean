import Std

/- 《江苏省消费者权益保护条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-09-30
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
-/

namespace LocalLaw.«江苏省».«本级».«江苏省消费者权益保护条例»

/- 原文
第十八条　未经消费者同意、请求，或者消费者明确表示拒绝的，经营者不得向其发送商业性信息或者拨打商业性推销电话。
消费者同意经营者向其发送商业性信息的，除双方另有约定外，不得增加消费者的费用。
-/

/- 商业性信息与商业性推销电话。未经同意或请求，或者消费者明确拒绝的，经营者不得发送或拨打。 -/
def solicitationProhibited (consented requested refused : Bool) : Bool :=
  (!(consented || requested)) || refused

theorem refusalBarsSolicitation (consented requested : Bool) :
    solicitationProhibited consented requested true = true := by
  simp [solicitationProhibited]

example : solicitationProhibited false false false = true := by decide
example : solicitationProhibited false true false = false := by decide

/- 原文
第四十条　修理、加工业经营者应当在修理、加工前告知消费者所需要的零部件、材料、期限、费用等真实情况；不得偷换或者故意损坏零部件，使用的零部件和材料不得以次充好、以假充真；不得虚列修理、加工项目。
已经修理、加工的部位在三十日内出现质量问题的，经营者应当免费再修理、加工。国家有规定或者经营者与消费者有约定的，从其规定或者约定。
-/

/- 已修理或加工部位的免费返工。已修理、加工的部位在三十日内出现质量问题，应当免费返工。国家有规定或者双方有约定的，从其规定或者约定。 -/
def defaultFreeRework (samePart qualityIssue nationalRule agreement : Bool)
    (elapsedDays : Nat) : Bool :=
  samePart && qualityIssue && decide (elapsedDays ≤ 30) && !nationalRule && !agreement

theorem freeReworkOnDayThirty :
    defaultFreeRework true true false false 30 = true := by decide

example : defaultFreeRework true true false false 15 = true := by decide
example : defaultFreeRework true true false false 31 = false := by decide
example : defaultFreeRework true true false true 30 = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省消费者权益保护条例»
