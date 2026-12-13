import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《福建省保护华侨房屋租赁权益的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285452fc13d4
原文节选
第六条（节选）　承租人有依照租赁合同使用华侨房屋的权利，有按时交纳租金，爱护房屋及其附属设施，不得擅自转租、改变房屋结构和履行合同约定的义务。
擅自行为禁止核对
-/
def check_6e78ac9ad7a7_6 : Rule :=
  ⟨"承租人有依照租赁合同使用华侨房屋的权利，有按时交纳租金，爱护房屋及其附属设施，不得擅自", "", none, true, "转租、改变房屋结构和履行合同约定的义务"⟩
theorem rule_6e78ac9ad7a7_6 (e : Evidence) :
    review check_6e78ac9ad7a7_6 e = .triggered ↔ triggered check_6e78ac9ad7a7_6 e :=
  triggered_iff check_6e78ac9ad7a7_6 e
example : tests check_6e78ac9ad7a7_6 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第十条（节选）　在已设置探矿权的勘查作业区内，未经探矿权人同意，不得设置新的探矿权和采矿权。
明示同意或批准门槛核对
-/
def check_db10386e0afb_10 : Rule :=
  ⟨"在已设置探矿权的勘查作业区内，未经探矿权人同意，不得", "探矿权人", (some .consent), false, "设置新的探矿权和采矿权"⟩
theorem rule_db10386e0afb_10 (e : Evidence) :
    review check_db10386e0afb_10 e = .triggered ↔ triggered check_db10386e0afb_10 e :=
  triggered_iff check_db10386e0afb_10 e
example : tests check_db10386e0afb_10 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第十一条（节选）　探矿权人应按有关规定，根据批准的勘查总体设计，在作业区范围内进行勘查施工，不得擅自扩大勘查作业区范围和探矿工程断面；
擅自行为禁止核对
-/
def check_db10386e0afb_11 : Rule :=
  ⟨"探矿权人应按有关规定，根据批准的勘查总体设计，在作业区范围内进行勘查施工，不得擅自", "", none, true, "扩大勘查作业区范围和探矿工程断面"⟩
theorem rule_db10386e0afb_11 (e : Evidence) :
    review check_db10386e0afb_11 e = .triggered ↔ triggered check_db10386e0afb_11 e :=
  triggered_iff check_db10386e0afb_11 e
example : tests check_db10386e0afb_11 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
