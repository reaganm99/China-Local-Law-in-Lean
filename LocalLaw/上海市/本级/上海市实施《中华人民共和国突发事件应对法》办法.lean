import Std

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
上海市人民代表大会常务委员会 · 索引公布日 2018-05-24，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
-/

namespace LocalLaw.«上海市».«上海市实施《中华人民共和国突发事件应对法》办法»

/- 原文
第三十六条　重大和特别重大突发事件发生后，需要立即动用财政预备经费的，市和区财政部门应当按照规定安排落实；紧急情况下，可以简化相关资金的审批和划拨程序。
-/

/- 财政预备经费的安排与资金程序简化。重大或特别重大突发事件发生后，如需立即动用财政预备经费，市和区财政部门应按规定安排落实，紧急时可简化审批和划拨程序。 -/
inductive ReserveEventLevel where
  | major
  | especiallyMajor
  | other

def mustArrangeReserve (level : ReserveEventLevel)
    (eventOccurred immediateUseRequired : Bool) : Bool :=
  match level with
  | .major | .especiallyMajor => eventOccurred && immediateUseRequired
  | .other => false

def maySimplifyReserveProcedure (level : ReserveEventLevel)
    (eventOccurred immediateUseRequired urgent : Bool) : Bool :=
  mustArrangeReserve level eventOccurred immediateUseRequired && urgent

theorem urgentReserveArrangementAllowsSimplifiedProcedure
    (level : ReserveEventLevel) (eventOccurred immediateUseRequired : Bool)
    (h : mustArrangeReserve level eventOccurred immediateUseRequired = true) :
    maySimplifyReserveProcedure level eventOccurred immediateUseRequired true = true := by
  simp [maySimplifyReserveProcedure, h]

example : mustArrangeReserve .especiallyMajor true true = true := by decide
example : mustArrangeReserve .other true true = false := by decide
example : maySimplifyReserveProcedure .major true true true = true := by decide
example : maySimplifyReserveProcedure .major true true false = false := by decide
example : maySimplifyReserveProcedure .major true false true = false := by decide

end LocalLaw.«上海市».«上海市实施《中华人民共和国突发事件应对法》办法»
