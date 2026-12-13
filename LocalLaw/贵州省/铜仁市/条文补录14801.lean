import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第十五条（节选）　禁止擅自迁移、拆除不可移动文物。
擅自行为禁止核对
-/
def check_4e55d11009e5_15 : Rule :=
  ⟨"禁止擅自", "", none, true, "迁移、拆除不可移动文物"⟩
theorem rule_4e55d11009e5_15 (e : Evidence) :
    review check_4e55d11009e5_15 e = .triggered ↔ triggered check_4e55d11009e5_15 e :=
  triggered_iff check_4e55d11009e5_15 e
example : tests check_4e55d11009e5_15 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
