import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第十八条（节选）　在一般保护名录的山体范围内，任何单位和个人不得擅自开山采石、探矿采矿、挖砂取土，
擅自行为禁止核对
-/
def check_f1add642c296_18 : Rule :=
  ⟨"在一般保护名录的山体范围内，任何单位和个人不得擅自", "", none, true, "开山采石、探矿采矿、挖砂取土"⟩
theorem rule_f1add642c296_18 (e : Evidence) :
    review check_f1add642c296_18 e = .triggered ↔ triggered check_f1add642c296_18 e :=
  triggered_iff check_f1add642c296_18 e
example : tests check_f1add642c296_18 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文节选
第十九条（节选）　从事矿产品加工的,不得擅自提高矿石入选品位。
擅自行为禁止核对
-/
def check_beff04350110_19 : Rule :=
  ⟨"从事矿产品加工的,不得擅自", "", none, true, "提高矿石入选品位"⟩
theorem rule_beff04350110_19 (e : Evidence) :
    review check_beff04350110_19 e = .triggered ↔ triggered check_beff04350110_19 e :=
  triggered_iff check_beff04350110_19 e
example : tests check_beff04350110_19 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
