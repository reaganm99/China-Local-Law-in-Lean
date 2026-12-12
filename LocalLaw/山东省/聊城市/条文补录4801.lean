import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第二十九条（节选）　鼓励开展文明城市、文明单位、文明社区、文明行业、文明村镇、文明家庭、文明校园等群众性精神文明创建活动，对表现突出、成效显著的单位按照有关规定予以奖励。
奖励适用对象核对
-/
def check_fe26c23acc48_29 : Rule :=
  ⟨"鼓励开展文明城市、文明单位、文明社区、文明行业、文明村镇、文明家庭、文明校园等群众性精神文明创建活动，对", "表现突出、成效显著的", false, true, "按照有关规定予以", .reward⟩
theorem rule_fe26c23acc48_29 (e : Evidence) :
    review check_fe26c23acc48_29 e = .reward ↔ ready check_fe26c23acc48_29 e :=
  ready_iff check_fe26c23acc48_29 e
example : tests check_fe26c23acc48_29 =
    [.otherRecipient, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文节选
第十九条（节选）　对在黄河水资源节约集约利用工作中做出突出贡献的单位和个人，由市、县（市、区）人民政府按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_6f6df8c23dc0_19 : Rule :=
  ⟨"对", "在黄河水资源节约集约利用工作中做出突出贡献的", true, true, "，由市、县（市、区）人民政府按照有关规定给予", .both⟩
theorem rule_6f6df8c23dc0_19 (e : Evidence) :
    review check_6f6df8c23dc0_19 e = .both ↔ ready check_6f6df8c23dc0_19 e :=
  ready_iff check_6f6df8c23dc0_19 e
example : tests check_6f6df8c23dc0_19 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
