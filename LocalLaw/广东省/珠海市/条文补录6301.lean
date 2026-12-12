import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第十三条（节选）　载运散装油类的船舶应当按规定投保油污责任险或者提供有效的财务信用担保。
明示办理依据核对
-/
def check_0624062ffdf0_13 : Rule :=
  ⟨"载运散装油类的船舶应当", false, "按规定", "投保油污责任险或者提供有效的财务信用担保", .rules, false⟩
theorem rule_0624062ffdf0_13 (e : Evidence) :
    review check_0624062ffdf0_13 e = .met ↔ observed check_0624062ffdf0_13 e :=
  met_iff check_0624062ffdf0_13 e
example : tests check_0624062ffdf0_13 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
