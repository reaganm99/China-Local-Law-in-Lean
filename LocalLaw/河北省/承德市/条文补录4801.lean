import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第九条（节选）　对有突出贡献的单位或者个人，由市、县（市、区）人民政府给予奖励。
奖励适用对象核对
-/
def check_0e2179c0ff4c_9 : Rule :=
  ⟨"对", "有突出贡献的", true, true, "，由市、县（市、区）人民政府给予", .reward⟩
theorem rule_0e2179c0ff4c_9 (e : Evidence) :
    review check_0e2179c0ff4c_9 e = .reward ↔ ready check_0e2179c0ff4c_9 e :=
  ready_iff check_0e2179c0ff4c_9 e
example : tests check_0e2179c0ff4c_9 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第九条（节选）　对在实施林长制、河湖长制工作中做出突出贡献的单位和个人，按照国家有关规定给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_b1d9a93b99b6_9 : Rule :=
  ⟨"对", "在实施林长制、河湖长制工作中做出突出贡献的", true, true, "，按照国家有关规定给予", .either⟩
theorem rule_b1d9a93b99b6_9 (e : Evidence) :
    review check_b1d9a93b99b6_9 e = .either ↔ ready check_b1d9a93b99b6_9 e :=
  ready_iff check_b1d9a93b99b6_9 e
example : tests check_b1d9a93b99b6_9 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第八条（节选）　各级人民政府对在水源涵养保护工作中做出显著成绩的单位和个人，应当予以奖励。
奖励适用对象核对
-/
def check_29d50d881d55_8 : Rule :=
  ⟨"各级人民政府对", "在水源涵养保护工作中做出显著成绩的", true, true, "，应当予以", .reward⟩
theorem rule_29d50d881d55_8 (e : Evidence) :
    review check_29d50d881d55_8 e = .reward ↔ ready check_29d50d881d55_8 e :=
  ready_iff check_29d50d881d55_8 e
example : tests check_29d50d881d55_8 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第八条（节选）　各级人民政府对在爱国卫生工作中取得显著成绩的单位和个人，给予表彰或者奖励；
表彰或者奖励适用对象核对
-/
def check_aab4eb1745e5_8 : Rule :=
  ⟨"各级人民政府对", "在爱国卫生工作中取得显著成绩的", true, true, "，给予", .either⟩
theorem rule_aab4eb1745e5_8 (e : Evidence) :
    review check_aab4eb1745e5_8 e = .either ↔ ready check_aab4eb1745e5_8 e :=
  ready_iff check_aab4eb1745e5_8 e
example : tests check_aab4eb1745e5_8 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第五条（节选）　对节水成效显著的单位和个人，按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_3a026e843f07_5 : Rule :=
  ⟨"对", "节水成效显著的", true, true, "，按照有关规定给予", .listed⟩
theorem rule_3a026e843f07_5 (e : Evidence) :
    review check_3a026e843f07_5 e = .listed ↔ ready check_3a026e843f07_5 e :=
  ready_iff check_3a026e843f07_5 e
example : tests check_3a026e843f07_5 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
