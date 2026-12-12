import Std

/- 《江苏省河道管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
-/

namespace LocalLaw.«江苏省».«本级».«江苏省河道管理条例»

/- 原文
第三十条　在河道管理范围内确需建设跨河、穿河、穿堤、临河的建筑物、构筑物等工程设施的，其工程建设方案以及工程位置和界限应当经水行政主管部门批准，但由流域管理机构审批的除外。
-/

/- 河道管理范围内确需建设的相关工程设施。跨河、穿河、穿堤、临河的相关工程设施确需在河道管理范围内建设时，工程建设方案以及工程位置和界限应经水行政主管部门批准，由流域管理机构审批的除外。 -/
def requiresWaterAuthorityApproval
    (inManagedArea necessary specifiedFacility basinApproval : Bool) : Bool :=
  inManagedArea && necessary && specifiedFacility && !basinApproval

theorem basinApprovalExceptsWaterAuthorityRequirement
    (inManagedArea necessary specifiedFacility : Bool) :
    requiresWaterAuthorityApproval inManagedArea necessary specifiedFacility true = false := by
  simp [requiresWaterAuthorityApproval]

example : requiresWaterAuthorityApproval true true true false = true := by decide
example : requiresWaterAuthorityApproval true true true true = false := by decide
example : requiresWaterAuthorityApproval true false true false = false := by decide

/- 原文
第三十三条　建设单位或者个人应当自取得水行政主管部门批准文件之日起三年内开工建设；逾期未开工建设的，原批准文件失效，水行政主管部门应当予以注销。
-/

/- 水行政主管部门批准文件逾期开工处理。以是否在批准之日起三年内开工以及是否已逾期为输入。逾期且未在期限内开工的，原批准文件失效，水行政主管部门应予注销。 -/
def expiresAndMustBeCancelled (deadlinePassed startedWithinThreeYears : Bool) : Bool :=
  deadlinePassed && !startedWithinThreeYears

theorem timelyStartPrecludesCancellationForDelay (deadlinePassed : Bool) :
    expiresAndMustBeCancelled deadlinePassed true = false := by
  simp [expiresAndMustBeCancelled]

example : expiresAndMustBeCancelled true false = true := by decide
example : expiresAndMustBeCancelled true true = false := by decide
example : expiresAndMustBeCancelled false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省河道管理条例»
