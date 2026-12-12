import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《海东市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
原文节选
第十八条（节选）　市、县（区）绿化委员会应当对在义务植树工作中成绩显著的单位和个人给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_6ff530eceab7_18 : Rule :=
  ⟨"市、县（区）绿化委员会应当对", "在义务植树工作中成绩显著的", true, true, "给予", .listed⟩
theorem rule_6ff530eceab7_18 (e : Evidence) :
    review check_6ff530eceab7_18 e = .listed ↔ ready check_6ff530eceab7_18 e :=
  ready_iff check_6ff530eceab7_18 e
example : tests check_6ff530eceab7_18 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第九条（节选）　市、县（区）人民政府对在城市管理工作中做出显著成绩的单位和个人，按照有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_acc75c4018f7_9 : Rule :=
  ⟨"市、县（区）人民政府对", "在城市管理工作中做出显著成绩的", true, true, "，按照有关规定予以", .listed⟩
theorem rule_acc75c4018f7_9 (e : Evidence) :
    review check_acc75c4018f7_9 e = .listed ↔ ready check_acc75c4018f7_9 e :=
  ready_iff check_acc75c4018f7_9 e
example : tests check_acc75c4018f7_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第四十九条（节选）　市、县（区）平安建设组织协调机构对平安建设工作中成绩突出的单位和个人按照有关规定予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f044ec505346_49 : Rule :=
  ⟨"市、县（区）平安建设组织协调机构对", "平安建设工作中成绩突出的", true, true, "按照有关规定予以", .both⟩
theorem rule_f044ec505346_49 (e : Evidence) :
    review check_f044ec505346_49 e = .both ↔ ready check_f044ec505346_49 e :=
  ready_iff check_f044ec505346_49 e
example : tests check_f044ec505346_49 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第九条（节选）　对绿色宜居城市建设做出突出贡献的单位和个人，市、区人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_bb8826a2bb84_9 : Rule :=
  ⟨"对", "绿色宜居城市建设做出突出贡献的", true, true, "，市、区人民政府应当给予", .both⟩
theorem rule_bb8826a2bb84_9 (e : Evidence) :
    review check_bb8826a2bb84_9 e = .both ↔ ready check_bb8826a2bb84_9 e :=
  ready_iff check_bb8826a2bb84_9 e
example : tests check_bb8826a2bb84_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
