import Std

/- 《汕头市人民代表大会常务委员会讨论决定重大事项规定》
汕头市人民代表大会常务委员会 · 索引公布日 2020-04-03，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff808081713927d10171bb78a76e17ca
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市人民代表大会常务委员会讨论决定重大事项规定»

/- 原文
第九条　对提请审议的重大事项的议案，市人大常委会应当在四个月内予以讨论、决定，情形复杂的，经主任会议决定可以适当延长期限；对提请审议的重大事项的报告，市人大常委会一般在两个月内予以讨论，可以提出审议意见、建议。但对于情况紧急的重大事项，市人大常委会应当及时讨论、决定。
有关重大事项的决议、决定草案，应当由主任会议、市人民代表大会有关专门委员会提出，并向市人大常委会会议作出说明。
-/

/- 第九条第一款关于非紧急议案的期限规则。普通期限为四个月；情形复杂且经主任会议决定的，可以适当延期。 -/
def motionWithinPeriod (months : Nat) (complex approved : Bool)
    (withinGrantedExtension : Bool) : Bool :=
  decide (months ≤ 4) || (complex && approved && withinGrantedExtension)

theorem afterOrdinaryPeriodRequiresGrantedExtension
    (months : Nat) (late : ¬ months ≤ 4) (complex approved within : Bool) :
    motionWithinPeriod months complex approved within = (complex && approved && within) := by
  simp [motionWithinPeriod, late]

example : motionWithinPeriod 4 false false false = true := by decide
example : motionWithinPeriod 5 true true true = true := by decide
example : motionWithinPeriod 5 true false true = false := by decide
example : motionWithinPeriod 5 true true false = false := by decide

/- 原文
第十二条　市人大常委会对重大事项作出的决议、决定，有关机关应当严格执行，并在决议、决定规定的期限内向市人大常委会报告执行情况。执行情况可以在年度工作报告中集中报告，或者在有关专项工作报告中报告，对需要较长时间办理的，可以分阶段报告。
市人大常委会讨论重大事项的报告，提出审议意见、建议的，经主任会议决定，由市人大常委会办公室将审议意见、建议转送报告机关。报告机关应当自收到审议意见、建议之日起三个月内向市人大常委会报告办理结果。
-/

/- 第十二条第二款关于收到审议意见、建议后的办理结果报告。报告机关自收到转送的审议意见、建议之日起三个月内向市人大常委会报告办理结果。 -/
def resultReportWithinPeriod (received reported : Bool) (monthsSinceReceipt : Nat) : Bool :=
  received && reported && decide (monthsSinceReceipt ≤ 3)

theorem lateResultReportFailsPeriodCheck (months : Nat) (late : ¬ months ≤ 3) :
    resultReportWithinPeriod true true months = false := by
  simp [resultReportWithinPeriod, late]

example : resultReportWithinPeriod true true 3 = true := by decide
example : resultReportWithinPeriod true true 4 = false := by decide
example : resultReportWithinPeriod true false 2 = false := by decide

end LocalLaw.«广东省».«汕头市».«汕头市人民代表大会常务委员会讨论决定重大事项规定»
