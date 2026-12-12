import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第十九条（节选）　向污水集中处理设施排放工业废水的，应当按照有关规定进行预处理，
明示办理依据核对
-/
def check_4a1070bdf27d_19 : Rule :=
  ⟨"向污水集中处理设施排放工业废水的，应当", false, "按照有关规定", "进行预处理", .rules, false⟩
theorem rule_4a1070bdf27d_19 (e : Evidence) :
    review check_4a1070bdf27d_19 e = .met ↔ observed check_4a1070bdf27d_19 e :=
  met_iff check_4a1070bdf27d_19 e
example : tests check_4a1070bdf27d_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
