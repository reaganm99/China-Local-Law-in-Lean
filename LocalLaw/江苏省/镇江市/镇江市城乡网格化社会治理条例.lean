import Std

/- 《镇江市城乡网格化社会治理条例》
镇江市人民代表大会常务委员会 · 索引公布日 2025-10-14，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市城乡网格化社会治理条例»

/- 原文
第五条　市、县级市（区）、镇（街道）负责网格化社会治理工作的机构（以下简称网格化治理机构）承担本辖区内城乡网格化社会治理工作的指挥调度、联动处置、跟踪反馈、检查评价等工作。
公安、民政、司法行政、财政、教育、人力资源和社会保障、生态环境、住房和城乡建设、城市管理、农业农村、卫生健康、应急管理、数据、市场监管、信访、国家安全等部门按照各自职责做好城乡网格化社会治理工作。
-/

/- 网格化治理机构的辖区和职责。三层级网格化治理机构承担本辖区内列举的指挥调度、联动处置、跟踪反馈和检查评价工作 -/
inductive GovernanceLevel where
  | city | countyCityOrDistrict | townOrSubdistrict

inductive GridDuty where
  | dispatch | coordinatedHandling | feedback | appraisal

def assignedGridDuty (_ : GovernanceLevel) (_ : GridDuty)
    (withinJurisdiction : Bool) : Bool :=
  withinJurisdiction

theorem article5_outsideJurisdiction (level : GovernanceLevel) (duty : GridDuty) :
    assignedGridDuty level duty false = false := rfl

example : assignedGridDuty .countyCityOrDistrict .feedback true = true := rfl
example : assignedGridDuty .townOrSubdistrict .dispatch false = false := rfl

/- 原文
第二十五条　本条例下列用语的含义：
（一）城乡网格化社会治理，是指在党组织的领导下，以网格为基本单元，综合运用各类资源组织实施的国家安全维护、矛盾纠纷化解、社会治安防控、基层民主自治、民生服务保障等基层社会治理活动；
（二）网格，是指在城乡社区以及其他特定空间区域内划分的基层社会治理单元；
（三）网格员，是指在网格中从事服务管理工作的人员，包括网格长、专职网格员和兼职网格员。
-/

/- 网格员定义。网格长、专职网格员和兼职网格员均可纳入网格员角色，模型同时要求在网格中从事服务管理工作 -/
inductive GridPersonnelRole where
  | leader | fullTime | partTime

def isGridWorker (role : Option GridPersonnelRole) (servesAndManagesInGrid : Bool) : Bool :=
  role.isSome && servesAndManagesInGrid

theorem article25_roleAloneInsufficient (role : GridPersonnelRole) :
    isGridWorker (some role) false = false := rfl

example : isGridWorker (some .partTime) true = true := rfl
example : isGridWorker (some .leader) false = false := rfl

end LocalLaw.«江苏省».«镇江市».«镇江市城乡网格化社会治理条例»
