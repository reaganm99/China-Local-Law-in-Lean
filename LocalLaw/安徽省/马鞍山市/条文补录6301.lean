import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第五十二条（节选）　安装、使用固定电话、有线（数字）电视、宽带互联网等，可以按照规定减免费用。
可选办理依据核对
-/
def check_9fdd23174186_52 : Rule :=
  ⟨"安装、使用固定电话、有线（数字）电视、宽带互联网等，可以", true, "按照规定", "减免费用", .rules, false⟩
theorem rule_9fdd23174186_52 (e : Evidence) :
    review check_9fdd23174186_52 e = .met ↔ observed check_9fdd23174186_52 e :=
  met_iff check_9fdd23174186_52 e
example : tests check_9fdd23174186_52 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
