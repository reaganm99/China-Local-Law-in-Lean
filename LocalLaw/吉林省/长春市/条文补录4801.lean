import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第二十九条（节选）　对在农业技术推广工作中做出显著成绩的单位和个人，各级人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f2cfa542b52f_29 : Rule :=
  ⟨"对", "在农业技术推广工作中做出显著成绩的", true, true, "，各级人民政府应当给予", .both⟩
theorem rule_f2cfa542b52f_29 (e : Evidence) :
    review check_f2cfa542b52f_29 e = .both ↔ ready check_f2cfa542b52f_29 e :=
  ready_iff check_f2cfa542b52f_29 e
example : tests check_f2cfa542b52f_29 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第九条（节选）　市、县（市）、区人民政府对发展农业机械化事业做出显著成绩的单位和个人应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_9a302beea501_9 : Rule :=
  ⟨"市、县（市）、区人民政府对", "发展农业机械化事业做出显著成绩的", true, true, "应当给予", .both⟩
theorem rule_9a302beea501_9 (e : Evidence) :
    review check_9a302beea501_9 e = .both ↔ ready check_9a302beea501_9 e :=
  ready_iff check_9a302beea501_9 e
example : tests check_9a302beea501_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第十条（节选）　对在历史文化名城保护工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_f7ea3c4dc2b8_10 : Rule :=
  ⟨"对", "在历史文化名城保护工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_f7ea3c4dc2b8_10 (e : Evidence) :
    review check_f7ea3c4dc2b8_10 e = .listed ↔ ready check_f7ea3c4dc2b8_10 e :=
  ready_iff check_f7ea3c4dc2b8_10 e
example : tests check_f7ea3c4dc2b8_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第十二条（节选）　市、县（市）区人民政府及其有关部门对在改善安全生产条件、防止或者减少生产安全事故、参加抢险救护、应急处置、报告重大事故隐患等安全生产工作中作出显著成绩的单位和个人，按照国家和省有关规定给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_df78ac8642fc_12 : Rule :=
  ⟨"市、县（市）区人民政府及其有关部门对", "在改善安全生产条件、防止或者减少生产安全事故、参加抢险救护、应急处置、报告重大事故隐患等安全生产工作中作出显著成绩的", true, true, "，按照国家和省有关规定给予", .either⟩
theorem rule_df78ac8642fc_12 (e : Evidence) :
    review check_df78ac8642fc_12 e = .either ↔ ready check_df78ac8642fc_12 e :=
  ready_iff check_df78ac8642fc_12 e
example : tests check_df78ac8642fc_12 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第七条（节选）　对认真执行本条例，在维护少数民族合法权益、加强团结和促进少数民族经济及各项社会事业的发展等方面做出显著成绩的单位和个人，各级人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_0f14257b68c7_7 : Rule :=
  ⟨"对", "认真执行本条例，在维护少数民族合法权益、加强团结和促进少数民族经济及各项社会事业的发展等方面做出显著成绩的", true, true, "，各级人民政府应当给予", .both⟩
theorem rule_0f14257b68c7_7 (e : Evidence) :
    review check_0f14257b68c7_7 e = .both ↔ ready check_0f14257b68c7_7 e :=
  ready_iff check_0f14257b68c7_7 e
example : tests check_0f14257b68c7_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第十一条（节选）　对在市容和环境卫生工作中成绩显著的单位和个人，市、县（市）区人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_19bd959a2791_11 : Rule :=
  ⟨"对", "在市容和环境卫生工作中成绩显著的", true, true, "，市、县（市）区人民政府应当给予", .both⟩
theorem rule_19bd959a2791_11 (e : Evidence) :
    review check_19bd959a2791_11 e = .both ↔ ready check_19bd959a2791_11 e :=
  ready_iff check_19bd959a2791_11 e
example : tests check_19bd959a2791_11 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第六条（节选）　市、县（市）、双阳区、九台区人民政府应当对散装水泥和预拌混凝土、预拌砂浆的新技术开发、示范和推广工作中做出显著成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_5123af847c24_6 : Rule :=
  ⟨"市、县（市）、双阳区、九台区人民政府应当对", "散装水泥和预拌混凝土、预拌砂浆的新技术开发、示范和推广工作中做出显著成绩的", true, true, "，给予", .both⟩
theorem rule_5123af847c24_6 (e : Evidence) :
    review check_5123af847c24_6 e = .both ↔ ready check_5123af847c24_6 e :=
  ready_iff check_5123af847c24_6 e
example : tests check_5123af847c24_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第九条（节选）　对保护文物作出显著成绩的单位和个人，由市、县（市）人民政府给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_5308d29a92f2_9 : Rule :=
  ⟨"对", "保护文物作出显著成绩的", true, true, "，由市、县（市）人民政府给予", .listed⟩
theorem rule_5308d29a92f2_9 (e : Evidence) :
    review check_5308d29a92f2_9 e = .listed ↔ ready check_5308d29a92f2_9 e :=
  ready_iff check_5308d29a92f2_9 e
example : tests check_5308d29a92f2_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第八条（节选）　各级人民政府对在植树造林、保护森林资源以及森林资源管理等方面成绩显著的单位或者个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_08b28a7c83e7_8 : Rule :=
  ⟨"各级人民政府对", "在植树造林、保护森林资源以及森林资源管理等方面成绩显著的", true, true, "，应当给予", .both⟩
theorem rule_08b28a7c83e7_8 (e : Evidence) :
    review check_08b28a7c83e7_8 e = .both ↔ ready check_08b28a7c83e7_8 e :=
  ready_iff check_08b28a7c83e7_8 e
example : tests check_08b28a7c83e7_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第八条（节选）　各级人民政府或者自然资源主管部门对在永久基本农田保护工作中取得显著成绩的单位和个人，予以表彰奖励。
表彰奖励适用对象核对
-/
def check_ed6aa9107147_8 : Rule :=
  ⟨"各级人民政府或者自然资源主管部门对", "在永久基本农田保护工作中取得显著成绩的", true, true, "，予以", .combined⟩
theorem rule_ed6aa9107147_8 (e : Evidence) :
    review check_ed6aa9107147_8 e = .combined ↔ ready check_ed6aa9107147_8 e :=
  ready_iff check_ed6aa9107147_8 e
example : tests check_ed6aa9107147_8 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第六条（节选）　市、县（市）区人民政府对野生动物保护、救护、科学研究等方面成绩显著的单位和个人，应当给予奖励。
奖励适用对象核对
-/
def check_0c94c44f86b9_6 : Rule :=
  ⟨"市、县（市）区人民政府对", "野生动物保护、救护、科学研究等方面成绩显著的", true, true, "，应当给予", .reward⟩
theorem rule_0c94c44f86b9_6 (e : Evidence) :
    review check_0c94c44f86b9_6 e = .reward ↔ ready check_0c94c44f86b9_6 e :=
  ready_iff check_0c94c44f86b9_6 e
example : tests check_0c94c44f86b9_6 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第三十一条（节选）　对汽开区经济、社会发展及招商引资做出突出贡献的单位或者个人，依据国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_9a4f77c01dfc_31 : Rule :=
  ⟨"对", "汽开区经济、社会发展及招商引资做出突出贡献的", true, true, "，依据国家和省有关规定给予", .both⟩
theorem rule_9a4f77c01dfc_31 (e : Evidence) :
    review check_9a4f77c01dfc_31 e = .both ↔ ready check_9a4f77c01dfc_31 e :=
  ready_iff check_9a4f77c01dfc_31 e
example : tests check_9a4f77c01dfc_31 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第二十九条（节选）　度假区管委会应当对在度假区生态环境保护和经济社会发展建设中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_1be11c7ab170_29 : Rule :=
  ⟨"度假区管委会应当对", "在度假区生态环境保护和经济社会发展建设中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_1be11c7ab170_29 (e : Evidence) :
    review check_1be11c7ab170_29 e = .both ↔ ready check_1be11c7ab170_29 e :=
  ready_iff check_1be11c7ab170_29 e
example : tests check_1be11c7ab170_29 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
