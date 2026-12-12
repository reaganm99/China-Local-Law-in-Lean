import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第八条（节选）　对在和美乡村工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_11cef00b7965_8 : Rule :=
  ⟨"对", "在和美乡村工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_11cef00b7965_8 (e : Evidence) :
    review check_11cef00b7965_8 e = .listed ↔ ready check_11cef00b7965_8 e :=
  ready_iff check_11cef00b7965_8 e
example : tests check_11cef00b7965_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第二十二条（节选）　各级人民政府和工会对开展工会劳动法律监督工作有明显成效的单位和个人，以及模范遵守劳动法律、法规的用人单位和个人，应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_1537a836cdbf_22 : Rule :=
  ⟨"各级人民政府和工会对", "开展工会劳动法律监督工作有明显成效的", true, true, "，以及模范遵守劳动法律、法规的用人单位和个人，应当给予", .listed⟩
theorem rule_1537a836cdbf_22 (e : Evidence) :
    review check_1537a836cdbf_22 e = .listed ↔ ready check_1537a836cdbf_22 e :=
  ready_iff check_1537a836cdbf_22 e
example : tests check_1537a836cdbf_22 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第八条（节选）　对在市容环卫工作中做出突出贡献的单位和个人，按照有关规定给予奖励。
奖励适用对象核对
-/
def check_c19bf90261c5_8 : Rule :=
  ⟨"对", "在市容环卫工作中做出突出贡献的", true, true, "，按照有关规定给予", .reward⟩
theorem rule_c19bf90261c5_8 (e : Evidence) :
    review check_c19bf90261c5_8 e = .reward ↔ ready check_c19bf90261c5_8 e :=
  ready_iff check_c19bf90261c5_8 e
example : tests check_c19bf90261c5_8 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第十条（节选）　对在知识产权促进和保护工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_dbbea5e914b4_10 : Rule :=
  ⟨"对", "在知识产权促进和保护工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_dbbea5e914b4_10 (e : Evidence) :
    review check_dbbea5e914b4_10 e = .listed ↔ ready check_dbbea5e914b4_10 e :=
  ready_iff check_dbbea5e914b4_10 e
example : tests check_dbbea5e914b4_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第十条（节选）　对在精神卫生工作中做出突出贡献的单位和个人，按照有关规定给予奖励。
奖励适用对象核对
-/
def check_e19c0cc1029a_10 : Rule :=
  ⟨"对", "在精神卫生工作中做出突出贡献的", true, true, "，按照有关规定给予", .reward⟩
theorem rule_e19c0cc1029a_10 (e : Evidence) :
    review check_e19c0cc1029a_10 e = .reward ↔ ready check_e19c0cc1029a_10 e :=
  ready_iff check_e19c0cc1029a_10 e
example : tests check_e19c0cc1029a_10 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第九条（节选）　对在职业教育发展中做出显著成绩的单位和个人，按照有关规定给予奖励。
奖励适用对象核对
-/
def check_1b9d89d6a25f_9 : Rule :=
  ⟨"对", "在职业教育发展中做出显著成绩的", true, true, "，按照有关规定给予", .reward⟩
theorem rule_1b9d89d6a25f_9 (e : Evidence) :
    review check_1b9d89d6a25f_9 e = .reward ↔ ready check_1b9d89d6a25f_9 e :=
  ready_iff check_1b9d89d6a25f_9 e
example : tests check_1b9d89d6a25f_9 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
