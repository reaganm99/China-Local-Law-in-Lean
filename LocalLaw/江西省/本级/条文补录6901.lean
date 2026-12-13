import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第十七条（节选）　依法属于老年人的土地承包经营权流转收益，任何单位和个人不得擅自截留、扣缴。
擅自行为禁止核对
-/
def check_a0a3e8b3a550_17 : Rule :=
  ⟨"依法属于老年人的土地承包经营权流转收益，任何单位和个人不得擅自", "", none, true, "截留、扣缴"⟩
theorem rule_a0a3e8b3a550_17 (e : Evidence) :
    review check_a0a3e8b3a550_17 e = .triggered ↔ triggered check_a0a3e8b3a550_17 e :=
  triggered_iff check_a0a3e8b3a550_17 e
example : tests check_a0a3e8b3a550_17 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第十八条（节选）　河道管理范围内的滩地不得擅自占用，
擅自行为禁止核对
-/
def check_b5d1a5ca8b9e_18 : Rule :=
  ⟨"河道管理范围内的滩地不得擅自", "", none, true, "占用"⟩
theorem rule_b5d1a5ca8b9e_18 (e : Evidence) :
    review check_b5d1a5ca8b9e_18 e = .triggered ↔ triggered check_b5d1a5ca8b9e_18 e :=
  triggered_iff check_b5d1a5ca8b9e_18 e
example : tests check_b5d1a5ca8b9e_18 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第十三条（节选）　广播电台、电视台经批准设立后，其名称、呼号、频率（频道）、天线高度、发射功率和地址不得擅自变更。
擅自行为禁止核对
-/
def check_3c7c0a43d31e_13 : Rule :=
  ⟨"广播电台、电视台经批准设立后，其名称、呼号、频率（频道）、天线高度、发射功率和地址不得擅自", "", none, true, "变更"⟩
theorem rule_3c7c0a43d31e_13 (e : Evidence) :
    review check_3c7c0a43d31e_13 e = .triggered ↔ triggered check_3c7c0a43d31e_13 e :=
  triggered_iff check_3c7c0a43d31e_13 e
example : tests check_3c7c0a43d31e_13 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第四十二条（节选）　不得擅自变更旅游行程，
擅自行为禁止核对
-/
def check_d2e73a7c2a80_42 : Rule :=
  ⟨"不得擅自", "", none, true, "变更旅游行程"⟩
theorem rule_d2e73a7c2a80_42 (e : Evidence) :
    review check_d2e73a7c2a80_42 e = .triggered ↔ triggered check_d2e73a7c2a80_42 e :=
  triggered_iff check_d2e73a7c2a80_42 e
example : tests check_d2e73a7c2a80_42 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
