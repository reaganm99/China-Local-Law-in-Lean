import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第二十五条（节选）　对在继续教育工作中做出显著成绩的单位和个人，县级以上地方人民政府及其有关部门应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f57fb986f099_25 : Rule :=
  ⟨"对", "在继续教育工作中做出显著成绩的", true, true, "，县级以上地方人民政府及其有关部门应当给予", .both⟩
theorem rule_f57fb986f099_25 (e : Evidence) :
    review check_f57fb986f099_25 e = .both ↔ ready check_f57fb986f099_25 e :=
  ready_iff check_f57fb986f099_25 e
example : tests check_f57fb986f099_25 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第十一条（节选）　省人民政府设立专利奖，对在本省实施产生较好经济效益和社会效益的优秀专利项目或者专利工作成绩突出的单位和个人给予奖励。
奖励适用对象核对
-/
def check_7a93a91a588b_11 : Rule :=
  ⟨"省人民政府设立专利奖，对", "在本省实施产生较好经济效益和社会效益的优秀专利项目或者专利工作成绩突出的", true, true, "给予", .reward⟩
theorem rule_7a93a91a588b_11 (e : Evidence) :
    review check_7a93a91a588b_11 e = .reward ↔ ready check_7a93a91a588b_11 e :=
  ready_iff check_7a93a91a588b_11 e
example : tests check_7a93a91a588b_11 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第八条（节选）　对在政务服务便利化工作中作出显著成绩的单位和个人，按照国家有关规定给予表彰。
表彰适用对象核对
-/
def check_7f9882335c0b_8 : Rule :=
  ⟨"对", "在政务服务便利化工作中作出显著成绩的", true, true, "，按照国家有关规定给予", .praise⟩
theorem rule_7f9882335c0b_8 (e : Evidence) :
    review check_7f9882335c0b_8 e = .praise ↔ ready check_7f9882335c0b_8 e :=
  ready_iff check_7f9882335c0b_8 e
example : tests check_7f9882335c0b_8 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第八条（节选）　对推进示范区一体化高质量发展作出重大贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_49cd1e9671ef_8 : Rule :=
  ⟨"对", "推进示范区一体化高质量发展作出重大贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_49cd1e9671ef_8 (e : Evidence) :
    review check_49cd1e9671ef_8 e = .listed ↔ ready check_49cd1e9671ef_8 e :=
  ready_iff check_49cd1e9671ef_8 e
example : tests check_49cd1e9671ef_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81
原文节选
第七条（节选）　地方各级人民政府及其有关部门对在全民健身工作中作出显著成绩的单位和个人，应当予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_1e18a7c7c51a_7 : Rule :=
  ⟨"地方各级人民政府及其有关部门对", "在全民健身工作中作出显著成绩的", true, true, "，应当予以", .both⟩
theorem rule_1e18a7c7c51a_7 (e : Evidence) :
    review check_1e18a7c7c51a_7 e = .both ↔ ready check_1e18a7c7c51a_7 e :=
  ready_iff check_1e18a7c7c51a_7 e
example : tests check_1e18a7c7c51a_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第十一条（节选）　对在养老服务工作中成绩显著的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_56e31841522b_11 : Rule :=
  ⟨"对", "在养老服务工作中成绩显著的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_56e31841522b_11 (e : Evidence) :
    review check_56e31841522b_11 e = .listed ↔ ready check_56e31841522b_11 e :=
  ready_iff check_56e31841522b_11 e
example : tests check_56e31841522b_11 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第十条（节选）　对在农产品质量安全工作中做出突出贡献的单位和个人，按照国家和省有关规定给予奖励。
奖励适用对象核对
-/
def check_712c51b3bf79_10 : Rule :=
  ⟨"对", "在农产品质量安全工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .reward⟩
theorem rule_712c51b3bf79_10 (e : Evidence) :
    review check_712c51b3bf79_10 e = .reward ↔ ready check_712c51b3bf79_10 e :=
  ready_iff check_712c51b3bf79_10 e
example : tests check_712c51b3bf79_10 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第八条（节选）　对在历史文化名城、名镇和历史文化保护区保护工作中做出显著成绩的单位和个人，由人民政府或者城乡规划主管部门、文物行政主管部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_2890a8c09f0c_8 : Rule :=
  ⟨"对", "在历史文化名城、名镇和历史文化保护区保护工作中做出显著成绩的", true, true, "，由人民政府或者城乡规划主管部门、文物行政主管部门给予", .listed⟩
theorem rule_2890a8c09f0c_8 (e : Evidence) :
    review check_2890a8c09f0c_8 e = .listed ↔ ready check_2890a8c09f0c_8 e :=
  ready_iff check_2890a8c09f0c_8 e
example : tests check_2890a8c09f0c_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第二十四条（节选）　县级以上地方人民政府对在地方志工作中作出突出成绩和贡献的单位、个人，按照国家和省有关规定给予表彰和奖励；
表彰和奖励适用对象核对
-/
def check_d1b8ff1eb0d5_24 : Rule :=
  ⟨"县级以上地方人民政府对", "在地方志工作中作出突出成绩和贡献的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_d1b8ff1eb0d5_24 (e : Evidence) :
    review check_d1b8ff1eb0d5_24 e = .both ↔ ready check_d1b8ff1eb0d5_24 e :=
  ready_iff check_d1b8ff1eb0d5_24 e
example : tests check_d1b8ff1eb0d5_24 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第五条（节选）　对在学生体质健康促进工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_13606added3b_5 : Rule :=
  ⟨"对", "在学生体质健康促进工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_13606added3b_5 (e : Evidence) :
    review check_13606added3b_5 e = .listed ↔ ready check_13606added3b_5 e :=
  ready_iff check_13606added3b_5 e
example : tests check_13606added3b_5 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第十三条（节选）　对在改善安全生产条件、防止或者减少生产安全事故、参加抢险救护、研究和推广安全生产科学技术与先进管理经验等方面做出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_003a0d56f5bc_13 : Rule :=
  ⟨"对", "在改善安全生产条件、防止或者减少生产安全事故、参加抢险救护、研究和推广安全生产科学技术与先进管理经验等方面做出显著成绩的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_003a0d56f5bc_13 (e : Evidence) :
    review check_003a0d56f5bc_13 e = .listed ↔ ready check_003a0d56f5bc_13 e :=
  ready_iff check_003a0d56f5bc_13 e
example : tests check_003a0d56f5bc_13 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第三十四条（节选）　地方各级人民政府或者有关部门对在教育教学工作中作出显著成绩的教师和在尊师重教工作中作出突出贡献的单位、个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_59e9445b233c_34 : Rule :=
  ⟨"地方各级人民政府或者有关部门对", "在教育教学工作中作出显著成绩的教师和在尊师重教工作中作出突出贡献的", true, true, "给予", .both⟩
theorem rule_59e9445b233c_34 (e : Evidence) :
    review check_59e9445b233c_34 e = .both ↔ ready check_59e9445b233c_34 e :=
  ready_iff check_59e9445b233c_34 e
example : tests check_59e9445b233c_34 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第七条（节选）　对为家庭教育事业做出突出贡献的单位和个人，县级以上地方人民政府按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_fe8beeab724c_7 : Rule :=
  ⟨"对", "为家庭教育事业做出突出贡献的", true, true, "，县级以上地方人民政府按照国家和省有关规定给予", .listed⟩
theorem rule_fe8beeab724c_7 (e : Evidence) :
    review check_fe8beeab724c_7 e = .listed ↔ ready check_fe8beeab724c_7 e :=
  ready_iff check_fe8beeab724c_7 e
example : tests check_fe8beeab724c_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第八条（节选）　地方各级人民政府和省有关部门对在促进就业工作中作出显著成绩的单位和个人，按照规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_496d2491ef89_8 : Rule :=
  ⟨"地方各级人民政府和省有关部门对", "在促进就业工作中作出显著成绩的", true, true, "，按照规定给予", .both⟩
theorem rule_496d2491ef89_8 (e : Evidence) :
    review check_496d2491ef89_8 e = .both ↔ ready check_496d2491ef89_8 e :=
  ready_iff check_496d2491ef89_8 e
example : tests check_496d2491ef89_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第九条（节选）　对在数据工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_6b8312be9606_9 : Rule :=
  ⟨"对", "在数据工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_6b8312be9606_9 (e : Evidence) :
    review check_6b8312be9606_9 e = .listed ↔ ready check_6b8312be9606_9 e :=
  ready_iff check_6b8312be9606_9 e
example : tests check_6b8312be9606_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第五条（节选）　对文物保护事业做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_42e7901bd425_5 : Rule :=
  ⟨"对", "文物保护事业做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_42e7901bd425_5 (e : Evidence) :
    review check_42e7901bd425_5 e = .listed ↔ ready check_42e7901bd425_5 e :=
  ready_iff check_42e7901bd425_5 e
example : tests check_42e7901bd425_5 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第六条（节选）　对在核事故预防和应急工作中有突出表现和贡献的单位和个人，按照国家和省有关规定给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_933d4736365f_6 : Rule :=
  ⟨"对", "在核事故预防和应急工作中有突出表现和贡献的", true, true, "，按照国家和省有关规定给予", .either⟩
theorem rule_933d4736365f_6 (e : Evidence) :
    review check_933d4736365f_6 e = .either ↔ ready check_933d4736365f_6 e :=
  ready_iff check_933d4736365f_6 e
example : tests check_933d4736365f_6 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第八条（节选）　对在水库管理与保护工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_d62f180aa3a4_8 : Rule :=
  ⟨"对", "在水库管理与保护工作中做出显著成绩的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_d62f180aa3a4_8 (e : Evidence) :
    review check_d62f180aa3a4_8 e = .listed ↔ ready check_d62f180aa3a4_8 e :=
  ready_iff check_d62f180aa3a4_8 e
example : tests check_d62f180aa3a4_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第十条（节选）　对保护洪泽湖成绩显著的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_5e510dac9013_10 : Rule :=
  ⟨"对", "保护洪泽湖成绩显著的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_5e510dac9013_10 (e : Evidence) :
    review check_5e510dac9013_10 e = .listed ↔ ready check_5e510dac9013_10 e :=
  ready_iff check_5e510dac9013_10 e
example : tests check_5e510dac9013_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第七条（节选）　对在消防工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_01a9c73ee46d_7 : Rule :=
  ⟨"对", "在消防工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_01a9c73ee46d_7 (e : Evidence) :
    review check_01a9c73ee46d_7 e = .both ↔ ready check_01a9c73ee46d_7 e :=
  ready_iff check_01a9c73ee46d_7 e
example : tests check_01a9c73ee46d_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第十二条（节选）　对在生态环境保护工作中做出突出贡献的单位和个人，按照国家和省有关规定给予奖励。
奖励适用对象核对
-/
def check_494db03361b4_12 : Rule :=
  ⟨"对", "在生态环境保护工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .reward⟩
theorem rule_494db03361b4_12 (e : Evidence) :
    review check_494db03361b4_12 e = .reward ↔ ready check_494db03361b4_12 e :=
  ready_iff check_494db03361b4_12 e
example : tests check_494db03361b4_12 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第八条（节选）　对在社会信用体系建设工作中作出突出贡献的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_1e7b9c7ee0a1_8 : Rule :=
  ⟨"对", "在社会信用体系建设工作中作出突出贡献的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_1e7b9c7ee0a1_8 (e : Evidence) :
    review check_1e7b9c7ee0a1_8 e = .both ↔ ready check_1e7b9c7ee0a1_8 e :=
  ready_iff check_1e7b9c7ee0a1_8 e
example : tests check_1e7b9c7ee0a1_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第八条（节选）　对在绿色建筑工作中做出显著成绩的单位和个人，由县级以上地方人民政府按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_8714c60de370_8 : Rule :=
  ⟨"对", "在绿色建筑工作中做出显著成绩的", true, true, "，由县级以上地方人民政府按照国家和省有关规定给予", .both⟩
theorem rule_8714c60de370_8 (e : Evidence) :
    review check_8714c60de370_8 e = .both ↔ ready check_8714c60de370_8 e :=
  ready_iff check_8714c60de370_8 e
example : tests check_8714c60de370_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第十条（节选）　对维护铁路安全作出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_3dd2126df802_10 : Rule :=
  ⟨"对", "维护铁路安全作出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_3dd2126df802_10 (e : Evidence) :
    review check_3dd2126df802_10 e = .listed ↔ ready check_3dd2126df802_10 e :=
  ready_iff check_3dd2126df802_10 e
example : tests check_3dd2126df802_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第九条（节选）　对在长江水污染防治工作中作出显著成绩的单位和个人，按照国家、省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_d9f6219c5c9a_9 : Rule :=
  ⟨"对", "在长江水污染防治工作中作出显著成绩的", true, true, "，按照国家、省有关规定给予", .both⟩
theorem rule_d9f6219c5c9a_9 (e : Evidence) :
    review check_d9f6219c5c9a_9 e = .both ↔ ready check_d9f6219c5c9a_9 e :=
  ready_iff check_d9f6219c5c9a_9 e
example : tests check_d9f6219c5c9a_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第十一条（节选）　对推进集体协商工作成绩突出的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_7456336c1af2_11 : Rule :=
  ⟨"对", "推进集体协商工作成绩突出的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_7456336c1af2_11 (e : Evidence) :
    review check_7456336c1af2_11 e = .listed ↔ ready check_7456336c1af2_11 e :=
  ready_iff check_7456336c1af2_11 e
example : tests check_7456336c1af2_11 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第八条（节选）　县级以上地方人民政府对在非物质文化遗产保护工作中做出显著成绩的单位和个人，应当予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_3790a84de09f_8 : Rule :=
  ⟨"县级以上地方人民政府对", "在非物质文化遗产保护工作中做出显著成绩的", true, true, "，应当予以", .listed⟩
theorem rule_3790a84de09f_8 (e : Evidence) :
    review check_3790a84de09f_8 e = .listed ↔ ready check_3790a84de09f_8 e :=
  ready_iff check_3790a84de09f_8 e
example : tests check_3790a84de09f_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第十三条（节选）　对在食品安全工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_62d68ff1a1b0_13 : Rule :=
  ⟨"对", "在食品安全工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_62d68ff1a1b0_13 (e : Evidence) :
    review check_62d68ff1a1b0_13 e = .listed ↔ ready check_62d68ff1a1b0_13 e :=
  ready_iff check_62d68ff1a1b0_13 e
example : tests check_62d68ff1a1b0_13 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
