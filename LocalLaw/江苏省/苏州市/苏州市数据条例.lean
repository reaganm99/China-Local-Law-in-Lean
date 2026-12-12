import Std

/- 《苏州市数据条例》
苏州市人民代表大会常务委员会 · 索引公布日 2022-12-06，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市数据条例»

/- 原文
第八条　本市按照国家和省统一部署，建立健全公共数据资源体系。
大数据主管部门负责公共数据管理的统筹、指导、协调和监督工作，负责指导公共管理和服务机构建立透明化、可审计、可追溯的公共数据管理机制。
公共管理和服务机构是本行业、本领域公共数据管理的责任主体，应当建立与履行法定职责、提供公共服务相匹配的本行业、本领域的公共数据资源体系。
公共数据管理涉及多个部门或者责任不明确的，由同级大数据主管部门报本级人民政府确定。
-/

/- 公共数据管理职责确定的报请情形。公共数据管理涉及多个部门或者责任不明确时，由同级大数据主管部门报本级政府确定。 -/
def referPublicDataResponsibilities (multipleDepartments unclearResponsibility : Bool) : Bool :=
  multipleDepartments || unclearResponsibility

theorem multipleDepartmentsRequireReferral (unclear : Bool) :
    referPublicDataResponsibilities true unclear = true := by
  rfl

example : referPublicDataResponsibilities false true = true := by decide
example : referPublicDataResponsibilities false false = false := by decide

/- 原文
第十二条　公共管理和服务机构应当向公共数据平台归集公共数据，并确保归集数据的科学性、准确性、时效性、完整性。
市大数据主管部门负责推动公共数据按照逻辑集中、物理分散、一体管理的方式实施归集。但是，国家和省规定必须按照物理集中方式归集的公共数据除外。
公共数据应当在本市政务云统一存储、备份保护。
-/

/- 公共数据归集方式的一般要求及例外。市大数据主管部门推动逻辑集中、物理分散、一体管理；属于国家和省规定必须物理集中的数据适用例外。 -/
def publicDataAggregationAligned
    (physicalCentralizationRequired physicallyCentralized logicallyCentralized
      physicallyDistributed unifiedManagement : Bool) : Bool :=
  if physicalCentralizationRequired then physicallyCentralized
  else logicallyCentralized && physicallyDistributed && unifiedManagement

theorem physicalAggregationOverride (centralized logical distributed unified : Bool) :
    publicDataAggregationAligned true centralized logical distributed unified = centralized := by
  rfl

example : publicDataAggregationAligned true true false false false = true := by decide
example : publicDataAggregationAligned true false true true true = false := by decide
example : publicDataAggregationAligned false false true true true = true := by decide
example : publicDataAggregationAligned false false true true false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市数据条例»
