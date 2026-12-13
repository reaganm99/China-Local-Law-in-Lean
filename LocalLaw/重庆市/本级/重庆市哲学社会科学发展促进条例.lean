import Std

/- 《重庆市哲学社会科学发展促进条例》
重庆市人民代表大会常务委员会 · 索引公布日 2025-05-29，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
-/

namespace LocalLaw.«重庆市».«本级».«重庆市哲学社会科学发展促进条例»

/- 原文
第七条　党校（行政学院）、高等院校、社会科学院、机关政策研究机构、社科类社会组织以及其他从事哲学社会科学研究工作的机构（以下简称哲学社会科学机构），是繁荣发展哲学社会科学事业的主体力量。
-/

/- 哲学社科机构类型。条文列举党校行政学院、高校、社科院、机关政策研究机构和社科组织，并涵盖其他实际从事研究机构。 -/
inductive SocialScienceInstitution where
  | partySchool | university | academy | policyResearchBody | socialOrganization | other
def coveredSocialScienceInstitution (institution : SocialScienceInstitution) (conductsResearch : Bool) : Bool :=
  match institution with
  | .other => conductsResearch
  | _ => true
theorem otherSocialScienceInstitutionIff (conductsResearch : Bool) :
    coveredSocialScienceInstitution .other conductsResearch = true ↔ conductsResearch = true := by rfl
example : coveredSocialScienceInstitution .academy true = true := by decide
example : coveredSocialScienceInstitution .other false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市哲学社会科学发展促进条例»
