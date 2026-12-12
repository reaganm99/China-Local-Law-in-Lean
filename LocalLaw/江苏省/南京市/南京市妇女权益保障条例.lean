import Std

/- 《南京市妇女权益保障条例》
南京市人民代表大会常务委员会 · 索引公布日 2024-12-12，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
-/

namespace LocalLaw.«江苏省».«南京市».«南京市妇女权益保障条例»

/- 原文
第七条　本市建立法规政策男女平等评估机制，开展法规政策男女平等评估工作。
有关机关制定或者修改地方性法规、规章和其他规范性文件，应当听取同级妇女联合会意见，按照规定开展男女平等评估。
-/

/- 地方性法规、规章和其他规范性文件的制定或修改。有关机关办理所列文件的制定或修改时，须听取同级妇女联合会意见，并按规定开展男女平等评估。 -/
inductive PolicyInstrument where
  | localRegulation | governmentRule | otherNormativeDocument | other
  deriving DecidableEq

def equalityProcedureTriggered (instrument : PolicyInstrument)
    (draftingOrAmending : Bool) : Bool :=
  draftingOrAmending && decide (instrument ≠ .other)

def equalityProcedureSatisfied (instrument : PolicyInstrument)
    (draftingOrAmending consultedPeerFederation conductedRequiredAssessment : Bool) : Bool :=
  !(equalityProcedureTriggered instrument draftingOrAmending) ||
    (consultedPeerFederation && conductedRequiredAssessment)

theorem ruleDraftNeedsAssessmentEvenAfterConsultation (assessment : Bool) :
    equalityProcedureSatisfied .governmentRule true true assessment = assessment := by
  cases assessment <;> decide

example : equalityProcedureSatisfied .localRegulation true true true = true := by decide
example : equalityProcedureSatisfied .otherNormativeDocument true true false = false := by decide

/- 原文
第十条　本市各级人民代表大会代表候选人中，妇女所占比例应当高于省规定标准。市、区人民代表大会常务委员会组成人员以及镇人民代表大会主席团组成人员中，应当有适当数量的女性。
在提名推荐、协商确定政协委员建议名单时，保障有一定比例的女性。
-/

/- 本市各级人民代表大会代表候选人中的妇女比例。候选人中的妇女比例须严格高于省规定标准。以有效候选人数及有效分数表示省定标准，并以交叉相乘作精确比较。 -/
def candidateWomenShareAboveStandard
    (women total standardNumerator standardDenominator : Nat) : Bool :=
  decide (0 < total ∧ women ≤ total ∧ 0 < standardDenominator ∧
    standardNumerator ≤ standardDenominator ∧ total * standardNumerator < women * standardDenominator)

theorem matchingProvincialBenchmarkFails (women total numerator denominator : Nat)
    (sameShare : total * numerator = women * denominator) :
    candidateWomenShareAboveStandard women total numerator denominator = false := by
  simp [candidateWomenShareAboveStandard, sameShare]

example : candidateWomenShareAboveStandard 31 100 3 10 = true := by decide
example : candidateWomenShareAboveStandard 30 100 3 10 = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市妇女权益保障条例»
