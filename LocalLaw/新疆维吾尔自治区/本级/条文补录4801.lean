import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第九条（节选）　对在矛盾纠纷多元化解工作中成绩显著的单位和个人，按照国家和自治区有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_ddd6bba47abd_9 : Rule :=
  ⟨"对", "在矛盾纠纷多元化解工作中成绩显著的", true, true, "，按照国家和自治区有关规定予以", .listed⟩
theorem rule_ddd6bba47abd_9 (e : Evidence) :
    review check_ddd6bba47abd_9 e = .listed ↔ ready check_ddd6bba47abd_9 e :=
  ready_iff check_ddd6bba47abd_9 e
example : tests check_ddd6bba47abd_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
