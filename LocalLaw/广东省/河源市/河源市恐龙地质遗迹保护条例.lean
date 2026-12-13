import Std

/- 《河源市恐龙地质遗迹保护条例》
河源市人民代表大会常务委员会 · 索引公布日 2024-06-27，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
-/

namespace LocalLaw.«广东省».«河源市».«河源市恐龙地质遗迹保护条例»

/- 原文
第一条　为了加强对恐龙地质遗迹的保护，促进恐龙地质遗迹的科学研究和合理利用，根据《中华人民共和国文物保护法》《古生物化石保护条例》《中华人民共和国自然保护区条例》等法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。保护恐龙地质遗迹并促进科学研究和合理利用 -/
def dinosaurResearchAndUseObjective (scientificResearch reasonableUse : Bool) : Bool :=
  scientificResearch && reasonableUse

theorem researchAndUseRequiresReasonableUse (scientificResearch : Bool) :
    dinosaurResearchAndUseObjective scientificResearch false = false := by
  cases scientificResearch <;> decide

example : dinosaurResearchAndUseObjective true true = true := by decide
example : dinosaurResearchAndUseObjective false true = false := by decide

/- 原文
第三十五条　人民检察院在履行职责中发现盗挖、哄抢、私分、藏匿、走私、非法买卖恐龙化石，或者破坏恐龙地质遗迹等行为，致使国家利益或者社会公共利益受到损害的，依法提起公益诉讼。
-/

/- 公益诉讼启动。检察院履职发现所列行为且损害国家或社会公共利益时，依法提起公益诉讼 -/
def triggersDinosaurPublicInterestLawsuit
    (discoveredDuringDuties listedConduct harmsStateInterest harmsPublicInterest : Bool) : Bool :=
  discoveredDuringDuties && listedConduct && (harmsStateInterest || harmsPublicInterest)

theorem lawsuitRequiresInterestHarm :
    triggersDinosaurPublicInterestLawsuit true true false false = false := by decide

example : triggersDinosaurPublicInterestLawsuit true true true false = true := by decide
example : triggersDinosaurPublicInterestLawsuit false true false true = false := by decide

end LocalLaw.«广东省».«河源市».«河源市恐龙地质遗迹保护条例»
