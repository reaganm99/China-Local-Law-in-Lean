import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第二十二条（节选）　使用互联网租赁车辆，应当按照规定停放，
明示办理依据核对
-/
def check_31e7b31fb763_22 : Rule :=
  ⟨"使用互联网租赁车辆，应当", false, "按照规定", "停放", .rules, false⟩
theorem rule_31e7b31fb763_22 (e : Evidence) :
    review check_31e7b31fb763_22 e = .met ↔ observed check_31e7b31fb763_22 e :=
  met_iff check_31e7b31fb763_22 e
example : tests check_31e7b31fb763_22 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
