import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《山西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf068de39c1
原文节选
第六条（节选）　对在乡村振兴促进工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_49e682f66b74_6 : Rule :=
  ⟨"对", "在乡村振兴促进工作中做出显著成绩的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_49e682f66b74_6 (e : Evidence) :
    review check_49e682f66b74_6 e = .both ↔ ready check_49e682f66b74_6 e :=
  ready_iff check_49e682f66b74_6 e
example : tests check_49e682f66b74_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第九条（节选）　对五台山文化景观保护做出突出贡献的单位和个人，按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_92055c2e7f47_9 : Rule :=
  ⟨"对", "五台山文化景观保护做出突出贡献的", true, true, "，按照有关规定给予", .listed⟩
theorem rule_92055c2e7f47_9 (e : Evidence) :
    review check_92055c2e7f47_9 e = .listed ↔ ready check_92055c2e7f47_9 e :=
  ready_iff check_92055c2e7f47_9 e
example : tests check_92055c2e7f47_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文节选
第七条（节选）　对在人工影响天气工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_996a88de39fe_7 : Rule :=
  ⟨"对", "在人工影响天气工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_996a88de39fe_7 (e : Evidence) :
    review check_996a88de39fe_7 e = .listed ↔ ready check_996a88de39fe_7 e :=
  ready_iff check_996a88de39fe_7 e
example : tests check_996a88de39fe_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第八条（节选）　县级以上人民政府或者有关部门对在体育设施建设、管理等工作中做出突出贡献的单位和个人，应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_abbdf6758f1d_8 : Rule :=
  ⟨"县级以上人民政府或者有关部门对", "在体育设施建设、管理等工作中做出突出贡献的", true, true, "，应当给予", .listed⟩
theorem rule_abbdf6758f1d_8 (e : Evidence) :
    review check_abbdf6758f1d_8 e = .listed ↔ ready check_abbdf6758f1d_8 e :=
  ready_iff check_abbdf6758f1d_8 e
example : tests check_abbdf6758f1d_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第六条（节选）　县级以上人民政府对在科技成果转化中做出突出贡献的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_fdba6997c789_6 : Rule :=
  ⟨"县级以上人民政府对", "在科技成果转化中做出突出贡献的", true, true, "，应当给予", .both⟩
theorem rule_fdba6997c789_6 (e : Evidence) :
    review check_fdba6997c789_6 e = .both ↔ ready check_fdba6997c789_6 e :=
  ready_iff check_fdba6997c789_6 e
example : tests check_fdba6997c789_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第八条（节选）　省人民政府和雁门关农牧交错带内设区的市、县（市、区）人民政府应当对在相关工作中做出突出贡献的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_a060a236c9e1_8 : Rule :=
  ⟨"省人民政府和雁门关农牧交错带内设区的市、县（市、区）人民政府应当对", "在相关工作中做出突出贡献的", true, true, "给予", .both⟩
theorem rule_a060a236c9e1_8 (e : Evidence) :
    review check_a060a236c9e1_8 e = .both ↔ ready check_a060a236c9e1_8 e :=
  ready_iff check_a060a236c9e1_8 e
example : tests check_a060a236c9e1_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第十条（节选）　对在农产品质量安全工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_9d0126ff3feb_10 : Rule :=
  ⟨"对", "在农产品质量安全工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_9d0126ff3feb_10 (e : Evidence) :
    review check_9d0126ff3feb_10 e = .listed ↔ ready check_9d0126ff3feb_10 e :=
  ready_iff check_9d0126ff3feb_10 e
example : tests check_9d0126ff3feb_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdcaf685840ff
原文节选
第八条（节选）　县级以上人民政府对在地方病防治工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_cc6f32264b6f_8 : Rule :=
  ⟨"县级以上人民政府对", "在地方病防治工作中做出显著成绩的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_cc6f32264b6f_8 (e : Evidence) :
    review check_cc6f32264b6f_8 e = .both ↔ ready check_cc6f32264b6f_8 e :=
  ready_iff check_cc6f32264b6f_8 e
example : tests check_cc6f32264b6f_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第七条（节选）　对在城市供水和节约用水工作中作出显著成绩的单位和个人，由县级以上人民政府给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_30a492a1f802_7 : Rule :=
  ⟨"对", "在城市供水和节约用水工作中作出显著成绩的", true, true, "，由县级以上人民政府给予", .listed⟩
theorem rule_30a492a1f802_7 (e : Evidence) :
    review check_30a492a1f802_7 e = .listed ↔ ready check_30a492a1f802_7 e :=
  ready_iff check_30a492a1f802_7 e
example : tests check_30a492a1f802_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第九条（节选）　对在城市更新活动中做出显著成绩的单位和个人，按照国家和本省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_4f5332f62436_9 : Rule :=
  ⟨"对", "在城市更新活动中做出显著成绩的", true, true, "，按照国家和本省有关规定给予", .both⟩
theorem rule_4f5332f62436_9 (e : Evidence) :
    review check_4f5332f62436_9 e = .both ↔ ready check_4f5332f62436_9 e :=
  ready_iff check_4f5332f62436_9 e
example : tests check_4f5332f62436_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第八条（节选）　各级人民政府及有关部门、生产经营单位对在改善安全生产条件、推进安全文化建设、防止生产安全事故、参加抢险救援、安全生产科学技术研究和推广应用、安全生产监督管理等方面取得显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_d5ea0dcba52e_8 : Rule :=
  ⟨"各级人民政府及有关部门、生产经营单位对", "在改善安全生产条件、推进安全文化建设、防止生产安全事故、参加抢险救援、安全生产科学技术研究和推广应用、安全生产监督管理等方面取得显著成绩的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_d5ea0dcba52e_8 (e : Evidence) :
    review check_d5ea0dcba52e_8 e = .both ↔ ready check_d5ea0dcba52e_8 e :=
  ready_iff check_d5ea0dcba52e_8 e
example : tests check_d5ea0dcba52e_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第六条（节选）　对在农业技术推广工作中做出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_fee73ff7866d_6 : Rule :=
  ⟨"对", "在农业技术推广工作中做出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_fee73ff7866d_6 (e : Evidence) :
    review check_fee73ff7866d_6 e = .listed ↔ ready check_fee73ff7866d_6 e :=
  ready_iff check_fee73ff7866d_6 e
example : tests check_fee73ff7866d_6 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11
原文节选
第十四条（节选）　对在引进人才、资金或者先进适用技术等方面有突出贡献的归侨、侨眷，以及在维护归侨、侨眷合法权益工作中做出显著成绩的单位和个人，政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_17149e0ce26b_14 : Rule :=
  ⟨"对", "在引进人才、资金或者先进适用技术等方面有突出贡献的归侨、侨眷，以及在维护归侨、侨眷合法权益工作中做出显著成绩的", true, true, "，政府应当给予", .both⟩
theorem rule_17149e0ce26b_14 (e : Evidence) :
    review check_17149e0ce26b_14 e = .both ↔ ready check_17149e0ce26b_14 e :=
  ready_iff check_17149e0ce26b_14 e
example : tests check_17149e0ce26b_14 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第十一条（节选）　县级以上人民政府对在维护道路交通秩序、预防重特大交通事故等道路交通安全畅通的保障以及道路交通安全的科学研究与应用工作中做出突出贡献的单位和个人，应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_4729a5747ba5_11 : Rule :=
  ⟨"县级以上人民政府对", "在维护道路交通秩序、预防重特大交通事故等道路交通安全畅通的保障以及道路交通安全的科学研究与应用工作中做出突出贡献的", true, true, "，应当给予", .listed⟩
theorem rule_4729a5747ba5_11 (e : Evidence) :
    review check_4729a5747ba5_11 e = .listed ↔ ready check_4729a5747ba5_11 e :=
  ready_iff check_4729a5747ba5_11 e
example : tests check_4729a5747ba5_11 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省小杂粮保护促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347
原文节选
第八条（节选）　县级以上人民政府对在小杂粮保护促进工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_8ff6659734f8_8 : Rule :=
  ⟨"县级以上人民政府对", "在小杂粮保护促进工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_8ff6659734f8_8 (e : Evidence) :
    review check_8ff6659734f8_8 e = .both ↔ ready check_8ff6659734f8_8 e :=
  ready_iff check_8ff6659734f8_8 e
example : tests check_8ff6659734f8_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第九条（节选）　对在征兵工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_a825328a09d5_9 : Rule :=
  ⟨"对", "在征兵工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_a825328a09d5_9 (e : Evidence) :
    review check_a825328a09d5_9 e = .listed ↔ ready check_a825328a09d5_9 e :=
  ready_iff check_a825328a09d5_9 e
example : tests check_a825328a09d5_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第七条（节选）　各级人民政府对在技术市场工作中作出突出贡献的单位和个人应给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_6dd7ebcc7278_7 : Rule :=
  ⟨"各级人民政府对", "在技术市场工作中作出突出贡献的", true, true, "应给予", .listed⟩
theorem rule_6dd7ebcc7278_7 (e : Evidence) :
    review check_6dd7ebcc7278_7 e = .listed ↔ ready check_6dd7ebcc7278_7 e :=
  ready_iff check_6dd7ebcc7278_7 e
example : tests check_6dd7ebcc7278_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第十条（节选）　县级以上人民政府对在数字经济发展工作中作出突出贡献的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_a5742c337488_10 : Rule :=
  ⟨"县级以上人民政府对", "在数字经济发展工作中作出突出贡献的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_a5742c337488_10 (e : Evidence) :
    review check_a5742c337488_10 e = .both ↔ ready check_a5742c337488_10 e :=
  ready_iff check_a5742c337488_10 e
example : tests check_a5742c337488_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第九条（节选）　对在文物保护工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_b8ccdbd0218a_9 : Rule :=
  ⟨"对", "在文物保护工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_b8ccdbd0218a_9 (e : Evidence) :
    review check_b8ccdbd0218a_9 e = .listed ↔ ready check_b8ccdbd0218a_9 e :=
  ready_iff check_b8ccdbd0218a_9 e
example : tests check_b8ccdbd0218a_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第八条（节选）　县级以上人民政府对在旅游业发展中做出突出贡献的单位和个人，应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_d1eefdaebe9d_8 : Rule :=
  ⟨"县级以上人民政府对", "在旅游业发展中做出突出贡献的", true, true, "，应当给予", .listed⟩
theorem rule_d1eefdaebe9d_8 (e : Evidence) :
    review check_d1eefdaebe9d_8 e = .listed ↔ ready check_d1eefdaebe9d_8 e :=
  ready_iff check_d1eefdaebe9d_8 e
example : tests check_d1eefdaebe9d_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第二十六条（节选）　对管理和保护水工程，做出显著成绩的单位和个人，由水工程管理单位或主管部门给予表彰或奖励。
表彰或奖励适用对象核对
-/
def check_3de1d05ccfc0_26 : Rule :=
  ⟨"对", "管理和保护水工程，做出显著成绩的", true, true, "，由水工程管理单位或主管部门给予", .either⟩
theorem rule_3de1d05ccfc0_26 (e : Evidence) :
    review check_3de1d05ccfc0_26 e = .either ↔ ready check_3de1d05ccfc0_26 e :=
  ready_iff check_3de1d05ccfc0_26 e
example : tests check_3de1d05ccfc0_26 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文节选
第十八条（节选）　省人民政府和流域内设区的市、县（市、区）人民政府应当对在水资源管理和水环境保护工作中做出显著成绩的单位和个人给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_e47aae4d68ce_18 : Rule :=
  ⟨"省人民政府和流域内设区的市、县（市、区）人民政府应当对", "在水资源管理和水环境保护工作中做出显著成绩的", true, true, "给予", .listed⟩
theorem rule_e47aae4d68ce_18 (e : Evidence) :
    review check_e47aae4d68ce_18 e = .listed ↔ ready check_e47aae4d68ce_18 e :=
  ready_iff check_e47aae4d68ce_18 e
example : tests check_e47aae4d68ce_18 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第五条（节选）　省人民政府和汾河流域市、县（市、区）人民政府，应当对保护汾河流域水环境作出突出贡献的单位和个人，给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_65a5093646bd_5 : Rule :=
  ⟨"省人民政府和汾河流域市、县（市、区）人民政府，应当对", "保护汾河流域水环境作出突出贡献的", true, true, "，给予", .listed⟩
theorem rule_65a5093646bd_5 (e : Evidence) :
    review check_65a5093646bd_5 e = .listed ↔ ready check_65a5093646bd_5 e :=
  ready_iff check_65a5093646bd_5 e
example : tests check_65a5093646bd_5 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第十条（节选）　对在汾河流域生态修复与保护工作中做出突出贡献的单位和个人，县级以上人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_900383ee45fc_10 : Rule :=
  ⟨"对", "在汾河流域生态修复与保护工作中做出突出贡献的", true, true, "，县级以上人民政府应当给予", .both⟩
theorem rule_900383ee45fc_10 (e : Evidence) :
    review check_900383ee45fc_10 e = .both ↔ ready check_900383ee45fc_10 e :=
  ready_iff check_900383ee45fc_10 e
example : tests check_900383ee45fc_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第七条（节选）　对在泉域水资源保护工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_24e5e4512db4_7 : Rule :=
  ⟨"对", "在泉域水资源保护工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_24e5e4512db4_7 (e : Evidence) :
    review check_24e5e4512db4_7 e = .both ↔ ready check_24e5e4512db4_7 e :=
  ready_iff check_24e5e4512db4_7 e
example : tests check_24e5e4512db4_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文节选
第九条（节选）　对在湿地保护工作中做出突出贡献的单位和个人，按照国家和省有关规定予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_fc7b5e9e58a3_9 : Rule :=
  ⟨"对", "在湿地保护工作中做出突出贡献的", true, true, "，按照国家和省有关规定予以", .both⟩
theorem rule_fc7b5e9e58a3_9 (e : Evidence) :
    review check_fc7b5e9e58a3_9 e = .both ↔ ready check_fc7b5e9e58a3_9 e :=
  ready_iff check_fc7b5e9e58a3_9 e
example : tests check_fc7b5e9e58a3_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第七条（节选）　县级以上人民政府对在煤炭清洁高效利用中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_0606e41092f9_7 : Rule :=
  ⟨"县级以上人民政府对", "在煤炭清洁高效利用中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_0606e41092f9_7 (e : Evidence) :
    review check_0606e41092f9_7 e = .listed ↔ ready check_0606e41092f9_7 e :=
  ready_iff check_0606e41092f9_7 e
example : tests check_0606e41092f9_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第九条（节选）　对在生态环境保护工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_56943767deaf_9 : Rule :=
  ⟨"对", "在生态环境保护工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_56943767deaf_9 (e : Evidence) :
    review check_56943767deaf_9 e = .both ↔ ready check_56943767deaf_9 e :=
  ready_iff check_56943767deaf_9 e
example : tests check_56943767deaf_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第六条（节选）　县级以上人民政府按照有关规定，对在知识产权保护工作中做出突出贡献的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_89a4654f3225_6 : Rule :=
  ⟨"县级以上人民政府按照有关规定，对", "在知识产权保护工作中做出突出贡献的", true, true, "，给予", .both⟩
theorem rule_89a4654f3225_6 (e : Evidence) :
    review check_89a4654f3225_6 e = .both ↔ ready check_89a4654f3225_6 e :=
  ready_iff check_89a4654f3225_6 e
example : tests check_89a4654f3225_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第七条（节选）　对在粮食安全保障工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_1921ee1cca1e_7 : Rule :=
  ⟨"对", "在粮食安全保障工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_1921ee1cca1e_7 (e : Evidence) :
    review check_1921ee1cca1e_7 e = .both ↔ ready check_1921ee1cca1e_7 e :=
  ready_iff check_1921ee1cca1e_7 e
example : tests check_1921ee1cca1e_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第六条（节选）　对在红十字事业发展中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_ff18f64d3188_6 : Rule :=
  ⟨"对", "在红十字事业发展中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_ff18f64d3188_6 (e : Evidence) :
    review check_ff18f64d3188_6 e = .both ↔ ready check_ff18f64d3188_6 e :=
  ready_iff check_ff18f64d3188_6 e
example : tests check_ff18f64d3188_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第六条（节选）　县级以上人民政府对推动绿色建筑发展做出显著成绩的单位和个人，按照国家和本省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_604cbc00275b_6 : Rule :=
  ⟨"县级以上人民政府对", "推动绿色建筑发展做出显著成绩的", true, true, "，按照国家和本省有关规定给予", .both⟩
theorem rule_604cbc00275b_6 (e : Evidence) :
    review check_604cbc00275b_6 e = .both ↔ ready check_604cbc00275b_6 e :=
  ready_iff check_604cbc00275b_6 e
example : tests check_604cbc00275b_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第九条（节选）　对在节水工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_5aade6f0fe33_9 : Rule :=
  ⟨"对", "在节水工作中做出显著成绩的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_5aade6f0fe33_9 (e : Evidence) :
    review check_5aade6f0fe33_9 e = .listed ↔ ready check_5aade6f0fe33_9 e :=
  ready_iff check_5aade6f0fe33_9 e
example : tests check_5aade6f0fe33_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第十一条（节选）　对在通信设施建设与保护工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_c877cf91a0ca_11 : Rule :=
  ⟨"对", "在通信设施建设与保护工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_c877cf91a0ca_11 (e : Evidence) :
    review check_c877cf91a0ca_11 e = .listed ↔ ready check_c877cf91a0ca_11 e :=
  ready_iff check_c877cf91a0ca_11 e
example : tests check_c877cf91a0ca_11 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第八条（节选）　对保护和利用风景名胜资源作出显著成绩的单位和个人，人民政府应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_3b799e172a21_8 : Rule :=
  ⟨"对", "保护和利用风景名胜资源作出显著成绩的", true, true, "，人民政府应当给予", .listed⟩
theorem rule_3b799e172a21_8 (e : Evidence) :
    review check_3b799e172a21_8 e = .listed ↔ ready check_3b799e172a21_8 e :=
  ready_iff check_3b799e172a21_8 e
example : tests check_3b799e172a21_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第九条（节选）　县级以上人民政府按照有关规定，对在黄河流域生态保护和高质量发展工作中做出突出贡献的单位和个人，给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_e0ce3311300c_9 : Rule :=
  ⟨"县级以上人民政府按照有关规定，对", "在黄河流域生态保护和高质量发展工作中做出突出贡献的", true, true, "，给予", .either⟩
theorem rule_e0ce3311300c_9 (e : Evidence) :
    review check_e0ce3311300c_9 e = .either ↔ ready check_e0ce3311300c_9 e :=
  ready_iff check_e0ce3311300c_9 e
example : tests check_e0ce3311300c_9 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
