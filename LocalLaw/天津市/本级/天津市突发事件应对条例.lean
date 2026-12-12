import Std

/- 《天津市突发事件应对条例》
天津市人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
-/

namespace LocalLaw.«天津市».«天津市突发事件应对条例»

/- 原文
第六十二条　市和区人民政府及其有关部门为应对突发事件的紧急需要，可以依法征用单位或者个人的房屋、设备、设施、场地、交通工具和其他财产。
被征用的财产在使用完毕或者突发事件应急处置工作结束后，应当及时返还。财产被征用或者征用后毁损、灭失的，应当按照有关规定给予公平、合理的补偿。
-/

/- 被征用财产的返还和补偿。财产一经征用即产生补偿要求，使用完毕或应急处置结束时还应及时返还。 -/
def requisitionObligations
    (requisitioned useEnded responseEnded : Bool) : Bool × Bool :=
  (requisitioned && (useEnded || responseEnded), requisitioned)

theorem responseEndRequiresReturnAndCompensation (useEnded : Bool) :
    requisitionObligations true useEnded true = (true, true) := by
  simp [requisitionObligations]

example : requisitionObligations true true false = (true, true) := by decide
example : requisitionObligations true false false = (false, true) := by decide
example : requisitionObligations false false true = (false, false) := by decide

end LocalLaw.«天津市».«天津市突发事件应对条例»
