import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第二十二条（节选）　市、县（市、区）人民政府按照要求组织开展文明城市、文明村镇、文明单位、文明校园、文明家庭等创建活动，对表现突出、成效显著的单位和个人，按照国家、省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_d2315485ce1c_22 : Rule :=
  ⟨"市、县（市、区）人民政府按照要求组织开展文明城市、文明村镇、文明单位、文明校园、文明家庭等创建活动，对", "表现突出、成效显著的", true, true, "，按照国家、省有关规定给予", .listed⟩
theorem rule_d2315485ce1c_22 (e : Evidence) :
    review check_d2315485ce1c_22 e = .listed ↔ ready check_d2315485ce1c_22 e :=
  ready_iff check_d2315485ce1c_22 e
example : tests check_d2315485ce1c_22 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
