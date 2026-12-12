import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《池州市旅游垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4
原文节选
第五条（节选）　鼓励和支持单位和个人参与旅游垃圾管理相关活动，对工作中做出突出贡献的单位和个人，按照国家和省有关规定予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_258bd5866c6b_5 : Rule :=
  ⟨"鼓励和支持单位和个人参与旅游垃圾管理相关活动，对", "工作中做出突出贡献的", true, true, "，按照国家和省有关规定予以", .both⟩
theorem rule_258bd5866c6b_5 (e : Evidence) :
    review check_258bd5866c6b_5 e = .both ↔ ready check_258bd5866c6b_5 e :=
  ready_iff check_258bd5866c6b_5 e
example : tests check_258bd5866c6b_5 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
