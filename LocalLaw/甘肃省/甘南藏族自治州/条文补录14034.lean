import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第二十六条（节选）　供热单位应当按规定在供热管网沿途及供热设施所在地，
明示办理依据核对
-/
def check_8b75c0677101_26 : Rule :=
  ⟨"供热单位应当", false, "按规定", "在供热管网沿途及供热设施所在地", .rules, false⟩
theorem rule_8b75c0677101_26 (e : Evidence) :
    review check_8b75c0677101_26 e = .met ↔ observed check_8b75c0677101_26 e :=
  met_iff check_8b75c0677101_26 e
example : tests check_8b75c0677101_26 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
