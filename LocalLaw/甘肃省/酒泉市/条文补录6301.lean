import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第六十六条（节选）　交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，如果提案人认为确有必要制定该法规，可以按照法定程序重新提出，
可选办理依据核对
-/
def check_c3732a083d8c_66 : Rule :=
  ⟨"交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，如果提案人认为确有必要制定该法规，可以", true, "按照法定程序", "重新提出", .process, false⟩
theorem rule_c3732a083d8c_66 (e : Evidence) :
    review check_c3732a083d8c_66 e = .met ↔ observed check_c3732a083d8c_66 e :=
  met_iff check_c3732a083d8c_66 e
example : tests check_c3732a083d8c_66 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
