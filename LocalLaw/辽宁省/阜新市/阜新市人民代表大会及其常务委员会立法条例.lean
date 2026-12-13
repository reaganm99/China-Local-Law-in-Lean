import Std

/- 《阜新市人民代表大会及其常务委员会立法条例》
阜新市人民代表大会 · 索引公布日 2025-04-14，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
-/

namespace LocalLaw.«辽宁省».«阜新市».«阜新市人民代表大会及其常务委员会立法条例»

/- 原文
第六十七条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该法规，可以按照法定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。
-/

/- 未通过法规案的重新提出及审议机关。表决未获通过、提案人认为必须制定且按法定程序重新提出时，主席团或主任会议决定是否纳入议程。原由市人民代表大会否决的，应提请市人民代表大会审议决定。 -/
def Reintroduction (rejected necessary prescribedProcedure : Bool) : Bool :=
  rejected && necessary && prescribedProcedure

def ReferToAssembly (rejected necessary prescribedProcedure assemblyRejected : Bool) : Bool :=
  Reintroduction rejected necessary prescribedProcedure && assemblyRejected

theorem assemblyReconsidersAssemblyRejection (necessary prescribedProcedure : Bool) :
    ReferToAssembly true necessary prescribedProcedure true =
      (necessary && prescribedProcedure) := by
  simp [ReferToAssembly, Reintroduction]

example : ReferToAssembly true true true true = true := by decide
example : ReferToAssembly true true false true = false := by decide

end LocalLaw.«辽宁省».«阜新市».«阜新市人民代表大会及其常务委员会立法条例»
