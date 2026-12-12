import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第二十六条（节选）　鼓励开展文明城市、文明单位、文明社区、文明行业、文明村镇、文明家庭、文明校园等群众性精神文明创建活动，对表现突出、成效显著的单位按照有关规定予以奖励。
奖励适用对象核对
-/
def check_381d90849260_26 : Rule :=
  ⟨"鼓励开展文明城市、文明单位、文明社区、文明行业、文明村镇、文明家庭、文明校园等群众性精神文明创建活动，对", "表现突出、成效显著的", false, true, "按照有关规定予以", .reward⟩
theorem rule_381d90849260_26 (e : Evidence) :
    review check_381d90849260_26 e = .reward ↔ ready check_381d90849260_26 e :=
  ready_iff check_381d90849260_26 e
example : tests check_381d90849260_26 =
    [.otherRecipient, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第二十六条（节选）　市、县（区）文物行政等部门对在革命遗址遗迹保护利用工作中做出突出成绩和贡献的单位、个人，应当给予表彰奖励。
表彰奖励适用对象核对
-/
def check_c429629f25af_26 : Rule :=
  ⟨"市、县（区）文物行政等部门对", "在革命遗址遗迹保护利用工作中做出突出成绩和贡献的", true, true, "，应当给予", .combined⟩
theorem rule_c429629f25af_26 (e : Evidence) :
    review check_c429629f25af_26 e = .combined ↔ ready check_c429629f25af_26 e :=
  ready_iff check_c429629f25af_26 e
example : tests check_c429629f25af_26 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
