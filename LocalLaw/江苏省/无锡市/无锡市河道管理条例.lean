import Std

/- 《无锡市河道管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2024-10-10，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市河道管理条例»

/- 原文
第三十一条　禁止围湖造地，禁止擅自围垦河道、圈圩养殖。
已经围湖造地，擅自围垦河道、圈圩养殖的，由水行政、农业农村、自然资源规划、生态环境等有关部门按照各自职责提出清退方案，报本级人民政府批准后实施。
-/

/- 已实施的围湖造地、擅自围垦河道及擅自圈圩养殖。清退实施必须有职责部门提出的方案，并经本级政府批准。 -/
def removalProcedurePassed
    (lakeReclaimed riverReclaimedWithoutApproval enclosureFarmingWithoutApproval
      proposalByResponsibleDepartments approvedBySameLevelGovernment : Bool) : Bool :=
  (lakeReclaimed || riverReclaimedWithoutApproval || enclosureFarmingWithoutApproval) &&
    proposalByResponsibleDepartments && approvedBySameLevelGovernment
theorem removalBlockedWithoutApproval (lake river enclosure proposal : Bool) :
    removalProcedurePassed lake river enclosure proposal false = false := by
  simp [removalProcedurePassed]
example : removalProcedurePassed false true false true true = true := by decide
example : removalProcedurePassed true false false false true = false := by decide
example : removalProcedurePassed false false false true true = false := by decide

/- 原文
第三十六条　经依法批准的涉河建设与活动占用河道管理范围的，应当与水行政主管部门签订合同，明确占用范围和时间，并依法交纳资源使用费。具体办法由市水行政主管部门会同财政部门制定。
-/

/- 依法批准且占用河道管理范围的涉河建设与活动。触发义务后，须与水行政主管部门签订合同，明确占用范围和时间并依法交费。 -/
def occupancyRequirementsMet
    (lawfullyApproved occupiesManagedArea signedWithWaterAuthority
      scopeSpecified periodSpecified feePaidAsRequired : Bool) : Bool :=
  !(lawfullyApproved && occupiesManagedArea) ||
    (signedWithWaterAuthority && scopeSpecified && periodSpecified && feePaidAsRequired)
theorem missingOccupancyPeriodFails :
    occupancyRequirementsMet true true true true false true = false := by decide
example : occupancyRequirementsMet true true true true true true = true := by decide
example : occupancyRequirementsMet true true true true true false = false := by decide
example : occupancyRequirementsMet true false false false false false = true := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市河道管理条例»
