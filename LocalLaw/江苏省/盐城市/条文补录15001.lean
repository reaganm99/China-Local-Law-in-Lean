import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第十八条（节选）　不得擅自采伐湿地上生长的林木，
擅自行为禁止核对
-/
def check_621d53efe274_18 : Rule :=
  ⟨"不得擅自", "", none, true, "采伐湿地上生长的林木"⟩
theorem rule_621d53efe274_18 (e : Evidence) :
    review check_621d53efe274_18 e = .triggered ↔ triggered check_621d53efe274_18 e :=
  triggered_iff check_621d53efe274_18 e
example : tests check_621d53efe274_18 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
