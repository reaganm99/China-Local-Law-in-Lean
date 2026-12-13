import Std

/- 《东营市城镇容貌和环境卫生管理条例》
东营市人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
-/

namespace LocalLaw.«山东省».«东营市».«东营市城镇容貌和环境卫生管理条例»

/- 原文
第三条　城镇容貌和环境卫生管理工作，实行统一领导、分级负责、公众参与、社会监督的原则。
-/

/- 城镇容貌和环境卫生管理原则。以逐项布尔值记录条文明示的要求，合取检查是否全部满足 -/
def article3Applicable (unifiedLeadership tieredResponsibility publicParticipation socialOversight : Bool) : Bool :=
  unifiedLeadership && tieredResponsibility && publicParticipation && socialOversight

theorem article3_without_socialOversight_fails (unifiedLeadership tieredResponsibility publicParticipation : Bool) :
    article3Applicable unifiedLeadership tieredResponsibility publicParticipation false = false := by
  simp [article3Applicable, Bool.and_assoc]

example : article3Applicable true true true true = true := by decide
example : article3Applicable true true true false = false := by decide

/- 原文
第三十条　城镇绿地应当定时进行养护，保持植物生长良好，叶面洁净美观，无明显病虫害、枯枝死树、地皮空秃、垃圾杂物。
-/

/- 城镇绿地定时养护和维护状态。以逐项布尔值记录条文明示的要求，合取检查是否全部满足 -/
def article30Applicable (regularMaintenance healthyGrowth cleanFoliage noObviousPests noDeadBranchesOrTrees noBarePatches noLitter : Bool) : Bool :=
  regularMaintenance && healthyGrowth && cleanFoliage && noObviousPests && noDeadBranchesOrTrees && noBarePatches && noLitter

theorem article30_without_regularMaintenance_fails (healthyGrowth cleanFoliage noObviousPests noDeadBranchesOrTrees noBarePatches noLitter : Bool) :
    article30Applicable false healthyGrowth cleanFoliage noObviousPests noDeadBranchesOrTrees noBarePatches noLitter = false := by
  simp [article30Applicable]

example : article30Applicable true true true true true true true = true := by decide
example : article30Applicable false true true true true true true = false := by decide

end LocalLaw.«山东省».«东营市».«东营市城镇容貌和环境卫生管理条例»
