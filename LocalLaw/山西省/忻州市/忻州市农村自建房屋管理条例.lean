import Std

/- 《忻州市农村自建房屋管理条例》
忻州市人民代表大会常务委员会 · 索引公布日 2022-04-06，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市农村自建房屋管理条例»

/- 原文
第八条　村民宅基地以户为单位计算，一户只能拥有一处宅基地。新申请的宅基地面积每户不得超过200平方米。
-/

/- 全条数量与面积限制。以户计算，持有宅基地最多一处，新申请面积每户最多二百平方米 -/
def meetsNewHomesteadLimits (sitesAfterApproval areaSquareMetres : Nat) : Bool :=
  decide (sitesAfterApproval ≤ 1) && decide (areaSquareMetres ≤ 200)

theorem secondSiteFailsEvenWithinAreaLimit (areaSquareMetres : Nat) :
    meetsNewHomesteadLimits 2 areaSquareMetres = false := rfl

example : meetsNewHomesteadLimits 1 200 = true := by decide
example : meetsNewHomesteadLimits 1 201 = false := by decide
example : meetsNewHomesteadLimits 2 100 = false := by decide

/- 原文
第十八条　施工单位或者个人应当按照设计图、国家规定的施工技术标准和操作规程施工。施工单位或者个人完成设计要求、施工合同约定的各项内容后，建房人应当组织设计、施工、监理等参建单位或者个人进行竣工验收，报乡（镇）人民政府、街道办事处备案。施工单位或者个人对承揽的农村自建房屋施工质量负责。
农村自建房屋通过验收后，建房人可以向不动产登记部门申请办理不动产登记。
-/

/- 第一款组织验收的触发条件。施工方完成设计要求和施工合同约定的各项内容后，建房人应组织竣工验收 -/
def dutyToOrganizeAcceptance (designComplete contractComplete : Bool) : Bool :=
  designComplete && contractComplete

theorem acceptanceRequiresBothCompletionConditions (designComplete contractComplete : Bool) :
    dutyToOrganizeAcceptance designComplete contractComplete = true ↔
      designComplete = true ∧ contractComplete = true := by
  cases designComplete <;> cases contractComplete <;> decide

example : dutyToOrganizeAcceptance true true = true := by decide
example : dutyToOrganizeAcceptance true false = false := by decide
example : dutyToOrganizeAcceptance false true = false := by decide

end LocalLaw.«山西省».«忻州市».«忻州市农村自建房屋管理条例»
