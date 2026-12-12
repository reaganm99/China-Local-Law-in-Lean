import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第五条（节选）　对在创新试验过程中做出突出贡献的单位和个人，根据有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_614625c854e5_5 : Rule :=
  ⟨"对", "在创新试验过程中做出突出贡献的", true, true, "，根据有关规定给予", .combined⟩
theorem rule_614625c854e5_5 (e : Evidence) :
    review check_614625c854e5_5 e = .combined ↔ ready check_614625c854e5_5 e :=
  ready_iff check_614625c854e5_5 e
example : tests check_614625c854e5_5 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第十七条（节选）　县级以上人民政府及其部门、行业组织，对在继续教育工作中做出显著成绩的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_83f1a18ed8b6_17 : Rule :=
  ⟨"县级以上人民政府及其部门、行业组织，对", "在继续教育工作中做出显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_83f1a18ed8b6_17 (e : Evidence) :
    review check_83f1a18ed8b6_17 e = .both ↔ ready check_83f1a18ed8b6_17 e :=
  ready_iff check_83f1a18ed8b6_17 e
example : tests check_83f1a18ed8b6_17 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第六条（节选）　县级以上人民政府对在专利工作中做出突出贡献的单位和个人给予奖励。
奖励适用对象核对
-/
def check_f7f5119d8a14_6 : Rule :=
  ⟨"县级以上人民政府对", "在专利工作中做出突出贡献的", true, true, "给予", .reward⟩
theorem rule_f7f5119d8a14_6 (e : Evidence) :
    review check_f7f5119d8a14_6 e = .reward ↔ ready check_f7f5119d8a14_6 e :=
  ready_iff check_f7f5119d8a14_6 e
example : tests check_f7f5119d8a14_6 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第十七条（节选）　对在体育场馆管理工作中做出显著成绩的单位和个人，由人民政府或者体育行政管理部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_cbecf423e4da_17 : Rule :=
  ⟨"对", "在体育场馆管理工作中做出显著成绩的", true, true, "，由人民政府或者体育行政管理部门给予", .listed⟩
theorem rule_cbecf423e4da_17 (e : Evidence) :
    review check_cbecf423e4da_17 e = .listed ↔ ready check_cbecf423e4da_17 e :=
  ready_iff check_cbecf423e4da_17 e
example : tests check_cbecf423e4da_17 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第六条（节选）　县级以上人民政府及其有关部门对在科技成果转化中做出突出贡献的单位和个人，应当给予表彰奖励。
表彰奖励适用对象核对
-/
def check_5ca6a00e416d_6 : Rule :=
  ⟨"县级以上人民政府及其有关部门对", "在科技成果转化中做出突出贡献的", true, true, "，应当给予", .combined⟩
theorem rule_5ca6a00e416d_6 (e : Evidence) :
    review check_5ca6a00e416d_6 e = .combined ↔ ready check_5ca6a00e416d_6 e :=
  ready_iff check_5ca6a00e416d_6 e
example : tests check_5ca6a00e416d_6 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第十一条（节选）　县级以上人民政府或者省人民政府有关部门，对在养老服务工作中做出突出贡献的单位和个人，按照规定给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_a2b3d4085241_11 : Rule :=
  ⟨"县级以上人民政府或者省人民政府有关部门，对", "在养老服务工作中做出突出贡献的", true, true, "，按照规定给予", .either⟩
theorem rule_a2b3d4085241_11 (e : Evidence) :
    review check_a2b3d4085241_11 e = .either ↔ ready check_a2b3d4085241_11 e :=
  ready_iff check_a2b3d4085241_11 e
example : tests check_a2b3d4085241_11 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第八条（节选）　县级以上人民政府对在历史文化名城、名镇、名村保护和文化传承工作中做出突出贡献的单位和个人，按照国家和本省有关规定给予奖励。
奖励适用对象核对
-/
def check_d3e0ed22b841_8 : Rule :=
  ⟨"县级以上人民政府对", "在历史文化名城、名镇、名村保护和文化传承工作中做出突出贡献的", true, true, "，按照国家和本省有关规定给予", .reward⟩
theorem rule_d3e0ed22b841_8 (e : Evidence) :
    review check_d3e0ed22b841_8 e = .reward ↔ ready check_d3e0ed22b841_8 e :=
  ready_iff check_d3e0ed22b841_8 e
example : tests check_d3e0ed22b841_8 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第十一条（节选）　对在古树名木保护工作中成绩显著、贡献突出的单位和个人，按照国家和本省有关规定予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_b81869629ec6_11 : Rule :=
  ⟨"对", "在古树名木保护工作中成绩显著、贡献突出的", true, true, "，按照国家和本省有关规定予以", .both⟩
theorem rule_b81869629ec6_11 (e : Evidence) :
    review check_b81869629ec6_11 e = .both ↔ ready check_b81869629ec6_11 e :=
  ready_iff check_b81869629ec6_11 e
example : tests check_b81869629ec6_11 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第七条（节选）　县级以上人民政府及其市容环境卫生行政主管部门对在市容环境卫生工作中成绩显著的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_2e08932e9c88_7 : Rule :=
  ⟨"县级以上人民政府及其市容环境卫生行政主管部门对", "在市容环境卫生工作中成绩显著的", true, true, "，应当给予", .both⟩
theorem rule_2e08932e9c88_7 (e : Evidence) :
    review check_2e08932e9c88_7 e = .both ↔ ready check_2e08932e9c88_7 e :=
  ready_iff check_2e08932e9c88_7 e
example : tests check_2e08932e9c88_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第八条（节选）　县级以上人民政府对在天然林保护修复工作中成绩显著、贡献突出的单位和个人，按照国家和本省有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_06f6b2a2872b_8 : Rule :=
  ⟨"县级以上人民政府对", "在天然林保护修复工作中成绩显著、贡献突出的", true, true, "，按照国家和本省有关规定给予", .combined⟩
theorem rule_06f6b2a2872b_8 (e : Evidence) :
    review check_06f6b2a2872b_8 e = .combined ↔ ready check_06f6b2a2872b_8 e :=
  ready_iff check_06f6b2a2872b_8 e
example : tests check_06f6b2a2872b_8 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第十一条（节选）　县级以上人民政府、省级相关部门对在改善安全生产条件、防止生产安全事故、参加抢险救护等方面取得显著成绩的单位和个人，按照国家和本省有关规定予以奖励。
奖励适用对象核对
-/
def check_a97f9804cb12_11 : Rule :=
  ⟨"县级以上人民政府、省级相关部门对", "在改善安全生产条件、防止生产安全事故、参加抢险救护等方面取得显著成绩的", true, true, "，按照国家和本省有关规定予以", .reward⟩
theorem rule_a97f9804cb12_11 (e : Evidence) :
    review check_a97f9804cb12_11 e = .reward ↔ ready check_a97f9804cb12_11 e :=
  ready_iff check_a97f9804cb12_11 e
example : tests check_a97f9804cb12_11 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第四条（节选）　各级人民政府对在推广农业科技成果和实用技术，普及农业科技知识，培训农民技术人员，以及在农业技术推广管理工作中做出突出贡献的单位和个人，给予表彰奖励。
表彰奖励适用对象核对
-/
def check_62363bf19671_4 : Rule :=
  ⟨"各级人民政府对", "在推广农业科技成果和实用技术，普及农业科技知识，培训农民技术人员，以及在农业技术推广管理工作中做出突出贡献的", true, true, "，给予", .combined⟩
theorem rule_62363bf19671_4 (e : Evidence) :
    review check_62363bf19671_4 e = .combined ↔ ready check_62363bf19671_4 e :=
  ready_iff check_62363bf19671_4 e
example : tests check_62363bf19671_4 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第十二条（节选）　县级以上人民政府对在支持、促进农民专业合作社发展工作中做出突出贡献的单位和个人，以及示范带动作用显著的农民专业合作社，按照有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_b9076149f48b_12 : Rule :=
  ⟨"县级以上人民政府对", "在支持、促进农民专业合作社发展工作中做出突出贡献的", true, true, "，以及示范带动作用显著的农民专业合作社，按照有关规定予以", .listed⟩
theorem rule_b9076149f48b_12 (e : Evidence) :
    review check_b9076149f48b_12 e = .listed ↔ ready check_b9076149f48b_12 e :=
  ready_iff check_b9076149f48b_12 e
example : tests check_b9076149f48b_12 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第八条（节选）　对在防汛抗洪工作中作出显著成绩的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_0fe6b905fee2_8 : Rule :=
  ⟨"对", "在防汛抗洪工作中作出显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_0fe6b905fee2_8 (e : Evidence) :
    review check_0fe6b905fee2_8 e = .both ↔ ready check_0fe6b905fee2_8 e :=
  ready_iff check_0fe6b905fee2_8 e
example : tests check_0fe6b905fee2_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第八条（节选）　各级人民政府和有关部门对在促进就业工作中做出显著成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_561be661a124_8 : Rule :=
  ⟨"各级人民政府和有关部门对", "在促进就业工作中做出显著成绩的", true, true, "，给予", .both⟩
theorem rule_561be661a124_8 (e : Evidence) :
    review check_561be661a124_8 e = .both ↔ ready check_561be661a124_8 e :=
  ready_iff check_561be661a124_8 e
example : tests check_561be661a124_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第二十三条（节选）　县级以上人民政府按照国家和本省有关规定对开展工会劳动法律监督、构建和谐劳动关系工作中成绩显著的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_30978083a6d0_23 : Rule :=
  ⟨"县级以上人民政府按照国家和本省有关规定对", "开展工会劳动法律监督、构建和谐劳动关系工作中成绩显著的", true, true, "给予", .both⟩
theorem rule_30978083a6d0_23 (e : Evidence) :
    review check_30978083a6d0_23 e = .both ↔ ready check_30978083a6d0_23 e :=
  ready_iff check_30978083a6d0_23 e
example : tests check_30978083a6d0_23 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第十二条（节选）　县级以上人民政府对在延安革命旧址抢救、保护、管理和利用工作中做出突出贡献的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_d3a5f625d69f_12 : Rule :=
  ⟨"县级以上人民政府对", "在延安革命旧址抢救、保护、管理和利用工作中做出突出贡献的", true, true, "给予", .both⟩
theorem rule_d3a5f625d69f_12 (e : Evidence) :
    review check_d3a5f625d69f_12 e = .both ↔ ready check_d3a5f625d69f_12 e :=
  ready_iff check_d3a5f625d69f_12 e
example : tests check_d3a5f625d69f_12 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第十一条（节选）　各级人民政府对在发展循环经济中做出突出成绩和重大贡献的单位、个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_3d8e0b707c23_11 : Rule :=
  ⟨"各级人民政府对", "在发展循环经济中做出突出成绩和重大贡献的", true, true, "，给予", .both⟩
theorem rule_3d8e0b707c23_11 (e : Evidence) :
    review check_3d8e0b707c23_11 e = .both ↔ ready check_3d8e0b707c23_11 e :=
  ready_iff check_3d8e0b707c23_11 e
example : tests check_3d8e0b707c23_11 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第七条（节选）　县级以上人民政府及其建设行政主管部门，对在新型墙体材料发展应用工作中做出显著成绩的单位和个人，应当给予表彰奖励。
表彰奖励适用对象核对
-/
def check_0dc05f45e9b9_7 : Rule :=
  ⟨"县级以上人民政府及其建设行政主管部门，对", "在新型墙体材料发展应用工作中做出显著成绩的", true, true, "，应当给予", .combined⟩
theorem rule_0dc05f45e9b9_7 (e : Evidence) :
    review check_0dc05f45e9b9_7 e = .combined ↔ ready check_0dc05f45e9b9_7 e :=
  ready_iff check_0dc05f45e9b9_7 e
example : tests check_0dc05f45e9b9_7 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第六条（节选）　各级人民政府以及有关部门对向国家捐献重要、珍贵档案或者在档案工作中做出显著成绩的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_39788490fa08_6 : Rule :=
  ⟨"各级人民政府以及有关部门对", "向国家捐献重要、珍贵档案或者在档案工作中做出显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_39788490fa08_6 (e : Evidence) :
    review check_39788490fa08_6 e = .both ↔ ready check_39788490fa08_6 e :=
  ready_iff check_39788490fa08_6 e
example : tests check_39788490fa08_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第八条（节选）　县级以上人民政府对在造林绿化、森林保护、森林经营管理、林业科学技术研究推广工作中做出显著成绩的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_d5a3e04a9e1a_8 : Rule :=
  ⟨"县级以上人民政府对", "在造林绿化、森林保护、森林经营管理、林业科学技术研究推广工作中做出显著成绩的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_d5a3e04a9e1a_8 (e : Evidence) :
    review check_d5a3e04a9e1a_8 e = .both ↔ ready check_d5a3e04a9e1a_8 e :=
  ready_iff check_d5a3e04a9e1a_8 e
example : tests check_d5a3e04a9e1a_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第九条（节选）　对在建筑节能与绿色建筑发展中做出显著成绩的单位和个人，按照国家和本省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_60dc079f50f2_9 : Rule :=
  ⟨"对", "在建筑节能与绿色建筑发展中做出显著成绩的", true, true, "，按照国家和本省有关规定给予", .both⟩
theorem rule_60dc079f50f2_9 (e : Evidence) :
    review check_60dc079f50f2_9 e = .both ↔ ready check_60dc079f50f2_9 e :=
  ready_iff check_60dc079f50f2_9 e
example : tests check_60dc079f50f2_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第十条（节选）　县级以上人民政府对水土保持工作中成绩显著的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_882d21ad74e2_10 : Rule :=
  ⟨"县级以上人民政府对", "水土保持工作中成绩显著的", true, true, "，给予", .both⟩
theorem rule_882d21ad74e2_10 (e : Evidence) :
    review check_882d21ad74e2_10 e = .both ↔ ready check_882d21ad74e2_10 e :=
  ready_iff check_882d21ad74e2_10 e
example : tests check_882d21ad74e2_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第五条（节选）　县级以上人民政府对在水文工作中做出突出贡献的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_8b6c80f213af_5 : Rule :=
  ⟨"县级以上人民政府对", "在水文工作中做出突出贡献的", true, true, "，按照有关规定给予", .both⟩
theorem rule_8b6c80f213af_5 (e : Evidence) :
    review check_8b6c80f213af_5 e = .both ↔ ready check_8b6c80f213af_5 e :=
  ready_iff check_8b6c80f213af_5 e
example : tests check_8b6c80f213af_5 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第六条（节选）　对在河道整治、保护、管理方面成绩显著的单位和个人，由县级以上人民政府和省级有关部门按照国家和本省有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_5ad3c0fecc48_6 : Rule :=
  ⟨"对", "在河道整治、保护、管理方面成绩显著的", true, true, "，由县级以上人民政府和省级有关部门按照国家和本省有关规定给予", .combined⟩
theorem rule_5ad3c0fecc48_6 (e : Evidence) :
    review check_5ad3c0fecc48_6 e = .combined ↔ ready check_5ad3c0fecc48_6 e :=
  ready_iff check_5ad3c0fecc48_6 e
example : tests check_5ad3c0fecc48_6 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第二十二条（节选）　对在法制宣传教育工作中做出显著成绩的单位和个人，由县级以上人民政府或者主管部门给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_c5a4f7aee71e_22 : Rule :=
  ⟨"对", "在法制宣传教育工作中做出显著成绩的", true, true, "，由县级以上人民政府或者主管部门给予", .both⟩
theorem rule_c5a4f7aee71e_22 (e : Evidence) :
    review check_c5a4f7aee71e_22 e = .both ↔ ready check_c5a4f7aee71e_22 e :=
  ready_iff check_c5a4f7aee71e_22 e
example : tests check_c5a4f7aee71e_22 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第九条（节选）　对在湿地保护工作中做出显著成绩和突出贡献的单位、个人，按照国家和本省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_ec8e9484c4d5_9 : Rule :=
  ⟨"对", "在湿地保护工作中做出显著成绩和突出贡献的", true, true, "，按照国家和本省有关规定给予", .both⟩
theorem rule_ec8e9484c4d5_9 (e : Evidence) :
    review check_ec8e9484c4d5_9 e = .both ↔ ready check_ec8e9484c4d5_9 e :=
  ready_iff check_ec8e9484c4d5_9 e
example : tests check_ec8e9484c4d5_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第十一条（节选）　对在煤炭、石油、天然气开发生态环境保护工作中做出显著成绩的单位和个人，按照国家和本省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_92a292533651_11 : Rule :=
  ⟨"对", "在煤炭、石油、天然气开发生态环境保护工作中做出显著成绩的", true, true, "，按照国家和本省有关规定给予", .both⟩
theorem rule_92a292533651_11 (e : Evidence) :
    review check_92a292533651_11 e = .both ↔ ready check_92a292533651_11 e :=
  ready_iff check_92a292533651_11 e
example : tests check_92a292533651_11 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第七条（节选）　鼓励推行科学管理方法和采用先进技术，提高特种设备安全性能，促进特种设备节能降耗，对取得显著成绩的单位和个人，给予奖励。
奖励适用对象核对
-/
def check_0d63188a0bfd_7 : Rule :=
  ⟨"鼓励推行科学管理方法和采用先进技术，提高特种设备安全性能，促进特种设备节能降耗，对", "取得显著成绩的", true, true, "，给予", .reward⟩
theorem rule_0d63188a0bfd_7 (e : Evidence) :
    review check_0d63188a0bfd_7 e = .reward ↔ ready check_0d63188a0bfd_7 e :=
  ready_iff check_0d63188a0bfd_7 e
example : tests check_0d63188a0bfd_7 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第十条（节选）　县级以上人民政府及其有关行政主管部门对在艾滋病防治工作中做出突出贡献的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_cd25b39cb4e5_10 : Rule :=
  ⟨"县级以上人民政府及其有关行政主管部门对", "在艾滋病防治工作中做出突出贡献的", true, true, "，给予", .both⟩
theorem rule_cd25b39cb4e5_10 (e : Evidence) :
    review check_cd25b39cb4e5_10 e = .both ↔ ready check_cd25b39cb4e5_10 e :=
  ready_iff check_cd25b39cb4e5_10 e
example : tests check_cd25b39cb4e5_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第九条（节选）　对在野生植物保护、科学研究、培育利用和宣传教育等方面成绩显著的单位和个人，按照国家和本省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_dfa9e110d150_9 : Rule :=
  ⟨"对", "在野生植物保护、科学研究、培育利用和宣传教育等方面成绩显著的", true, true, "，按照国家和本省有关规定给予", .both⟩
theorem rule_dfa9e110d150_9 (e : Evidence) :
    review check_dfa9e110d150_9 e = .both ↔ ready check_dfa9e110d150_9 e :=
  ready_iff check_dfa9e110d150_9 e
example : tests check_dfa9e110d150_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第十一条（节选）　县级以上人民政府对在防震减灾工作中做出突出贡献的单位和个人，应当给予表彰奖励。
表彰奖励适用对象核对
-/
def check_0e4ea36d8450_11 : Rule :=
  ⟨"县级以上人民政府对", "在防震减灾工作中做出突出贡献的", true, true, "，应当给予", .combined⟩
theorem rule_0e4ea36d8450_11 (e : Evidence) :
    review check_0e4ea36d8450_11 e = .combined ↔ ready check_0e4ea36d8450_11 e :=
  ready_iff check_0e4ea36d8450_11 e
example : tests check_0e4ea36d8450_11 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
