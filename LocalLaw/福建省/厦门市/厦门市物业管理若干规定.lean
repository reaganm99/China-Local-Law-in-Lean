import Std

/- 《厦门市物业管理若干规定》
厦门市人民代表大会常务委员会 · 索引公布日 2021-12-20，施行日 2021-12-20
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市物业管理若干规定»

/- 原文
第二十八条　在物业管理区域内开挖、埋设或者维修供电、给排水、排污、燃气、电信等管道管线，除抢修等紧急情况外，应当与物业服务企业就开挖后的路面、绿地等恢复原状的事项签订协议后方可施工，并就协议内容及其履行情况在物业管理区域内进行公示。
-/

/- 物业管理区域内管道管线施工。开挖、埋设或维修管线，除紧急情形外，施工前须与物业服务企业就恢复原状签约，并在区域内公示协议内容和履行情况。 -/
def article28Complies (inManagedArea qualifyingPipeWork emergency
    priorRestorationAgreement postedTerms postedPerformance : Bool) : Bool :=
  !(inManagedArea && qualifyingPipeWork) || emergency ||
    (priorRestorationAgreement && postedTerms && postedPerformance)

theorem ordinaryWorkNeedsPriorRestorationAgreement (terms performance : Bool) :
    article28Complies true true false false terms performance = false := by rfl

example : article28Complies true true false true true true = true := by decide
example : article28Complies true true false true true false = false := by decide
example : article28Complies true true true false false false = true := by decide

end LocalLaw.«福建省».«厦门市».«厦门市物业管理若干规定»
