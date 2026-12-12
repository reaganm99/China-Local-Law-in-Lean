import Std

/- 《宁波市住宅小区物业管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2026-04-02，施行日 2026-04-02
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市住宅小区物业管理条例»

/- 原文
第十一条　物业管理区域内应当依照下列规定相对集中配建物业服务办公用房、物业服务经营用房：
（一）物业服务办公用房按照物业管理区域地上总建筑面积的千分之三配置；其中，业主委员会办公用房由物业主管部门会同自然资源和规划部门根据物业管理区域的建筑规模确定，最低建筑面积为二十平方米；
（二）物业服务经营用房按照物业管理区域地上总建筑面积的千分之四配置。
居家养老服务用房、居民文化体育活动用房等配套用房建设依照相关法律、法规规定执行。
-/

/- 第一款所列用房面积。办公与经营用房按地上总建筑面积分别按千分之三和千分之四配置，业委会办公用房作为办公用房的一部分且至少二十平方米 -/
def roomAllocation (gross office business committee : Nat) : Bool :=
  office * 1000 == gross * 3 && business * 1000 == gross * 4 &&
    decide (20 ≤ committee ∧ committee ≤ office)

theorem roomAllocationAtTenThousand (committee : Nat) :
    roomAllocation 10000 30 40 committee = decide (20 ≤ committee ∧ committee ≤ 30) := by
  rfl

example : roomAllocation 10000 30 40 20 = true := by decide
example : roomAllocation 10000 30 40 19 = false := by decide
example : roomAllocation 10000 30 39 20 = false := by decide

/- 原文
第七十二条　物业共用部位、共用设施设备的年度日常小额维修所需资金，可以根据业主大会的决定在专项维修资金中列支。
物业服务合同约定日常小额维修所需资金由物业服务企业承担的，从其约定。
-/

/- 年度日常小额维修资金。合同约定由物业企业承担时按约定，其他情形可依业主大会决定从专项维修资金中列支 -/
def mayUseReserveForMinorRepairs (assemblyDecision contractAssignsEnterprise : Bool) : Bool :=
  assemblyDecision && !contractAssignsEnterprise

theorem contractFundingPrecludesFundUse (assemblyDecision : Bool) :
    mayUseReserveForMinorRepairs assemblyDecision true = false := by
  cases assemblyDecision <;> rfl

example : mayUseReserveForMinorRepairs true false = true := by decide
example : mayUseReserveForMinorRepairs false false = false := by decide
example : mayUseReserveForMinorRepairs true true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市住宅小区物业管理条例»
