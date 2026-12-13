import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第十三条（节选）　农贸市场的用途不得擅自改变。
擅自行为禁止核对
-/
def check_e89975e9bbcb_13 : Rule :=
  ⟨"农贸市场的用途不得擅自", "", none, true, "改变"⟩
theorem rule_e89975e9bbcb_13 (e : Evidence) :
    review check_e89975e9bbcb_13 e = .triggered ↔ triggered check_e89975e9bbcb_13 e :=
  triggered_iff check_e89975e9bbcb_13 e
example : tests check_e89975e9bbcb_13 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
