import Std

/- 《辽宁省矛盾纠纷多元预防化解条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-09-27，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省矛盾纠纷多元预防化解条例»

/- 原文
第四十五条　行政机关在履行职责过程中，对与行政管理活动有关的民事纠纷或者行政争议，依法可以由行政机关调解的，可以根据当事人的申请进行调解；依法应当由行政机关调解的，应当主动进行调解。调解不成的，引导当事人依法选择其他途径解决。
行政机关对自然资源、生态环境、公共安全、食品药品安全等领域的矛盾纠纷，以及涉及人数较多、可能影响社会稳定的矛盾纠纷，应当依职权主动进行调解，并及时向上一级机关和负责矛盾纠纷多元化解指导工作的机构报告。
-/

/- 第一款依申请调解。履职中遇到与行政管理有关的民事纠纷或行政争议且依法可调解时，可依当事人申请调解 -/
def article45MayMediateOnRequest (duringDuties related civilDispute administrativeDispute
    statutoryPermission requested : Bool) : Bool :=
  duringDuties && related && (civilDispute || administrativeDispute) && statutoryPermission && requested

theorem article45MediationOnRequest (duringDuties related civilDispute administrativeDispute
    statutoryPermission : Bool) :
    article45MayMediateOnRequest duringDuties related civilDispute administrativeDispute
      statutoryPermission false = false := by simp [article45MayMediateOnRequest]

example : article45MayMediateOnRequest true true false true true true = true := by decide
example : article45MayMediateOnRequest true false true false true true = false := by decide

/- 原文
第四十八条　行政机关在履行职责过程中，对与行政管理活动有关的民事纠纷，依法可以由行政机关裁决的，可以根据当事人的申请，依照法定职权进行裁决。
行政机关在行政裁决过程中可以先行调解，调解不成的，依法作出行政裁决，并告知当事人不服行政裁决的法律救济途径。
-/

/- 行政裁决的依申请启动。履职所涉民事纠纷须与行政管理有关、依法可由行政机关裁决，并有当事人申请 -/
def article48MayAdjudicate (duringDuties related civilDispute statutoryAuthority requested : Bool) : Bool :=
  duringDuties && related && civilDispute && statutoryAuthority && requested

theorem article48AdjudicationOnRequest (duringDuties related civilDispute statutoryAuthority requested : Bool)
    (h : article48MayAdjudicate duringDuties related civilDispute statutoryAuthority requested = true) :
    statutoryAuthority = true ∧ requested = true := by
  simp [article48MayAdjudicate, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : article48MayAdjudicate true true true true true = true := by decide
example : article48MayAdjudicate true true false true true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省矛盾纠纷多元预防化解条例»
