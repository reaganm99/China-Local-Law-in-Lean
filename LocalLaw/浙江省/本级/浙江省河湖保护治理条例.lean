import Std

/- 《浙江省河湖保护治理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2025-12-23，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
-/

namespace LocalLaw.«浙江省».«本级».«浙江省河湖保护治理条例»

/- 原文
第二十六条　因建设项目施工需要在河湖管理范围内临时筑坝围堰、开挖堤坝、管道穿越堤坝、修建阻水便道便桥等设施，或者钻探、爆破、临时堆放物料等的，建设单位应当编制包括作业时间、作业范围、河湖保护措施等具体内容的作业方案，并按照河湖管理权限报水行政主管部门批准。
对临时建设的相关设施，建设单位应当在施工结束后或者使用期限届满前予以拆除，恢复河湖原状。
-/

/- 河湖管理范围内施工临时作业的方案审批。因建设项目施工需要在河湖管理范围内进行条款所列临时作业时，建设单位编制方案并报批 -/
def needsWorkPlanApproval (neededForConstruction inManagedWaters coveredWork : Bool) : Bool :=
  neededForConstruction && inManagedWaters && coveredWork

theorem approvalRequiresManagedWaters (neededForConstruction coveredWork : Bool) :
    needsWorkPlanApproval neededForConstruction false coveredWork = false := by
  cases neededForConstruction <;> rfl

example : needsWorkPlanApproval true true true = true := rfl
example : needsWorkPlanApproval true false true = false := rfl
example : needsWorkPlanApproval false true true = false := rfl

/- 原文
第五十二条　依照《中华人民共和国行政处罚法》《浙江省综合行政执法条例》和省有关规定，水行政主管部门的行政处罚权已经由综合行政执法部门集中行使，其依照法律规定需要实施行政强制执行的，本级人民政府应当责成水行政主管部门、综合行政执法部门依照《中华人民共和国行政强制法》的规定组织实施。
-/

/- 集中行使处罚权后的强制执行组织。处罚权已经集中行使且依法需要实施行政强制执行时，本级政府责成两个主管部门依照规定组织实施 -/
def requiresJointAssignment (penaltyPowerConcentrated enforcementLegallyNeeded : Bool) : Bool :=
  penaltyPowerConcentrated && enforcementLegallyNeeded

theorem assignmentAfterConcentration (enforcementLegallyNeeded : Bool) :
    requiresJointAssignment true enforcementLegallyNeeded = enforcementLegallyNeeded := rfl

example : requiresJointAssignment true true = true := rfl
example : requiresJointAssignment true false = false := rfl
example : requiresJointAssignment false true = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省河湖保护治理条例»
