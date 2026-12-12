import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《惠州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
原文节选
第十条（节选）　有暴雨灾害防御任务的部门和单位应当按照各自职责，建立防御暴雨灾害的日常检查和专项检查制度，
明示办理依据核对
-/
def check_827649f3ef20_10 : Rule :=
  ⟨"有暴雨灾害防御任务的部门和单位应当", false, "按照各自职责", "建立防御暴雨灾害的日常检查和专项检查制度", .division, false⟩
theorem rule_827649f3ef20_10 (e : Evidence) :
    review check_827649f3ef20_10 e = .met ↔ observed check_827649f3ef20_10 e :=
  met_iff check_827649f3ef20_10 e
example : tests check_827649f3ef20_10 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
