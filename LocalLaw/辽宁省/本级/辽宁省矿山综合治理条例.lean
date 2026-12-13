import Std

/- 《辽宁省矿山综合治理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2019-07-31，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省矿山综合治理条例»

/- 原文
第七条　鼓励资金雄厚、技术先进的企业，对装备落后、技术含量低、综合利用水平低、存在安全隐患或者排放不达标的矿山企业进行资源整合重组，形成以大型集团为主体，大中小型矿山、上下游产业协调发展的资源开发格局。
-/

/- 资源整合重组的鼓励条款中的装备、技术与资源利用情形。资金雄厚且技术先进的企业，对具备条文列举情形之一的矿山企业进行资源整合重组，属于对应的鼓励范围 -/
def coveredResourceRestructuring (strongFunding advancedTechnology
    outdatedEquipment lowTechnology lowUtilization : Bool) : Bool :=
  strongFunding && advancedTechnology &&
    (outdatedEquipment || lowTechnology || lowUtilization)

theorem low_utilization_restructuring (equipment technology : Bool) :
    coveredResourceRestructuring true true equipment technology true = true := by
  cases equipment <;> cases technology <;> decide

example : coveredResourceRestructuring true true true false false = true := by decide
example : coveredResourceRestructuring true false true false false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省矿山综合治理条例»
