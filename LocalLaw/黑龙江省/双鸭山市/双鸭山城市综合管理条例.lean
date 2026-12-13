import Std

/- 《双鸭山城市综合管理条例》
双鸭山市人民代表大会常务委员会 · 索引公布日 2019-08-20，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
-/

namespace LocalLaw.«黑龙江省».«双鸭山市».«双鸭山城市综合管理条例»

/- 原文
第六条　市、县（区）城市管理部门是本级城市综合管理工作的主管部门，根据本条例规定履行下列职责：
（一）组织编制本级城市综合管理工作计划、实施方案和考核标准，经本级人民政府批准后组织实施；
（二）指挥、协调、监督本级城市综合管理相关部门开展
城市综合管理工作；
（三）组织开展本级城市综合管理考核工作；
（四）行使城市管理相对集中行政处罚权；
-/

/- 第一项城市综合管理方案实施。组织实施须经本级人民政府批准 -/
def implementationComplies (implemented approvedBySameLevel : Bool) : Prop :=
  implemented = true → approvedBySameLevel = true

theorem unapprovedImplementationFails : ¬ implementationComplies true false := by
  intro h
  cases h rfl

example : implementationComplies true true := fun _ => rfl
example : ¬ implementationComplies true false := unapprovedImplementationFails

/- 原文
第二十九条　公共客运交通管理应当达到下列要求：
1.  运营线路设计符合公共客运交通发展规划，方便出行；
2.  站点设施齐全，标志规范，站区整洁；
3.  车辆性能良好，设施齐全，线路标识统一规范，尾气排放达标；
（四）驾驶员、乘务员操作规范、安全，服务文明。
-/

/- 第二项公共客运站点管理。站点设施应齐全、标志应规范、站区应整洁 -/
def stationComplies (complete signs clean : Bool) : Prop :=
  complete = true ∧ signs = true ∧ clean = true

theorem stationComplianceRequiresAllThree (complete signs clean : Bool)
    (h : stationComplies complete signs clean) : signs = true ∧ clean = true := h.2

example : stationComplies true true true := ⟨rfl, rfl, rfl⟩
example : ¬ stationComplies true true false := by
  intro h
  cases h.2.2

end LocalLaw.«黑龙江省».«双鸭山市».«双鸭山城市综合管理条例»
