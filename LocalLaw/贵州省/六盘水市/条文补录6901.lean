import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第九条（节选）　经批准的城市山体保护专项规划，是城市山体保护和管理的依据，任何单位和个人不得擅自修改。
擅自行为禁止核对
-/
def check_32e302150251_9 : Rule :=
  ⟨"经批准的城市山体保护专项规划，是城市山体保护和管理的依据，任何单位和个人不得擅自", "", none, true, "修改"⟩
theorem rule_32e302150251_9 (e : Evidence) :
    review check_32e302150251_9 e = .triggered ↔ triggered check_32e302150251_9 e :=
  triggered_iff check_32e302150251_9 e
example : tests check_32e302150251_9 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第十九条（节选）　任何单位和个人不得擅自变更水城河水源地、滨河绿地用途和减少面积，
擅自行为禁止核对
-/
def check_39885dfe01e3_19 : Rule :=
  ⟨"任何单位和个人不得擅自", "", none, true, "变更水城河水源地、滨河绿地用途和减少面积"⟩
theorem rule_39885dfe01e3_19 (e : Evidence) :
    review check_39885dfe01e3_19 e = .triggered ↔ triggered check_39885dfe01e3_19 e :=
  triggered_iff check_39885dfe01e3_19 e
example : tests check_39885dfe01e3_19 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
