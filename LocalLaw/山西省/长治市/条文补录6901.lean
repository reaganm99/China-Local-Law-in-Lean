import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第二十六条（节选）　禁止擅自在城市功能照明设施上接用电源。
擅自行为禁止核对
-/
def check_d4a65dce4aa6_26 : Rule :=
  ⟨"禁止擅自", "", none, true, "在城市功能照明设施上接用电源"⟩
theorem rule_d4a65dce4aa6_26 (e : Evidence) :
    review check_d4a65dce4aa6_26 e = .triggered ↔ triggered check_d4a65dce4aa6_26 e :=
  triggered_iff check_d4a65dce4aa6_26 e
example : tests check_d4a65dce4aa6_26 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
