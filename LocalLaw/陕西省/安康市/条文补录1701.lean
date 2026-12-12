import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当加强12345热线服务能力建设，
加强工作
-/
def check_59eb8441898c_29 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "12345热线服务能力建设"⟩
theorem rule_59eb8441898c_29 (e : Evidence) :
    review check_59eb8441898c_29 e = .missing ↔ gap check_59eb8441898c_29 e :=
  gap_iff check_59eb8441898c_29 e
example : tests check_59eb8441898c_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强对中小学劳动教育工作的领导，
加强工作
-/
def check_5861900f2674_6 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对中小学劳动教育工作的领导"⟩
theorem rule_5861900f2674_6 (e : Evidence) :
    review check_5861900f2674_6 e = .missing ↔ gap check_5861900f2674_6 e :=
  gap_iff check_5861900f2674_6 e
example : tests check_5861900f2674_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第十一条（节选）　市、县（市、区）人民政府及其有关部门应当加强历史文化街区的宣传展示，
加强工作
-/
def check_32044757cabb_11 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "历史文化街区的宣传展示"⟩
theorem rule_32044757cabb_11 (e : Evidence) :
    review check_32044757cabb_11 e = .missing ↔ gap check_32044757cabb_11 e :=
  gap_iff check_32044757cabb_11 e
example : tests check_32044757cabb_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第二十条（节选）　市、县（市、区）人民政府应当组织开展普查工作，
组织开展活动
-/
def check_32044757cabb_20 : Rule := ⟨"市、县（市、区）人民政府", .organizeConduct, "普查工作"⟩
theorem rule_32044757cabb_20 (e : Evidence) :
    review check_32044757cabb_20 e = .missing ↔ gap check_32044757cabb_20 e :=
  gap_iff check_32044757cabb_20 e
example : tests check_32044757cabb_20 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第十五条（节选）　学校、幼儿园、教育培训等机构应当组织开展反餐饮浪费学习实践、劳动体验等活动，
组织开展活动
-/
def check_c455d5cc0af8_15 : Rule := ⟨"学校、幼儿园、教育培训等机构", .organizeConduct, "反餐饮浪费学习实践、劳动体验等活动"⟩
theorem rule_c455d5cc0af8_15 (e : Evidence) :
    review check_c455d5cc0af8_15 e = .missing ↔ gap check_c455d5cc0af8_15 e :=
  gap_iff check_c455d5cc0af8_15 e
example : tests check_c455d5cc0af8_15 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对城市排水与污水处理工作的领导，
加强工作
-/
def check_9aef9bf942a0_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城市排水与污水处理工作的领导"⟩
theorem rule_9aef9bf942a0_4 (e : Evidence) :
    review check_9aef9bf942a0_4 e = .missing ↔ gap check_9aef9bf942a0_4 e :=
  gap_iff check_9aef9bf942a0_4 e
example : tests check_9aef9bf942a0_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第二十三条（节选）　住房和城乡建设主管部门应当加强对排放口设置、管网连接以及预处理设施和水质、水量监测设施建设、运行的指导和监督；
加强工作
-/
def check_9aef9bf942a0_23 : Rule := ⟨"住房和城乡建设主管部门", .strengthen, "对排放口设置、管网连接以及预处理设施和水质、水量监测设施建设、运行的指导和监督"⟩
theorem rule_9aef9bf942a0_23 (e : Evidence) :
    review check_9aef9bf942a0_23 e = .missing ↔ gap check_9aef9bf942a0_23 e :=
  gap_iff check_9aef9bf942a0_23 e
example : tests check_9aef9bf942a0_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对居家养老服务工作的组织领导，
加强工作
-/
def check_7b9186209e1a_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对居家养老服务工作的组织领导"⟩
theorem rule_7b9186209e1a_5 (e : Evidence) :
    review check_7b9186209e1a_5 e = .missing ↔ gap check_7b9186209e1a_5 e :=
  gap_iff check_7b9186209e1a_5 e
example : tests check_7b9186209e1a_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强户外广告设施和牌匾标识管理工作的统一领导，
加强工作
-/
def check_551502af1f56_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "户外广告设施和牌匾标识管理工作的统一领导"⟩
theorem rule_551502af1f56_3 (e : Evidence) :
    review check_551502af1f56_3 e = .missing ↔ gap check_551502af1f56_3 e :=
  gap_iff check_551502af1f56_3 e
example : tests check_551502af1f56_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第三十条（节选）　市场监督管理、商务等行政主管部门应当加强对市场经营秩序的监管，
加强工作
-/
def check_a08ed858e78d_30 : Rule := ⟨"市场监督管理、商务等行政主管部门", .strengthen, "对市场经营秩序的监管"⟩
theorem rule_a08ed858e78d_30 (e : Evidence) :
    review check_a08ed858e78d_30 e = .missing ↔ gap check_a08ed858e78d_30 e :=
  gap_iff check_a08ed858e78d_30 e
example : tests check_a08ed858e78d_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第十一条（节选）　市、县（市、区）、镇人民政府、街道办事处、村（居）民委员会应当加强汉江流域水质保护的宣传教育，
加强工作
-/
def check_cd8b0bce80e4_11 : Rule := ⟨"市、县（市、区）、镇人民政府、街道办事处、村（居）民委员会", .strengthen, "汉江流域水质保护的宣传教育"⟩
theorem rule_cd8b0bce80e4_11 (e : Evidence) :
    review check_cd8b0bce80e4_11 e = .missing ↔ gap check_cd8b0bce80e4_11 e :=
  gap_iff check_cd8b0bce80e4_11 e
example : tests check_cd8b0bce80e4_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第十三条（节选）　市、县（市、区）人民政府应当加强汉江水系源头区的保护和管理。
加强工作
-/
def check_cd8b0bce80e4_13 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "汉江水系源头区的保护和管理"⟩
theorem rule_cd8b0bce80e4_13 (e : Evidence) :
    review check_cd8b0bce80e4_13 e = .missing ↔ gap check_cd8b0bce80e4_13 e :=
  gap_iff check_cd8b0bce80e4_13 e
example : tests check_cd8b0bce80e4_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第十四条（节选）　市、县（市、区）人民政府应当加强水功能区和河湖岸线的监督管理。
加强工作
-/
def check_cd8b0bce80e4_14 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "水功能区和河湖岸线的监督管理"⟩
theorem rule_cd8b0bce80e4_14 (e : Evidence) :
    review check_cd8b0bce80e4_14 e = .missing ↔ gap check_cd8b0bce80e4_14 e :=
  gap_iff check_cd8b0bce80e4_14 e
example : tests check_cd8b0bce80e4_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强汉调二黄艺术保护传承发展工作的组织领导，
加强工作
-/
def check_5b9ac36e4944_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "汉调二黄艺术保护传承发展工作的组织领导"⟩
theorem rule_5b9ac36e4944_4 (e : Evidence) :
    review check_5b9ac36e4944_4 e = .missing ↔ gap check_5b9ac36e4944_4 e :=
  gap_iff check_5b9ac36e4944_4 e
example : tests check_5b9ac36e4944_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第十二条（节选）　市、县（市、区）人民政府应当加强汉调二黄艺术的基础设施建设，
加强工作
-/
def check_5b9ac36e4944_12 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "汉调二黄艺术的基础设施建设"⟩
theorem rule_5b9ac36e4944_12 (e : Evidence) :
    review check_5b9ac36e4944_12 e = .missing ↔ gap check_5b9ac36e4944_12 e :=
  gap_iff check_5b9ac36e4944_12 e
example : tests check_5b9ac36e4944_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第十一条（节选）　市、汉阴县人民政府有关部门和凤堰梯田管理机构应当开展凤堰梯田保护宣传、培训教育、科普展示等活动。
开展活动
-/
def check_f31e7a2909a0_11 : Rule := ⟨"市、汉阴县人民政府有关部门和凤堰梯田管理机构", .conduct, "凤堰梯田保护宣传、培训教育、科普展示等活动"⟩
theorem rule_f31e7a2909a0_11 (e : Evidence) :
    review check_f31e7a2909a0_11 e = .missing ↔ gap check_f31e7a2909a0_11 e :=
  gap_iff check_f31e7a2909a0_11 e
example : tests check_f31e7a2909a0_11 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第十六条（节选）　市、汉阴县人民政府生态环境、自然资源、水利、农业农村、林业、文化和旅游广电、文物等主管部门应当加强凤堰梯田保护区域山脉、林草、水系等自然遗产的保护，
加强工作
-/
def check_f31e7a2909a0_16 : Rule := ⟨"市、汉阴县人民政府生态环境、自然资源、水利、农业农村、林业、文化和旅游广电、文物等主管部门", .strengthen, "凤堰梯田保护区域山脉、林草、水系等自然遗产的保护"⟩
theorem rule_f31e7a2909a0_16 (e : Evidence) :
    review check_f31e7a2909a0_16 e = .missing ↔ gap check_f31e7a2909a0_16 e :=
  gap_iff check_f31e7a2909a0_16 e
example : tests check_f31e7a2909a0_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对河道管理工作的组织领导，
加强工作
-/
def check_37668a2b39dc_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对河道管理工作的组织领导"⟩
theorem rule_37668a2b39dc_4 (e : Evidence) :
    review check_37668a2b39dc_4 e = .missing ↔ gap check_37668a2b39dc_4 e :=
  gap_iff check_37668a2b39dc_4 e
example : tests check_37668a2b39dc_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第十四条（节选）　市、县（市、区）人民政府应当加强永久基本农田的保护和管理，
加强工作
-/
def check_5d7e0c0b3893_14 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "永久基本农田的保护和管理"⟩
theorem rule_5d7e0c0b3893_14 (e : Evidence) :
    review check_5d7e0c0b3893_14 e = .missing ↔ gap check_5d7e0c0b3893_14 e :=
  gap_iff check_5d7e0c0b3893_14 e
example : tests check_5d7e0c0b3893_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第十八条（节选）　市、县（市、区）、镇人民政府应当加强对秦岭、巴山生态环境保护，
加强工作
-/
def check_5d7e0c0b3893_18 : Rule := ⟨"市、县（市、区）、镇人民政府", .strengthen, "对秦岭、巴山生态环境保护"⟩
theorem rule_5d7e0c0b3893_18 (e : Evidence) :
    review check_5d7e0c0b3893_18 e = .missing ↔ gap check_5d7e0c0b3893_18 e :=
  gap_iff check_5d7e0c0b3893_18 e
example : tests check_5d7e0c0b3893_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当加强噪声、光、新污染物等污染防治工作。
加强工作
-/
def check_5d7e0c0b3893_29 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "噪声、光、新污染物等污染防治工作"⟩
theorem rule_5d7e0c0b3893_29 (e : Evidence) :
    review check_5d7e0c0b3893_29 e = .missing ↔ gap check_5d7e0c0b3893_29 e :=
  gap_iff check_5d7e0c0b3893_29 e
example : tests check_5d7e0c0b3893_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第十二条（节选）　市、县（市、区）人民政府应当组织实施本行政区域生态旅游发展规划，
组织实施事项
-/
def check_4bfbf97d6eb8_12 : Rule := ⟨"市、县（市、区）人民政府", .organizeImplement, "本行政区域生态旅游发展规划"⟩
theorem rule_4bfbf97d6eb8_12 (e : Evidence) :
    review check_4bfbf97d6eb8_12 e = .missing ↔ gap check_4bfbf97d6eb8_12 e :=
  gap_iff check_4bfbf97d6eb8_12 e
example : tests check_4bfbf97d6eb8_12 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第十四条（节选）　市、县（市、区）人民政府应当组织开展特色地域文化挖掘、开发和研究，
组织开展活动
-/
def check_4bfbf97d6eb8_14 : Rule := ⟨"市、县（市、区）人民政府", .organizeConduct, "特色地域文化挖掘、开发和研究"⟩
theorem rule_4bfbf97d6eb8_14 (e : Evidence) :
    review check_4bfbf97d6eb8_14 e = .missing ↔ gap check_4bfbf97d6eb8_14 e :=
  gap_iff check_4bfbf97d6eb8_14 e
example : tests check_4bfbf97d6eb8_14 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第十条（节选）　市人民政府应当组织编制硒资源保护与利用专项规划，
组织活动
-/
def check_cb192b0190a6_10 : Rule := ⟨"市人民政府", .organize, "编制硒资源保护与利用专项规划"⟩
theorem rule_cb192b0190a6_10 (e : Evidence) :
    review check_cb192b0190a6_10 e = .missing ↔ gap check_cb192b0190a6_10 e :=
  gap_iff check_cb192b0190a6_10 e
example : tests check_cb192b0190a6_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第二十七条（节选）　市、县（市、区）人民政府及其有关部门应当加强对红色文化遗存的宣传，
加强工作
-/
def check_279066df337a_27 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "对红色文化遗存的宣传"⟩
theorem rule_279066df337a_27 (e : Evidence) :
    review check_279066df337a_27 e = .missing ↔ gap check_279066df337a_27 e :=
  gap_iff check_279066df337a_27 e
example : tests check_279066df337a_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第二十九条（节选）　市、县（市、区）人民政府及其有关部门应当加强红色文化遗存文化内涵、历史价值、时代精神的发掘和研究，
加强工作
-/
def check_279066df337a_29 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "红色文化遗存文化内涵、历史价值、时代精神的发掘和研究"⟩
theorem rule_279066df337a_29 (e : Evidence) :
    review check_279066df337a_29 e = .missing ↔ gap check_279066df337a_29 e :=
  gap_iff check_279066df337a_29 e
example : tests check_279066df337a_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文节选
第二十条（节选）　县（市、区）人大常委会应当加强对街道居民议事工作的指导。
加强工作
-/
def check_f027bfb22b4c_20 : Rule := ⟨"县（市、区）人大常委会", .strengthen, "对街道居民议事工作的指导"⟩
theorem rule_f027bfb22b4c_20 (e : Evidence) :
    review check_f027bfb22b4c_20 e = .missing ↔ gap check_f027bfb22b4c_20 e :=
  gap_iff check_f027bfb22b4c_20 e
example : tests check_f027bfb22b4c_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强陕南民歌保护传承发展工作的组织领导，
加强工作
-/
def check_335dc8225a58_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "陕南民歌保护传承发展工作的组织领导"⟩
theorem rule_335dc8225a58_5 (e : Evidence) :
    review check_335dc8225a58_5 e = .missing ↔ gap check_335dc8225a58_5 e :=
  gap_iff check_335dc8225a58_5 e
example : tests check_335dc8225a58_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第十六条（节选）　市、县（市、区）人民政府应当加强陕南民歌相关的基础设施建设，
加强工作
-/
def check_335dc8225a58_16 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "陕南民歌相关的基础设施建设"⟩
theorem rule_335dc8225a58_16 (e : Evidence) :
    review check_335dc8225a58_16 e = .missing ↔ gap check_335dc8225a58_16 e :=
  gap_iff check_335dc8225a58_16 e
example : tests check_335dc8225a58_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第十九条（节选）　市、县（市、区）人民政府应当组织陕南民歌宣传推广，
组织活动
-/
def check_335dc8225a58_19 : Rule := ⟨"市、县（市、区）人民政府", .organize, "陕南民歌宣传推广"⟩
theorem rule_335dc8225a58_19 (e : Evidence) :
    review check_335dc8225a58_19 e = .missing ↔ gap check_335dc8225a58_19 e :=
  gap_iff check_335dc8225a58_19 e
example : tests check_335dc8225a58_19 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
