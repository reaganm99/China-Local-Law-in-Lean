import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第三十一条（节选）　户外广告牌、电子广告屏、公交候车亭、公共交通工具以及建筑工地围挡等，应当按照有关规定刊播、展示文明行为促进公益广告。
明示办理依据核对
-/
def check_dddb7f1c173c_31 : Rule :=
  ⟨"户外广告牌、电子广告屏、公交候车亭、公共交通工具以及建筑工地围挡等，应当", false, "按照有关规定", "刊播、展示文明行为促进公益广告", .rules, false⟩
theorem rule_dddb7f1c173c_31 (e : Evidence) :
    review check_dddb7f1c173c_31 e = .met ↔ observed check_dddb7f1c173c_31 e :=
  met_iff check_dddb7f1c173c_31 e
example : tests check_dddb7f1c173c_31 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
