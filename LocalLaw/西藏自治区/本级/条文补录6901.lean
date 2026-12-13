import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第十七条（节选）　野生动物行政主管部门要做好监督、检查工作，其他任何单位和个人不得擅自生产、收购和在市场上交易野生动物及产品。
擅自行为禁止核对
-/
def check_87584af74f84_17 : Rule :=
  ⟨"野生动物行政主管部门要做好监督、检查工作，其他任何单位和个人不得擅自", "", none, true, "生产、收购和在市场上交易野生动物及产品"⟩
theorem rule_87584af74f84_17 (e : Evidence) :
    review check_87584af74f84_17 e = .triggered ↔ triggered check_87584af74f84_17 e :=
  triggered_iff check_87584af74f84_17 e
example : tests check_87584af74f84_17 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第二十三条（节选）　未经主管机关批准，外国人不得参加本区公民举行的集会、游行、示威。
明示同意或批准门槛核对
-/
def check_c081b77cdcfa_23 : Rule :=
  ⟨"未经主管机关批准，外国人不得", "主管机关", (some .approval), false, "参加本区公民举行的集会、游行、示威"⟩
theorem rule_c081b77cdcfa_23 (e : Evidence) :
    review check_c081b77cdcfa_23 e = .triggered ↔ triggered check_c081b77cdcfa_23 e :=
  triggered_iff check_c081b77cdcfa_23 e
example : tests check_c081b77cdcfa_23 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .notTriggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第二十九条（节选）　巡游出租汽车载客后，未经乘客同意，不得搭载其他乘客。
明示同意或批准门槛核对
-/
def check_0ee86020247a_29 : Rule :=
  ⟨"巡游出租汽车载客后，未经乘客同意，不得", "乘客", (some .consent), false, "搭载其他乘客"⟩
theorem rule_0ee86020247a_29 (e : Evidence) :
    review check_0ee86020247a_29 e = .triggered ↔ triggered check_0ee86020247a_29 e :=
  triggered_iff check_0ee86020247a_29 e
example : tests check_0ee86020247a_29 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
