import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第八条（节选）　对林权争议调处工作作出突出贡献的单位和个人，人民政府给予奖励。
奖励适用对象核对
-/
def check_49b213a3db02_8 : Rule :=
  ⟨"对", "林权争议调处工作作出突出贡献的", true, true, "，人民政府给予", .reward⟩
theorem rule_49b213a3db02_8 (e : Evidence) :
    review check_49b213a3db02_8 e = .reward ↔ ready check_49b213a3db02_8 e :=
  ready_iff check_49b213a3db02_8 e
example : tests check_49b213a3db02_8 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文节选
第二十二条（节选）　对在林长制工作中做出突出贡献的单位和个人，按照国家和省的有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_bbca3833c592_22 : Rule :=
  ⟨"对", "在林长制工作中做出突出贡献的", true, true, "，按照国家和省的有关规定给予", .listed⟩
theorem rule_bbca3833c592_22 (e : Evidence) :
    review check_bbca3833c592_22 e = .listed ↔ ready check_bbca3833c592_22 e :=
  ready_iff check_bbca3833c592_22 e
example : tests check_bbca3833c592_22 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《广东省民用核设施核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191550f4b5a0a92
原文节选
第二十二条（节选）　对在核事故的预防和应急工作中做出重要贡献的单位和个人，按照国家和省的有关规定给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_c7da45bb7b2d_22 : Rule :=
  ⟨"对", "在核事故的预防和应急工作中做出重要贡献的", true, true, "，按照国家和省的有关规定给予", .either⟩
theorem rule_c7da45bb7b2d_22 (e : Evidence) :
    review check_c7da45bb7b2d_22 e = .either ↔ ready check_c7da45bb7b2d_22 e :=
  ready_iff check_c7da45bb7b2d_22 e
example : tests check_c7da45bb7b2d_22 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第二十四条（节选）　对在河湖长制工作中做出显著成绩的单位和个人，按照国家和省有关规定予以表彰奖励。
表彰奖励适用对象核对
-/
def check_acca8ae37184_24 : Rule :=
  ⟨"对", "在河湖长制工作中做出显著成绩的", true, true, "，按照国家和省有关规定予以", .combined⟩
theorem rule_acca8ae37184_24 (e : Evidence) :
    review check_acca8ae37184_24 e = .combined ↔ ready check_acca8ae37184_24 e :=
  ready_iff check_acca8ae37184_24 e
example : tests check_acca8ae37184_24 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第六条（节选）　各级人民政府对开展爱国卫生工作成绩显著的单位和个人，应当给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_27e71cb82a11_6 : Rule :=
  ⟨"各级人民政府对", "开展爱国卫生工作成绩显著的", true, true, "，应当给予", .either⟩
theorem rule_27e71cb82a11_6 (e : Evidence) :
    review check_27e71cb82a11_6 e = .either ↔ ready check_27e71cb82a11_6 e :=
  ready_iff check_27e71cb82a11_6 e
example : tests check_27e71cb82a11_6 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第十一条（节选）　县级以上人民政府及革命遗址保护有关部门按照国家和省的有关规定，对革命遗址保护、管理、利用做出突出贡献的单位和个人给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_7bb08f1a1c01_11 : Rule :=
  ⟨"县级以上人民政府及革命遗址保护有关部门按照国家和省的有关规定，对", "革命遗址保护、管理、利用做出突出贡献的", true, true, "给予", .listed⟩
theorem rule_7bb08f1a1c01_11 (e : Evidence) :
    review check_7bb08f1a1c01_11 e = .listed ↔ ready check_7bb08f1a1c01_11 e :=
  ready_iff check_7bb08f1a1c01_11 e
example : tests check_7bb08f1a1c01_11 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
