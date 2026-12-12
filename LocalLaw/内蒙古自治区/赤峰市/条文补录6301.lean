import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第二十二条（节选）　在公共供水管网覆盖范围内的自备水源井，产权单位或者个人应当按照有关规定限期封闭。
明示办理依据核对
-/
def check_793c0398bb33_22 : Rule :=
  ⟨"在公共供水管网覆盖范围内的自备水源井，产权单位或者个人应当", false, "按照有关规定", "限期封闭", .rules, false⟩
theorem rule_793c0398bb33_22 (e : Evidence) :
    review check_793c0398bb33_22 e = .met ↔ observed check_793c0398bb33_22 e :=
  met_iff check_793c0398bb33_22 e
example : tests check_793c0398bb33_22 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
