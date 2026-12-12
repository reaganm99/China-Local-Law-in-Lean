import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第十条（节选）　智能网联车辆开展道路测试、应用活动，应当按照规定配备驾驶人或者安全员。
明示办理依据核对
-/
def check_2a059e1b9798_10 : Rule :=
  ⟨"智能网联车辆开展道路测试、应用活动，应当", false, "按照规定", "配备驾驶人或者安全员", .rules, false⟩
theorem rule_2a059e1b9798_10 (e : Evidence) :
    review check_2a059e1b9798_10 e = .met ↔ observed check_2a059e1b9798_10 e :=
  met_iff check_2a059e1b9798_10 e
example : tests check_2a059e1b9798_10 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
