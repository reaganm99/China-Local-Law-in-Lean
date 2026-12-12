import Std

/- 《江苏省气候资源保护和开发利用条例》
江苏省人民代表大会常务委员会 · 索引公布日 2017-06-03，施行日 2017-07-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
-/

namespace LocalLaw.«江苏省».«本级».«江苏省气候资源保护和开发利用条例»

/- 原文
第十六条　城乡规划、生态建设规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目应当进行气候可行性论证。
-/

/- 气候可行性论证范围。城乡规划、生态建设规划及列举的三类项目应当进行气候可行性论证。 -/
def RequiresAssessment (urbanRuralPlan ecologicalPlan nationalKeyProject regionalMajorProject largeClimateProject : Prop) : Prop :=
  urbanRuralPlan ∨ ecologicalPlan ∨ nationalKeyProject ∨ regionalMajorProject ∨ largeClimateProject

theorem assessmentRequiredForListedCategory {urbanRuralPlan ecologicalPlan nationalKeyProject regionalMajorProject largeClimateProject : Prop}
    (h : nationalKeyProject) :
    RequiresAssessment urbanRuralPlan ecologicalPlan nationalKeyProject regionalMajorProject largeClimateProject :=
  Or.inr (Or.inr (Or.inl h))

example : RequiresAssessment False False False False True := by unfold RequiresAssessment; decide
example : ¬ RequiresAssessment False False False False False := by unfold RequiresAssessment; decide

/- 原文
第二十一条　城乡规划、生态建设规划的编制单位应当将专家评审通过的气候可行性论证报告作为编制规划的基础资料。
国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目的建设单位在报送项目可行性研究报告时应当附有专家评审通过的气候可行性论证报告。有关部门应当在项目审批或者核准时统筹考虑气候可行性论证结论。
-/

/- 建设项目报送可行性研究报告。列举的建设项目报送可行性研究报告时，应附经专家评审通过的气候可行性论证报告。 -/
def MeetsAttachmentRequirement (coveredProject submittingStudy attachedClimateReport expertApproved : Prop) : Prop :=
  (coveredProject ∧ submittingStudy) → attachedClimateReport ∧ expertApproved

theorem coveredSubmissionNeedsReviewedAttachment {coveredProject submittingStudy attachedClimateReport expertApproved : Prop}
    (h : MeetsAttachmentRequirement coveredProject submittingStudy attachedClimateReport expertApproved)
    (project : coveredProject) (submission : submittingStudy) :
    attachedClimateReport ∧ expertApproved :=
  h ⟨project, submission⟩

example : MeetsAttachmentRequirement True True True True := by unfold MeetsAttachmentRequirement; decide
example : ¬ MeetsAttachmentRequirement True True True False := by unfold MeetsAttachmentRequirement; decide

end LocalLaw.«江苏省».«本级».«江苏省气候资源保护和开发利用条例»
