import Std

/- 《广西壮族自治区六堡茶发展条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区六堡茶发展条例»

/- 原文
第六条　自治区人民政府农业农村主管部门应当会同工业和信息化等有关部门编制六堡茶发展规划，明确发展目标、重点发展区域、具体措施、扶持政策等内容，报自治区人民政府批准后实施，并向社会公布。
-/

/- 六堡茶发展规划编制、实施与公开。农业农村主管部门会同有关部门编制规划，明确目标、重点区域、措施、扶持政策，报自治区人民政府批准后实施，并向社会公布。 -/
def developmentPlanComplete
    (jointlyPrepared goals areas measures supportPolicies approvedBeforeImplementation published : Bool) : Bool :=
  jointlyPrepared && goals && areas && measures && supportPolicies &&
    approvedBeforeImplementation && published

theorem unapprovedPlanFails (jointlyPrepared goals areas measures supportPolicies published : Bool) :
    developmentPlanComplete jointlyPrepared goals areas measures supportPolicies false published = false := by
  simp [developmentPlanComplete]

example : developmentPlanComplete true true true true true true true = true := by decide
example : developmentPlanComplete true true false true true true true = false := by decide

/- 原文
第十条　县级以上人民政府林业主管部门应当会同农业农村、城市绿化等有关主管部门做好适制六堡茶的古茶树保护管理工作，按照规定开展相关古茶树资源普查，建立健全档案，划定保护范围，并采取相应的保护措施。
-/

/- 林业主管部门古茶树保护管理。县级以上人民政府林业主管部门会同相关主管部门开展资源普查、建立健全档案、划定保护范围并采取保护措施。 -/
def oldTeaTreeProtectionComplete
    (coordinated surveyed archived boundaryDesignated measuresTaken : Bool) : Bool :=
  coordinated && surveyed && archived && boundaryDesignated && measuresTaken

theorem missingProtectionBoundaryFails (coordinated surveyed archived measuresTaken : Bool) :
    oldTeaTreeProtectionComplete coordinated surveyed archived false measuresTaken = false := by
  simp [oldTeaTreeProtectionComplete]

example : oldTeaTreeProtectionComplete true true true true true = true := by decide
example : oldTeaTreeProtectionComplete true true true true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区六堡茶发展条例»
