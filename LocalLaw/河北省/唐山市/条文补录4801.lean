import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第七条（节选）　市、县级人民政府对在城市绿化工作中成绩显著的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_5a6112abb562_7 : Rule :=
  ⟨"市、县级人民政府对", "在城市绿化工作中成绩显著的", true, true, "给予", .both⟩
theorem rule_5a6112abb562_7 (e : Evidence) :
    review check_5a6112abb562_7 e = .both ↔ ready check_5a6112abb562_7 e :=
  ready_iff check_5a6112abb562_7 e
example : tests check_5a6112abb562_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第六条（节选）　对在市政工程设施建设和管理工作中做出显著成绩的单位和个人，市、县级人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_935e61382b9c_6 : Rule :=
  ⟨"对", "在市政工程设施建设和管理工作中做出显著成绩的", true, true, "，市、县级人民政府应当给予", .both⟩
theorem rule_935e61382b9c_6 (e : Evidence) :
    review check_935e61382b9c_6 e = .both ↔ ready check_935e61382b9c_6 e :=
  ready_iff check_935e61382b9c_6 e
example : tests check_935e61382b9c_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第十九条（节选）　对模范遵守文物法律法规在生产、生活、工作中保护文物作出显著成绩的单位或者个人，由各级人民政府或者文化行政管理部门给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_c63d367dcba8_19 : Rule :=
  ⟨"对", "模范遵守文物法律法规在生产、生活、工作中保护文物作出显著成绩的", true, true, "，由各级人民政府或者文化行政管理部门给予", .both⟩
theorem rule_c63d367dcba8_19 (e : Evidence) :
    review check_c63d367dcba8_19 e = .both ↔ ready check_c63d367dcba8_19 e :=
  ready_iff check_c63d367dcba8_19 e
example : tests check_c63d367dcba8_19 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第九条（节选）　鼓励支持社会力量全方位参与常态减灾、应急救援、过渡安置、恢复重建等工作，对在防灾减灾救灾工作中做出突出贡献的单位和个人，各级人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_bd806be771ec_9 : Rule :=
  ⟨"鼓励支持社会力量全方位参与常态减灾、应急救援、过渡安置、恢复重建等工作，对", "在防灾减灾救灾工作中做出突出贡献的", true, true, "，各级人民政府应当给予", .both⟩
theorem rule_bd806be771ec_9 (e : Evidence) :
    review check_bd806be771ec_9 e = .both ↔ ready check_bd806be771ec_9 e :=
  ready_iff check_bd806be771ec_9 e
example : tests check_bd806be771ec_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
