import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第五条（节选）　对在青海湖流域生态环境保护和建设工作中做出显著成绩的单位和个人，给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_4ca40e61779d_5 : Rule :=
  ⟨"对", "在青海湖流域生态环境保护和建设工作中做出显著成绩的", true, true, "，给予", .either⟩
theorem rule_4ca40e61779d_5 (e : Evidence) :
    review check_4ca40e61779d_5 e = .either ↔ ready check_4ca40e61779d_5 e :=
  ready_iff check_4ca40e61779d_5 e
example : tests check_4ca40e61779d_5 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《青海省包虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b09001663f6
原文节选
第二十一条（节选）　对在包虫病防治工作中作出显著成绩的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_98067b9f4748_21 : Rule :=
  ⟨"对", "在包虫病防治工作中作出显著成绩的", true, true, "，按照有关规定给予", .both⟩
theorem rule_98067b9f4748_21 (e : Evidence) :
    review check_98067b9f4748_21 e = .both ↔ ready check_98067b9f4748_21 e :=
  ready_iff check_98067b9f4748_21 e
example : tests check_98067b9f4748_21 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第七条（节选）　对在国家生态文明高地建设工作中做出突出贡献的单位和个人，按照国家有关规定予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_725980c6b219_7 : Rule :=
  ⟨"对", "在国家生态文明高地建设工作中做出突出贡献的", true, true, "，按照国家有关规定予以", .both⟩
theorem rule_725980c6b219_7 (e : Evidence) :
    review check_725980c6b219_7 e = .both ↔ ready check_725980c6b219_7 e :=
  ready_iff check_725980c6b219_7 e
example : tests check_725980c6b219_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第六条（节选）　县级以上人民政府及其有关部门对在地方病防治和科研工作中做出显著成绩的单位和个人应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_1a5f89e11c3b_6 : Rule :=
  ⟨"县级以上人民政府及其有关部门对", "在地方病防治和科研工作中做出显著成绩的", true, true, "应当给予", .both⟩
theorem rule_1a5f89e11c3b_6 (e : Evidence) :
    review check_1a5f89e11c3b_6 e = .both ↔ ready check_1a5f89e11c3b_6 e :=
  ready_iff check_1a5f89e11c3b_6 e
example : tests check_1a5f89e11c3b_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第十七条（节选）　县级以上人民政府对在改善安全生产条件、防止生产安全事故、参加安全生产抢险救护等方面取得显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_4a0c77326696_17 : Rule :=
  ⟨"县级以上人民政府对", "在改善安全生产条件、防止生产安全事故、参加安全生产抢险救护等方面取得显著成绩的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_4a0c77326696_17 (e : Evidence) :
    review check_4a0c77326696_17 e = .listed ↔ ready check_4a0c77326696_17 e :=
  ready_iff check_4a0c77326696_17 e
example : tests check_4a0c77326696_17 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第七条（节选）　对在母婴保健工作中做出显著成绩的单位或者个人，由县级以上人民政府或者卫生健康行政部门给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_6fb228e6e27c_7 : Rule :=
  ⟨"对", "在母婴保健工作中做出显著成绩的", true, true, "，由县级以上人民政府或者卫生健康行政部门给予", .either⟩
theorem rule_6fb228e6e27c_7 (e : Evidence) :
    review check_6fb228e6e27c_7 e = .either ↔ ready check_6fb228e6e27c_7 e :=
  ready_iff check_6fb228e6e27c_7 e
example : tests check_6fb228e6e27c_7 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第七条（节选）　县级以上人民政府对在草原保护、建设、利用和监督管理等工作中做出显著成绩的单位和个人，给予表彰奖励。
表彰奖励适用对象核对
-/
def check_d4ff5d87c899_7 : Rule :=
  ⟨"县级以上人民政府对", "在草原保护、建设、利用和监督管理等工作中做出显著成绩的", true, true, "，给予", .combined⟩
theorem rule_d4ff5d87c899_7 (e : Evidence) :
    review check_d4ff5d87c899_7 e = .combined ↔ ready check_d4ff5d87c899_7 e :=
  ready_iff check_d4ff5d87c899_7 e
example : tests check_d4ff5d87c899_7 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第九条（节选）　对在枸杞产业发展工作中做出突出贡献的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_bc22e5c01edd_9 : Rule :=
  ⟨"对", "在枸杞产业发展工作中做出突出贡献的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_bc22e5c01edd_9 (e : Evidence) :
    review check_bc22e5c01edd_9 e = .both ↔ ready check_bc22e5c01edd_9 e :=
  ready_iff check_bc22e5c01edd_9 e
example : tests check_bc22e5c01edd_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第七条（节选）　对在气象工作中有突出贡献的单位和个人，县级以上人民政府应当给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_88d50fc3e043_7 : Rule :=
  ⟨"对", "在气象工作中有突出贡献的", true, true, "，县级以上人民政府应当给予", .either⟩
theorem rule_88d50fc3e043_7 (e : Evidence) :
    review check_88d50fc3e043_7 e = .either ↔ ready check_88d50fc3e043_7 e :=
  ready_iff check_88d50fc3e043_7 e
example : tests check_88d50fc3e043_7 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第八条（节选）　县级以上人民政府及其有关部门对在湟水流域水污染防治工作中做出显著成绩的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_886bc59cec07_8 : Rule :=
  ⟨"县级以上人民政府及其有关部门对", "在湟水流域水污染防治工作中做出显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_886bc59cec07_8 (e : Evidence) :
    review check_886bc59cec07_8 e = .both ↔ ready check_886bc59cec07_8 e :=
  ready_iff check_886bc59cec07_8 e
example : tests check_886bc59cec07_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第八条（节选）　对在盐湖产业高质量发展工作中做出突出贡献的单位和个人，按照国家有关规定，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_39a728ffefc6_8 : Rule :=
  ⟨"对", "在盐湖产业高质量发展工作中做出突出贡献的", true, true, "，按照国家有关规定，给予", .both⟩
theorem rule_39a728ffefc6_8 (e : Evidence) :
    review check_39a728ffefc6_8 e = .both ↔ ready check_39a728ffefc6_8 e :=
  ready_iff check_39a728ffefc6_8 e
example : tests check_39a728ffefc6_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第六条（节选）　县级以上人民政府及其有关部门对在科普工作中做出显著成绩的单位和个人，给予表彰奖励。
表彰奖励适用对象核对
-/
def check_1c0ae4883950_6 : Rule :=
  ⟨"县级以上人民政府及其有关部门对", "在科普工作中做出显著成绩的", true, true, "，给予", .combined⟩
theorem rule_1c0ae4883950_6 (e : Evidence) :
    review check_1c0ae4883950_6 e = .combined ↔ ready check_1c0ae4883950_6 e :=
  ready_iff check_1c0ae4883950_6 e
example : tests check_1c0ae4883950_6 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《青海省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe37ad830f0a
原文节选
第九条（节选）　对在行政执法监督工作中取得显著成绩和做出重大贡献的单位和个人，按照国家和本省有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_5b672b06cc6b_9 : Rule :=
  ⟨"对", "在行政执法监督工作中取得显著成绩和做出重大贡献的", true, true, "，按照国家和本省有关规定给予", .combined⟩
theorem rule_5b672b06cc6b_9 (e : Evidence) :
    review check_5b672b06cc6b_9 e = .combined ↔ ready check_5b672b06cc6b_9 e :=
  ready_iff check_5b672b06cc6b_9 e
example : tests check_5b672b06cc6b_9 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第八条（节选）　各级人民政府对高原美丽城镇建设工作中做出显著成绩的单位和个人，按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_c25e3eea7ada_8 : Rule :=
  ⟨"各级人民政府对", "高原美丽城镇建设工作中做出显著成绩的", true, true, "，按照有关规定给予", .listed⟩
theorem rule_c25e3eea7ada_8 (e : Evidence) :
    review check_c25e3eea7ada_8 e = .listed ↔ ready check_c25e3eea7ada_8 e :=
  ready_iff check_c25e3eea7ada_8 e
example : tests check_c25e3eea7ada_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第十一条（节选）　对在鼠疫防控工作中做出显著成绩的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_58cc30052bb3_11 : Rule :=
  ⟨"对", "在鼠疫防控工作中做出显著成绩的", true, true, "，按照有关规定给予", .both⟩
theorem rule_58cc30052bb3_11 (e : Evidence) :
    review check_58cc30052bb3_11 e = .both ↔ ready check_58cc30052bb3_11 e :=
  ready_iff check_58cc30052bb3_11 e
example : tests check_58cc30052bb3_11 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
