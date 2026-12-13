import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第十三条（节选）　州、地区、县(市)人民政府（行政公署）对在旅游策划、宣传营销、产品开发、产业融合等方面做出显著成绩的单位和个人给予表彰。
表彰适用对象核对
-/
def check_9fa4ed44f19b_13 : Rule :=
  ⟨"州、地区、县(市)人民政府（行政公署）对", "在旅游策划、宣传营销、产品开发、产业融合等方面做出显著成绩的", true, true, "给予", .praise⟩
theorem rule_9fa4ed44f19b_13 (e : Evidence) :
    review check_9fa4ed44f19b_13 e = .praise ↔ ready check_9fa4ed44f19b_13 e :=
  ready_iff check_9fa4ed44f19b_13 e
example : tests check_9fa4ed44f19b_13 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
