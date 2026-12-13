import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第三十条（节选）　城市绿地范围内树木的修剪由城市绿地的保护管理单位负责，其他单位和个人不得擅自修剪。
擅自行为禁止核对
-/
def check_e4c762e9c138_30 : Rule :=
  ⟨"城市绿地范围内树木的修剪由城市绿地的保护管理单位负责，其他单位和个人不得擅自", "", none, true, "修剪"⟩
theorem rule_e4c762e9c138_30 (e : Evidence) :
    review check_e4c762e9c138_30 e = .triggered ↔ triggered check_e4c762e9c138_30 e :=
  triggered_iff check_e4c762e9c138_30 e
example : tests check_e4c762e9c138_30 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第二十三条（节选）　施工单位要按照设计图纸施工，任何单位和个人不得擅自修改设计图纸，
擅自行为禁止核对
-/
def check_5da3b8f500b4_23 : Rule :=
  ⟨"施工单位要按照设计图纸施工，任何单位和个人不得擅自", "", none, true, "修改设计图纸"⟩
theorem rule_5da3b8f500b4_23 (e : Evidence) :
    review check_5da3b8f500b4_23 e = .triggered ↔ triggered check_5da3b8f500b4_23 e :=
  triggered_iff check_5da3b8f500b4_23 e
example : tests check_5da3b8f500b4_23 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
