import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第十条（节选）　市、县（市、区）人民政府及有关部门对矛盾纠纷多元化解工作成绩显著的单位和个人，按照国家和省有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_12aaa2da370d_10 : Rule :=
  ⟨"市、县（市、区）人民政府及有关部门对", "矛盾纠纷多元化解工作成绩显著的", true, true, "，按照国家和省有关规定予以", .listed⟩
theorem rule_12aaa2da370d_10 (e : Evidence) :
    review check_12aaa2da370d_10 e = .listed ↔ ready check_12aaa2da370d_10 e :=
  ready_iff check_12aaa2da370d_10 e
example : tests check_12aaa2da370d_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
