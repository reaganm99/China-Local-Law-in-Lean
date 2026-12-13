import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第二十八条（节选）　建筑控制区范围内不得擅自设置非交通标志标牌等设施，
擅自行为禁止核对
-/
def check_2767d51d3de0_28 : Rule :=
  ⟨"建筑控制区范围内不得擅自", "", none, true, "设置非交通标志标牌等设施"⟩
theorem rule_2767d51d3de0_28 (e : Evidence) :
    review check_2767d51d3de0_28 e = .triggered ↔ triggered check_2767d51d3de0_28 e :=
  triggered_iff check_2767d51d3de0_28 e
example : tests check_2767d51d3de0_28 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第十一条（节选）　任何单位和个人不得擅自占用林木种质资源库、种质资源保护区、种质资源保护地，
擅自行为禁止核对
-/
def check_87c33af3c91a_11 : Rule :=
  ⟨"任何单位和个人不得擅自", "", none, true, "占用林木种质资源库、种质资源保护区、种质资源保护地"⟩
theorem rule_87c33af3c91a_11 (e : Evidence) :
    review check_87c33af3c91a_11 e = .triggered ↔ triggered check_87c33af3c91a_11 e :=
  triggered_iff check_87c33af3c91a_11 e
example : tests check_87c33af3c91a_11 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
