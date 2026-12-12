import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第二十九条（节选）　机动车需要在道路上临时停放的，应当按规定停放在道路临时停车泊位内，
明示办理依据核对
-/
def check_32942594e3c1_29 : Rule :=
  ⟨"机动车需要在道路上临时停放的，应当", false, "按规定", "停放在道路临时停车泊位内", .rules, false⟩
theorem rule_32942594e3c1_29 (e : Evidence) :
    review check_32942594e3c1_29 e = .met ↔ observed check_32942594e3c1_29 e :=
  met_iff check_32942594e3c1_29 e
example : tests check_32942594e3c1_29 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
