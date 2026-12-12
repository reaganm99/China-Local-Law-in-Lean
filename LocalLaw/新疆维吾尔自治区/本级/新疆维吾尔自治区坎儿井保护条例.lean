import Std

/- 《新疆维吾尔自治区坎儿井保护条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区坎儿井保护条例»

/- 原文
第十二条　坎儿井所在地县级以上人民政府应当组织本级水行政主管部门会同文物行政等相关部门，每五年开展一次坎儿井状况调查评价工作。
调查评价成果是编制和修改坎儿井保护和利用方案以及维修和管理坎儿井的重要依据。调查评价成果应当依法向社会公布。
-/

/- 定期调查评价与成果公开。每五年调查评价一次，成果依法公布。 -/
def surveyCycleCompliant (intervalYears : Nat) (lawfullyPublished : Bool) : Bool :=
  (intervalYears == 5) && lawfullyPublished

theorem fiveYearSurveyAndPublication (intervalYears : Nat) (lawfullyPublished : Bool) :
    surveyCycleCompliant intervalYears lawfullyPublished = true ↔
      intervalYears = 5 ∧ lawfullyPublished = true := by
  simp [surveyCycleCompliant]

example : surveyCycleCompliant 5 true = true := by decide
example : surveyCycleCompliant 5 false = false := by decide
example : surveyCycleCompliant 6 true = false := by decide

/- 原文
第十四条　州、市（地）人民政府水行政主管部门应当会同文物行政等相关部门，组织编制和修改本行政区域内的坎儿井保护和利用方案，经自治区水行政主管部门、文物行政部门审查同意后，报本级人民政府批准。
编制和修改方案时应当采取论证会、听证会等方式征求专家和公众意见。
-/

/- 保护和利用方案的编修及报批。编修方案时应征求专家和公众意见，经自治区水行政主管部门和文物行政部门审查同意后报本级政府批准。 -/
def readyForPlanSubmission (expertsConsulted publicConsulted waterAgreed heritageAgreed : Bool) :
    Bool :=
  expertsConsulted && publicConsulted && waterAgreed && heritageAgreed

theorem heritageReviewRequired (expertsConsulted publicConsulted waterAgreed : Bool) :
    readyForPlanSubmission expertsConsulted publicConsulted waterAgreed false = false := by
  simp [readyForPlanSubmission]

example : readyForPlanSubmission true true true true = true := by decide
example : readyForPlanSubmission true true true false = false := by decide
example : readyForPlanSubmission true false true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区坎儿井保护条例»
