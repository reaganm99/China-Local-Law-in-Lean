import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第五十四条（节选）　交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，提案人可以按照规定程序重新提出，
可选办理依据核对
-/
def check_f063caa8ad81_54 : Rule :=
  ⟨"交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，提案人可以", true, "按照规定程序", "重新提出", .process, false⟩
theorem rule_f063caa8ad81_54 (e : Evidence) :
    review check_f063caa8ad81_54 e = .met ↔ observed check_f063caa8ad81_54 e :=
  met_iff check_f063caa8ad81_54 e
example : tests check_f063caa8ad81_54 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
