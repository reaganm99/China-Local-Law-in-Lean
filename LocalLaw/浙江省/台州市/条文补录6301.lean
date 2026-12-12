import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第九条（节选）　与老年人日常生活密切相关的服务单位和服务窗口应当按照规定保留人工咨询、现金支付或者协助办理等服务方式，
明示办理依据核对
-/
def check_173307afd12c_9 : Rule :=
  ⟨"与老年人日常生活密切相关的服务单位和服务窗口应当", false, "按照规定", "保留人工咨询、现金支付或者协助办理等服务方式", .rules, false⟩
theorem rule_173307afd12c_9 (e : Evidence) :
    review check_173307afd12c_9 e = .met ↔ observed check_173307afd12c_9 e :=
  met_iff check_173307afd12c_9 e
example : tests check_173307afd12c_9 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
