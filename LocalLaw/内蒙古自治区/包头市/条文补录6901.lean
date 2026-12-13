import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第十一条（节选）　城市总体规划确定的商业网点建设用地，任何单位和个人不得擅自占用。
擅自行为禁止核对
-/
def check_16cacf10d39e_11 : Rule :=
  ⟨"城市总体规划确定的商业网点建设用地，任何单位和个人不得擅自", "", none, true, "占用"⟩
theorem rule_16cacf10d39e_11 (e : Evidence) :
    review check_16cacf10d39e_11 e = .triggered ↔ triggered check_16cacf10d39e_11 e :=
  triggered_iff check_16cacf10d39e_11 e
example : tests check_16cacf10d39e_11 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《包头市城镇开发边界管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4
原文节选
第十三条（节选）　城镇开发边界划定实施后，非因法定事由并经法定程序，不得擅自改变。
擅自行为禁止核对
-/
def check_6b6085fcc2d8_13 : Rule :=
  ⟨"城镇开发边界划定实施后，非因法定事由并经法定程序，不得擅自", "", none, true, "改变"⟩
theorem rule_6b6085fcc2d8_13 (e : Evidence) :
    review check_6b6085fcc2d8_13 e = .triggered ↔ triggered check_6b6085fcc2d8_13 e :=
  triggered_iff check_6b6085fcc2d8_13 e
example : tests check_6b6085fcc2d8_13 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第十五条（节选）　经批准建设的市政设施禁止擅自改变用途。
擅自行为禁止核对
-/
def check_2adbdcce9b70_15 : Rule :=
  ⟨"经批准建设的市政设施禁止擅自", "", none, true, "改变用途"⟩
theorem rule_2adbdcce9b70_15 (e : Evidence) :
    review check_2adbdcce9b70_15 e = .triggered ↔ triggered check_2adbdcce9b70_15 e :=
  triggered_iff check_2adbdcce9b70_15 e
example : tests check_2adbdcce9b70_15 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
