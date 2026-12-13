import Std

/- 《漯河市城乡规划条例》
漯河市人民代表大会常务委员会 · 索引公布日 2021-04-28，施行日 2021-04-28
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
-/

namespace LocalLaw.«河南省».«漯河市».«漯河市城乡规划条例»

/- 原文
第十五条　经依法批准的专项规划不得擅自修改。有下列情形之一的，组织编制机关可以依据法定程序进行修改：
（一）城市总体规划、镇总体规划已经修改的；
（二）因实施涉及公共利益需要、社会经济发展需要的国家、省、市重大建设项目确需修改规划的；
（三）专项规划之间不衔接、交叉、重叠等影响落地实施的；
（四）经评估确需修改规划的。
-/

/- 依法批准的专项规划修改。组织编制机关履行法定程序且具备所列任一事由时可以修改。 -/
def mayReviseSpecialPlan (statutoryProcedure masterPlanAmended majorProjectRequiresChange
    mismatchBlocksImplementation assessmentRequiresChange : Bool) : Bool :=
  statutoryProcedure &&
    (masterPlanAmended || majorProjectRequiresChange ||
      mismatchBlocksImplementation || assessmentRequiresChange)

theorem specialRevisionAfterAssessment (master project mismatch : Bool) :
    mayReviseSpecialPlan true master project mismatch true = true := by
  simp [mayReviseSpecialPlan]

example : mayReviseSpecialPlan true false true false false = true := by decide
example : mayReviseSpecialPlan false true false false true = false := by decide

/- 原文
第三十八条　分期建设的建设项目，城乡规划主管部门可以根据建设单位或者个人的申请，审查分期建设的内容、范围，在确保项目整体建设符合规划要求的前提下，分期核发建设工程规划许可证。
-/

/- 分期建设项目的规划许可。城乡规划主管部门可依申请审查分期内容和范围，在项目整体符合规划要求时分期核发。 -/
def mayIssueStagedPermit (stagedProject applied contentReviewed scopeReviewed
    overallPlanConformity : Bool) : Bool :=
  stagedProject && applied && contentReviewed && scopeReviewed && overallPlanConformity

theorem stagedPermitAfterReview (conforming : Bool) :
    mayIssueStagedPermit true true true true conforming = conforming := by
  rfl

example : mayIssueStagedPermit true true true true true = true := by decide
example : mayIssueStagedPermit true true true true false = false := by decide

/- 原文
第四十三条　在城市、镇规划区内确需进行临时建设的，建设单位或者个人应当持下列材料向市、县人民政府城乡规划主管部门申请核发临时建设工程规划许可证：
（一）临时建设工程规划许可申请书；
（二）使用土地的有关证明文件，或者土地使用单位、管理单位出具的允许使用土地的证明文件；
（三）建设工程设计方案 ；
（四）法律、法规规定的其他材料。
-/

/- 城市、镇规划区内确需建设的临时建设申请材料。申请书、土地证明、设计方案和法定其他材料均需具备，土地证明可用有权单位出具的允许使用证明。 -/
def temporaryConstructionMaterialsComplete (application landUseEvidence landUsePermission
    design otherStatutoryMaterials : Bool) : Bool :=
  application && (landUseEvidence || landUsePermission) && design && otherStatutoryMaterials

theorem landUsePermissionAlternative (permission : Bool) :
    temporaryConstructionMaterialsComplete true false permission true true = permission := by
  cases permission <;> rfl

example : temporaryConstructionMaterialsComplete true false true true true = true := by decide
example : temporaryConstructionMaterialsComplete true true false false true = false := by decide

end LocalLaw.«河南省».«漯河市».«漯河市城乡规划条例»
