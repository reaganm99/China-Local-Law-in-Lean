import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第七条（节选）　对在保护区保护、建设和管理以及科学研究中做出显著成绩的单位和个人，由省人民政府或者省林业和草原主管部门给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_812a4f9f750c_7 : Rule :=
  ⟨"对", "在保护区保护、建设和管理以及科学研究中做出显著成绩的", true, true, "，由省人民政府或者省林业和草原主管部门给予", .both⟩
theorem rule_812a4f9f750c_7 (e : Evidence) :
    review check_812a4f9f750c_7 e = .both ↔ ready check_812a4f9f750c_7 e :=
  ready_iff check_812a4f9f750c_7 e
example : tests check_812a4f9f750c_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第七条（节选）　省人民政府和有关的市（州）、县（市、区）人民政府对在人参产业发展和管理中做出突出贡献的单位和个人按照国家和省有关规定给予奖励。
奖励适用对象核对
-/
def check_2e4d9cf7473b_7 : Rule :=
  ⟨"省人民政府和有关的市（州）、县（市、区）人民政府对", "在人参产业发展和管理中做出突出贡献的", true, true, "按照国家和省有关规定给予", .reward⟩
theorem rule_2e4d9cf7473b_7 (e : Evidence) :
    review check_2e4d9cf7473b_7 e = .reward ↔ ready check_2e4d9cf7473b_7 e :=
  ready_iff check_2e4d9cf7473b_7 e
example : tests check_2e4d9cf7473b_7 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第七条（节选）　对为国家和本省经济社会发展作出重要贡献的人才和在人才发展工作中做出显著成绩的单位和个人，按照规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_50c38a60dc92_7 : Rule :=
  ⟨"对", "为国家和本省经济社会发展作出重要贡献的人才和在人才发展工作中做出显著成绩的", true, true, "，按照规定给予", .combined⟩
theorem rule_50c38a60dc92_7 (e : Evidence) :
    review check_50c38a60dc92_7 e = .combined ↔ ready check_50c38a60dc92_7 e :=
  ready_iff check_50c38a60dc92_7 e
example : tests check_50c38a60dc92_7 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第六条（节选）　县级以上人民政府及其交通运输主管部门对公路的建设、养护和路政管理中做出突出贡献的单位和个人，应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_7a7bb120f123_6 : Rule :=
  ⟨"县级以上人民政府及其交通运输主管部门对", "公路的建设、养护和路政管理中做出突出贡献的", true, true, "，应当给予", .listed⟩
theorem rule_7a7bb120f123_6 (e : Evidence) :
    review check_7a7bb120f123_6 e = .listed ↔ ready check_7a7bb120f123_6 e :=
  ready_iff check_7a7bb120f123_6 e
example : tests check_7a7bb120f123_6 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第四十八条（节选）　对发展农业机械化事业做出显著成绩的单位和个人，由县级以上人民政府或其有关部门给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_5659c0141131_48 : Rule :=
  ⟨"对", "发展农业机械化事业做出显著成绩的", true, true, "，由县级以上人民政府或其有关部门给予", .either⟩
theorem rule_5659c0141131_48 (e : Evidence) :
    review check_5659c0141131_48 e = .either ↔ ready check_5659c0141131_48 e :=
  ready_iff check_5659c0141131_48 e
example : tests check_5659c0141131_48 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第八条（节选）　对在种质资源保护工作和良种选育、推广等工作中做出显著成绩的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_77ac511e913e_8 : Rule :=
  ⟨"对", "在种质资源保护工作和良种选育、推广等工作中做出显著成绩的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_77ac511e913e_8 (e : Evidence) :
    review check_77ac511e913e_8 e = .both ↔ ready check_77ac511e913e_8 e :=
  ready_iff check_77ac511e913e_8 e
example : tests check_77ac511e913e_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第九条（节选）　县级以上人民政府按照国家和省有关规定，对在农村扶贫开发工作中做出突出贡献的单位和个人予以表彰。
表彰适用对象核对
-/
def check_60469e0e59da_9 : Rule :=
  ⟨"县级以上人民政府按照国家和省有关规定，对", "在农村扶贫开发工作中做出突出贡献的", true, true, "予以", .praise⟩
theorem rule_60469e0e59da_9 (e : Evidence) :
    review check_60469e0e59da_9 e = .praise ↔ ready check_60469e0e59da_9 e :=
  ready_iff check_60469e0e59da_9 e
example : tests check_60469e0e59da_9 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第十条（节选）　对为博物馆事业作出突出贡献的单位或者个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_c585ace03d55_10 : Rule :=
  ⟨"对", "为博物馆事业作出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_c585ace03d55_10 (e : Evidence) :
    review check_c585ace03d55_10 e = .listed ↔ ready check_c585ace03d55_10 e :=
  ready_iff check_c585ace03d55_10 e
example : tests check_c585ace03d55_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第七条（节选）　县级以上人民政府及其有关部门对在历史文化名城、名镇、名村保护工作中做出突出贡献的单位和个人，按照国家有关规定给予奖励。
奖励适用对象核对
-/
def check_cb72b751a051_7 : Rule :=
  ⟨"县级以上人民政府及其有关部门对", "在历史文化名城、名镇、名村保护工作中做出突出贡献的", true, true, "，按照国家有关规定给予", .reward⟩
theorem rule_cb72b751a051_7 (e : Evidence) :
    review check_cb72b751a051_7 e = .reward ↔ ready check_cb72b751a051_7 e :=
  ready_iff check_cb72b751a051_7 e
example : tests check_cb72b751a051_7 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第十条（节选）　对在古树名木保护管理工作中做出突出贡献的单位、个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_0a1b5ce57a17_10 : Rule :=
  ⟨"对", "在古树名木保护管理工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_0a1b5ce57a17_10 (e : Evidence) :
    review check_0a1b5ce57a17_10 e = .both ↔ ready check_0a1b5ce57a17_10 e :=
  ready_iff check_0a1b5ce57a17_10 e
example : tests check_0a1b5ce57a17_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第七条（节选）　对在城市公共客运工作中有突出贡献的单位和个人，城市人民政府应当给予奖励。
奖励适用对象核对
-/
def check_4f7b9d5e80c3_7 : Rule :=
  ⟨"对", "在城市公共客运工作中有突出贡献的", true, true, "，城市人民政府应当给予", .reward⟩
theorem rule_4f7b9d5e80c3_7 (e : Evidence) :
    review check_4f7b9d5e80c3_7 e = .reward ↔ ready check_4f7b9d5e80c3_7 e :=
  ready_iff check_4f7b9d5e80c3_7 e
example : tests check_4f7b9d5e80c3_7 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第七条（节选）　县级以上人民政府对在学前教育事业中做出突出贡献的单位和个人，按照国家和省的有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_fa9cb7ce2361_7 : Rule :=
  ⟨"县级以上人民政府对", "在学前教育事业中做出突出贡献的", true, true, "，按照国家和省的有关规定给予", .both⟩
theorem rule_fa9cb7ce2361_7 (e : Evidence) :
    review check_fa9cb7ce2361_7 e = .both ↔ ready check_fa9cb7ce2361_7 e :=
  ready_iff check_fa9cb7ce2361_7 e
example : tests check_fa9cb7ce2361_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第二十四条（节选）　各级人民政府和农业技术推广行政管理部门对在农业技术推广工作中做出显著成绩的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_d713a09afa9a_24 : Rule :=
  ⟨"各级人民政府和农业技术推广行政管理部门对", "在农业技术推广工作中做出显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_d713a09afa9a_24 (e : Evidence) :
    review check_d713a09afa9a_24 e = .both ↔ ready check_d713a09afa9a_24 e :=
  ready_iff check_d713a09afa9a_24 e
example : tests check_d713a09afa9a_24 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第十二条（节选）　对在档案收集、整理、科学研究、保护、利用等方面作出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_beb67fa0e75a_12 : Rule :=
  ⟨"对", "在档案收集、整理、科学研究、保护、利用等方面作出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_beb67fa0e75a_12 (e : Evidence) :
    review check_beb67fa0e75a_12 e = .listed ↔ ready check_beb67fa0e75a_12 e :=
  ready_iff check_beb67fa0e75a_12 e
example : tests check_beb67fa0e75a_12 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第七条（节选）　省人民政府每五年对为民族团结进步事业做出突出贡献的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_a412bed22c86_7 : Rule :=
  ⟨"省人民政府每五年对", "为民族团结进步事业做出突出贡献的", true, true, "给予", .both⟩
theorem rule_a412bed22c86_7 (e : Evidence) :
    review check_a412bed22c86_7 e = .both ↔ ready check_a412bed22c86_7 e :=
  ready_iff check_a412bed22c86_7 e
example : tests check_a412bed22c86_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第四条（节选）　对于在矿山安全生产和安全管理、监督、科学研究、设施改进以及矿山抢险救护等工作中，取得显著成绩的单位和个人，由人民政府或者有关部门给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_6661b50fcd3a_4 : Rule :=
  ⟨"对", "于在矿山安全生产和安全管理、监督、科学研究、设施改进以及矿山抢险救护等工作中，取得显著成绩的", true, true, "，由人民政府或者有关部门给予", .either⟩
theorem rule_6661b50fcd3a_4 (e : Evidence) :
    review check_6661b50fcd3a_4 e = .either ↔ ready check_6661b50fcd3a_4 e :=
  ready_iff check_6661b50fcd3a_4 e
example : tests check_6661b50fcd3a_4 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第十一条（节选）　县级以上人民政府及其有关部门，对在促进就业工作中做出显著成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_e90f7417c287_11 : Rule :=
  ⟨"县级以上人民政府及其有关部门，对", "在促进就业工作中做出显著成绩的", true, true, "，给予", .both⟩
theorem rule_e90f7417c287_11 (e : Evidence) :
    review check_e90f7417c287_11 e = .both ↔ ready check_e90f7417c287_11 e :=
  ready_iff check_e90f7417c287_11 e
example : tests check_e90f7417c287_11 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文节选
第六条（节选）　各级人民政府对在广播电视设施保护工作中做出显著成绩的单位和个人，按照有关规定履行报批程序后给予表彰奖励。
表彰奖励适用对象核对
-/
def check_68763c07e918_6 : Rule :=
  ⟨"各级人民政府对", "在广播电视设施保护工作中做出显著成绩的", true, true, "，按照有关规定履行报批程序后给予", .combined⟩
theorem rule_68763c07e918_6 (e : Evidence) :
    review check_68763c07e918_6 e = .combined ↔ ready check_68763c07e918_6 e :=
  ready_iff check_68763c07e918_6 e
example : tests check_68763c07e918_6 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第二十四条（节选）　对在性病防治工作中做出突出贡献的单位和个人，各级人民政府或有关部门应给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_6af593f55ae3_24 : Rule :=
  ⟨"对", "在性病防治工作中做出突出贡献的", true, true, "，各级人民政府或有关部门应给予", .both⟩
theorem rule_6af593f55ae3_24 (e : Evidence) :
    review check_6af593f55ae3_24 e = .both ↔ ready check_6af593f55ae3_24 e :=
  ready_iff check_6af593f55ae3_24 e
example : tests check_6af593f55ae3_24 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第六条（节选）　对在文物保护工作中做出突出贡献的单位或者个人，由当地人民政府及其文物行政部门或者有关部门给予奖励。
奖励适用对象核对
-/
def check_79b0a8d5c013_6 : Rule :=
  ⟨"对", "在文物保护工作中做出突出贡献的", true, true, "，由当地人民政府及其文物行政部门或者有关部门给予", .reward⟩
theorem rule_79b0a8d5c013_6 (e : Evidence) :
    review check_79b0a8d5c013_6 e = .reward ↔ ready check_79b0a8d5c013_6 e :=
  ready_iff check_79b0a8d5c013_6 e
example : tests check_79b0a8d5c013_6 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第七条（节选）　县级以上人民政府对在无线电管理工作和科学研究中作出重大贡献的单位和个人，应当给予奖励。
奖励适用对象核对
-/
def check_f7d5f7ad694b_7 : Rule :=
  ⟨"县级以上人民政府对", "在无线电管理工作和科学研究中作出重大贡献的", true, true, "，应当给予", .reward⟩
theorem rule_f7d5f7ad694b_7 (e : Evidence) :
    review check_f7d5f7ad694b_7 e = .reward ↔ ready check_f7d5f7ad694b_7 e :=
  ready_iff check_f7d5f7ad694b_7 e
example : tests check_f7d5f7ad694b_7 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第八条（节选）　对在村镇规划建设管理工作中做出显著成绩的单位和个人，由县级以上人民政府或者建设行政主管部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_19385eb33238_8 : Rule :=
  ⟨"对", "在村镇规划建设管理工作中做出显著成绩的", true, true, "，由县级以上人民政府或者建设行政主管部门给予", .listed⟩
theorem rule_19385eb33238_8 (e : Evidence) :
    review check_19385eb33238_8 e = .listed ↔ ready check_19385eb33238_8 e :=
  ready_iff check_19385eb33238_8 e
example : tests check_19385eb33238_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第九条（节选）　对在松花江流域水生态环境保护工作中做出突出贡献的单位和个人，按照国家和省有关规定予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_d30df981da4e_9 : Rule :=
  ⟨"对", "在松花江流域水生态环境保护工作中做出突出贡献的", true, true, "，按照国家和省有关规定予以", .both⟩
theorem rule_d30df981da4e_9 (e : Evidence) :
    review check_d30df981da4e_9 e = .both ↔ ready check_d30df981da4e_9 e :=
  ready_iff check_d30df981da4e_9 e
example : tests check_d30df981da4e_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第十一条（节选）　对在民用建筑节能与发展新型墙体材料工作中做出显著成绩的单位或者个人，按照国家、省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_c31abd5f85ef_11 : Rule :=
  ⟨"对", "在民用建筑节能与发展新型墙体材料工作中做出显著成绩的", true, true, "，按照国家、省有关规定给予", .both⟩
theorem rule_c31abd5f85ef_11 (e : Evidence) :
    review check_c31abd5f85ef_11 e = .both ↔ ready check_c31abd5f85ef_11 e :=
  ready_iff check_c31abd5f85ef_11 e
example : tests check_c31abd5f85ef_11 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第五条（节选）　县级以上人民政府对在水文工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_fdf66984b7a3_5 : Rule :=
  ⟨"县级以上人民政府对", "在水文工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_fdf66984b7a3_5 (e : Evidence) :
    review check_fdf66984b7a3_5 e = .both ↔ ready check_fdf66984b7a3_5 e :=
  ready_iff check_fdf66984b7a3_5 e
example : tests check_fdf66984b7a3_5 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第五条（节选）　对在水网建设中做出突出贡献的单位和个人，按照有关规定给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_c24229e3dc52_5 : Rule :=
  ⟨"对", "在水网建设中做出突出贡献的", true, true, "，按照有关规定给予", .either⟩
theorem rule_c24229e3dc52_5 (e : Evidence) :
    review check_c24229e3dc52_5 e = .either ↔ ready check_c24229e3dc52_5 e :=
  ready_iff check_c24229e3dc52_5 e
example : tests check_c24229e3dc52_5 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第十条（节选）　对红色资源保护传承做出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_72d025b3457e_10 : Rule :=
  ⟨"对", "红色资源保护传承做出显著成绩的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_72d025b3457e_10 (e : Evidence) :
    review check_72d025b3457e_10 e = .listed ↔ ready check_72d025b3457e_10 e :=
  ready_iff check_72d025b3457e_10 e
example : tests check_72d025b3457e_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第三十四条（节选）　各级人民政府有关部门对在职业教育中做出显著成绩的单位和个人，应当给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_828c7e744b38_34 : Rule :=
  ⟨"各级人民政府有关部门对", "在职业教育中做出显著成绩的", true, true, "，应当给予", .either⟩
theorem rule_828c7e744b38_34 (e : Evidence) :
    review check_828c7e744b38_34 e = .either ↔ ready check_828c7e744b38_34 e :=
  ready_iff check_828c7e744b38_34 e
example : tests check_828c7e744b38_34 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第八条（节选）　对于在草原管理、保护、建设、合理利用和科学研究等工作中做出显著成绩的单位和个人，由县级以上人民政府或者草原主管部门按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_85509be71e2d_8 : Rule :=
  ⟨"对", "于在草原管理、保护、建设、合理利用和科学研究等工作中做出显著成绩的", true, true, "，由县级以上人民政府或者草原主管部门按照有关规定给予", .both⟩
theorem rule_85509be71e2d_8 (e : Evidence) :
    review check_85509be71e2d_8 e = .both ↔ ready check_85509be71e2d_8 e :=
  ready_iff check_85509be71e2d_8 e
example : tests check_85509be71e2d_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第八条（节选）　对在辐射环境保护和辐射事故应急处理工作中做出显著成绩的单位和个人，由县级以上人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_480a04fad682_8 : Rule :=
  ⟨"对", "在辐射环境保护和辐射事故应急处理工作中做出显著成绩的", true, true, "，由县级以上人民政府给予", .both⟩
theorem rule_480a04fad682_8 (e : Evidence) :
    review check_480a04fad682_8 e = .both ↔ ready check_480a04fad682_8 e :=
  ready_iff check_480a04fad682_8 e
example : tests check_480a04fad682_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第十条（节选）　各级人民政府对在防震减灾工作中做出突出贡献的单位和个人，按照国家有关规定，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_2d817a16367d_10 : Rule :=
  ⟨"各级人民政府对", "在防震减灾工作中做出突出贡献的", true, true, "，按照国家有关规定，给予", .both⟩
theorem rule_2d817a16367d_10 (e : Evidence) :
    review check_2d817a16367d_10 e = .both ↔ ready check_2d817a16367d_10 e :=
  ready_iff check_2d817a16367d_10 e
example : tests check_2d817a16367d_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第三十一条（节选）　对在保护工作中做出突出贡献的单位和个人，由省人民政府或者其文物行政主管部门予以表彰奖励。
表彰奖励适用对象核对
-/
def check_37f9f0266aea_31 : Rule :=
  ⟨"对", "在保护工作中做出突出贡献的", true, true, "，由省人民政府或者其文物行政主管部门予以", .combined⟩
theorem rule_37f9f0266aea_31 (e : Evidence) :
    review check_37f9f0266aea_31 e = .combined ↔ ready check_37f9f0266aea_31 e :=
  ready_iff check_37f9f0266aea_31 e
example : tests check_37f9f0266aea_31 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
