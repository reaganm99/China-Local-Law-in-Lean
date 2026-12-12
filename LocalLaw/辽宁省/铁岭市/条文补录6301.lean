import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第七条（节选）　户外广告牌、电子广告屏、公交候车亭、公共交通工具以及建设工地围挡，应当按照有关规定刊播、展示文明行为促进公益广告。
明示办理依据核对
-/
def check_e609d94b809c_7 : Rule :=
  ⟨"户外广告牌、电子广告屏、公交候车亭、公共交通工具以及建设工地围挡，应当", false, "按照有关规定", "刊播、展示文明行为促进公益广告", .rules, false⟩
theorem rule_e609d94b809c_7 (e : Evidence) :
    review check_e609d94b809c_7 e = .met ↔ observed check_e609d94b809c_7 e :=
  met_iff check_e609d94b809c_7 e
example : tests check_e609d94b809c_7 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
