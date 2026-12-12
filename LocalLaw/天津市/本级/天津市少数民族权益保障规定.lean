import Std

/- 《天津市少数民族权益保障规定》
天津市人民代表大会常务委员会 · 索引公布日 2013-11-07
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
-/

namespace LocalLaw.«天津市».«天津市少数民族权益保障规定»

/- 原文
第十条　少数民族人口占全村总人口百分之三十以上的村，经村民会议讨论通过，并经所在乡、镇人民政府同意后，报区、县人民政府认定为民族村，并报市民族事务工作部门备案。
-/

/- 民族村报请区县政府认定的前置条件。按人口比例、村民会议通过及所在乡镇政府同意判断报请认定的前置条件。 -/
def canSubmitEthnicVillageRecognition (minorityPopulation totalPopulation : Nat)
    (assemblyApproved townshipAgreed : Bool) : Prop :=
  0 < totalPopulation ∧ minorityPopulation ≤ totalPopulation ∧
    30 * totalPopulation ≤ 100 * minorityPopulation ∧
    assemblyApproved = true ∧ townshipAgreed = true

theorem village_submission_requires_township_consent (minorityPopulation totalPopulation : Nat)
    (assemblyApproved : Bool) :
    ¬ canSubmitEthnicVillageRecognition minorityPopulation totalPopulation assemblyApproved false := by
  intro eligible
  have consent : false = true := eligible.2.2.2.2
  contradiction

example : canSubmitEthnicVillageRecognition 30 100 true true := by
  unfold canSubmitEthnicVillageRecognition
  decide

example : ¬ canSubmitEthnicVillageRecognition 29 100 true true := by
  unfold canSubmitEthnicVillageRecognition
  decide

end LocalLaw.«天津市».«天津市少数民族权益保障规定»
