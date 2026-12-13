import Std

/- 《太原市动物和动物产品检疫条例》
太原市人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
-/

namespace LocalLaw.«山西省».«太原市».«太原市动物和动物产品检疫条例»

/- 原文
第六条　市、县（市、区）人民政府应当对在动物、动物产品检疫工作中做出突出成绩和贡献的单位、个人，以及提供动物、动物产品检疫重大违法案件线索或者证据的举报人，按照国家有关规定给予表彰和奖励。
-/

/- 表彰奖励对象。单位或个人在检疫工作中做出突出成绩和贡献，或者举报人提供重大违法案件的线索或证据时，属于按国家有关规定予以表彰奖励的对象 -/
def recognitionEligible (unitOrIndividual outstandingPerformance outstandingContribution
    reporter majorCase clue evidence : Bool) : Bool :=
  (unitOrIndividual && outstandingPerformance && outstandingContribution) ||
    (reporter && majorCase && (clue || evidence))

theorem recognitionEligible_iff
    (unitOrIndividual outstandingPerformance outstandingContribution reporter majorCase clue evidence : Bool) :
    recognitionEligible unitOrIndividual outstandingPerformance outstandingContribution
      reporter majorCase clue evidence = true ↔
      (unitOrIndividual = true ∧ outstandingPerformance = true ∧ outstandingContribution = true) ∨
      (reporter = true ∧ majorCase = true ∧ (clue = true ∨ evidence = true)) := by
  simp [recognitionEligible, and_assoc]

example : recognitionEligible false false false true true false true = true := by decide
example : recognitionEligible true true false true false true true = false := by decide

/- 原文
第八条　市、县（市、区）人民政府农业农村主管部门应当加强动物检疫申报点的建设，制定动物检疫申报点建设计划，经本级人民政府批准后实施。
乡（镇）人民政府、街道办事处按照动物检疫申报点建设计划，做好相关工作。
-/

/- 申报点建设计划审批。市县农业农村主管部门制定的建设计划须经本级人民政府批准后实施 -/
def implementationPrerequisites (planPrepared approvedBySameLevelGovernment : Bool) : Bool :=
  planPrepared && approvedBySameLevelGovernment

theorem implementationPrerequisites_iff (prepared approved : Bool) :
    implementationPrerequisites prepared approved = true ↔
      prepared = true ∧ approved = true := by
  simp [implementationPrerequisites]

example : implementationPrerequisites true true = true := by decide
example : implementationPrerequisites true false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市动物和动物产品检疫条例»
