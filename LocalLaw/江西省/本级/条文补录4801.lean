import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第十条（节选）　对在实施义务教育工作中做出突出贡献的单位和个人，各级人民政府及其有关部门按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_2df52d3c7884_10 : Rule :=
  ⟨"对", "在实施义务教育工作中做出突出贡献的", true, true, "，各级人民政府及其有关部门按照有关规定给予", .listed⟩
theorem rule_2df52d3c7884_10 (e : Evidence) :
    review check_2df52d3c7884_10 e = .listed ↔ ready check_2df52d3c7884_10 e :=
  ready_iff check_2df52d3c7884_10 e
example : tests check_2df52d3c7884_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第五条（节选）　对发展农业机械化事业有显著成绩的单位和个人，各级人民政府应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_da1a1e9ed21e_5 : Rule :=
  ⟨"对", "发展农业机械化事业有显著成绩的", true, true, "，各级人民政府应当给予", .listed⟩
theorem rule_da1a1e9ed21e_5 (e : Evidence) :
    review check_da1a1e9ed21e_5 e = .listed ↔ ready check_da1a1e9ed21e_5 e :=
  ready_iff check_da1a1e9ed21e_5 e
example : tests check_da1a1e9ed21e_5 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第七条（节选）　县级以上人民政府对示范带动作用显著的农民专业合作社，以及在服务农民专业合作社发展工作中做出显著成绩的单位和个人，按照国家有关规定予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_b3e0c991adfe_7 : Rule :=
  ⟨"县级以上人民政府对", "示范带动作用显著的农民专业合作社，以及在服务农民专业合作社发展工作中做出显著成绩的", true, true, "，按照国家有关规定予以", .both⟩
theorem rule_b3e0c991adfe_7 (e : Evidence) :
    review check_b3e0c991adfe_7 e = .both ↔ ready check_b3e0c991adfe_7 e :=
  ready_iff check_b3e0c991adfe_7 e
example : tests check_b3e0c991adfe_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第二十八条（节选）　对工作成绩突出的居民委员会，以及开展居民委员会工作有突出贡献的单位和个人，各级人民政府及其有关部门应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_cd1eb8dfc463_28 : Rule :=
  ⟨"对", "工作成绩突出的居民委员会，以及开展居民委员会工作有突出贡献的", true, true, "，各级人民政府及其有关部门应当给予", .both⟩
theorem rule_cd1eb8dfc463_28 (e : Evidence) :
    review check_cd1eb8dfc463_28 e = .both ↔ ready check_cd1eb8dfc463_28 e :=
  ready_iff check_cd1eb8dfc463_28 e
example : tests check_cd1eb8dfc463_28 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第三十五条（节选）　县级以上人民政府或者广播电视行政部门，对执行本条例成绩显著的单位、个人给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_3c7c0a43d31e_35 : Rule :=
  ⟨"县级以上人民政府或者广播电视行政部门，对", "执行本条例成绩显著的", true, true, "给予", .either⟩
theorem rule_3c7c0a43d31e_35 (e : Evidence) :
    review check_3c7c0a43d31e_35 e = .either ↔ ready check_3c7c0a43d31e_35 e :=
  ready_iff check_3c7c0a43d31e_35 e
example : tests check_3c7c0a43d31e_35 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第八条（节选）　对在标准化工作中做出显著成绩的单位和个人，按照国家和省有关规定予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_21da0d8f9015_8 : Rule :=
  ⟨"对", "在标准化工作中做出显著成绩的", true, true, "，按照国家和省有关规定予以", .both⟩
theorem rule_21da0d8f9015_8 (e : Evidence) :
    review check_21da0d8f9015_8 e = .both ↔ ready check_21da0d8f9015_8 e :=
  ready_iff check_21da0d8f9015_8 e
example : tests check_21da0d8f9015_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第八条（节选）　对在档案收集、整理、保护、利用、信息化建设等方面做出突出贡献的单位和个人，按照国家有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_df63097d177b_8 : Rule :=
  ⟨"对", "在档案收集、整理、保护、利用、信息化建设等方面做出突出贡献的", true, true, "，按照国家有关规定给予", .listed⟩
theorem rule_df63097d177b_8 (e : Evidence) :
    review check_df63097d177b_8 e = .listed ↔ ready check_df63097d177b_8 e :=
  ready_iff check_df63097d177b_8 e
example : tests check_df63097d177b_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第六条（节选）　对在水产种苗检测和原种及良种选育、科学研究、技术推广、生产应用以及资源保护等方面取得显著成绩的单位和个人，县级以上人民政府或者有关部门应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_e4d6dc9cb056_6 : Rule :=
  ⟨"对", "在水产种苗检测和原种及良种选育、科学研究、技术推广、生产应用以及资源保护等方面取得显著成绩的", true, true, "，县级以上人民政府或者有关部门应当给予", .listed⟩
theorem rule_e4d6dc9cb056_6 (e : Evidence) :
    review check_e4d6dc9cb056_6 e = .listed ↔ ready check_e4d6dc9cb056_6 e :=
  ready_iff check_e4d6dc9cb056_6 e
example : tests check_e4d6dc9cb056_6 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第九条（节选）　对在开发、利用、节约、保护、管理水资源和防治水害等方面成绩显著的单位和个人，县级以上人民政府应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_a0bbe7789089_9 : Rule :=
  ⟨"对", "在开发、利用、节约、保护、管理水资源和防治水害等方面成绩显著的", true, true, "，县级以上人民政府应当给予", .listed⟩
theorem rule_a0bbe7789089_9 (e : Evidence) :
    review check_a0bbe7789089_9 e = .listed ↔ ready check_a0bbe7789089_9 e :=
  ready_iff check_a0bbe7789089_9 e
example : tests check_a0bbe7789089_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第九条（节选）　各级人民政府及有关主管部门对在火灾预防、扑救和应急救援等工作中作出突出贡献的单位和个人，按照国家和本省有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_af7a4912421b_9 : Rule :=
  ⟨"各级人民政府及有关主管部门对", "在火灾预防、扑救和应急救援等工作中作出突出贡献的", true, true, "，按照国家和本省有关规定予以", .listed⟩
theorem rule_af7a4912421b_9 (e : Evidence) :
    review check_af7a4912421b_9 e = .listed ↔ ready check_af7a4912421b_9 e :=
  ready_iff check_af7a4912421b_9 e
example : tests check_af7a4912421b_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第七条（节选）　县级以上人民政府和有关部门对矛盾纠纷多元化解工作成绩显著的单位和个人，按照国家和省有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_0c592052d1b8_7 : Rule :=
  ⟨"县级以上人民政府和有关部门对", "矛盾纠纷多元化解工作成绩显著的", true, true, "，按照国家和省有关规定予以", .listed⟩
theorem rule_0c592052d1b8_7 (e : Evidence) :
    review check_0c592052d1b8_7 e = .listed ↔ ready check_0c592052d1b8_7 e :=
  ready_iff check_0c592052d1b8_7 e
example : tests check_0c592052d1b8_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第二十七条（节选）　对在统计工作中做出突出贡献、取得显著成绩的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_a56f8a6a5c0d_27 : Rule :=
  ⟨"对", "在统计工作中做出突出贡献、取得显著成绩的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_a56f8a6a5c0d_27 (e : Evidence) :
    review check_a56f8a6a5c0d_27 e = .both ↔ ready check_a56f8a6a5c0d_27 e :=
  ready_iff check_a56f8a6a5c0d_27 e
example : tests check_a56f8a6a5c0d_27 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第七条（节选）　县级以上人民政府及其资源综合利用主管部门，对在资源综合利用管理、科学技术研究与推广应用、宣传教育等工作中做出显著成绩的单位和个人，应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_2df9c29578e6_7 : Rule :=
  ⟨"县级以上人民政府及其资源综合利用主管部门，对", "在资源综合利用管理、科学技术研究与推广应用、宣传教育等工作中做出显著成绩的", true, true, "，应当给予", .listed⟩
theorem rule_2df9c29578e6_7 (e : Evidence) :
    review check_2df9c29578e6_7 e = .listed ↔ ready check_2df9c29578e6_7 e :=
  ready_iff check_2df9c29578e6_7 e
example : tests check_2df9c29578e6_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第二十三条（节选）　县级以上人民政府及有关部门，对在食盐加碘消除碘缺乏危害工作中取得显著成绩的单位或者个人，应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_b01f28c022a5_23 : Rule :=
  ⟨"县级以上人民政府及有关部门，对", "在食盐加碘消除碘缺乏危害工作中取得显著成绩的", true, true, "，应当给予", .listed⟩
theorem rule_b01f28c022a5_23 (e : Evidence) :
    review check_b01f28c022a5_23 e = .listed ↔ ready check_b01f28c022a5_23 e :=
  ready_iff check_b01f28c022a5_23 e
example : tests check_b01f28c022a5_23 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第八条（节选）　对在鄱阳湖生态经济区环境保护工作中做出显著成绩的单位和个人，各级人民政府及有关部门应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_ec50cc93b5b7_8 : Rule :=
  ⟨"对", "在鄱阳湖生态经济区环境保护工作中做出显著成绩的", true, true, "，各级人民政府及有关部门应当给予", .both⟩
theorem rule_ec50cc93b5b7_8 (e : Evidence) :
    review check_ec50cc93b5b7_8 e = .both ↔ ready check_ec50cc93b5b7_8 e :=
  ready_iff check_ec50cc93b5b7_8 e
example : tests check_ec50cc93b5b7_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
