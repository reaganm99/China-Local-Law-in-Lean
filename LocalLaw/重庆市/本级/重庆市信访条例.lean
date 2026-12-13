import Std

/- 《重庆市信访条例》
重庆市人民代表大会常务委员会 · 索引公布日 2020-06-05，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
-/

namespace LocalLaw.«重庆市».«本级».«重庆市信访条例»

/- 原文
第二十五条　无民事行为能力人或者限制民事行为能力人的信访事项，由其监护人或者监护人委托的代理人代为提出。
处于传染期的传染病患者的信访事项应当采用走访以外的形式提出或者委托代理人代为提出。
-/

/- 第一款的代为提出程序。无民事行为能力或限制民事行为能力的信访人，由监护人或监护人委托的代理人代为提出。 -/
def representativePetition (noCapacity limitedCapacity guardian guardianDelegate : Bool) : Bool :=
  (noCapacity || limitedCapacity) && (guardian || guardianDelegate)

theorem guardianDelegateMaySubmitPetition (noCapacity limitedCapacity guardian guardianDelegate : Bool)
    (capacity : (noCapacity || limitedCapacity) = true) (delegate : guardianDelegate = true) :
    representativePetition noCapacity limitedCapacity guardian guardianDelegate = true := by
  simp [representativePetition, capacity, delegate]

example : representativePetition false true false true = true := by decide
example : representativePetition true false false false = false := by decide

/- 原文
第三十七条　人民法院受理下列信访事项：
（一）对人民法院工作的批评、建议、意见；
（二）对人民法院工作人员的违法失职行为的控告检举；
（三）对法定司法程序完结后仍不服人民法院作出的生效判决、裁定、调解书等提出的投诉请求；
（四）对执行实施类、执行审查类案件请求督促执行或者纠正执行错误而提出的投诉请求；
（五）依法应当由人民法院受理的其他信访事项。
-/

/- 第三项规定的法院受理情形。法定司法程序完结后，仍不服法院生效判决、裁定、调解书等而提出投诉请求的，由人民法院受理。 -/
def finalJudicialDispositionPetition
    (procedureEnded effectiveCourtDisposition complaintAgainstDisposition : Bool) : Bool :=
  procedureEnded && effectiveCourtDisposition && complaintAgainstDisposition

theorem judicialComplaintRequiresCompletedProcedure
    (procedureEnded effectiveCourtDisposition complaintAgainstDisposition : Bool)
    (h : procedureEnded = false) :
    finalJudicialDispositionPetition procedureEnded effectiveCourtDisposition complaintAgainstDisposition = false := by
  simp [finalJudicialDispositionPetition, h]

example : finalJudicialDispositionPetition true true true = true := by decide
example : finalJudicialDispositionPetition false true true = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市信访条例»
