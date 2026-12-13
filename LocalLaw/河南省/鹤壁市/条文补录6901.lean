import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第二十三条（节选）　城市停车场（库）建成后不得擅自停用，
擅自行为禁止核对
-/
def check_c9df224107f8_23 : Rule :=
  ⟨"城市停车场（库）建成后不得擅自", "", none, true, "停用"⟩
theorem rule_c9df224107f8_23 (e : Evidence) :
    review check_c9df224107f8_23 e = .triggered ↔ triggered check_c9df224107f8_23 e :=
  triggered_iff check_c9df224107f8_23 e
example : tests check_c9df224107f8_23 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第十三条（节选）　依法批准的淇河综合规划、专业规划不得擅自修改，
擅自行为禁止核对
-/
def check_b57c8a14ed80_13 : Rule :=
  ⟨"依法批准的淇河综合规划、专业规划不得擅自", "", none, true, "修改"⟩
theorem rule_b57c8a14ed80_13 (e : Evidence) :
    review check_b57c8a14ed80_13 e = .triggered ↔ triggered check_b57c8a14ed80_13 e :=
  triggered_iff check_b57c8a14ed80_13 e
example : tests check_b57c8a14ed80_13 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
