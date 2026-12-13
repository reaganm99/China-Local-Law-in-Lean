import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第十条（节选）　经批准的中小学校、幼儿园布局专项规划，是中小学校、幼儿园规划和建设的法定依据，非经法定程序不得擅自变更。
擅自行为禁止核对
-/
def check_0515e26b9ec8_10 : Rule :=
  ⟨"经批准的中小学校、幼儿园布局专项规划，是中小学校、幼儿园规划和建设的法定依据，非经法定程序不得擅自", "", none, true, "变更"⟩
theorem rule_0515e26b9ec8_10 (e : Evidence) :
    review check_0515e26b9ec8_10 e = .triggered ↔ triggered check_0515e26b9ec8_10 e :=
  triggered_iff check_0515e26b9ec8_10 e
example : tests check_0515e26b9ec8_10 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
