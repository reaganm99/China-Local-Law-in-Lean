import Std

/- 《通化市社区治理促进条例》
通化市人民代表大会常务委员会 · 索引公布日 2023-06-02，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
-/

namespace LocalLaw.«吉林省».«通化市».«通化市社区治理促进条例»

/- 原文
第十九条　社区居民委员会应当对网格排查上报或者群众反映的事项，做好梳理汇总，街道根据问题性质和管理权限，统筹协调相关部门办理，相关职能部门应当主动承接，限时办理并反馈。
-/

/- 社区事项流转与办理。网格排查上报或群众反映均启动事项梳理汇总、街道协调和部门承接、限时办理、反馈的流程。 -/
def CommunityMatterHandlingCompliant
    (gridReported residentReported summarized coordinated accepted resolvedOnTime fedBack : Bool) :
    Prop :=
  (gridReported = true ∨ residentReported = true) →
    summarized = true ∧ coordinated = true ∧ accepted = true ∧
      resolvedOnTime = true ∧ fedBack = true

theorem residentReportRequiresAgencySteps
    (gridReported accepted resolvedOnTime fedBack : Bool) :
    CommunityMatterHandlingCompliant gridReported true true true accepted resolvedOnTime fedBack ↔
      accepted = true ∧ resolvedOnTime = true ∧ fedBack = true := by
  constructor
  · intro h
    exact (h (Or.inr rfl)).2.2
  · intro h _
    exact ⟨rfl, rfl, h⟩

example : CommunityMatterHandlingCompliant false true true true true true true := by
  unfold CommunityMatterHandlingCompliant
  decide

example : ¬ CommunityMatterHandlingCompliant true false true true true true false := by
  unfold CommunityMatterHandlingCompliant
  decide

/- 原文
第三十七条　县（市、区）人民政府在公开招聘街道办事处、乡（镇）人民政府事业单位从事社区有关工作的人员时，按照国家、省、市有关规定，可以面向本辖区优秀“社工岗”人员开展专项招聘。
-/

/- 社区专项招聘的适用条件。县级人民政府公开招聘指定基层事业单位的社区相关岗位时，可按国家、省、市规定面向本辖区优秀社工岗人员开展专项招聘。 -/
def SpecialRecruitmentInScope
    (publicRecruitment designatedInstitution communityWork compliesWithRules
      localCandidate excellentSocialWorkCandidate : Bool) : Prop :=
  publicRecruitment = true ∧ designatedInstitution = true ∧ communityWork = true ∧
    compliesWithRules = true ∧ localCandidate = true ∧ excellentSocialWorkCandidate = true

theorem targetGroupStillRequiresPublicCommunityRecruitment
    (publicRecruitment designatedInstitution communityWork : Bool) :
    SpecialRecruitmentInScope publicRecruitment designatedInstitution communityWork true true true ↔
      publicRecruitment = true ∧ designatedInstitution = true ∧ communityWork = true := by
  constructor
  · intro h
    exact ⟨h.1, h.2.1, h.2.2.1⟩
  · intro h
    exact ⟨h.1, h.2.1, h.2.2, rfl, rfl, rfl⟩

example : SpecialRecruitmentInScope true true true true true true := by
  unfold SpecialRecruitmentInScope
  decide

example : ¬ SpecialRecruitmentInScope true true true true false true := by
  unfold SpecialRecruitmentInScope
  decide

end LocalLaw.«吉林省».«通化市».«通化市社区治理促进条例»
