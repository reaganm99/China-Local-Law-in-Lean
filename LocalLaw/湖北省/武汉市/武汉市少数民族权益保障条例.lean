import Std

/- 《武汉市少数民族权益保障条例》
武汉市人民代表大会常务委员会 · 索引公布日 1999-12-04
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市少数民族权益保障条例»

/- 原文
第九条　市、区人民代表大会中应有少数公民代表。市人民代表大会常务委员会组成人员候选人中，应有少数民族公民。
-/

/- 市人大常委会组成人员候选人构成。市人大常委会组成人员候选人中应有少数民族公民 -/
def minorityRepresentationInMunicipalCommitteeCandidacy (municipalStandingCommitteeCandidates includesMinorityCitizen : Bool) : Bool :=
  municipalStandingCommitteeCandidates && includesMinorityCitizen

theorem minorityRepresentationInMunicipalCommitteeCandidacyBoundary :
    minorityRepresentationInMunicipalCommitteeCandidacy true true = true ∧ minorityRepresentationInMunicipalCommitteeCandidacy true false = false := by decide

example : minorityRepresentationInMunicipalCommitteeCandidacy true true = true := by decide
example : minorityRepresentationInMunicipalCommitteeCandidacy true false = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市少数民族权益保障条例»
