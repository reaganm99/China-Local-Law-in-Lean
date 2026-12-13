import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第十二条（节选）　月亮山梯田保护与发展总体规划未经批准不得调整，
明示同意或批准门槛核对
-/
def check_97375c274624_12 : Rule :=
  ⟨"月亮山梯田保护与发展总体规划未经批准不得", "", (some .approval), false, "调整"⟩
theorem rule_97375c274624_12 (e : Evidence) :
    review check_97375c274624_12 e = .triggered ↔ triggered check_97375c274624_12 e :=
  triggered_iff check_97375c274624_12 e
example : tests check_97375c274624_12 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .notTriggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
