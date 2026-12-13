import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第十条（节选）　在本市范围内，凡文化行政管理部门管理的寺、观等文物保护单位，未经市文化行政管理部门批准，任何部门、团体和个人不得引僧、尼、道进驻，
明示同意或批准门槛核对
-/
def check_c63d367dcba8_10 : Rule :=
  ⟨"在本市范围内，凡文化行政管理部门管理的寺、观等文物保护单位，未经市文化行政管理部门批准，任何部门、团体和个人不得", "市文化行政管理部门", (some .approval), false, "引僧、尼、道进驻"⟩
theorem rule_c63d367dcba8_10 (e : Evidence) :
    review check_c63d367dcba8_10 e = .triggered ↔ triggered check_c63d367dcba8_10 e :=
  triggered_iff check_c63d367dcba8_10 e
example : tests check_c63d367dcba8_10 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .notTriggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
