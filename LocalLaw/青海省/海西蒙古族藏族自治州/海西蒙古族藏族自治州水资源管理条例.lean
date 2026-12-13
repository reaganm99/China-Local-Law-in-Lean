import Std

/- 《海西蒙古族藏族自治州水资源管理条例》
海西蒙古族藏族自治州人民代表大会 · 索引公布日 2019-06-18，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
-/

namespace LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州水资源管理条例»

/- 原文
第六条　全面推行州、市（县、行委）、乡（镇）、村四级河（湖）长制，加强水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复和执法监管。
-/

/- 四级河湖长制。按州、市县行委、乡镇和村四级核对河湖长制覆盖。 -/
def riverChiefCoverage (prefecture county township village : Bool) : Bool :=
  prefecture && county && township && village

theorem villageCoverageRequired (prefecture county township : Bool) : riverChiefCoverage prefecture county township false = false := by
  simp [riverChiefCoverage]

example : riverChiefCoverage true true true true = true := by decide
example : riverChiefCoverage true true false true = false := by decide

end LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州水资源管理条例»
