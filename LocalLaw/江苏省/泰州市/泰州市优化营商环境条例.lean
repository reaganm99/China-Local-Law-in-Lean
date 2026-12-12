import Std

/- 《泰州市优化营商环境条例》
泰州市人民代表大会常务委员会 · 索引公布日 2025-04-09，施行日 2025-04-09
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市优化营商环境条例»

/- 原文
第十一条　市人民政府应当建立健全市场主体迁移综合服务协调机制，协调解决市场主体跨区域迁移中的重大事项。
有关部门应当优化市场主体在本市行政区域内跨区域迁移服务措施，依法及时办理市场主体变更登记手续。除法律、法规另有规定外，不得以任何形式限制市场主体自由迁移。
-/

/- 第二款迁移限制的禁止。本市行政区域内的跨区域迁移，法律、法规无另行规定时不得限制。 -/
def localTransferRestrictionBar (localCrossAreaTransfer separateLegalRule : Bool) : Bool :=
  localCrossAreaTransfer && !separateLegalRule

theorem localTransferRestrictionBarApplies (localCrossAreaTransfer separateLegalRule : Bool) :
    localTransferRestrictionBar localCrossAreaTransfer separateLegalRule = true ↔
      localCrossAreaTransfer = true ∧ separateLegalRule = false := by
  cases localCrossAreaTransfer <;> cases separateLegalRule <;> decide

example : localTransferRestrictionBar true false = true := by decide
example : localTransferRestrictionBar true true = false := by decide

/- 原文
第四十五条　市、县级市（区）人民政府应当组织有关部门编制针对市场主体的年度行政执法检查计划，明确检查主体、检查对象范围、检查方式、检查项目和检查比例等内容，并于每年三月底前向社会公布。
针对市场主体的年度行政执法检查计划确需调整的，由有关部门提出调整方案，报同级人民政府批准后向社会公布。
除重点监管企业外，同一系统上级部门已对同一企业检查的，原则上下级部门不得再次实施检查。
-/

/- 第三款重复检查限制。同一系统上级部门已检查同一企业，且企业不属于重点监管企业时，下级部门原则上不得再次检查。 -/
def repeatInspectionBar (sameSystem superiorCheckedSameCompany keyRegulated : Bool) : Bool :=
  sameSystem && superiorCheckedSameCompany && !keyRegulated

theorem repeatInspectionBarApplies (sameSystem superiorCheckedSameCompany keyRegulated : Bool) :
    repeatInspectionBar sameSystem superiorCheckedSameCompany keyRegulated = true ↔
      sameSystem = true ∧ superiorCheckedSameCompany = true ∧ keyRegulated = false := by
  cases sameSystem <;> cases superiorCheckedSameCompany <;> cases keyRegulated <;> decide

example : repeatInspectionBar true true false = true := by decide
example : repeatInspectionBar true true true = false := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市优化营商环境条例»
