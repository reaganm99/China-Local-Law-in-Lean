import Std

/- 《成都市市容和环境卫生管理条例》
成都市人民代表大会常务委员会 · 索引公布日 2018-10-11，施行日 2018-10-11
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
-/

namespace LocalLaw.«四川省».«成都市».«成都市市容和环境卫生管理条例»

/- 原文
第五条　本市市容和环境卫生管理工作实行统一领导、分级负责、属地管理、公众参与、社会监督的原则。
-/

/- 市容和环境卫生管理原则。以五个独立分量表示条文并列的五项原则。 -/
def hasCityAppearancePrinciples (unifiedLeadership tieredResponsibility territorialAdministration publicParticipation socialOversight : Bool) : Bool :=
  unifiedLeadership && tieredResponsibility && territorialAdministration && publicParticipation && socialOversight

theorem hasCityAppearancePrinciples_iff (u t l p s : Bool) :
    hasCityAppearancePrinciples u t l p s = true ↔
      (((u = true ∧ t = true) ∧ l = true) ∧ p = true) ∧ s = true := by
  simp [hasCityAppearancePrinciples, Bool.and_eq_true]

example : hasCityAppearancePrinciples true true true true true = true := rfl
example : hasCityAppearancePrinciples true true true false true = false := rfl

end LocalLaw.«四川省».«成都市».«成都市市容和环境卫生管理条例»
