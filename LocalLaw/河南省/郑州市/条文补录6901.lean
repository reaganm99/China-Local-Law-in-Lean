import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第六十一条（节选）　在乡、村庄规划区，未经批准，任何单位和个人不得擅自在道路、铁路两侧，
明示同意或批准门槛核对
-/
def check_61601bbe5521_61 : Rule :=
  ⟨"在乡、村庄规划区，未经批准，任何单位和个人不得擅自", "", (some .approval), true, "在道路、铁路两侧"⟩
theorem rule_61601bbe5521_61 (e : Evidence) :
    review check_61601bbe5521_61 e = .triggered ↔ triggered check_61601bbe5521_61 e :=
  triggered_iff check_61601bbe5521_61 e
example : tests check_61601bbe5521_61 =
    [.triggered, .notTriggered, .pending, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .notTriggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第七条（节选）　中小学校、幼儿园布局专项规划不得擅自变更。
擅自行为禁止核对
-/
def check_8967444abba4_7 : Rule :=
  ⟨"中小学校、幼儿园布局专项规划不得擅自", "", none, true, "变更"⟩
theorem rule_8967444abba4_7 (e : Evidence) :
    review check_8967444abba4_7 e = .triggered ↔ triggered check_8967444abba4_7 e :=
  triggered_iff check_8967444abba4_7 e
example : tests check_8967444abba4_7 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第二十二条（节选）　未经出租人同意，承租人不得将承租的公有房屋转借、转让、转租、调换，
明示同意或批准门槛核对
-/
def check_412aa4014a8c_22 : Rule :=
  ⟨"未经出租人同意，承租人不得", "出租人", (some .consent), false, "将承租的公有房屋转借、转让、转租、调换"⟩
theorem rule_412aa4014a8c_22 (e : Evidence) :
    review check_412aa4014a8c_22 e = .triggered ↔ triggered check_412aa4014a8c_22 e :=
  triggered_iff check_412aa4014a8c_22 e
example : tests check_412aa4014a8c_22 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
