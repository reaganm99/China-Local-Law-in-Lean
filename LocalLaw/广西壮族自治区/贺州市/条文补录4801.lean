import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第十条（节选）　市、县（区）人民政府按照国家和自治区有关规定对在秸秆露天禁烧和综合利用工作中成效显著的单位或者个人给予奖励。
奖励适用对象核对
-/
def check_40c11a770837_10 : Rule :=
  ⟨"市、县（区）人民政府按照国家和自治区有关规定对", "在秸秆露天禁烧和综合利用工作中成效显著的", true, true, "给予", .reward⟩
theorem rule_40c11a770837_10 (e : Evidence) :
    review check_40c11a770837_10 e = .reward ↔ ready check_40c11a770837_10 e :=
  ready_iff check_40c11a770837_10 e
example : tests check_40c11a770837_10 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
