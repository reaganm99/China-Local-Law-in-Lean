import Std

/- 《衡水市生态环境保护若干规定》
衡水市人民代表大会常务委员会 · 索引公布日 2025-04-09，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市生态环境保护若干规定»

/- 原文
第十七条　有管理机构的工业园区，其管理机构应当做好本区域生态环境基础设施规划，建立健全突发环境事件应急预案体系，配套建设相应的大气环境监测、污水集中收集处理、突发环境事件应急应对和处置等生态环境基础设施，建立生态环境基础设施运行、维护制度，保障其正常运行。
鼓励工业园区管理机构建立生态环境保护技术服务平台或者组织技术服务团队，为企业提供生态环境保护相关的技术支持。
-/

/- 工业园区基础设施运行管理。有管理机构的园区须建立生态环境基础设施运行、维护制度并保障正常运行 -/
def parkOperationRequirements (hasManagement operationSystem maintenanceSystem normalOperation : Bool) : Bool :=
  !hasManagement || (operationSystem && maintenanceSystem && normalOperation)

theorem missingMaintenanceFails (normalOperation : Bool) :
    parkOperationRequirements true true false normalOperation = false := by
  cases normalOperation <;> decide

example : parkOperationRequirements true true true true = true := by decide
example : parkOperationRequirements true true true false = false := by decide

/- 原文
第十八条　违反国家规定造成生态环境损害的单位或者个人作为赔偿义务人，应当依法承担生态环境损害修复和赔偿责任。
市人民政府作为本行政区域内生态环境损害赔偿权利人，可以根据职责分工指定有关部门或者机构负责生态环境损害赔偿具体工作。
生态环境主管部门和其他负有生态环境保护监督管理职责的部门应当与检察机关共同建立信息共享、线索移送、专业咨询、支持起诉等协同合作机制。
-/

/- 生态环境损害责任。违反国家规定并造成生态环境损害的单位或者个人应承担修复及赔偿责任 -/
def damageResponsibilityMet (violatesNationalRules causesDamage repairs compensates : Bool) : Bool :=
  !(violatesNationalRules && causesDamage) || (repairs && compensates)

theorem bothResponsibilitiesRequired (repairs compensates : Bool) :
    damageResponsibilityMet true true repairs compensates = true ↔
      repairs = true ∧ compensates = true := by
  cases repairs <;> cases compensates <;> decide

example : damageResponsibilityMet true true true true = true := by decide
example : damageResponsibilityMet true true true false = false := by decide

end LocalLaw.«河北省».«衡水市».«衡水市生态环境保护若干规定»
