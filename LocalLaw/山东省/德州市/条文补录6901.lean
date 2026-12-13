import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第二十四条（节选）　任何单位和个人不得擅自在街道两侧和公共场地堆放物料，
擅自行为禁止核对
-/
def check_0470e0d492b7_24 : Rule :=
  ⟨"任何单位和个人不得擅自", "", none, true, "在街道两侧和公共场地堆放物料"⟩
theorem rule_0470e0d492b7_24 (e : Evidence) :
    review check_0470e0d492b7_24 e = .triggered ↔ triggered check_0470e0d492b7_24 e :=
  triggered_iff check_0470e0d492b7_24 e
example : tests check_0470e0d492b7_24 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
