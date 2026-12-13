import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第十五条（节选）　不得擅自占用广场、道路、桥梁、人行天桥、地下通道等公共场所摆摊设点，
擅自行为禁止核对
-/
def check_e46247ea50f9_15 : Rule :=
  ⟨"不得擅自", "", none, true, "占用广场、道路、桥梁、人行天桥、地下通道等公共场所摆摊设点"⟩
theorem rule_e46247ea50f9_15 (e : Evidence) :
    review check_e46247ea50f9_15 e = .triggered ↔ triggered check_e46247ea50f9_15 e :=
  triggered_iff check_e46247ea50f9_15 e
example : tests check_e46247ea50f9_15 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
