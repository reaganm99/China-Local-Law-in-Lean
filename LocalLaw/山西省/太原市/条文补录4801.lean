import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第七条（节选）　市、有关区（县）人民政府对在东西山绿化工作中做出突出成绩的单位和个人，给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_12753e8c963d_7 : Rule :=
  ⟨"市、有关区（县）人民政府对", "在东西山绿化工作中做出突出成绩的", true, true, "，给予", .listed⟩
theorem rule_12753e8c963d_7 (e : Evidence) :
    review check_12753e8c963d_7 e = .listed ↔ ready check_12753e8c963d_7 e :=
  ready_iff check_12753e8c963d_7 e
example : tests check_12753e8c963d_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第七条（节选）　市、县（市、区）人民政府及有关部门对在公园建设、管理与服务中成绩显著的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_22daefde6d10_7 : Rule :=
  ⟨"市、县（市、区）人民政府及有关部门对", "在公园建设、管理与服务中成绩显著的", true, true, "，应当给予", .both⟩
theorem rule_22daefde6d10_7 (e : Evidence) :
    review check_22daefde6d10_7 e = .both ↔ ready check_22daefde6d10_7 e :=
  ready_iff check_22daefde6d10_7 e
example : tests check_22daefde6d10_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第六条（节选）　市、有关县（市、区）人民政府应当加强节约用水和保护水资源的宣传，对在兰村泉域水资源保护和管理工作中做出显著成绩的单位和个人，给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_d37420083469_6 : Rule :=
  ⟨"市、有关县（市、区）人民政府应当加强节约用水和保护水资源的宣传，对", "在兰村泉域水资源保护和管理工作中做出显著成绩的", true, true, "，给予", .either⟩
theorem rule_d37420083469_6 (e : Evidence) :
    review check_d37420083469_6 e = .either ↔ ready check_d37420083469_6 e :=
  ready_iff check_d37420083469_6 e
example : tests check_d37420083469_6 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第七条（节选）　市、县（市）人民政府对在城市供水工作中做出显著成绩的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_ab59f7882512_7 : Rule :=
  ⟨"市、县（市）人民政府对", "在城市供水工作中做出显著成绩的", true, true, "给予", .both⟩
theorem rule_ab59f7882512_7 (e : Evidence) :
    review check_ab59f7882512_7 e = .both ↔ ready check_ab59f7882512_7 e :=
  ready_iff check_ab59f7882512_7 e
example : tests check_ab59f7882512_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《太原市拥军优属规定》
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
原文节选
第五条（节选）　市、县（市、区）人民政府在对拥军优属工作中成绩显著的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_7eeae4dcf4f9_5 : Rule :=
  ⟨"市、县（市、区）人民政府在对", "拥军优属工作中成绩显著的", true, true, "给予", .both⟩
theorem rule_7eeae4dcf4f9_5 (e : Evidence) :
    review check_7eeae4dcf4f9_5 e = .both ↔ ready check_7eeae4dcf4f9_5 e :=
  ready_iff check_7eeae4dcf4f9_5 e
example : tests check_7eeae4dcf4f9_5 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第六条（节选）　市、有关县（市、区）人民政府应当加强节约用水和保护水资源的宣传，对在晋祠泉域水资源保护和管理工作中做出显著成绩的单位和个人，给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_5289593fbb88_6 : Rule :=
  ⟨"市、有关县（市、区）人民政府应当加强节约用水和保护水资源的宣传，对", "在晋祠泉域水资源保护和管理工作中做出显著成绩的", true, true, "，给予", .either⟩
theorem rule_5289593fbb88_6 (e : Evidence) :
    review check_5289593fbb88_6 e = .either ↔ ready check_5289593fbb88_6 e :=
  ready_iff check_5289593fbb88_6 e
example : tests check_5289593fbb88_6 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第八条（节选）　各级人民政府和有关部门对在晋阳古城遗址保护工作中有突出贡献的单位和个人，应当给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_ce1786100d58_8 : Rule :=
  ⟨"各级人民政府和有关部门对", "在晋阳古城遗址保护工作中有突出贡献的", true, true, "，应当给予", .either⟩
theorem rule_ce1786100d58_8 (e : Evidence) :
    review check_ce1786100d58_8 e = .either ↔ ready check_ce1786100d58_8 e :=
  ready_iff check_ce1786100d58_8 e
example : tests check_ce1786100d58_8 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第八条（节选）　市、县（市、区）人民政府对在机动车和非道路移动机械排气污染防治工作中做出显著成绩的单位和个人，应当给予表彰奖励。
表彰奖励适用对象核对
-/
def check_6ba9e0822b7a_8 : Rule :=
  ⟨"市、县（市、区）人民政府对", "在机动车和非道路移动机械排气污染防治工作中做出显著成绩的", true, true, "，应当给予", .combined⟩
theorem rule_6ba9e0822b7a_8 (e : Evidence) :
    review check_6ba9e0822b7a_8 e = .combined ↔ ready check_6ba9e0822b7a_8 e :=
  ready_iff check_6ba9e0822b7a_8 e
example : tests check_6ba9e0822b7a_8 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第二十八条（节选）　市、县（市、区）人民政府对在海绵城市建设管理工作中做出突出贡献的单位和个人，应当给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_1364724a2e98_28 : Rule :=
  ⟨"市、县（市、区）人民政府对", "在海绵城市建设管理工作中做出突出贡献的", true, true, "，应当给予", .either⟩
theorem rule_1364724a2e98_28 (e : Evidence) :
    review check_1364724a2e98_28 e = .either ↔ ready check_1364724a2e98_28 e :=
  ready_iff check_1364724a2e98_28 e
example : tests check_1364724a2e98_28 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第四十一条（节选）　市、县（市、区）人民政府、红十字会应当对献血工作成绩显著的单位和个人给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_0d1e46b165a9_41 : Rule :=
  ⟨"市、县（市、区）人民政府、红十字会应当对", "献血工作成绩显著的", true, true, "给予", .listed⟩
theorem rule_0d1e46b165a9_41 (e : Evidence) :
    review check_0d1e46b165a9_41 e = .listed ↔ ready check_0d1e46b165a9_41 e :=
  ready_iff check_0d1e46b165a9_41 e
example : tests check_0d1e46b165a9_41 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《太原市科技资源开放共享条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b
原文节选
第十七条（节选）　市、县（市、区）人民政府对在科技资源开放共享工作中做出突出贡献的单位和个人予以表彰奖励。
表彰奖励适用对象核对
-/
def check_1e83094b3ac4_17 : Rule :=
  ⟨"市、县（市、区）人民政府对", "在科技资源开放共享工作中做出突出贡献的", true, true, "予以", .combined⟩
theorem rule_1e83094b3ac4_17 (e : Evidence) :
    review check_1e83094b3ac4_17 e = .combined ↔ ready check_1e83094b3ac4_17 e :=
  ready_iff check_1e83094b3ac4_17 e
example : tests check_1e83094b3ac4_17 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第八条（节选）　市、县（市、区）人民政府对在艾滋病、性病防治工作中做出显著成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_dad72953b103_8 : Rule :=
  ⟨"市、县（市、区）人民政府对", "在艾滋病、性病防治工作中做出显著成绩的", true, true, "，给予", .both⟩
theorem rule_dad72953b103_8 (e : Evidence) :
    review check_dad72953b103_8 e = .both ↔ ready check_dad72953b103_8 e :=
  ready_iff check_dad72953b103_8 e
example : tests check_dad72953b103_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
