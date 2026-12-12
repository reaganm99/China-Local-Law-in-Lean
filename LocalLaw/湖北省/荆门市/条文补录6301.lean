import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第五十六条（节选）　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，提案人可以按照规定程序就同一事项重新提出议案，
可选办理依据核对
-/
def check_fcaf3647d60e_56 : Rule :=
  ⟨"交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，提案人可以", true, "按照规定程序", "就同一事项重新提出议案", .process, false⟩
theorem rule_fcaf3647d60e_56 (e : Evidence) :
    review check_fcaf3647d60e_56 e = .met ↔ observed check_fcaf3647d60e_56 e :=
  met_iff check_fcaf3647d60e_56 e
example : tests check_fcaf3647d60e_56 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
