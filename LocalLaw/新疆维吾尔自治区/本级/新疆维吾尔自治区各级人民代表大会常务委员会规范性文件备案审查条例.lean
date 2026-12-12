import Std

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-10-06，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例»

/- 原文
第二十六条　经研究，审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的理由不明确或者明显不成立；
（二）此前对建议审查的同一事项进行过审查，已有审查结论；
（三）建议审查的规范性文件已经修改或者废止；
（四）制定机关同意修改或者废止建议审查的规范性文件并提出书面处理计划的；
（五）其他不需启动审查程序的情形。
备案审查工作机构应当自作出不启动审查程序决定之日起十日内告知审查建议提起人，并说明理由。
-/

/- 第一、二款。建模四类明确列举的不启动审查事由及决定作出后的十日告知要求。 -/
def listedGroundForNonInitiation (unclear manifestlyUnfounded priorConclusion amended repealed agrees writtenPlan : Bool) : Bool :=
  unclear || manifestlyUnfounded || priorConclusion || amended || repealed || (agrees && writtenPlan)

def nonInitiationNoticeCompliant (daysAfterDecision : Nat) (notified reasonExplained : Bool) : Prop :=
  daysAfterDecision ≤ 10 ∧ notified = true ∧ reasonExplained = true

theorem priorConclusionSupportsNonInitiation (unclear manifestlyUnfounded amended repealed agrees writtenPlan : Bool) :
    listedGroundForNonInitiation unclear manifestlyUnfounded true amended repealed agrees writtenPlan = true := by
  simp [listedGroundForNonInitiation]

example : listedGroundForNonInitiation false false false false false true true = true := rfl
example : listedGroundForNonInitiation false false false false false true false = false := rfl
example : nonInitiationNoticeCompliant 10 true true := by
  unfold nonInitiationNoticeCompliant
  decide
example : ¬ nonInitiationNoticeCompliant 11 true true := by
  unfold nonInitiationNoticeCompliant
  decide

/- 原文
第三十五条　制定机关根据备案审查工作机构的书面审查意见修改或者废止规范性文件的，应当自规范性文件修改或者废止之日起三十日内向人大常委会书面报告有关情况。
制定机关应当将修改后的规范性文件、修改或者废止规范性文件的决定，依照本条例有关规定，报送人大常委会备案。
-/

/- 第一、二款。制定机关依书面审查意见修改或废止后，核查书面报告期限及相关文件备案。 -/
def correctionFollowUpCompliant (daysAfterCorrection : Nat) (writtenReport requiredDocumentsFiled : Bool) : Prop :=
  daysAfterCorrection ≤ 30 ∧ writtenReport = true ∧ requiredDocumentsFiled = true

theorem correctionComplianceImpliesTimelyReport {days : Nat} {writtenReport filed : Bool}
    (h : correctionFollowUpCompliant days writtenReport filed) :
    days ≤ 30 ∧ writtenReport = true :=
  ⟨h.1, h.2.1⟩

example : correctionFollowUpCompliant 30 true true := by
  unfold correctionFollowUpCompliant
  decide
example : ¬ correctionFollowUpCompliant 30 true false := by
  unfold correctionFollowUpCompliant
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例»
