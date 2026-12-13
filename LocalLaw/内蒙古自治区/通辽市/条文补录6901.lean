import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第十三条（节选）　未经批准，城市道路和公共场所上空不得新建架空管（缆）线设施。
明示同意或批准门槛核对
-/
def check_a49dbf7bc2f6_13 : Rule :=
  ⟨"未经批准，城市道路和公共场所上空不得", "", (some .approval), false, "新建架空管（缆）线设施"⟩
theorem rule_a49dbf7bc2f6_13 (e : Evidence) :
    review check_a49dbf7bc2f6_13 e = .triggered ↔ triggered check_a49dbf7bc2f6_13 e :=
  triggered_iff check_a49dbf7bc2f6_13 e
example : tests check_a49dbf7bc2f6_13 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .notTriggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
