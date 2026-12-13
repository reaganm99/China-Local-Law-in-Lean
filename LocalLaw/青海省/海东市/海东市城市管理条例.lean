import Std

/- 《海东市城市管理条例》
海东市人民代表大会常务委员会 · 索引公布日 2025-12-10，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
-/

namespace LocalLaw.«青海省».«海东市».«海东市城市管理条例»

/- 原文
第五十一条　城市管理执法人员调查取证时，应当全面、客观、公正，符合法定程序，不得以利诱、欺诈、胁迫、暴力等非法手段收集证据，不得伪造、隐匿证据。
通过非法手段获取的证据不能作为认定违法事实的依据。
-/

/- 第五十一条调查取证要求和非法证据排除。取证应全面、客观、公正且符合法定程序，禁止非法手段以及伪造、隐匿证据。通过非法手段取得的证据不能作为认定违法事实的依据。 -/
def investigationComplies
    (comprehensive objective impartial followsLegalProcedure
      usesUnlawfulMeans fabricatesEvidence concealsEvidence : Bool) : Bool :=
  comprehensive && objective && impartial && followsLegalProcedure &&
    !usesUnlawfulMeans && !fabricatesEvidence && !concealsEvidence

def barredAsBasisUnderArticle51 (obtainedByUnlawfulMeans : Bool) : Bool :=
  obtainedByUnlawfulMeans

theorem unlawfulMeansDefeatInvestigationCompliance :
    investigationComplies true true true true true false false = false := rfl

theorem unlawfullyObtainedEvidenceExcluded :
    barredAsBasisUnderArticle51 true = true := rfl

example : investigationComplies true true true true false false false = true := rfl
example : investigationComplies true true true true false true false = false := rfl
example : investigationComplies true true true true false false true = false := rfl
example : barredAsBasisUnderArticle51 false = false := rfl

end LocalLaw.«青海省».«海东市».«海东市城市管理条例»
