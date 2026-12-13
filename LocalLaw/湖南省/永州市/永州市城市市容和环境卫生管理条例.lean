import Std

/- 《永州市城市市容和环境卫生管理条例》
永州市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
-/

namespace LocalLaw.«湖南省».«永州市».«永州市城市市容和环境卫生管理条例»

/- 原文
第三条　市容和环境卫生管理工作坚持以人为本、统一领导、分区负责、公众参与、社会监督的原则。
-/

/- 市容环卫管理原则。列示以人为本、统一领导、分区负责、公众参与、社会监督。 -/
inductive SanitationPrinciple where
  | peopleFirst | unifiedLeadership | districtResponsibility | publicParticipation
  | socialOversight | commercialOperation deriving DecidableEq

def listedSanitationPrinciples : List SanitationPrinciple :=
  [.peopleFirst, .unifiedLeadership, .districtResponsibility, .publicParticipation,
   .socialOversight]

theorem participationAndOversightListed :
    SanitationPrinciple.publicParticipation ∈ listedSanitationPrinciples ∧
    SanitationPrinciple.socialOversight ∈ listedSanitationPrinciples := by decide

example : SanitationPrinciple.districtResponsibility ∈ listedSanitationPrinciples := by decide
example : SanitationPrinciple.commercialOperation ∉ listedSanitationPrinciples := by decide

end LocalLaw.«湖南省».«永州市».«永州市城市市容和环境卫生管理条例»
