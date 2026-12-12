import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第十一条（节选）　对在城市市容和环境卫生管理工作中成绩显著的单位和个人，按照国家有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_70b5883bd33c_11 : Rule :=
  ⟨"对", "在城市市容和环境卫生管理工作中成绩显著的", true, true, "，按照国家有关规定予以", .listed⟩
theorem rule_70b5883bd33c_11 (e : Evidence) :
    review check_70b5883bd33c_11 e = .listed ↔ ready check_70b5883bd33c_11 e :=
  ready_iff check_70b5883bd33c_11 e
example : tests check_70b5883bd33c_11 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
