import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《合肥市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
原文节选
第三十一条（节选）　对在拥军优属工作中做出显著成绩的单位和个人，由各级人民政府或有关部门予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_2947e2d52673_31 : Rule :=
  ⟨"对", "在拥军优属工作中做出显著成绩的", true, true, "，由各级人民政府或有关部门予以", .both⟩
theorem rule_2947e2d52673_31 (e : Evidence) :
    review check_2947e2d52673_31 e = .both ↔ ready check_2947e2d52673_31 e :=
  ready_iff check_2947e2d52673_31 e
example : tests check_2947e2d52673_31 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第三十四条（节选）　坚持计划用水和节约用水原则，鼓励和支持节水技术研究和节水设施建设，对在节水工作中成绩显著的单位和个人，由市、县（市）人民政府给予奖励。
奖励适用对象核对
-/
def check_c6737056e579_34 : Rule :=
  ⟨"坚持计划用水和节约用水原则，鼓励和支持节水技术研究和节水设施建设，对", "在节水工作中成绩显著的", true, true, "，由市、县（市）人民政府给予", .reward⟩
theorem rule_c6737056e579_34 (e : Evidence) :
    review check_c6737056e579_34 e = .reward ↔ ready check_c6737056e579_34 e :=
  ready_iff check_c6737056e579_34 e
example : tests check_c6737056e579_34 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第八条（节选）　对在防震减灾工作中做出突出贡献的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_4c977261ece8_8 : Rule :=
  ⟨"对", "在防震减灾工作中做出突出贡献的", true, true, "给予", .both⟩
theorem rule_4c977261ece8_8 (e : Evidence) :
    review check_4c977261ece8_8 e = .both ↔ ready check_4c977261ece8_8 e :=
  ready_iff check_4c977261ece8_8 e
example : tests check_4c977261ece8_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
