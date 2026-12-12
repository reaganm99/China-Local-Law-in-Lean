import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门对在改善安全生产条件、防止或者减少生产安全事故、参加抢险救护、研究和推广安全生产科学技术与先进管理经验等方面取得显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_5de143724a26_9 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门对", "在改善安全生产条件、防止或者减少生产安全事故、参加抢险救护、研究和推广安全生产科学技术与先进管理经验等方面取得显著成绩的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_5de143724a26_9 (e : Evidence) :
    review check_5de143724a26_9 e = .both ↔ ready check_5de143724a26_9 e :=
  ready_iff check_5de143724a26_9 e
example : tests check_5de143724a26_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第九条（节选）　对河湖管理保护作出突出贡献的单位和个人，由市、县（市）、区人民政府按照规定给予奖励。
奖励适用对象核对
-/
def check_1e49854159e3_9 : Rule :=
  ⟨"对", "河湖管理保护作出突出贡献的", true, true, "，由市、县（市）、区人民政府按照规定给予", .reward⟩
theorem rule_1e49854159e3_9 (e : Evidence) :
    review check_1e49854159e3_9 e = .reward ↔ ready check_1e49854159e3_9 e :=
  ready_iff check_1e49854159e3_9 e
example : tests check_1e49854159e3_9 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第三十四条（节选）　对在消防救援工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_352ab8a51149_34 : Rule :=
  ⟨"对", "在消防救援工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_352ab8a51149_34 (e : Evidence) :
    review check_352ab8a51149_34 e = .listed ↔ ready check_352ab8a51149_34 e :=
  ready_iff check_352ab8a51149_34 e
example : tests check_352ab8a51149_34 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第十条（节选）　对在淮海战役红色资源保护工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_735915ceab09_10 : Rule :=
  ⟨"对", "在淮海战役红色资源保护工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_735915ceab09_10 (e : Evidence) :
    review check_735915ceab09_10 e = .listed ↔ ready check_735915ceab09_10 e :=
  ready_iff check_735915ceab09_10 e
example : tests check_735915ceab09_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第八条（节选）　（八）对在爱国卫生活动中做出成绩的单位和个人予以表彰和奖励；
表彰和奖励适用对象核对
-/
def check_e049e6c4dd10_8 : Rule :=
  ⟨"（八）对", "在爱国卫生活动中做出成绩的", true, true, "予以", .both⟩
theorem rule_e049e6c4dd10_8 (e : Evidence) :
    review check_e049e6c4dd10_8 e = .both ↔ ready check_e049e6c4dd10_8 e :=
  ready_iff check_e049e6c4dd10_8 e
example : tests check_e049e6c4dd10_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第四十七条（节选）　矛盾纠纷预防化解工作纳入平安建设、法治建设有关考核，对在矛盾纠纷预防化解工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_a94ebaa7eec6_47 : Rule :=
  ⟨"矛盾纠纷预防化解工作纳入平安建设、法治建设有关考核，对", "在矛盾纠纷预防化解工作中做出显著成绩的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_a94ebaa7eec6_47 (e : Evidence) :
    review check_a94ebaa7eec6_47 e = .listed ↔ ready check_a94ebaa7eec6_47 e :=
  ready_iff check_a94ebaa7eec6_47 e
example : tests check_a94ebaa7eec6_47 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第八条（节选）　市、县（市）、铜山区、贾汪区人民政府应当对节约用水成效显著的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_0ff0dd7d5023_8 : Rule :=
  ⟨"市、县（市）、铜山区、贾汪区人民政府应当对", "节约用水成效显著的", true, true, "，给予", .both⟩
theorem rule_0ff0dd7d5023_8 (e : Evidence) :
    review check_0ff0dd7d5023_8 e = .both ↔ ready check_0ff0dd7d5023_8 e :=
  ready_iff check_0ff0dd7d5023_8 e
example : tests check_0ff0dd7d5023_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第二十六条（节选）　建立市长质量奖等质量激励机制，对在质量管理、品牌创建、标准引领、质量信用等工作中做出突出贡献的单位和个人给予奖励。
奖励适用对象核对
-/
def check_aa4c9ac8c224_26 : Rule :=
  ⟨"建立市长质量奖等质量激励机制，对", "在质量管理、品牌创建、标准引领、质量信用等工作中做出突出贡献的", true, true, "给予", .reward⟩
theorem rule_aa4c9ac8c224_26 (e : Evidence) :
    review check_aa4c9ac8c224_26 e = .reward ↔ ready check_aa4c9ac8c224_26 e :=
  ready_iff check_aa4c9ac8c224_26 e
example : tests check_aa4c9ac8c224_26 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第九条（节选）　对在青年发展促进工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_2dc5c7b23265_9 : Rule :=
  ⟨"对", "在青年发展促进工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_2dc5c7b23265_9 (e : Evidence) :
    review check_2dc5c7b23265_9 e = .listed ↔ ready check_2dc5c7b23265_9 e :=
  ready_iff check_2dc5c7b23265_9 e
example : tests check_2dc5c7b23265_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
