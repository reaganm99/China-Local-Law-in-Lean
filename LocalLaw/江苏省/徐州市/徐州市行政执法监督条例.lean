import Std

/- 《徐州市行政执法监督条例》
徐州市人民代表大会常务委员会 · 索引公布日 2006-12-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市行政执法监督条例»

/- 原文
第五条　市、县（市、区）人民政府及其所属工作部门的工作人员，应当具备下列条件，方可从事行政执法监督工作：
（一）从事法制工作；
（二）取得大专以上法律专业学历，或者取得非法律专业本科以上学历；
（三）经培训合格，取得行政执法监督证。
-/

/- 从事行政执法监督的工作人员。法制工作、学历与培训持证须同时符合，学历标准依专业区分。 -/
def qualifiesForSupervision (legalWork lawDegree college bachelor trained certified : Bool) : Bool :=
  legalWork && ((lawDegree && college) || (!lawDegree && bachelor)) && trained && certified

theorem supervisionQualificationIff (legalWork lawDegree college bachelor trained certified : Bool) :
    qualifiesForSupervision legalWork lawDegree college bachelor trained certified = true ↔
      legalWork = true ∧ ((lawDegree = true ∧ college = true) ∨
        (lawDegree = false ∧ bachelor = true)) ∧ trained = true ∧ certified = true := by
  cases legalWork <;> cases lawDegree <;> cases college <;> cases bachelor <;>
    cases trained <;> cases certified <;> decide

example : qualifiesForSupervision true true true false true true = true := by decide
example : qualifiesForSupervision true false true false true true = false := by decide
example : qualifiesForSupervision true false true true true false = false := by decide

/- 原文
第十九条　不履行法定职责的，政府法制工作机构应当通知限期履行，逾期不履行的，予以通报，并建议有权机关追究有关责任人的责任。
-/

/- 行政执法法定职责未履行的监督。未履责应通知限期履行；逾期仍未履责则通报并建议有权机关追责。 -/
def mustNotifyPerformance (legalDutyApplies performed : Bool) : Bool :=
  legalDutyApplies && !performed

def mustReportAndRecommendAccountability (deadlineElapsed stillUnperformed : Bool) : Bool :=
  deadlineElapsed && stillUnperformed

theorem escalateUnperformedDutyIff (deadlineElapsed stillUnperformed : Bool) :
    mustReportAndRecommendAccountability deadlineElapsed stillUnperformed = true ↔
      deadlineElapsed = true ∧ stillUnperformed = true := by
  cases deadlineElapsed <;> cases stillUnperformed <;> decide

example : mustNotifyPerformance false false = false := by decide
example : mustNotifyPerformance true true = false := by decide
example : mustNotifyPerformance true false = true ∧
    mustReportAndRecommendAccountability true true = true := by decide
example : mustReportAndRecommendAccountability false true = false := by decide
example : mustReportAndRecommendAccountability true false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市行政执法监督条例»
