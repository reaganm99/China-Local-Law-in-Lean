import Std

/- 《昆明市民办教育促进条例》
昆明市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127e80767273e
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市民办教育促进条例»

/- 原文
第三条　民办教育是教育事业的重要组成部分，民办学校与公办学校具有同等的法律地位。
-/

/- 民办教育与民办学校法律地位。民办教育属于教育事业的重要组成部分，民办和公办学校的法律地位同等。 -/
inductive SchoolType where
  | privateSchool | publicSchool
  deriving DecidableEq

inductive LegalStanding where
  | school | outsideSchoolComparison
  deriving DecidableEq

def legalStandingUnderArticle3 : Option SchoolType → LegalStanding
  | some .privateSchool | some .publicSchool => .school
  | none => .outsideSchoolComparison

def privateEducationRole : String := "教育事业的重要组成部分"

theorem privateAndPublicSchoolsHaveEqualLegalStanding :
    legalStandingUnderArticle3 (some .privateSchool) =
    legalStandingUnderArticle3 (some .publicSchool) := rfl

example : legalStandingUnderArticle3 (some .privateSchool) = .school := rfl
example : legalStandingUnderArticle3 none ≠ .school := by decide

end LocalLaw.«云南省».«昆明市».«昆明市民办教育促进条例»
