import Std

/- 《新疆维吾尔自治区棉花质量促进条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2026-05-21，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区棉花质量促进条例»

/- 原文
第二十六条　自治区人民政府发展改革部门应当会同有关部门建立、实施棉花加工、专业承储企业诚信经营评价、退出机制，组织开展诚信经营评价，评价结果作为政策支持、融资授信的重要依据。
-/

/- 诚信经营评价结果的用途。加工企业和专业承储企业的诚信经营评价结果应同时作为政策支持和融资授信的重要依据。 -/
def evaluationUseCompliant (processor professionalStorage policyUse financingUse : Bool) : Bool :=
  !(processor || professionalStorage) || (policyUse && financingUse)

theorem policy_use_alone_insufficient (processor professionalStorage : Bool)
    (covered : (processor || professionalStorage) = true) :
    evaluationUseCompliant processor professionalStorage true false = false := by
  unfold evaluationUseCompliant
  rw [covered]
  rfl

example : evaluationUseCompliant true false true true = true := rfl
example : evaluationUseCompliant false true true false = false := rfl
example : evaluationUseCompliant false false false false = true := rfl

/- 原文
第三十一条　棉花生产经营者无故拖欠棉花种植者售棉款的，由县级以上人民政府发展改革部门责令改正；逾期未改的，纳入企业诚信经营评价。
-/

/- 无故拖欠售棉款的行政处理。县级以上发展改革部门责令无故拖欠售棉款的生产经营者改正，逾期未改的纳入企业诚信经营评价。 -/
def correctiveOrderDue (unjustifiedArrears : Bool) : Bool :=
  unjustifiedArrears

def includeInEvaluation (unjustifiedArrears uncorrectedAfterDeadline : Bool) : Bool :=
  unjustifiedArrears && uncorrectedAfterDeadline

theorem evaluation_implies_correction_order (arrears overdue : Bool)
    (h : includeInEvaluation arrears overdue = true) : correctiveOrderDue arrears = true := by
  cases arrears <;> cases overdue <;> first | rfl | cases h

example : includeInEvaluation true true = true := rfl
example : includeInEvaluation true false = false := rfl
example : includeInEvaluation false true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区棉花质量促进条例»
