import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第三十二条（节选）　文物保护单位保护范围内以及文物建筑的毗邻区域不得擅自扩建或搭建建（构）筑物、占用防火间距和消防车通道，
擅自行为禁止核对
-/
def check_ba257292c685_32 : Rule :=
  ⟨"文物保护单位保护范围内以及文物建筑的毗邻区域不得擅自", "", none, true, "扩建或搭建建（构）筑物、占用防火间距和消防车通道"⟩
theorem rule_ba257292c685_32 (e : Evidence) :
    review check_ba257292c685_32 e = .triggered ↔ triggered check_ba257292c685_32 e :=
  triggered_iff check_ba257292c685_32 e
example : tests check_ba257292c685_32 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
