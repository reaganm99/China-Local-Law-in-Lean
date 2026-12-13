import Std

/- 《大连市外商投资促进条例》
大连市人民代表大会常务委员会 · 索引公布日 2023-10-09，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市外商投资促进条例»

/- 原文
第二十六条　本市依法保护外国投资者、外商投资企业的知识产权，推进行政、司法、仲裁、调解等跨部门知识产权快速协同保护机制建设，不断完善司法和行政执法知识产权保护体系，依法惩处侵犯外国投资者、外商投资企业知识产权的行为。
-/

/- 列举的知识产权协同保护机制。逐项核对行政、司法、仲裁和调解是否纳入协同机制 -/
def listedIntellectualPropertyCoordination (administrative judicial arbitration mediation : Prop) :
    Prop :=
  administrative ∧ judicial ∧ arbitration ∧ mediation

theorem coordinationIncludesArbitrationAndMediation {a j r m : Prop}
    (h : listedIntellectualPropertyCoordination a j r m) : r ∧ m :=
  h.2.2

example : listedIntellectualPropertyCoordination True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩

example : ¬ listedIntellectualPropertyCoordination True True False True :=
  fun h => (coordinationIncludesArbitrationAndMediation h).1

end LocalLaw.«辽宁省».«大连市».«大连市外商投资促进条例»
