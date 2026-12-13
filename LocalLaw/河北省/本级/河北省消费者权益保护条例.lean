import Std

/- 《河北省消费者权益保护条例》
河北省人民代表大会常务委员会 · 索引公布日 2017-07-28，施行日 2017-11-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
-/

namespace LocalLaw.«河北省».«本级».«河北省消费者权益保护条例»

/- 原文
第二十四条　依法适用七日内无理由退货的商品应当完好。商品能够保持原有品质、功能，商品本身、配件、商标标识齐全的，视为商品完好。
消费者基于查验需要而打开商品包装，或者为确认商品的品质、功能进行合理的调试不影响商品的完好。
-/

/- 依法适用七日无理由退货的商品完好认定。品质和功能保持原状且商品本身、配件、商标标识齐全的，视为完好。查验拆包和为确认品质功能而合理调试本身均不影响认定。 -/
def deemedIntact (originalQuality originalFunction itemComplete accessoriesComplete
    labelsComplete _openedForInspection _reasonablyAdjustedForCheck : Bool) : Bool :=
  originalQuality && originalFunction && itemComplete && accessoriesComplete && labelsComplete

theorem inspectionDoesNotAlterIntactStatus
    (quality functionality item accessories labels opened adjusted : Bool) :
    deemedIntact quality functionality item accessories labels opened adjusted =
      deemedIntact quality functionality item accessories labels false false := by
  rfl

example : deemedIntact true true true true true true true = true := by decide
example : deemedIntact true true true false true true true = false := by decide

/- 原文
第四十八条　有关行政部门对消费者权益保护委员会就消费者合法权益保护事项的反映、查询、建议，应当在十五个工作日内予以答复，逾期不作答复的，消费者权益保护委员会可以向被查询单位的上级单位反映，上级单位应当及时处理，并在十五个工作日内予以回复。
-/

/- 消费者权益保护委员会向被查询单位的上级单位反映。有关行政部门就委员会反映、查询或建议的合法权益保护事项，在十五个工作日内应予答复。超过期限仍未答复时委员会可以向上级单位反映。 -/
def mayEscalateUnansweredMatter (elapsedWorkdays : Nat) (answered : Bool) : Prop :=
  15 < elapsedWorkdays ∧ answered = false

theorem unansweredEscalationRequiresExpiredWindow (days : Nat) (answered : Bool)
    (h : mayEscalateUnansweredMatter days answered) : 15 < days :=
  h.1

example : mayEscalateUnansweredMatter 16 false := by
  unfold mayEscalateUnansweredMatter
  decide

example : ¬ mayEscalateUnansweredMatter 15 false := by
  unfold mayEscalateUnansweredMatter
  decide

example : ¬ mayEscalateUnansweredMatter 16 true := by
  unfold mayEscalateUnansweredMatter
  decide

end LocalLaw.«河北省».«本级».«河北省消费者权益保护条例»
