import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第八条（节选）　个体工商户和私营企业，可以依法建立个体劳动者协会和私营企业协会。
可选事项正反记录核对
-/
def check_2b3f3302ce0d_8 : Rule :=
  ⟨"个体工商户和私营企业，", .choice, "依法建立个体劳动者协会和私营企业协会"⟩
theorem rule_2b3f3302ce0d_8 (e : Evidence) :
    (review check_2b3f3302ce0d_8 e = present check_2b3f3302ce0d_8.mode ↔ eligible check_2b3f3302ce0d_8 e ∧
      e.confirms check_2b3f3302ce0d_8.conduct = .yes ∧ e.refutes check_2b3f3302ce0d_8.conduct = .no) ∧
    (review check_2b3f3302ce0d_8 e = absent check_2b3f3302ce0d_8.mode ↔ eligible check_2b3f3302ce0d_8 e ∧
      e.confirms check_2b3f3302ce0d_8.conduct = .no ∧ e.refutes check_2b3f3302ce0d_8.conduct = .yes) ∧
    (review check_2b3f3302ce0d_8 e = .conflict ↔ eligible check_2b3f3302ce0d_8 e ∧
      e.confirms check_2b3f3302ce0d_8.conduct = .yes ∧ e.refutes check_2b3f3302ce0d_8.conduct = .yes) :=
  outcomes check_2b3f3302ce0d_8 e
example : tests check_2b3f3302ce0d_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第九条（节选）　编制乡村规划应当以国民经济和社会发展规划、县域规划、农业区划为依据，与土地利用总体规划和基本农田保护、小流域治理、公路建设、环境保护、扶贫开发等专项规划相衔接，符合国家和省编制乡村规划的技术规范和标准。
应为事项正反记录核对
-/
def check_8cf4d2f42fa4_9 : Rule :=
  ⟨"编制乡村规划", .duty, "以国民经济和社会发展规划、县域规划、农业区划为依据，与土地利用总体规划和基本农田保护、小流域治理、公路建设、环境保护、扶贫开发等专项规划相衔接，符合国家和省编制乡村规划的技术规范和标准"⟩
theorem rule_8cf4d2f42fa4_9 (e : Evidence) :
    (review check_8cf4d2f42fa4_9 e = present check_8cf4d2f42fa4_9.mode ↔ eligible check_8cf4d2f42fa4_9 e ∧
      e.confirms check_8cf4d2f42fa4_9.conduct = .yes ∧ e.refutes check_8cf4d2f42fa4_9.conduct = .no) ∧
    (review check_8cf4d2f42fa4_9 e = absent check_8cf4d2f42fa4_9.mode ↔ eligible check_8cf4d2f42fa4_9 e ∧
      e.confirms check_8cf4d2f42fa4_9.conduct = .no ∧ e.refutes check_8cf4d2f42fa4_9.conduct = .yes) ∧
    (review check_8cf4d2f42fa4_9 e = .conflict ↔ eligible check_8cf4d2f42fa4_9 e ∧
      e.confirms check_8cf4d2f42fa4_9.conduct = .yes ∧ e.refutes check_8cf4d2f42fa4_9.conduct = .yes) :=
  outcomes check_8cf4d2f42fa4_9 e
example : tests check_8cf4d2f42fa4_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第三十六条（节选）　村庄规划编制和村民住宅设计人员应当实地考察，充分听取村民意见，结合当地的地域风貌和民俗文化，科学合理的编制村庄规划和设计村民住宅。
应为事项正反记录核对
-/
def check_8cf4d2f42fa4_36 : Rule :=
  ⟨"村庄规划编制和村民住宅设计人员", .duty, "实地考察，充分听取村民意见，结合当地的地域风貌和民俗文化，科学合理的编制村庄规划和设计村民住宅"⟩
theorem rule_8cf4d2f42fa4_36 (e : Evidence) :
    (review check_8cf4d2f42fa4_36 e = present check_8cf4d2f42fa4_36.mode ↔ eligible check_8cf4d2f42fa4_36 e ∧
      e.confirms check_8cf4d2f42fa4_36.conduct = .yes ∧ e.refutes check_8cf4d2f42fa4_36.conduct = .no) ∧
    (review check_8cf4d2f42fa4_36 e = absent check_8cf4d2f42fa4_36.mode ↔ eligible check_8cf4d2f42fa4_36 e ∧
      e.confirms check_8cf4d2f42fa4_36.conduct = .no ∧ e.refutes check_8cf4d2f42fa4_36.conduct = .yes) ∧
    (review check_8cf4d2f42fa4_36 e = .conflict ↔ eligible check_8cf4d2f42fa4_36 e ∧
      e.confirms check_8cf4d2f42fa4_36.conduct = .yes ∧ e.refutes check_8cf4d2f42fa4_36.conduct = .yes) :=
  outcomes check_8cf4d2f42fa4_36 e
example : tests check_8cf4d2f42fa4_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第二条（节选）　省人民代表大会常务委员会任免国家机关工作人员，应当坚持中国共产党的领导，坚持党管干部原则，充分发扬民主，严格依法任免。
应为事项正反记录核对
-/
def check_c57462ae784f_2 : Rule :=
  ⟨"省人民代表大会常务委员会任免国家机关工作人员，", .duty, "坚持中国共产党的领导，坚持党管干部原则，充分发扬民主，严格依法任免"⟩
theorem rule_c57462ae784f_2 (e : Evidence) :
    (review check_c57462ae784f_2 e = present check_c57462ae784f_2.mode ↔ eligible check_c57462ae784f_2 e ∧
      e.confirms check_c57462ae784f_2.conduct = .yes ∧ e.refutes check_c57462ae784f_2.conduct = .no) ∧
    (review check_c57462ae784f_2 e = absent check_c57462ae784f_2.mode ↔ eligible check_c57462ae784f_2 e ∧
      e.confirms check_c57462ae784f_2.conduct = .no ∧ e.refutes check_c57462ae784f_2.conduct = .yes) ∧
    (review check_c57462ae784f_2 e = .conflict ↔ eligible check_c57462ae784f_2 e ∧
      e.confirms check_c57462ae784f_2.conduct = .yes ∧ e.refutes check_c57462ae784f_2.conduct = .yes) :=
  outcomes check_c57462ae784f_2 e
example : tests check_c57462ae784f_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第四十三条（节选）　各代表团审议议案和有关报告的时候，有关部门应当派负责人员到会，听取意见，回答询问。
应为事项正反记录核对
-/
def check_39dd36ea59f5_43 : Rule :=
  ⟨"各代表团审议议案和有关报告的时候，有关部门", .duty, "派负责人员到会，听取意见，回答询问"⟩
theorem rule_39dd36ea59f5_43 (e : Evidence) :
    (review check_39dd36ea59f5_43 e = present check_39dd36ea59f5_43.mode ↔ eligible check_39dd36ea59f5_43 e ∧
      e.confirms check_39dd36ea59f5_43.conduct = .yes ∧ e.refutes check_39dd36ea59f5_43.conduct = .no) ∧
    (review check_39dd36ea59f5_43 e = absent check_39dd36ea59f5_43.mode ↔ eligible check_39dd36ea59f5_43 e ∧
      e.confirms check_39dd36ea59f5_43.conduct = .no ∧ e.refutes check_39dd36ea59f5_43.conduct = .yes) ∧
    (review check_39dd36ea59f5_43 e = .conflict ↔ eligible check_39dd36ea59f5_43 e ∧
      e.confirms check_39dd36ea59f5_43.conduct = .yes ∧ e.refutes check_39dd36ea59f5_43.conduct = .yes) :=
  outcomes check_39dd36ea59f5_43 e
example : tests check_39dd36ea59f5_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第四十九条（节选）　设立区域性、行业性、专业性的人民调解委员会应当制定章程，并向所在地县级以上司法行政部门备案。
应为事项正反记录核对
-/
def check_5f75d21c9deb_49 : Rule :=
  ⟨"设立区域性、行业性、专业性的人民调解委员会", .duty, "制定章程，并向所在地县级以上司法行政部门备案"⟩
theorem rule_5f75d21c9deb_49 (e : Evidence) :
    (review check_5f75d21c9deb_49 e = present check_5f75d21c9deb_49.mode ↔ eligible check_5f75d21c9deb_49 e ∧
      e.confirms check_5f75d21c9deb_49.conduct = .yes ∧ e.refutes check_5f75d21c9deb_49.conduct = .no) ∧
    (review check_5f75d21c9deb_49 e = absent check_5f75d21c9deb_49.mode ↔ eligible check_5f75d21c9deb_49 e ∧
      e.confirms check_5f75d21c9deb_49.conduct = .no ∧ e.refutes check_5f75d21c9deb_49.conduct = .yes) ∧
    (review check_5f75d21c9deb_49 e = .conflict ↔ eligible check_5f75d21c9deb_49 e ∧
      e.confirms check_5f75d21c9deb_49.conduct = .yes ∧ e.refutes check_5f75d21c9deb_49.conduct = .yes) :=
  outcomes check_5f75d21c9deb_49 e
example : tests check_5f75d21c9deb_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第二十一条（节选）　劳动者在工作时间内履行法定职责参加社会活动,用人单位应当按正常出勤支付工资。
应为事项正反记录核对
-/
def check_0abbfd823baa_21 : Rule :=
  ⟨"劳动者在工作时间内履行法定职责参加社会活动,用人单位", .duty, "按正常出勤支付工资"⟩
theorem rule_0abbfd823baa_21 (e : Evidence) :
    (review check_0abbfd823baa_21 e = present check_0abbfd823baa_21.mode ↔ eligible check_0abbfd823baa_21 e ∧
      e.confirms check_0abbfd823baa_21.conduct = .yes ∧ e.refutes check_0abbfd823baa_21.conduct = .no) ∧
    (review check_0abbfd823baa_21 e = absent check_0abbfd823baa_21.mode ↔ eligible check_0abbfd823baa_21 e ∧
      e.confirms check_0abbfd823baa_21.conduct = .no ∧ e.refutes check_0abbfd823baa_21.conduct = .yes) ∧
    (review check_0abbfd823baa_21 e = .conflict ↔ eligible check_0abbfd823baa_21 e ∧
      e.confirms check_0abbfd823baa_21.conduct = .yes ∧ e.refutes check_0abbfd823baa_21.conduct = .yes) :=
  outcomes check_0abbfd823baa_21 e
example : tests check_0abbfd823baa_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第三十二条（节选）　下一轮协商应当在合同期满前六十日内进行。
应为事项正反记录核对
-/
def check_99a20e2e8c05_32 : Rule :=
  ⟨"下一轮协商", .duty, "在合同期满前六十日内进行"⟩
theorem rule_99a20e2e8c05_32 (e : Evidence) :
    (review check_99a20e2e8c05_32 e = present check_99a20e2e8c05_32.mode ↔ eligible check_99a20e2e8c05_32 e ∧
      e.confirms check_99a20e2e8c05_32.conduct = .yes ∧ e.refutes check_99a20e2e8c05_32.conduct = .no) ∧
    (review check_99a20e2e8c05_32 e = absent check_99a20e2e8c05_32.mode ↔ eligible check_99a20e2e8c05_32 e ∧
      e.confirms check_99a20e2e8c05_32.conduct = .no ∧ e.refutes check_99a20e2e8c05_32.conduct = .yes) ∧
    (review check_99a20e2e8c05_32 e = .conflict ↔ eligible check_99a20e2e8c05_32 e ∧
      e.confirms check_99a20e2e8c05_32.conduct = .yes ∧ e.refutes check_99a20e2e8c05_32.conduct = .yes) :=
  outcomes check_99a20e2e8c05_32 e
example : tests check_99a20e2e8c05_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第三十八条（节选）　省、设区的市人民政府应当推动政务服务移动端、自助端的标准化、规范化建设，整合集成各部门现有移动端，充分利用金融机构等第三方网点自助端服务资源，实现政务服务事项便捷便民办理。
应为事项正反记录核对
-/
def check_7d5f79c19065_38 : Rule :=
  ⟨"省、设区的市人民政府", .duty, "推动政务服务移动端、自助端的标准化、规范化建设，整合集成各部门现有移动端，充分利用金融机构等第三方网点自助端服务资源，实现政务服务事项便捷便民办理"⟩
theorem rule_7d5f79c19065_38 (e : Evidence) :
    (review check_7d5f79c19065_38 e = present check_7d5f79c19065_38.mode ↔ eligible check_7d5f79c19065_38 e ∧
      e.confirms check_7d5f79c19065_38.conduct = .yes ∧ e.refutes check_7d5f79c19065_38.conduct = .no) ∧
    (review check_7d5f79c19065_38 e = absent check_7d5f79c19065_38.mode ↔ eligible check_7d5f79c19065_38 e ∧
      e.confirms check_7d5f79c19065_38.conduct = .no ∧ e.refutes check_7d5f79c19065_38.conduct = .yes) ∧
    (review check_7d5f79c19065_38 e = .conflict ↔ eligible check_7d5f79c19065_38 e ∧
      e.confirms check_7d5f79c19065_38.conduct = .yes ∧ e.refutes check_7d5f79c19065_38.conduct = .yes) :=
  outcomes check_7d5f79c19065_38 e
example : tests check_7d5f79c19065_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第四十九条（节选）　有关行政主管部门应当制定并公布相关工程建设项目的分级分类标准，会同同级发展和改革、自然资源等部门实行差异化审批、监督和管理。
应为事项正反记录核对
-/
def check_7d5f79c19065_49 : Rule :=
  ⟨"有关行政主管部门", .duty, "制定并公布相关工程建设项目的分级分类标准，会同同级发展和改革、自然资源等部门实行差异化审批、监督和管理"⟩
theorem rule_7d5f79c19065_49 (e : Evidence) :
    (review check_7d5f79c19065_49 e = present check_7d5f79c19065_49.mode ↔ eligible check_7d5f79c19065_49 e ∧
      e.confirms check_7d5f79c19065_49.conduct = .yes ∧ e.refutes check_7d5f79c19065_49.conduct = .no) ∧
    (review check_7d5f79c19065_49 e = absent check_7d5f79c19065_49.mode ↔ eligible check_7d5f79c19065_49 e ∧
      e.confirms check_7d5f79c19065_49.conduct = .no ∧ e.refutes check_7d5f79c19065_49.conduct = .yes) ∧
    (review check_7d5f79c19065_49 e = .conflict ↔ eligible check_7d5f79c19065_49 e ∧
      e.confirms check_7d5f79c19065_49.conduct = .yes ∧ e.refutes check_7d5f79c19065_49.conduct = .yes) :=
  outcomes check_7d5f79c19065_49 e
example : tests check_7d5f79c19065_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第十条（节选）　受让方是职务科技成果完成人或者其利害关系人的，应当予以注明。
应为事项正反记录核对
-/
def check_5ca6a00e416d_10 : Rule :=
  ⟨"受让方是职务科技成果完成人或者其利害关系人的，", .duty, "予以注明"⟩
theorem rule_5ca6a00e416d_10 (e : Evidence) :
    (review check_5ca6a00e416d_10 e = present check_5ca6a00e416d_10.mode ↔ eligible check_5ca6a00e416d_10 e ∧
      e.confirms check_5ca6a00e416d_10.conduct = .yes ∧ e.refutes check_5ca6a00e416d_10.conduct = .no) ∧
    (review check_5ca6a00e416d_10 e = absent check_5ca6a00e416d_10.mode ↔ eligible check_5ca6a00e416d_10 e ∧
      e.confirms check_5ca6a00e416d_10.conduct = .no ∧ e.refutes check_5ca6a00e416d_10.conduct = .yes) ∧
    (review check_5ca6a00e416d_10 e = .conflict ↔ eligible check_5ca6a00e416d_10 e ∧
      e.confirms check_5ca6a00e416d_10.conduct = .yes ∧ e.refutes check_5ca6a00e416d_10.conduct = .yes) :=
  outcomes check_5ca6a00e416d_10 e
example : tests check_5ca6a00e416d_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第十二条（节选）　〔提供责任〕有关机关和组织应当按照省公共信用信息工作主管部门制定的公共信用信息技术规范，及时准确地提供公共信用信息，并保证实时或者至少每月更新一次，实现公共信用信息共享。
应为事项正反记录核对
-/
def check_dc5012fa6e24_12 : Rule :=
  ⟨"〔提供责任〕有关机关和组织", .duty, "按照省公共信用信息工作主管部门制定的公共信用信息技术规范，及时准确地提供公共信用信息，并保证实时或者至少每月更新一次，实现公共信用信息共享"⟩
theorem rule_dc5012fa6e24_12 (e : Evidence) :
    (review check_dc5012fa6e24_12 e = present check_dc5012fa6e24_12.mode ↔ eligible check_dc5012fa6e24_12 e ∧
      e.confirms check_dc5012fa6e24_12.conduct = .yes ∧ e.refutes check_dc5012fa6e24_12.conduct = .no) ∧
    (review check_dc5012fa6e24_12 e = absent check_dc5012fa6e24_12.mode ↔ eligible check_dc5012fa6e24_12 e ∧
      e.confirms check_dc5012fa6e24_12.conduct = .no ∧ e.refutes check_dc5012fa6e24_12.conduct = .yes) ∧
    (review check_dc5012fa6e24_12 e = .conflict ↔ eligible check_dc5012fa6e24_12 e ∧
      e.confirms check_dc5012fa6e24_12.conduct = .yes ∧ e.refutes check_dc5012fa6e24_12.conduct = .yes) :=
  outcomes check_dc5012fa6e24_12 e
example : tests check_dc5012fa6e24_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第十一条（节选）　县级以上人民政府对在公共文化服务中作出突出贡献的公民、法人和其他组织，应当给予表彰或者奖励。
应为事项正反记录核对
-/
def check_4856bd18d1e6_11 : Rule :=
  ⟨"县级以上人民政府对在公共文化服务中作出突出贡献的公民、法人和其他组织，", .duty, "给予表彰或者奖励"⟩
theorem rule_4856bd18d1e6_11 (e : Evidence) :
    (review check_4856bd18d1e6_11 e = present check_4856bd18d1e6_11.mode ↔ eligible check_4856bd18d1e6_11 e ∧
      e.confirms check_4856bd18d1e6_11.conduct = .yes ∧ e.refutes check_4856bd18d1e6_11.conduct = .no) ∧
    (review check_4856bd18d1e6_11 e = absent check_4856bd18d1e6_11.mode ↔ eligible check_4856bd18d1e6_11 e ∧
      e.confirms check_4856bd18d1e6_11.conduct = .no ∧ e.refutes check_4856bd18d1e6_11.conduct = .yes) ∧
    (review check_4856bd18d1e6_11 e = .conflict ↔ eligible check_4856bd18d1e6_11 e ∧
      e.confirms check_4856bd18d1e6_11.conduct = .yes ∧ e.refutes check_4856bd18d1e6_11.conduct = .yes) :=
  outcomes check_4856bd18d1e6_11 e
example : tests check_4856bd18d1e6_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第九条（节选）　本省公路规划应当符合国家公路总体规划要求，遵循国土空间总体规划要求，按照合理布局、节约资源、保护生态环境、适度超前的原则，并与其他交通运输发展规划相协调。
应为事项正反记录核对
-/
def check_d932bb9df816_9 : Rule :=
  ⟨"本省公路规划", .duty, "符合国家公路总体规划要求，遵循国土空间总体规划要求，按照合理布局、节约资源、保护生态环境、适度超前的原则，并与其他交通运输发展规划相协调"⟩
theorem rule_d932bb9df816_9 (e : Evidence) :
    (review check_d932bb9df816_9 e = present check_d932bb9df816_9.mode ↔ eligible check_d932bb9df816_9 e ∧
      e.confirms check_d932bb9df816_9.conduct = .yes ∧ e.refutes check_d932bb9df816_9.conduct = .no) ∧
    (review check_d932bb9df816_9 e = absent check_d932bb9df816_9.mode ↔ eligible check_d932bb9df816_9 e ∧
      e.confirms check_d932bb9df816_9.conduct = .no ∧ e.refutes check_d932bb9df816_9.conduct = .yes) ∧
    (review check_d932bb9df816_9 e = .conflict ↔ eligible check_d932bb9df816_9 e ∧
      e.confirms check_d932bb9df816_9.conduct = .yes ∧ e.refutes check_d932bb9df816_9.conduct = .yes) :=
  outcomes check_d932bb9df816_9 e
example : tests check_d932bb9df816_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第十条（节选）　公路、公路用地、公路附属设施属于公路路产，受法律保护，任何单位和个人不得破坏、损坏或者非法占用。
禁止事项正反记录核对
-/
def check_ac112346eb59_10 : Rule :=
  ⟨"公路、公路用地、公路附属设施属于公路路产，受法律保护，任何单位和个人", .ban, "破坏、损坏或者非法占用"⟩
theorem rule_ac112346eb59_10 (e : Evidence) :
    (review check_ac112346eb59_10 e = present check_ac112346eb59_10.mode ↔ eligible check_ac112346eb59_10 e ∧
      e.confirms check_ac112346eb59_10.conduct = .yes ∧ e.refutes check_ac112346eb59_10.conduct = .no) ∧
    (review check_ac112346eb59_10 e = absent check_ac112346eb59_10.mode ↔ eligible check_ac112346eb59_10 e ∧
      e.confirms check_ac112346eb59_10.conduct = .no ∧ e.refutes check_ac112346eb59_10.conduct = .yes) ∧
    (review check_ac112346eb59_10 e = .conflict ↔ eligible check_ac112346eb59_10 e ∧
      e.confirms check_ac112346eb59_10.conduct = .yes ∧ e.refutes check_ac112346eb59_10.conduct = .yes) :=
  outcomes check_ac112346eb59_10 e
example : tests check_ac112346eb59_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第二十四条（节选）　渭南市人民政府、华阴市人民政府和有关乡镇人民政府，以及华山风景名胜区管理机构，应当扶持和帮助华山风景名胜区及其外围保护地带内的农村集体经济组织和农户，利用自然资源优势发展生态农业、生态林业和旅游服务业，改善生态环境，保护风景名胜资源。
应为事项正反记录核对
-/
def check_c4b4f35d218b_24 : Rule :=
  ⟨"渭南市人民政府、华阴市人民政府和有关乡镇人民政府，以及华山风景名胜区管理机构，", .duty, "扶持和帮助华山风景名胜区及其外围保护地带内的农村集体经济组织和农户，利用自然资源优势发展生态农业、生态林业和旅游服务业，改善生态环境，保护风景名胜资源"⟩
theorem rule_c4b4f35d218b_24 (e : Evidence) :
    (review check_c4b4f35d218b_24 e = present check_c4b4f35d218b_24.mode ↔ eligible check_c4b4f35d218b_24 e ∧
      e.confirms check_c4b4f35d218b_24.conduct = .yes ∧ e.refutes check_c4b4f35d218b_24.conduct = .no) ∧
    (review check_c4b4f35d218b_24 e = absent check_c4b4f35d218b_24.mode ↔ eligible check_c4b4f35d218b_24 e ∧
      e.confirms check_c4b4f35d218b_24.conduct = .no ∧ e.refutes check_c4b4f35d218b_24.conduct = .yes) ∧
    (review check_c4b4f35d218b_24 e = .conflict ↔ eligible check_c4b4f35d218b_24 e ∧
      e.confirms check_c4b4f35d218b_24.conduct = .yes ∧ e.refutes check_c4b4f35d218b_24.conduct = .yes) :=
  outcomes check_c4b4f35d218b_24 e
example : tests check_c4b4f35d218b_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第二十五条（节选）　历史文化名城名镇名村保护主管部门应当将保护责任告知保护责任人。
应为事项正反记录核对
-/
def check_d3e0ed22b841_25 : Rule :=
  ⟨"历史文化名城名镇名村保护主管部门", .duty, "将保护责任告知保护责任人"⟩
theorem rule_d3e0ed22b841_25 (e : Evidence) :
    (review check_d3e0ed22b841_25 e = present check_d3e0ed22b841_25.mode ↔ eligible check_d3e0ed22b841_25 e ∧
      e.confirms check_d3e0ed22b841_25.conduct = .yes ∧ e.refutes check_d3e0ed22b841_25.conduct = .no) ∧
    (review check_d3e0ed22b841_25 e = absent check_d3e0ed22b841_25.mode ↔ eligible check_d3e0ed22b841_25 e ∧
      e.confirms check_d3e0ed22b841_25.conduct = .no ∧ e.refutes check_d3e0ed22b841_25.conduct = .yes) ∧
    (review check_d3e0ed22b841_25 e = .conflict ↔ eligible check_d3e0ed22b841_25 e ∧
      e.confirms check_d3e0ed22b841_25.conduct = .yes ∧ e.refutes check_d3e0ed22b841_25.conduct = .yes) :=
  outcomes check_d3e0ed22b841_25 e
example : tests check_d3e0ed22b841_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第二十条（节选）　古树名木保护范围内已有的建筑物、构筑物、管线等，不符合古树名木保护要求的，县级人民政府应当有计划地组织治理。
应为事项正反记录核对
-/
def check_b81869629ec6_20 : Rule :=
  ⟨"古树名木保护范围内已有的建筑物、构筑物、管线等，不符合古树名木保护要求的，县级人民政府", .duty, "有计划地组织治理"⟩
theorem rule_b81869629ec6_20 (e : Evidence) :
    (review check_b81869629ec6_20 e = present check_b81869629ec6_20.mode ↔ eligible check_b81869629ec6_20 e ∧
      e.confirms check_b81869629ec6_20.conduct = .yes ∧ e.refutes check_b81869629ec6_20.conduct = .no) ∧
    (review check_b81869629ec6_20 e = absent check_b81869629ec6_20.mode ↔ eligible check_b81869629ec6_20 e ∧
      e.confirms check_b81869629ec6_20.conduct = .no ∧ e.refutes check_b81869629ec6_20.conduct = .yes) ∧
    (review check_b81869629ec6_20 e = .conflict ↔ eligible check_b81869629ec6_20 e ∧
      e.confirms check_b81869629ec6_20.conduct = .yes ∧ e.refutes check_b81869629ec6_20.conduct = .yes) :=
  outcomes check_b81869629ec6_20 e
example : tests check_b81869629ec6_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第三条（节选）　备案审查工作应当通过多种方式践行全过程人民民主，保障人民群众对备案审查工作的知情权、参与权、表达权、监督权。
应为事项正反记录核对
-/
def check_94ecc577ad9b_3 : Rule :=
  ⟨"备案审查工作", .duty, "通过多种方式践行全过程人民民主，保障人民群众对备案审查工作的知情权、参与权、表达权、监督权"⟩
theorem rule_94ecc577ad9b_3 (e : Evidence) :
    (review check_94ecc577ad9b_3 e = present check_94ecc577ad9b_3.mode ↔ eligible check_94ecc577ad9b_3 e ∧
      e.confirms check_94ecc577ad9b_3.conduct = .yes ∧ e.refutes check_94ecc577ad9b_3.conduct = .no) ∧
    (review check_94ecc577ad9b_3 e = absent check_94ecc577ad9b_3.mode ↔ eligible check_94ecc577ad9b_3 e ∧
      e.confirms check_94ecc577ad9b_3.conduct = .no ∧ e.refutes check_94ecc577ad9b_3.conduct = .yes) ∧
    (review check_94ecc577ad9b_3 e = .conflict ↔ eligible check_94ecc577ad9b_3 e ∧
      e.confirms check_94ecc577ad9b_3.conduct = .yes ∧ e.refutes check_94ecc577ad9b_3.conduct = .yes) :=
  outcomes check_94ecc577ad9b_3 e
example : tests check_94ecc577ad9b_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第二十二条（节选）　建设地下水取水工程的，取水单位或者个人应当向有管辖权的县级以上水行政主管部门提出取水申请，附具地下水取水工程建设方案，并按照取水许可批准文件的要求，自行或者委托具有相应专业技术能力的单位进行施工。
应为事项正反记录核对
-/
def check_5cbe3c1717c0_22 : Rule :=
  ⟨"建设地下水取水工程的，取水单位或者个人", .duty, "向有管辖权的县级以上水行政主管部门提出取水申请，附具地下水取水工程建设方案，并按照取水许可批准文件的要求，自行或者委托具有相应专业技术能力的单位进行施工"⟩
theorem rule_5cbe3c1717c0_22 (e : Evidence) :
    (review check_5cbe3c1717c0_22 e = present check_5cbe3c1717c0_22.mode ↔ eligible check_5cbe3c1717c0_22 e ∧
      e.confirms check_5cbe3c1717c0_22.conduct = .yes ∧ e.refutes check_5cbe3c1717c0_22.conduct = .no) ∧
    (review check_5cbe3c1717c0_22 e = absent check_5cbe3c1717c0_22.mode ↔ eligible check_5cbe3c1717c0_22 e ∧
      e.confirms check_5cbe3c1717c0_22.conduct = .no ∧ e.refutes check_5cbe3c1717c0_22.conduct = .yes) ∧
    (review check_5cbe3c1717c0_22 e = .conflict ↔ eligible check_5cbe3c1717c0_22 e ∧
      e.confirms check_5cbe3c1717c0_22.conduct = .yes ∧ e.refutes check_5cbe3c1717c0_22.conduct = .yes) :=
  outcomes check_5cbe3c1717c0_22 e
example : tests check_5cbe3c1717c0_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第三十六条（节选）　提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_83bf6fcfef56_36 : Rule :=
  ⟨"提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会", .choice, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_83bf6fcfef56_36 (e : Evidence) :
    (review check_83bf6fcfef56_36 e = present check_83bf6fcfef56_36.mode ↔ eligible check_83bf6fcfef56_36 e ∧
      e.confirms check_83bf6fcfef56_36.conduct = .yes ∧ e.refutes check_83bf6fcfef56_36.conduct = .no) ∧
    (review check_83bf6fcfef56_36 e = absent check_83bf6fcfef56_36.mode ↔ eligible check_83bf6fcfef56_36 e ∧
      e.confirms check_83bf6fcfef56_36.conduct = .no ∧ e.refutes check_83bf6fcfef56_36.conduct = .yes) ∧
    (review check_83bf6fcfef56_36 e = .conflict ↔ eligible check_83bf6fcfef56_36 e ∧
      e.confirms check_83bf6fcfef56_36.conduct = .yes ∧ e.refutes check_83bf6fcfef56_36.conduct = .yes) :=
  outcomes check_83bf6fcfef56_36 e
example : tests check_83bf6fcfef56_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第七条（节选）　城市公共空间为社会公众服务，满足社会交往和公共活动的需要，单位和个人不得侵占、损毁、破坏。
禁止事项正反记录核对
-/
def check_36bb073df22f_7 : Rule :=
  ⟨"城市公共空间为社会公众服务，满足社会交往和公共活动的需要，单位和个人", .ban, "侵占、损毁、破坏"⟩
theorem rule_36bb073df22f_7 (e : Evidence) :
    (review check_36bb073df22f_7 e = present check_36bb073df22f_7.mode ↔ eligible check_36bb073df22f_7 e ∧
      e.confirms check_36bb073df22f_7.conduct = .yes ∧ e.refutes check_36bb073df22f_7.conduct = .no) ∧
    (review check_36bb073df22f_7 e = absent check_36bb073df22f_7.mode ↔ eligible check_36bb073df22f_7 e ∧
      e.confirms check_36bb073df22f_7.conduct = .no ∧ e.refutes check_36bb073df22f_7.conduct = .yes) ∧
    (review check_36bb073df22f_7 e = .conflict ↔ eligible check_36bb073df22f_7 e ∧
      e.confirms check_36bb073df22f_7.conduct = .yes ∧ e.refutes check_36bb073df22f_7.conduct = .yes) :=
  outcomes check_36bb073df22f_7 e
example : tests check_36bb073df22f_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第十三条（节选）　城市滨水区域应当结合城市的功能布局、交通组织、防汛等统一进行规划和建设，保护滨水区的自然生态环境，塑造特色城市空间。
应为事项正反记录核对
-/
def check_36bb073df22f_13 : Rule :=
  ⟨"城市滨水区域", .duty, "结合城市的功能布局、交通组织、防汛等统一进行规划和建设，保护滨水区的自然生态环境，塑造特色城市空间"⟩
theorem rule_36bb073df22f_13 (e : Evidence) :
    (review check_36bb073df22f_13 e = present check_36bb073df22f_13.mode ↔ eligible check_36bb073df22f_13 e ∧
      e.confirms check_36bb073df22f_13.conduct = .yes ∧ e.refutes check_36bb073df22f_13.conduct = .no) ∧
    (review check_36bb073df22f_13 e = absent check_36bb073df22f_13.mode ↔ eligible check_36bb073df22f_13 e ∧
      e.confirms check_36bb073df22f_13.conduct = .no ∧ e.refutes check_36bb073df22f_13.conduct = .yes) ∧
    (review check_36bb073df22f_13 e = .conflict ↔ eligible check_36bb073df22f_13 e ∧
      e.confirms check_36bb073df22f_13.conduct = .yes ∧ e.refutes check_36bb073df22f_13.conduct = .yes) :=
  outcomes check_36bb073df22f_13 e
example : tests check_36bb073df22f_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第十八条（节选）　临时集贸市场和便民摊点的设置区域应当根据城市建设和发展情况及时予以调整。
应为事项正反记录核对
-/
def check_36bb073df22f_18 : Rule :=
  ⟨"临时集贸市场和便民摊点的设置区域", .duty, "根据城市建设和发展情况及时予以调整"⟩
theorem rule_36bb073df22f_18 (e : Evidence) :
    (review check_36bb073df22f_18 e = present check_36bb073df22f_18.mode ↔ eligible check_36bb073df22f_18 e ∧
      e.confirms check_36bb073df22f_18.conduct = .yes ∧ e.refutes check_36bb073df22f_18.conduct = .no) ∧
    (review check_36bb073df22f_18 e = absent check_36bb073df22f_18.mode ↔ eligible check_36bb073df22f_18 e ∧
      e.confirms check_36bb073df22f_18.conduct = .no ∧ e.refutes check_36bb073df22f_18.conduct = .yes) ∧
    (review check_36bb073df22f_18 e = .conflict ↔ eligible check_36bb073df22f_18 e ∧
      e.confirms check_36bb073df22f_18.conduct = .yes ∧ e.refutes check_36bb073df22f_18.conduct = .yes) :=
  outcomes check_36bb073df22f_18 e
example : tests check_36bb073df22f_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第五十三条（节选）　对破坏天然林资源的违法行为，检察机关、法律规定的其他机关和符合条件的社会组织，可以依法提起环境公益诉讼。
可选事项正反记录核对
-/
def check_06f6b2a2872b_53 : Rule :=
  ⟨"对破坏天然林资源的违法行为，检察机关、法律规定的其他机关和符合条件的社会组织，", .choice, "依法提起环境公益诉讼"⟩
theorem rule_06f6b2a2872b_53 (e : Evidence) :
    (review check_06f6b2a2872b_53 e = present check_06f6b2a2872b_53.mode ↔ eligible check_06f6b2a2872b_53 e ∧
      e.confirms check_06f6b2a2872b_53.conduct = .yes ∧ e.refutes check_06f6b2a2872b_53.conduct = .no) ∧
    (review check_06f6b2a2872b_53 e = absent check_06f6b2a2872b_53.mode ↔ eligible check_06f6b2a2872b_53 e ∧
      e.confirms check_06f6b2a2872b_53.conduct = .no ∧ e.refutes check_06f6b2a2872b_53.conduct = .yes) ∧
    (review check_06f6b2a2872b_53 e = .conflict ↔ eligible check_06f6b2a2872b_53 e ∧
      e.confirms check_06f6b2a2872b_53.conduct = .yes ∧ e.refutes check_06f6b2a2872b_53.conduct = .yes) :=
  outcomes check_06f6b2a2872b_53 e
example : tests check_06f6b2a2872b_53 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第六条（节选）　各级农业技术推广机构的岗位设置应当以专业技术岗位为主。
应为事项正反记录核对
-/
def check_62363bf19671_6 : Rule :=
  ⟨"各级农业技术推广机构的岗位设置", .duty, "以专业技术岗位为主"⟩
theorem rule_62363bf19671_6 (e : Evidence) :
    (review check_62363bf19671_6 e = present check_62363bf19671_6.mode ↔ eligible check_62363bf19671_6 e ∧
      e.confirms check_62363bf19671_6.conduct = .yes ∧ e.refutes check_62363bf19671_6.conduct = .no) ∧
    (review check_62363bf19671_6 e = absent check_62363bf19671_6.mode ↔ eligible check_62363bf19671_6 e ∧
      e.confirms check_62363bf19671_6.conduct = .no ∧ e.refutes check_62363bf19671_6.conduct = .yes) ∧
    (review check_62363bf19671_6 e = .conflict ↔ eligible check_62363bf19671_6 e ∧
      e.confirms check_62363bf19671_6.conduct = .yes ∧ e.refutes check_62363bf19671_6.conduct = .yes) :=
  outcomes check_62363bf19671_6 e
example : tests check_62363bf19671_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第九条（节选）　农业科研单位和农业院校应当从农业生产的实际需要出发，把农业生产中需要解决的技术问题列为研究课题，进行农业技术开发和宣传培训，加快先进技术在农业生产中的普及应用。
应为事项正反记录核对
-/
def check_62363bf19671_9 : Rule :=
  ⟨"农业科研单位和农业院校", .duty, "从农业生产的实际需要出发，把农业生产中需要解决的技术问题列为研究课题，进行农业技术开发和宣传培训，加快先进技术在农业生产中的普及应用"⟩
theorem rule_62363bf19671_9 (e : Evidence) :
    (review check_62363bf19671_9 e = present check_62363bf19671_9.mode ↔ eligible check_62363bf19671_9 e ∧
      e.confirms check_62363bf19671_9.conduct = .yes ∧ e.refutes check_62363bf19671_9.conduct = .no) ∧
    (review check_62363bf19671_9 e = absent check_62363bf19671_9.mode ↔ eligible check_62363bf19671_9 e ∧
      e.confirms check_62363bf19671_9.conduct = .no ∧ e.refutes check_62363bf19671_9.conduct = .yes) ∧
    (review check_62363bf19671_9 e = .conflict ↔ eligible check_62363bf19671_9 e ∧
      e.confirms check_62363bf19671_9.conduct = .yes ∧ e.refutes check_62363bf19671_9.conduct = .yes) :=
  outcomes check_62363bf19671_9 e
example : tests check_62363bf19671_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第四十五条（节选）　工业、商业、旅游、娱乐和商品住宅等经营性建设用地以及同一宗地有两个以上意向用地者的，应当采取招标、拍卖、挂牌等竞争性方式出让。
应为事项正反记录核对
-/
def check_1882bff3fd14_45 : Rule :=
  ⟨"工业、商业、旅游、娱乐和商品住宅等经营性建设用地以及同一宗地有两个以上意向用地者的，", .duty, "采取招标、拍卖、挂牌等竞争性方式出让"⟩
theorem rule_1882bff3fd14_45 (e : Evidence) :
    (review check_1882bff3fd14_45 e = present check_1882bff3fd14_45.mode ↔ eligible check_1882bff3fd14_45 e ∧
      e.confirms check_1882bff3fd14_45.conduct = .yes ∧ e.refutes check_1882bff3fd14_45.conduct = .no) ∧
    (review check_1882bff3fd14_45 e = absent check_1882bff3fd14_45.mode ↔ eligible check_1882bff3fd14_45 e ∧
      e.confirms check_1882bff3fd14_45.conduct = .no ∧ e.refutes check_1882bff3fd14_45.conduct = .yes) ∧
    (review check_1882bff3fd14_45 e = .conflict ↔ eligible check_1882bff3fd14_45 e ∧
      e.confirms check_1882bff3fd14_45.conduct = .yes ∧ e.refutes check_1882bff3fd14_45.conduct = .yes) :=
  outcomes check_1882bff3fd14_45 e
example : tests check_1882bff3fd14_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第十条（节选）　上级工会组织领导下级工会组织，建立工会组织应当报上一级工会批准。
应为事项正反记录核对
-/
def check_1e5dcf0eaa52_10 : Rule :=
  ⟨"上级工会组织领导下级工会组织，建立工会组织", .duty, "报上一级工会批准"⟩
theorem rule_1e5dcf0eaa52_10 (e : Evidence) :
    (review check_1e5dcf0eaa52_10 e = present check_1e5dcf0eaa52_10.mode ↔ eligible check_1e5dcf0eaa52_10 e ∧
      e.confirms check_1e5dcf0eaa52_10.conduct = .yes ∧ e.refutes check_1e5dcf0eaa52_10.conduct = .no) ∧
    (review check_1e5dcf0eaa52_10 e = absent check_1e5dcf0eaa52_10.mode ↔ eligible check_1e5dcf0eaa52_10 e ∧
      e.confirms check_1e5dcf0eaa52_10.conduct = .no ∧ e.refutes check_1e5dcf0eaa52_10.conduct = .yes) ∧
    (review check_1e5dcf0eaa52_10 e = .conflict ↔ eligible check_1e5dcf0eaa52_10 e ∧
      e.confirms check_1e5dcf0eaa52_10.conduct = .yes ∧ e.refutes check_1e5dcf0eaa52_10.conduct = .yes) :=
  outcomes check_1e5dcf0eaa52_10 e
example : tests check_1e5dcf0eaa52_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第三十一条（节选）　受托人应当依法向委托人和其备案的民政部门报告慈善信托事务处理情况、信托财产管理使用情况。
应为事项正反记录核对
-/
def check_ede803ddb212_31 : Rule :=
  ⟨"受托人", .duty, "依法向委托人和其备案的民政部门报告慈善信托事务处理情况、信托财产管理使用情况"⟩
theorem rule_ede803ddb212_31 (e : Evidence) :
    (review check_ede803ddb212_31 e = present check_ede803ddb212_31.mode ↔ eligible check_ede803ddb212_31 e ∧
      e.confirms check_ede803ddb212_31.conduct = .yes ∧ e.refutes check_ede803ddb212_31.conduct = .no) ∧
    (review check_ede803ddb212_31 e = absent check_ede803ddb212_31.mode ↔ eligible check_ede803ddb212_31 e ∧
      e.confirms check_ede803ddb212_31.conduct = .no ∧ e.refutes check_ede803ddb212_31.conduct = .yes) ∧
    (review check_ede803ddb212_31 e = .conflict ↔ eligible check_ede803ddb212_31 e ∧
      e.confirms check_ede803ddb212_31.conduct = .yes ∧ e.refutes check_ede803ddb212_31.conduct = .yes) :=
  outcomes check_ede803ddb212_31 e
example : tests check_ede803ddb212_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第二十八条（节选）　邀请招标的项目，招标人应当向三家以上具备承担招标项目的能力、资信良好的法人或者其他组织发出投标邀请书。
应为事项正反记录核对
-/
def check_cea0dbc5abea_28 : Rule :=
  ⟨"邀请招标的项目，招标人", .duty, "向三家以上具备承担招标项目的能力、资信良好的法人或者其他组织发出投标邀请书"⟩
theorem rule_cea0dbc5abea_28 (e : Evidence) :
    (review check_cea0dbc5abea_28 e = present check_cea0dbc5abea_28.mode ↔ eligible check_cea0dbc5abea_28 e ∧
      e.confirms check_cea0dbc5abea_28.conduct = .yes ∧ e.refutes check_cea0dbc5abea_28.conduct = .no) ∧
    (review check_cea0dbc5abea_28 e = absent check_cea0dbc5abea_28.mode ↔ eligible check_cea0dbc5abea_28 e ∧
      e.confirms check_cea0dbc5abea_28.conduct = .no ∧ e.refutes check_cea0dbc5abea_28.conduct = .yes) ∧
    (review check_cea0dbc5abea_28 e = .conflict ↔ eligible check_cea0dbc5abea_28 e ∧
      e.confirms check_cea0dbc5abea_28.conduct = .yes ∧ e.refutes check_cea0dbc5abea_28.conduct = .yes) :=
  outcomes check_cea0dbc5abea_28 e
example : tests check_cea0dbc5abea_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第四十九条（节选）　招标项目开标后经评标委员会评审合格的投标人少于三个，招标人应当重新招标，同时通知已提交投标文件的投标人，并退回投标文件和投标保证金。
应为事项正反记录核对
-/
def check_cea0dbc5abea_49 : Rule :=
  ⟨"招标项目开标后经评标委员会评审合格的投标人少于三个，招标人", .duty, "重新招标，同时通知已提交投标文件的投标人，并退回投标文件和投标保证金"⟩
theorem rule_cea0dbc5abea_49 (e : Evidence) :
    (review check_cea0dbc5abea_49 e = present check_cea0dbc5abea_49.mode ↔ eligible check_cea0dbc5abea_49 e ∧
      e.confirms check_cea0dbc5abea_49.conduct = .yes ∧ e.refutes check_cea0dbc5abea_49.conduct = .no) ∧
    (review check_cea0dbc5abea_49 e = absent check_cea0dbc5abea_49.mode ↔ eligible check_cea0dbc5abea_49 e ∧
      e.confirms check_cea0dbc5abea_49.conduct = .no ∧ e.refutes check_cea0dbc5abea_49.conduct = .yes) ∧
    (review check_cea0dbc5abea_49 e = .conflict ↔ eligible check_cea0dbc5abea_49 e ∧
      e.confirms check_cea0dbc5abea_49.conduct = .yes ∧ e.refutes check_cea0dbc5abea_49.conduct = .yes) :=
  outcomes check_cea0dbc5abea_49 e
example : tests check_cea0dbc5abea_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第九条（节选）　取得教师资格的人员，可以在本级及其以下的学校任教。
可选事项正反记录核对
-/
def check_e0bc554e1d1d_9 : Rule :=
  ⟨"取得教师资格的人员，", .choice, "在本级及其以下的学校任教"⟩
theorem rule_e0bc554e1d1d_9 (e : Evidence) :
    (review check_e0bc554e1d1d_9 e = present check_e0bc554e1d1d_9.mode ↔ eligible check_e0bc554e1d1d_9 e ∧
      e.confirms check_e0bc554e1d1d_9.conduct = .yes ∧ e.refutes check_e0bc554e1d1d_9.conduct = .no) ∧
    (review check_e0bc554e1d1d_9 e = absent check_e0bc554e1d1d_9.mode ↔ eligible check_e0bc554e1d1d_9 e ∧
      e.confirms check_e0bc554e1d1d_9.conduct = .no ∧ e.refutes check_e0bc554e1d1d_9.conduct = .yes) ∧
    (review check_e0bc554e1d1d_9 e = .conflict ↔ eligible check_e0bc554e1d1d_9 e ∧
      e.confirms check_e0bc554e1d1d_9.conduct = .yes ∧ e.refutes check_e0bc554e1d1d_9.conduct = .yes) :=
  outcomes check_e0bc554e1d1d_9 e
example : tests check_e0bc554e1d1d_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第二十四条（节选）　从事种子生产经营的，应当依法取得种子生产经营许可证。
应为事项正反记录核对
-/
def check_ca61f025824a_24 : Rule :=
  ⟨"从事种子生产经营的，", .duty, "依法取得种子生产经营许可证"⟩
theorem rule_ca61f025824a_24 (e : Evidence) :
    (review check_ca61f025824a_24 e = present check_ca61f025824a_24.mode ↔ eligible check_ca61f025824a_24 e ∧
      e.confirms check_ca61f025824a_24.conduct = .yes ∧ e.refutes check_ca61f025824a_24.conduct = .no) ∧
    (review check_ca61f025824a_24 e = absent check_ca61f025824a_24.mode ↔ eligible check_ca61f025824a_24 e ∧
      e.confirms check_ca61f025824a_24.conduct = .no ∧ e.refutes check_ca61f025824a_24.conduct = .yes) ∧
    (review check_ca61f025824a_24 e = .conflict ↔ eligible check_ca61f025824a_24 e ∧
      e.confirms check_ca61f025824a_24.conduct = .yes ∧ e.refutes check_ca61f025824a_24.conduct = .yes) :=
  outcomes check_ca61f025824a_24 e
example : tests check_ca61f025824a_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第二十五条（节选）　专门经营不再分装的包装种子的，或者受委托代销种子的经营者应当查验销售种子的标签和使用说明，并向购种者出具购种凭证。
应为事项正反记录核对
-/
def check_ca61f025824a_25 : Rule :=
  ⟨"专门经营不再分装的包装种子的，或者受委托代销种子的经营者", .duty, "查验销售种子的标签和使用说明，并向购种者出具购种凭证"⟩
theorem rule_ca61f025824a_25 (e : Evidence) :
    (review check_ca61f025824a_25 e = present check_ca61f025824a_25.mode ↔ eligible check_ca61f025824a_25 e ∧
      e.confirms check_ca61f025824a_25.conduct = .yes ∧ e.refutes check_ca61f025824a_25.conduct = .no) ∧
    (review check_ca61f025824a_25 e = absent check_ca61f025824a_25.mode ↔ eligible check_ca61f025824a_25 e ∧
      e.confirms check_ca61f025824a_25.conduct = .no ∧ e.refutes check_ca61f025824a_25.conduct = .yes) ∧
    (review check_ca61f025824a_25 e = .conflict ↔ eligible check_ca61f025824a_25 e ∧
      e.confirms check_ca61f025824a_25.conduct = .yes ∧ e.refutes check_ca61f025824a_25.conduct = .yes) :=
  outcomes check_ca61f025824a_25 e
example : tests check_ca61f025824a_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第八条（节选）　统计机构、统计人员对领导人自行修改、强令或者授意伪造、篡改统计资料的行为应当拒绝、抵制。
应为事项正反记录核对
-/
def check_6130e969ab9d_8 : Rule :=
  ⟨"统计机构、统计人员对领导人自行修改、强令或者授意伪造、篡改统计资料的行为", .duty, "拒绝、抵制"⟩
theorem rule_6130e969ab9d_8 (e : Evidence) :
    (review check_6130e969ab9d_8 e = present check_6130e969ab9d_8.mode ↔ eligible check_6130e969ab9d_8 e ∧
      e.confirms check_6130e969ab9d_8.conduct = .yes ∧ e.refutes check_6130e969ab9d_8.conduct = .no) ∧
    (review check_6130e969ab9d_8 e = absent check_6130e969ab9d_8.mode ↔ eligible check_6130e969ab9d_8 e ∧
      e.confirms check_6130e969ab9d_8.conduct = .no ∧ e.refutes check_6130e969ab9d_8.conduct = .yes) ∧
    (review check_6130e969ab9d_8 e = .conflict ↔ eligible check_6130e969ab9d_8 e ∧
      e.confirms check_6130e969ab9d_8.conduct = .yes ∧ e.refutes check_6130e969ab9d_8.conduct = .yes) :=
  outcomes check_6130e969ab9d_8 e
example : tests check_6130e969ab9d_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第六条（节选）　公民不得在其居住地以外的城市发动、组织、参加当地公民的集会、游行、示威。
禁止事项正反记录核对
-/
def check_a67d45cffd37_6 : Rule :=
  ⟨"公民", .ban, "在其居住地以外的城市发动、组织、参加当地公民的集会、游行、示威"⟩
theorem rule_a67d45cffd37_6 (e : Evidence) :
    (review check_a67d45cffd37_6 e = present check_a67d45cffd37_6.mode ↔ eligible check_a67d45cffd37_6 e ∧
      e.confirms check_a67d45cffd37_6.conduct = .yes ∧ e.refutes check_a67d45cffd37_6.conduct = .no) ∧
    (review check_a67d45cffd37_6 e = absent check_a67d45cffd37_6.mode ↔ eligible check_a67d45cffd37_6 e ∧
      e.confirms check_a67d45cffd37_6.conduct = .no ∧ e.refutes check_a67d45cffd37_6.conduct = .yes) ∧
    (review check_a67d45cffd37_6 e = .conflict ↔ eligible check_a67d45cffd37_6 e ∧
      e.confirms check_a67d45cffd37_6.conduct = .yes ∧ e.refutes check_a67d45cffd37_6.conduct = .yes) :=
  outcomes check_a67d45cffd37_6 e
example : tests check_a67d45cffd37_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实行宪法宣誓制度组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f5990c7d3c1a
原文节选
第十一条（节选）　宣誓场所应当庄重、严肃，悬挂中华人民共和国国旗或者国徽。
应为事项正反记录核对
-/
def check_53526cf54b87_11 : Rule :=
  ⟨"宣誓场所", .duty, "庄重、严肃，悬挂中华人民共和国国旗或者国徽"⟩
theorem rule_53526cf54b87_11 (e : Evidence) :
    (review check_53526cf54b87_11 e = present check_53526cf54b87_11.mode ↔ eligible check_53526cf54b87_11 e ∧
      e.confirms check_53526cf54b87_11.conduct = .yes ∧ e.refutes check_53526cf54b87_11.conduct = .no) ∧
    (review check_53526cf54b87_11 e = absent check_53526cf54b87_11.mode ↔ eligible check_53526cf54b87_11 e ∧
      e.confirms check_53526cf54b87_11.conduct = .no ∧ e.refutes check_53526cf54b87_11.conduct = .yes) ∧
    (review check_53526cf54b87_11 e = .conflict ↔ eligible check_53526cf54b87_11 e ∧
      e.confirms check_53526cf54b87_11.conduct = .yes ∧ e.refutes check_53526cf54b87_11.conduct = .yes) :=
  outcomes check_53526cf54b87_11 e
example : tests check_53526cf54b87_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第十六条（节选）　用人单位录用女职工，不得违法限制女职工结婚、生育。
禁止事项正反记录核对
-/
def check_561be661a124_16 : Rule :=
  ⟨"用人单位录用女职工，", .ban, "违法限制女职工结婚、生育"⟩
theorem rule_561be661a124_16 (e : Evidence) :
    (review check_561be661a124_16 e = present check_561be661a124_16.mode ↔ eligible check_561be661a124_16 e ∧
      e.confirms check_561be661a124_16.conduct = .yes ∧ e.refutes check_561be661a124_16.conduct = .no) ∧
    (review check_561be661a124_16 e = absent check_561be661a124_16.mode ↔ eligible check_561be661a124_16 e ∧
      e.confirms check_561be661a124_16.conduct = .no ∧ e.refutes check_561be661a124_16.conduct = .yes) ∧
    (review check_561be661a124_16 e = .conflict ↔ eligible check_561be661a124_16 e ∧
      e.confirms check_561be661a124_16.conduct = .yes ∧ e.refutes check_561be661a124_16.conduct = .yes) :=
  outcomes check_561be661a124_16 e
example : tests check_561be661a124_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第十一条（节选）　城乡建设中发现具有保护价值的建筑，尚未被认定为重点保护建筑的，建设单位、施工单位或者建筑的所有人、使用人应当停止拆除或者施工，采取保护措施，并立即向负责建筑保护的部门报告。
应为事项正反记录核对
-/
def check_08393770acca_11 : Rule :=
  ⟨"城乡建设中发现具有保护价值的建筑，尚未被认定为重点保护建筑的，建设单位、施工单位或者建筑的所有人、使用人", .duty, "停止拆除或者施工，采取保护措施，并立即向负责建筑保护的部门报告"⟩
theorem rule_08393770acca_11 (e : Evidence) :
    (review check_08393770acca_11 e = present check_08393770acca_11.mode ↔ eligible check_08393770acca_11 e ∧
      e.confirms check_08393770acca_11.conduct = .yes ∧ e.refutes check_08393770acca_11.conduct = .no) ∧
    (review check_08393770acca_11 e = absent check_08393770acca_11.mode ↔ eligible check_08393770acca_11 e ∧
      e.confirms check_08393770acca_11.conduct = .no ∧ e.refutes check_08393770acca_11.conduct = .yes) ∧
    (review check_08393770acca_11 e = .conflict ↔ eligible check_08393770acca_11 e ∧
      e.confirms check_08393770acca_11.conduct = .yes ∧ e.refutes check_08393770acca_11.conduct = .yes) :=
  outcomes check_08393770acca_11 e
example : tests check_08393770acca_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第二十六条（节选）　城乡建筑的建设、使用应当注重社会效益、经济效益和环境效益，体现地域和文化特色。
应为事项正反记录核对
-/
def check_08393770acca_26 : Rule :=
  ⟨"城乡建筑的建设、使用", .duty, "注重社会效益、经济效益和环境效益，体现地域和文化特色"⟩
theorem rule_08393770acca_26 (e : Evidence) :
    (review check_08393770acca_26 e = present check_08393770acca_26.mode ↔ eligible check_08393770acca_26 e ∧
      e.confirms check_08393770acca_26.conduct = .yes ∧ e.refutes check_08393770acca_26.conduct = .no) ∧
    (review check_08393770acca_26 e = absent check_08393770acca_26.mode ↔ eligible check_08393770acca_26 e ∧
      e.confirms check_08393770acca_26.conduct = .no ∧ e.refutes check_08393770acca_26.conduct = .yes) ∧
    (review check_08393770acca_26 e = .conflict ↔ eligible check_08393770acca_26 e ∧
      e.confirms check_08393770acca_26.conduct = .yes ∧ e.refutes check_08393770acca_26.conduct = .yes) :=
  outcomes check_08393770acca_26 e
example : tests check_08393770acca_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第二十四条（节选）　役前教育期间，县级以上人民政府征兵办公室应当组织参加役前教育人员的父母或者亲属进行宣传教育，解读定兵办法和审定新兵相关情况，组织廉洁征兵问题排查。
应为事项正反记录核对
-/
def check_bdb3d05b3392_24 : Rule :=
  ⟨"役前教育期间，县级以上人民政府征兵办公室", .duty, "组织参加役前教育人员的父母或者亲属进行宣传教育，解读定兵办法和审定新兵相关情况，组织廉洁征兵问题排查"⟩
theorem rule_bdb3d05b3392_24 (e : Evidence) :
    (review check_bdb3d05b3392_24 e = present check_bdb3d05b3392_24.mode ↔ eligible check_bdb3d05b3392_24 e ∧
      e.confirms check_bdb3d05b3392_24.conduct = .yes ∧ e.refutes check_bdb3d05b3392_24.conduct = .no) ∧
    (review check_bdb3d05b3392_24 e = absent check_bdb3d05b3392_24.mode ↔ eligible check_bdb3d05b3392_24 e ∧
      e.confirms check_bdb3d05b3392_24.conduct = .no ∧ e.refutes check_bdb3d05b3392_24.conduct = .yes) ∧
    (review check_bdb3d05b3392_24 e = .conflict ↔ eligible check_bdb3d05b3392_24 e ∧
      e.confirms check_bdb3d05b3392_24.conduct = .yes ∧ e.refutes check_bdb3d05b3392_24.conduct = .yes) :=
  outcomes check_bdb3d05b3392_24 e
example : tests check_bdb3d05b3392_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第十三条（节选）　律师事务所是律师的执业机构，可以由律师合伙设立、律师个人设立或者由国家出资设立。
可选事项正反记录核对
-/
def check_90dd1051502b_13 : Rule :=
  ⟨"律师事务所是律师的执业机构，", .choice, "由律师合伙设立、律师个人设立或者由国家出资设立"⟩
theorem rule_90dd1051502b_13 (e : Evidence) :
    (review check_90dd1051502b_13 e = present check_90dd1051502b_13.mode ↔ eligible check_90dd1051502b_13 e ∧
      e.confirms check_90dd1051502b_13.conduct = .yes ∧ e.refutes check_90dd1051502b_13.conduct = .no) ∧
    (review check_90dd1051502b_13 e = absent check_90dd1051502b_13.mode ↔ eligible check_90dd1051502b_13 e ∧
      e.confirms check_90dd1051502b_13.conduct = .no ∧ e.refutes check_90dd1051502b_13.conduct = .yes) ∧
    (review check_90dd1051502b_13 e = .conflict ↔ eligible check_90dd1051502b_13 e ∧
      e.confirms check_90dd1051502b_13.conduct = .yes ∧ e.refutes check_90dd1051502b_13.conduct = .yes) :=
  outcomes check_90dd1051502b_13 e
example : tests check_90dd1051502b_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第三十二条（节选）　律师接受委托后，无正当理由的，不得拒绝辩护或者代理。
禁止事项正反记录核对
-/
def check_90dd1051502b_32 : Rule :=
  ⟨"律师接受委托后，无正当理由的，", .ban, "拒绝辩护或者代理"⟩
theorem rule_90dd1051502b_32 (e : Evidence) :
    (review check_90dd1051502b_32 e = present check_90dd1051502b_32.mode ↔ eligible check_90dd1051502b_32 e ∧
      e.confirms check_90dd1051502b_32.conduct = .yes ∧ e.refutes check_90dd1051502b_32.conduct = .no) ∧
    (review check_90dd1051502b_32 e = absent check_90dd1051502b_32.mode ↔ eligible check_90dd1051502b_32 e ∧
      e.confirms check_90dd1051502b_32.conduct = .no ∧ e.refutes check_90dd1051502b_32.conduct = .yes) ∧
    (review check_90dd1051502b_32 e = .conflict ↔ eligible check_90dd1051502b_32 e ∧
      e.confirms check_90dd1051502b_32.conduct = .yes ∧ e.refutes check_90dd1051502b_32.conduct = .yes) :=
  outcomes check_90dd1051502b_32 e
example : tests check_90dd1051502b_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第五十一条（节选）　其他生产性专项资金应当提高用于发展循环经济的比例。
应为事项正反记录核对
-/
def check_3d8e0b707c23_51 : Rule :=
  ⟨"其他生产性专项资金", .duty, "提高用于发展循环经济的比例"⟩
theorem rule_3d8e0b707c23_51 (e : Evidence) :
    (review check_3d8e0b707c23_51 e = present check_3d8e0b707c23_51.mode ↔ eligible check_3d8e0b707c23_51 e ∧
      e.confirms check_3d8e0b707c23_51.conduct = .yes ∧ e.refutes check_3d8e0b707c23_51.conduct = .no) ∧
    (review check_3d8e0b707c23_51 e = absent check_3d8e0b707c23_51.mode ↔ eligible check_3d8e0b707c23_51 e ∧
      e.confirms check_3d8e0b707c23_51.conduct = .no ∧ e.refutes check_3d8e0b707c23_51.conduct = .yes) ∧
    (review check_3d8e0b707c23_51 e = .conflict ↔ eligible check_3d8e0b707c23_51 e ∧
      e.confirms check_3d8e0b707c23_51.conduct = .yes ∧ e.refutes check_3d8e0b707c23_51.conduct = .yes) :=
  outcomes check_3d8e0b707c23_51 e
example : tests check_3d8e0b707c23_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第四条（节选）　〔村委会成员产生〕村民委员会主任、副主任和委员，由本村有选举权的村民直接选举产生，任何组织和个人不得指定、委派或者撤换村民委员会成员。
禁止事项正反记录核对
-/
def check_9aa1d2537adf_4 : Rule :=
  ⟨"〔村委会成员产生〕村民委员会主任、副主任和委员，由本村有选举权的村民直接选举产生，任何组织和个人", .ban, "指定、委派或者撤换村民委员会成员"⟩
theorem rule_9aa1d2537adf_4 (e : Evidence) :
    (review check_9aa1d2537adf_4 e = present check_9aa1d2537adf_4.mode ↔ eligible check_9aa1d2537adf_4 e ∧
      e.confirms check_9aa1d2537adf_4.conduct = .yes ∧ e.refutes check_9aa1d2537adf_4.conduct = .no) ∧
    (review check_9aa1d2537adf_4 e = absent check_9aa1d2537adf_4.mode ↔ eligible check_9aa1d2537adf_4 e ∧
      e.confirms check_9aa1d2537adf_4.conduct = .no ∧ e.refutes check_9aa1d2537adf_4.conduct = .yes) ∧
    (review check_9aa1d2537adf_4 e = .conflict ↔ eligible check_9aa1d2537adf_4 e ∧
      e.confirms check_9aa1d2537adf_4.conduct = .yes ∧ e.refutes check_9aa1d2537adf_4.conduct = .yes) :=
  outcomes check_9aa1d2537adf_4 e
example : tests check_9aa1d2537adf_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第二十条（节选）　〔候选人公示与递补〕村民委员会主任、副主任和委员正式候选人确定后，应当在选举日的七日前分别按得票数由高到低的顺序张榜公布。
应为事项正反记录核对
-/
def check_9aa1d2537adf_20 : Rule :=
  ⟨"〔候选人公示与递补〕村民委员会主任、副主任和委员正式候选人确定后，", .duty, "在选举日的七日前分别按得票数由高到低的顺序张榜公布"⟩
theorem rule_9aa1d2537adf_20 (e : Evidence) :
    (review check_9aa1d2537adf_20 e = present check_9aa1d2537adf_20.mode ↔ eligible check_9aa1d2537adf_20 e ∧
      e.confirms check_9aa1d2537adf_20.conduct = .yes ∧ e.refutes check_9aa1d2537adf_20.conduct = .no) ∧
    (review check_9aa1d2537adf_20 e = absent check_9aa1d2537adf_20.mode ↔ eligible check_9aa1d2537adf_20 e ∧
      e.confirms check_9aa1d2537adf_20.conduct = .no ∧ e.refutes check_9aa1d2537adf_20.conduct = .yes) ∧
    (review check_9aa1d2537adf_20 e = .conflict ↔ eligible check_9aa1d2537adf_20 e ∧
      e.confirms check_9aa1d2537adf_20.conduct = .yes ∧ e.refutes check_9aa1d2537adf_20.conduct = .yes) :=
  outcomes check_9aa1d2537adf_20 e
example : tests check_9aa1d2537adf_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第二十八条（节选）　如果候选人得票数相同不能确定当选人时，应当就票数相同的候选人再次投票，得票多者当选。
应为事项正反记录核对
-/
def check_9aa1d2537adf_28 : Rule :=
  ⟨"如果候选人得票数相同不能确定当选人时，", .duty, "就票数相同的候选人再次投票，得票多者当选"⟩
theorem rule_9aa1d2537adf_28 (e : Evidence) :
    (review check_9aa1d2537adf_28 e = present check_9aa1d2537adf_28.mode ↔ eligible check_9aa1d2537adf_28 e ∧
      e.confirms check_9aa1d2537adf_28.conduct = .yes ∧ e.refutes check_9aa1d2537adf_28.conduct = .no) ∧
    (review check_9aa1d2537adf_28 e = absent check_9aa1d2537adf_28.mode ↔ eligible check_9aa1d2537adf_28 e ∧
      e.confirms check_9aa1d2537adf_28.conduct = .no ∧ e.refutes check_9aa1d2537adf_28.conduct = .yes) ∧
    (review check_9aa1d2537adf_28 e = .conflict ↔ eligible check_9aa1d2537adf_28 e ∧
      e.confirms check_9aa1d2537adf_28.conduct = .yes ∧ e.refutes check_9aa1d2537adf_28.conduct = .yes) :=
  outcomes check_9aa1d2537adf_28 e
example : tests check_9aa1d2537adf_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第十三条（节选）　气象台站的地面观测场、高空探测场内的气象专用仪器、设备、标志、气象卫星、气象雷达及其他气象通信的线路、频道、信道受法律保护，任何单位和个人不得侵占、损毁、破坏和擅自移动。
禁止事项正反记录核对
-/
def check_b8f78d49542e_13 : Rule :=
  ⟨"气象台站的地面观测场、高空探测场内的气象专用仪器、设备、标志、气象卫星、气象雷达及其他气象通信的线路、频道、信道受法律保护，任何单位和个人", .ban, "侵占、损毁、破坏和擅自移动"⟩
theorem rule_b8f78d49542e_13 (e : Evidence) :
    (review check_b8f78d49542e_13 e = present check_b8f78d49542e_13.mode ↔ eligible check_b8f78d49542e_13 e ∧
      e.confirms check_b8f78d49542e_13.conduct = .yes ∧ e.refutes check_b8f78d49542e_13.conduct = .no) ∧
    (review check_b8f78d49542e_13 e = absent check_b8f78d49542e_13.mode ↔ eligible check_b8f78d49542e_13 e ∧
      e.confirms check_b8f78d49542e_13.conduct = .no ∧ e.refutes check_b8f78d49542e_13.conduct = .yes) ∧
    (review check_b8f78d49542e_13 e = .conflict ↔ eligible check_b8f78d49542e_13 e ∧
      e.confirms check_b8f78d49542e_13.conduct = .yes ∧ e.refutes check_b8f78d49542e_13.conduct = .yes) :=
  outcomes check_b8f78d49542e_13 e
example : tests check_b8f78d49542e_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第二十四条（节选）　因经营性活动需要提供水文技术咨询、技术服务的，应当依法签订有偿服务合同。
应为事项正反记录核对
-/
def check_8b6c80f213af_24 : Rule :=
  ⟨"因经营性活动需要提供水文技术咨询、技术服务的，", .duty, "依法签订有偿服务合同"⟩
theorem rule_8b6c80f213af_24 (e : Evidence) :
    (review check_8b6c80f213af_24 e = present check_8b6c80f213af_24.mode ↔ eligible check_8b6c80f213af_24 e ∧
      e.confirms check_8b6c80f213af_24.conduct = .yes ∧ e.refutes check_8b6c80f213af_24.conduct = .no) ∧
    (review check_8b6c80f213af_24 e = absent check_8b6c80f213af_24.mode ↔ eligible check_8b6c80f213af_24 e ∧
      e.confirms check_8b6c80f213af_24.conduct = .no ∧ e.refutes check_8b6c80f213af_24.conduct = .yes) ∧
    (review check_8b6c80f213af_24 e = .conflict ↔ eligible check_8b6c80f213af_24 e ∧
      e.confirms check_8b6c80f213af_24.conduct = .yes ∧ e.refutes check_8b6c80f213af_24.conduct = .yes) :=
  outcomes check_8b6c80f213af_24 e
example : tests check_8b6c80f213af_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第三条（节选）　法制宣传教育应当与法制实践相结合、与经济建设和社会发展的实际相结合，为改革开放和社会主义现代化建设服务。
应为事项正反记录核对
-/
def check_c5a4f7aee71e_3 : Rule :=
  ⟨"法制宣传教育", .duty, "与法制实践相结合、与经济建设和社会发展的实际相结合，为改革开放和社会主义现代化建设服务"⟩
theorem rule_c5a4f7aee71e_3 (e : Evidence) :
    (review check_c5a4f7aee71e_3 e = present check_c5a4f7aee71e_3.mode ↔ eligible check_c5a4f7aee71e_3 e ∧
      e.confirms check_c5a4f7aee71e_3.conduct = .yes ∧ e.refutes check_c5a4f7aee71e_3.conduct = .no) ∧
    (review check_c5a4f7aee71e_3 e = absent check_c5a4f7aee71e_3.mode ↔ eligible check_c5a4f7aee71e_3 e ∧
      e.confirms check_c5a4f7aee71e_3.conduct = .no ∧ e.refutes check_c5a4f7aee71e_3.conduct = .yes) ∧
    (review check_c5a4f7aee71e_3 e = .conflict ↔ eligible check_c5a4f7aee71e_3 e ∧
      e.confirms check_c5a4f7aee71e_3.conduct = .yes ∧ e.refutes check_c5a4f7aee71e_3.conduct = .yes) :=
  outcomes check_c5a4f7aee71e_3 e
example : tests check_c5a4f7aee71e_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第十三条（节选）　行政执法部门、司法机关应当结合行政执法和司法活动，向社会宣传法律知识。
应为事项正反记录核对
-/
def check_c5a4f7aee71e_13 : Rule :=
  ⟨"行政执法部门、司法机关", .duty, "结合行政执法和司法活动，向社会宣传法律知识"⟩
theorem rule_c5a4f7aee71e_13 (e : Evidence) :
    (review check_c5a4f7aee71e_13 e = present check_c5a4f7aee71e_13.mode ↔ eligible check_c5a4f7aee71e_13 e ∧
      e.confirms check_c5a4f7aee71e_13.conduct = .yes ∧ e.refutes check_c5a4f7aee71e_13.conduct = .no) ∧
    (review check_c5a4f7aee71e_13 e = absent check_c5a4f7aee71e_13.mode ↔ eligible check_c5a4f7aee71e_13 e ∧
      e.confirms check_c5a4f7aee71e_13.conduct = .no ∧ e.refutes check_c5a4f7aee71e_13.conduct = .yes) ∧
    (review check_c5a4f7aee71e_13 e = .conflict ↔ eligible check_c5a4f7aee71e_13 e ∧
      e.confirms check_c5a4f7aee71e_13.conduct = .yes ∧ e.refutes check_c5a4f7aee71e_13.conduct = .yes) :=
  outcomes check_c5a4f7aee71e_13 e
example : tests check_c5a4f7aee71e_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第十八条（节选）　工会、共青团、妇联等组织应当发挥群众团体的组织作用，对职工、青少年、妇女进行法制宣传教育。
应为事项正反记录核对
-/
def check_c5a4f7aee71e_18 : Rule :=
  ⟨"工会、共青团、妇联等组织", .duty, "发挥群众团体的组织作用，对职工、青少年、妇女进行法制宣传教育"⟩
theorem rule_c5a4f7aee71e_18 (e : Evidence) :
    (review check_c5a4f7aee71e_18 e = present check_c5a4f7aee71e_18.mode ↔ eligible check_c5a4f7aee71e_18 e ∧
      e.confirms check_c5a4f7aee71e_18.conduct = .yes ∧ e.refutes check_c5a4f7aee71e_18.conduct = .no) ∧
    (review check_c5a4f7aee71e_18 e = absent check_c5a4f7aee71e_18.mode ↔ eligible check_c5a4f7aee71e_18 e ∧
      e.confirms check_c5a4f7aee71e_18.conduct = .no ∧ e.refutes check_c5a4f7aee71e_18.conduct = .yes) ∧
    (review check_c5a4f7aee71e_18 e = .conflict ↔ eligible check_c5a4f7aee71e_18 e ∧
      e.confirms check_c5a4f7aee71e_18.conduct = .yes ∧ e.refutes check_c5a4f7aee71e_18.conduct = .yes) :=
  outcomes check_c5a4f7aee71e_18 e
example : tests check_c5a4f7aee71e_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第三十条（节选）　采用网络、电视、电话、邮购等方式提供商品或者服务的经营者，以及提供证券、保险、银行等金融服务的经营者，应当向消费者提供经营地址、联系方式、商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任等信息。
应为事项正反记录核对
-/
def check_79513a30ca8f_30 : Rule :=
  ⟨"采用网络、电视、电话、邮购等方式提供商品或者服务的经营者，以及提供证券、保险、银行等金融服务的经营者，", .duty, "向消费者提供经营地址、联系方式、商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任等信息"⟩
theorem rule_79513a30ca8f_30 (e : Evidence) :
    (review check_79513a30ca8f_30 e = present check_79513a30ca8f_30.mode ↔ eligible check_79513a30ca8f_30 e ∧
      e.confirms check_79513a30ca8f_30.conduct = .yes ∧ e.refutes check_79513a30ca8f_30.conduct = .no) ∧
    (review check_79513a30ca8f_30 e = absent check_79513a30ca8f_30.mode ↔ eligible check_79513a30ca8f_30 e ∧
      e.confirms check_79513a30ca8f_30.conduct = .no ∧ e.refutes check_79513a30ca8f_30.conduct = .yes) ∧
    (review check_79513a30ca8f_30 e = .conflict ↔ eligible check_79513a30ca8f_30 e ∧
      e.confirms check_79513a30ca8f_30.conduct = .yes ∧ e.refutes check_79513a30ca8f_30.conduct = .yes) :=
  outcomes check_79513a30ca8f_30 e
example : tests check_79513a30ca8f_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第六十七条（节选）　实地或者联合演练涉及的有关单位应当予以配合。
应为事项正反记录核对
-/
def check_a983eb2c3aed_67 : Rule :=
  ⟨"实地或者联合演练涉及的有关单位", .duty, "予以配合"⟩
theorem rule_a983eb2c3aed_67 (e : Evidence) :
    (review check_a983eb2c3aed_67 e = present check_a983eb2c3aed_67.mode ↔ eligible check_a983eb2c3aed_67 e ∧
      e.confirms check_a983eb2c3aed_67.conduct = .yes ∧ e.refutes check_a983eb2c3aed_67.conduct = .no) ∧
    (review check_a983eb2c3aed_67 e = absent check_a983eb2c3aed_67.mode ↔ eligible check_a983eb2c3aed_67 e ∧
      e.confirms check_a983eb2c3aed_67.conduct = .no ∧ e.refutes check_a983eb2c3aed_67.conduct = .yes) ∧
    (review check_a983eb2c3aed_67 e = .conflict ↔ eligible check_a983eb2c3aed_67 e ∧
      e.confirms check_a983eb2c3aed_67.conduct = .yes ∧ e.refutes check_a983eb2c3aed_67.conduct = .yes) :=
  outcomes check_a983eb2c3aed_67 e
example : tests check_a983eb2c3aed_67 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文节选
第十六条（节选）　执法部门及其工作人员不得泄露清真食品生产经营者的商业秘密。
禁止事项正反记录核对
-/
def check_20aa1fb37fbd_16 : Rule :=
  ⟨"执法部门及其工作人员", .ban, "泄露清真食品生产经营者的商业秘密"⟩
theorem rule_20aa1fb37fbd_16 (e : Evidence) :
    (review check_20aa1fb37fbd_16 e = present check_20aa1fb37fbd_16.mode ↔ eligible check_20aa1fb37fbd_16 e ∧
      e.confirms check_20aa1fb37fbd_16.conduct = .yes ∧ e.refutes check_20aa1fb37fbd_16.conduct = .no) ∧
    (review check_20aa1fb37fbd_16 e = absent check_20aa1fb37fbd_16.mode ↔ eligible check_20aa1fb37fbd_16 e ∧
      e.confirms check_20aa1fb37fbd_16.conduct = .no ∧ e.refutes check_20aa1fb37fbd_16.conduct = .yes) ∧
    (review check_20aa1fb37fbd_16 e = .conflict ↔ eligible check_20aa1fb37fbd_16 e ∧
      e.confirms check_20aa1fb37fbd_16.conduct = .yes ∧ e.refutes check_20aa1fb37fbd_16.conduct = .yes) :=
  outcomes check_20aa1fb37fbd_16 e
example : tests check_20aa1fb37fbd_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第三十九条（节选）　工业项目应当建设工业用水回收利用设施、再生水回用管网设施。
应为事项正反记录核对
-/
def check_872bf1468634_39 : Rule :=
  ⟨"工业项目", .duty, "建设工业用水回收利用设施、再生水回用管网设施"⟩
theorem rule_872bf1468634_39 (e : Evidence) :
    (review check_872bf1468634_39 e = present check_872bf1468634_39.mode ↔ eligible check_872bf1468634_39 e ∧
      e.confirms check_872bf1468634_39.conduct = .yes ∧ e.refutes check_872bf1468634_39.conduct = .no) ∧
    (review check_872bf1468634_39 e = absent check_872bf1468634_39.mode ↔ eligible check_872bf1468634_39 e ∧
      e.confirms check_872bf1468634_39.conduct = .no ∧ e.refutes check_872bf1468634_39.conduct = .yes) ∧
    (review check_872bf1468634_39 e = .conflict ↔ eligible check_872bf1468634_39 e ∧
      e.confirms check_872bf1468634_39.conduct = .yes ∧ e.refutes check_872bf1468634_39.conduct = .yes) :=
  outcomes check_872bf1468634_39 e
example : tests check_872bf1468634_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第八十一条（节选）　促进渭河流域高质量发展应当坚持新发展理念，加快发展方式绿色转型，以生态保护为前提优化调整区域经济和生产力布局。
应为事项正反记录核对
-/
def check_872bf1468634_81 : Rule :=
  ⟨"促进渭河流域高质量发展", .duty, "坚持新发展理念，加快发展方式绿色转型，以生态保护为前提优化调整区域经济和生产力布局"⟩
theorem rule_872bf1468634_81 (e : Evidence) :
    (review check_872bf1468634_81 e = present check_872bf1468634_81.mode ↔ eligible check_872bf1468634_81 e ∧
      e.confirms check_872bf1468634_81.conduct = .yes ∧ e.refutes check_872bf1468634_81.conduct = .no) ∧
    (review check_872bf1468634_81 e = absent check_872bf1468634_81.mode ↔ eligible check_872bf1468634_81 e ∧
      e.confirms check_872bf1468634_81.conduct = .no ∧ e.refutes check_872bf1468634_81.conduct = .yes) ∧
    (review check_872bf1468634_81 e = .conflict ↔ eligible check_872bf1468634_81 e ∧
      e.confirms check_872bf1468634_81.conduct = .yes ∧ e.refutes check_872bf1468634_81.conduct = .yes) :=
  outcomes check_872bf1468634_81 e
example : tests check_872bf1468634_81 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第十八条（节选）　在禁烟场所应当设置明显标志。
应为事项正反记录核对
-/
def check_ac633ebc2004_18 : Rule :=
  ⟨"在禁烟场所", .duty, "设置明显标志"⟩
theorem rule_ac633ebc2004_18 (e : Evidence) :
    (review check_ac633ebc2004_18 e = present check_ac633ebc2004_18.mode ↔ eligible check_ac633ebc2004_18 e ∧
      e.confirms check_ac633ebc2004_18.conduct = .yes ∧ e.refutes check_ac633ebc2004_18.conduct = .no) ∧
    (review check_ac633ebc2004_18 e = absent check_ac633ebc2004_18.mode ↔ eligible check_ac633ebc2004_18 e ∧
      e.confirms check_ac633ebc2004_18.conduct = .no ∧ e.refutes check_ac633ebc2004_18.conduct = .yes) ∧
    (review check_ac633ebc2004_18 e = .conflict ↔ eligible check_ac633ebc2004_18 e ∧
      e.confirms check_ac633ebc2004_18.conduct = .yes ∧ e.refutes check_ac633ebc2004_18.conduct = .yes) :=
  outcomes check_ac633ebc2004_18 e
example : tests check_ac633ebc2004_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第四十一条（节选）　业主大会定期会议应当按照业主大会议事规则的规定召开。
应为事项正反记录核对
-/
def check_8fbd45f5ed53_41 : Rule :=
  ⟨"业主大会定期会议", .duty, "按照业主大会议事规则的规定召开"⟩
theorem rule_8fbd45f5ed53_41 (e : Evidence) :
    (review check_8fbd45f5ed53_41 e = present check_8fbd45f5ed53_41.mode ↔ eligible check_8fbd45f5ed53_41 e ∧
      e.confirms check_8fbd45f5ed53_41.conduct = .yes ∧ e.refutes check_8fbd45f5ed53_41.conduct = .no) ∧
    (review check_8fbd45f5ed53_41 e = absent check_8fbd45f5ed53_41.mode ↔ eligible check_8fbd45f5ed53_41 e ∧
      e.confirms check_8fbd45f5ed53_41.conduct = .no ∧ e.refutes check_8fbd45f5ed53_41.conduct = .yes) ∧
    (review check_8fbd45f5ed53_41 e = .conflict ↔ eligible check_8fbd45f5ed53_41 e ∧
      e.confirms check_8fbd45f5ed53_41.conduct = .yes ∧ e.refutes check_8fbd45f5ed53_41.conduct = .yes) :=
  outcomes check_8fbd45f5ed53_41 e
example : tests check_8fbd45f5ed53_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第十三条（节选）　园区经营者按照土地承包经营权流转合同取得土地经营权，依法从事农业生产经营活动，任何单位和个人不得非法干扰。
禁止事项正反记录核对
-/
def check_959e08de7261_13 : Rule :=
  ⟨"园区经营者按照土地承包经营权流转合同取得土地经营权，依法从事农业生产经营活动，任何单位和个人", .ban, "非法干扰"⟩
theorem rule_959e08de7261_13 (e : Evidence) :
    (review check_959e08de7261_13 e = present check_959e08de7261_13.mode ↔ eligible check_959e08de7261_13 e ∧
      e.confirms check_959e08de7261_13.conduct = .yes ∧ e.refutes check_959e08de7261_13.conduct = .no) ∧
    (review check_959e08de7261_13 e = absent check_959e08de7261_13.mode ↔ eligible check_959e08de7261_13 e ∧
      e.confirms check_959e08de7261_13.conduct = .no ∧ e.refutes check_959e08de7261_13.conduct = .yes) ∧
    (review check_959e08de7261_13 e = .conflict ↔ eligible check_959e08de7261_13 e ∧
      e.confirms check_959e08de7261_13.conduct = .yes ∧ e.refutes check_959e08de7261_13.conduct = .yes) :=
  outcomes check_959e08de7261_13 e
example : tests check_959e08de7261_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第二十二条（节选）　集体收益及分配方案应当依法公开，接受群众监督。
应为事项正反记录核对
-/
def check_959e08de7261_22 : Rule :=
  ⟨"集体收益及分配方案", .duty, "依法公开，接受群众监督"⟩
theorem rule_959e08de7261_22 (e : Evidence) :
    (review check_959e08de7261_22 e = present check_959e08de7261_22.mode ↔ eligible check_959e08de7261_22 e ∧
      e.confirms check_959e08de7261_22.conduct = .yes ∧ e.refutes check_959e08de7261_22.conduct = .no) ∧
    (review check_959e08de7261_22 e = absent check_959e08de7261_22.mode ↔ eligible check_959e08de7261_22 e ∧
      e.confirms check_959e08de7261_22.conduct = .no ∧ e.refutes check_959e08de7261_22.conduct = .yes) ∧
    (review check_959e08de7261_22 e = .conflict ↔ eligible check_959e08de7261_22 e ∧
      e.confirms check_959e08de7261_22.conduct = .yes ∧ e.refutes check_959e08de7261_22.conduct = .yes) :=
  outcomes check_959e08de7261_22 e
example : tests check_959e08de7261_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第四十二条（节选）　县级以上农业农村行政主管部门会同有关部门，应当对已命名的现代农业园区项目建设、合同履行、财政补助资金使用、农产品质量安全等情况定期进行考核评价。
应为事项正反记录核对
-/
def check_959e08de7261_42 : Rule :=
  ⟨"县级以上农业农村行政主管部门会同有关部门，", .duty, "对已命名的现代农业园区项目建设、合同履行、财政补助资金使用、农产品质量安全等情况定期进行考核评价"⟩
theorem rule_959e08de7261_42 (e : Evidence) :
    (review check_959e08de7261_42 e = present check_959e08de7261_42.mode ↔ eligible check_959e08de7261_42 e ∧
      e.confirms check_959e08de7261_42.conduct = .yes ∧ e.refutes check_959e08de7261_42.conduct = .no) ∧
    (review check_959e08de7261_42 e = absent check_959e08de7261_42.mode ↔ eligible check_959e08de7261_42 e ∧
      e.confirms check_959e08de7261_42.conduct = .no ∧ e.refutes check_959e08de7261_42.conduct = .yes) ∧
    (review check_959e08de7261_42 e = .conflict ↔ eligible check_959e08de7261_42 e ∧
      e.confirms check_959e08de7261_42.conduct = .yes ∧ e.refutes check_959e08de7261_42.conduct = .yes) :=
  outcomes check_959e08de7261_42 e
example : tests check_959e08de7261_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第二十九条（节选）　用户对中断供电有异议的，可以向电力行政主管部门投诉。
可选事项正反记录核对
-/
def check_4fd6db380f87_29 : Rule :=
  ⟨"用户对中断供电有异议的，", .choice, "向电力行政主管部门投诉"⟩
theorem rule_4fd6db380f87_29 (e : Evidence) :
    (review check_4fd6db380f87_29 e = present check_4fd6db380f87_29.mode ↔ eligible check_4fd6db380f87_29 e ∧
      e.confirms check_4fd6db380f87_29.conduct = .yes ∧ e.refutes check_4fd6db380f87_29.conduct = .no) ∧
    (review check_4fd6db380f87_29 e = absent check_4fd6db380f87_29.mode ↔ eligible check_4fd6db380f87_29 e ∧
      e.confirms check_4fd6db380f87_29.conduct = .no ∧ e.refutes check_4fd6db380f87_29.conduct = .yes) ∧
    (review check_4fd6db380f87_29 e = .conflict ↔ eligible check_4fd6db380f87_29 e ∧
      e.confirms check_4fd6db380f87_29.conduct = .yes ∧ e.refutes check_4fd6db380f87_29.conduct = .yes) :=
  outcomes check_4fd6db380f87_29 e
example : tests check_4fd6db380f87_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第四条（节选）　社会信用体系建设应当坚持政府推动、社会共建，依法依规、保护权益，信息共享、维护安全的原则。
应为事项正反记录核对
-/
def check_4f2315f8572f_4 : Rule :=
  ⟨"社会信用体系建设", .duty, "坚持政府推动、社会共建，依法依规、保护权益，信息共享、维护安全的原则"⟩
theorem rule_4f2315f8572f_4 (e : Evidence) :
    (review check_4f2315f8572f_4 e = present check_4f2315f8572f_4.mode ↔ eligible check_4f2315f8572f_4 e ∧
      e.confirms check_4f2315f8572f_4.conduct = .yes ∧ e.refutes check_4f2315f8572f_4.conduct = .no) ∧
    (review check_4f2315f8572f_4 e = absent check_4f2315f8572f_4.mode ↔ eligible check_4f2315f8572f_4 e ∧
      e.confirms check_4f2315f8572f_4.conduct = .no ∧ e.refutes check_4f2315f8572f_4.conduct = .yes) ∧
    (review check_4f2315f8572f_4 e = .conflict ↔ eligible check_4f2315f8572f_4 e ∧
      e.confirms check_4f2315f8572f_4.conduct = .yes ∧ e.refutes check_4f2315f8572f_4.conduct = .yes) :=
  outcomes check_4f2315f8572f_4 e
example : tests check_4f2315f8572f_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第十五条（节选）　文化、新闻出版、广播电视行政管理部门应当发挥各自优势，结合生产、生活实际和现代科学技术发展方向，组织本系统各单位，灵活多样地开展科普宣传工作。
应为事项正反记录核对
-/
def check_e3264b2340ff_15 : Rule :=
  ⟨"文化、新闻出版、广播电视行政管理部门", .duty, "发挥各自优势，结合生产、生活实际和现代科学技术发展方向，组织本系统各单位，灵活多样地开展科普宣传工作"⟩
theorem rule_e3264b2340ff_15 (e : Evidence) :
    (review check_e3264b2340ff_15 e = present check_e3264b2340ff_15.mode ↔ eligible check_e3264b2340ff_15 e ∧
      e.confirms check_e3264b2340ff_15.conduct = .yes ∧ e.refutes check_e3264b2340ff_15.conduct = .no) ∧
    (review check_e3264b2340ff_15 e = absent check_e3264b2340ff_15.mode ↔ eligible check_e3264b2340ff_15 e ∧
      e.confirms check_e3264b2340ff_15.conduct = .no ∧ e.refutes check_e3264b2340ff_15.conduct = .yes) ∧
    (review check_e3264b2340ff_15 e = .conflict ↔ eligible check_e3264b2340ff_15 e ∧
      e.confirms check_e3264b2340ff_15.conduct = .yes ∧ e.refutes check_e3264b2340ff_15.conduct = .yes) :=
  outcomes check_e3264b2340ff_15 e
example : tests check_e3264b2340ff_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第三十一条（节选）　洗车、人工滑雪场等特种行业应当推广循环用水技术、设备与工艺，优先利用再生水、雨水等非常规水源。
应为事项正反记录核对
-/
def check_d0ebfe740a93_31 : Rule :=
  ⟨"洗车、人工滑雪场等特种行业", .duty, "推广循环用水技术、设备与工艺，优先利用再生水、雨水等非常规水源"⟩
theorem rule_d0ebfe740a93_31 (e : Evidence) :
    (review check_d0ebfe740a93_31 e = present check_d0ebfe740a93_31.mode ↔ eligible check_d0ebfe740a93_31 e ∧
      e.confirms check_d0ebfe740a93_31.conduct = .yes ∧ e.refutes check_d0ebfe740a93_31.conduct = .no) ∧
    (review check_d0ebfe740a93_31 e = absent check_d0ebfe740a93_31.mode ↔ eligible check_d0ebfe740a93_31 e ∧
      e.confirms check_d0ebfe740a93_31.conduct = .no ∧ e.refutes check_d0ebfe740a93_31.conduct = .yes) ∧
    (review check_d0ebfe740a93_31 e = .conflict ↔ eligible check_d0ebfe740a93_31 e ∧
      e.confirms check_d0ebfe740a93_31.conduct = .yes ∧ e.refutes check_d0ebfe740a93_31.conduct = .yes) :=
  outcomes check_d0ebfe740a93_31 e
example : tests check_d0ebfe740a93_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第二十一条（节选）　新增加项目应当另行申请计量认证。
应为事项正反记录核对
-/
def check_8f2b8b2069c3_21 : Rule :=
  ⟨"新增加项目", .duty, "另行申请计量认证"⟩
theorem rule_8f2b8b2069c3_21 (e : Evidence) :
    (review check_8f2b8b2069c3_21 e = present check_8f2b8b2069c3_21.mode ↔ eligible check_8f2b8b2069c3_21 e ∧
      e.confirms check_8f2b8b2069c3_21.conduct = .yes ∧ e.refutes check_8f2b8b2069c3_21.conduct = .no) ∧
    (review check_8f2b8b2069c3_21 e = absent check_8f2b8b2069c3_21.mode ↔ eligible check_8f2b8b2069c3_21 e ∧
      e.confirms check_8f2b8b2069c3_21.conduct = .no ∧ e.refutes check_8f2b8b2069c3_21.conduct = .yes) ∧
    (review check_8f2b8b2069c3_21 e = .conflict ↔ eligible check_8f2b8b2069c3_21 e ∧
      e.confirms check_8f2b8b2069c3_21.conduct = .yes ∧ e.refutes check_8f2b8b2069c3_21.conduct = .yes) :=
  outcomes check_8f2b8b2069c3_21 e
example : tests check_8f2b8b2069c3_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
原文节选
第十条（节选）　实行电算化管理的部门，应当同时向审计部门提供电子计算机信息资料。
应为事项正反记录核对
-/
def check_e77297139ef6_10 : Rule :=
  ⟨"实行电算化管理的部门，", .duty, "同时向审计部门提供电子计算机信息资料"⟩
theorem rule_e77297139ef6_10 (e : Evidence) :
    (review check_e77297139ef6_10 e = present check_e77297139ef6_10.mode ↔ eligible check_e77297139ef6_10 e ∧
      e.confirms check_e77297139ef6_10.conduct = .yes ∧ e.refutes check_e77297139ef6_10.conduct = .no) ∧
    (review check_e77297139ef6_10 e = absent check_e77297139ef6_10.mode ↔ eligible check_e77297139ef6_10 e ∧
      e.confirms check_e77297139ef6_10.conduct = .no ∧ e.refutes check_e77297139ef6_10.conduct = .yes) ∧
    (review check_e77297139ef6_10 e = .conflict ↔ eligible check_e77297139ef6_10 e ∧
      e.confirms check_e77297139ef6_10.conduct = .yes ∧ e.refutes check_e77297139ef6_10.conduct = .yes) :=
  outcomes check_e77297139ef6_10 e
example : tests check_e77297139ef6_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第二十九条（节选）　县级以上人民政府对承担邮政普遍服务义务的邮政企业，应当给予必要的财力、物力扶持和其他政策优惠。
应为事项正反记录核对
-/
def check_1dd78c77459d_29 : Rule :=
  ⟨"县级以上人民政府对承担邮政普遍服务义务的邮政企业，", .duty, "给予必要的财力、物力扶持和其他政策优惠"⟩
theorem rule_1dd78c77459d_29 (e : Evidence) :
    (review check_1dd78c77459d_29 e = present check_1dd78c77459d_29.mode ↔ eligible check_1dd78c77459d_29 e ∧
      e.confirms check_1dd78c77459d_29.conduct = .yes ∧ e.refutes check_1dd78c77459d_29.conduct = .no) ∧
    (review check_1dd78c77459d_29 e = absent check_1dd78c77459d_29.mode ↔ eligible check_1dd78c77459d_29 e ∧
      e.confirms check_1dd78c77459d_29.conduct = .no ∧ e.refutes check_1dd78c77459d_29.conduct = .yes) ∧
    (review check_1dd78c77459d_29 e = .conflict ↔ eligible check_1dd78c77459d_29 e ∧
      e.confirms check_1dd78c77459d_29.conduct = .yes ∧ e.refutes check_1dd78c77459d_29.conduct = .yes) :=
  outcomes check_1dd78c77459d_29 e
example : tests check_1dd78c77459d_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第三十二条（节选）　承运邮件的铁路、公路、民航等运输单位，应当保证邮件安全，优先发运。
应为事项正反记录核对
-/
def check_1dd78c77459d_32 : Rule :=
  ⟨"承运邮件的铁路、公路、民航等运输单位，", .duty, "保证邮件安全，优先发运"⟩
theorem rule_1dd78c77459d_32 (e : Evidence) :
    (review check_1dd78c77459d_32 e = present check_1dd78c77459d_32.mode ↔ eligible check_1dd78c77459d_32 e ∧
      e.confirms check_1dd78c77459d_32.conduct = .yes ∧ e.refutes check_1dd78c77459d_32.conduct = .no) ∧
    (review check_1dd78c77459d_32 e = absent check_1dd78c77459d_32.mode ↔ eligible check_1dd78c77459d_32 e ∧
      e.confirms check_1dd78c77459d_32.conduct = .no ∧ e.refutes check_1dd78c77459d_32.conduct = .yes) ∧
    (review check_1dd78c77459d_32 e = .conflict ↔ eligible check_1dd78c77459d_32 e ∧
      e.confirms check_1dd78c77459d_32.conduct = .yes ∧ e.refutes check_1dd78c77459d_32.conduct = .yes) :=
  outcomes check_1dd78c77459d_32 e
example : tests check_1dd78c77459d_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第十六条（节选）　建立野生植物繁育基地、种质资源库或者迁地保护应当向省野生植物行政主管部门备案。
应为事项正反记录核对
-/
def check_dfa9e110d150_16 : Rule :=
  ⟨"建立野生植物繁育基地、种质资源库或者迁地保护", .duty, "向省野生植物行政主管部门备案"⟩
theorem rule_dfa9e110d150_16 (e : Evidence) :
    (review check_dfa9e110d150_16 e = present check_dfa9e110d150_16.mode ↔ eligible check_dfa9e110d150_16 e ∧
      e.confirms check_dfa9e110d150_16.conduct = .yes ∧ e.refutes check_dfa9e110d150_16.conduct = .no) ∧
    (review check_dfa9e110d150_16 e = absent check_dfa9e110d150_16.mode ↔ eligible check_dfa9e110d150_16 e ∧
      e.confirms check_dfa9e110d150_16.conduct = .no ∧ e.refutes check_dfa9e110d150_16.conduct = .yes) ∧
    (review check_dfa9e110d150_16 e = .conflict ↔ eligible check_dfa9e110d150_16 e ∧
      e.confirms check_dfa9e110d150_16.conduct = .yes ∧ e.refutes check_dfa9e110d150_16.conduct = .yes) :=
  outcomes check_dfa9e110d150_16 e
example : tests check_dfa9e110d150_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第二十八条（节选）　预算调整方案应当说明调整预算的原因、依据、项目、数额、收支平衡以及与调整有关的事项。
应为事项正反记录核对
-/
def check_6fa6cdae210a_28 : Rule :=
  ⟨"预算调整方案", .duty, "说明调整预算的原因、依据、项目、数额、收支平衡以及与调整有关的事项"⟩
theorem rule_6fa6cdae210a_28 (e : Evidence) :
    (review check_6fa6cdae210a_28 e = present check_6fa6cdae210a_28.mode ↔ eligible check_6fa6cdae210a_28 e ∧
      e.confirms check_6fa6cdae210a_28.conduct = .yes ∧ e.refutes check_6fa6cdae210a_28.conduct = .no) ∧
    (review check_6fa6cdae210a_28 e = absent check_6fa6cdae210a_28.mode ↔ eligible check_6fa6cdae210a_28 e ∧
      e.confirms check_6fa6cdae210a_28.conduct = .no ∧ e.refutes check_6fa6cdae210a_28.conduct = .yes) ∧
    (review check_6fa6cdae210a_28 e = .conflict ↔ eligible check_6fa6cdae210a_28 e ∧
      e.confirms check_6fa6cdae210a_28.conduct = .yes ∧ e.refutes check_6fa6cdae210a_28.conduct = .yes) :=
  outcomes check_6fa6cdae210a_28 e
example : tests check_6fa6cdae210a_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第四十五条（节选）　审计查出突出问题整改情况报告应当全面反映上一年度预算执行和其他财政收支审计查出突出问题的整改情况，对整改情况进行评价。
应为事项正反记录核对
-/
def check_6fa6cdae210a_45 : Rule :=
  ⟨"审计查出突出问题整改情况报告", .duty, "全面反映上一年度预算执行和其他财政收支审计查出突出问题的整改情况，对整改情况进行评价"⟩
theorem rule_6fa6cdae210a_45 (e : Evidence) :
    (review check_6fa6cdae210a_45 e = present check_6fa6cdae210a_45.mode ↔ eligible check_6fa6cdae210a_45 e ∧
      e.confirms check_6fa6cdae210a_45.conduct = .yes ∧ e.refutes check_6fa6cdae210a_45.conduct = .no) ∧
    (review check_6fa6cdae210a_45 e = absent check_6fa6cdae210a_45.mode ↔ eligible check_6fa6cdae210a_45 e ∧
      e.confirms check_6fa6cdae210a_45.conduct = .no ∧ e.refutes check_6fa6cdae210a_45.conduct = .yes) ∧
    (review check_6fa6cdae210a_45 e = .conflict ↔ eligible check_6fa6cdae210a_45 e ∧
      e.confirms check_6fa6cdae210a_45.conduct = .yes ∧ e.refutes check_6fa6cdae210a_45.conduct = .yes) :=
  outcomes check_6fa6cdae210a_45 e
example : tests check_6fa6cdae210a_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第八条（节选）　任何组织或者个人有权对食品小作坊、小餐饮和食品摊贩生产经营中的违法行为进行投诉和举报，依法向有关部门了解食品安全信息，对政府有关部门及其工作人员的执法行为和管理服务工作提出意见和建议。
权利行使正反记录核对
-/
def check_24bcf4fbd2f5_8 : Rule :=
  ⟨"任何组织或者个人", .right, "对食品小作坊、小餐饮和食品摊贩生产经营中的违法行为进行投诉和举报，依法向有关部门了解食品安全信息，对政府有关部门及其工作人员的执法行为和管理服务工作提出意见和建议"⟩
theorem rule_24bcf4fbd2f5_8 (e : Evidence) :
    (review check_24bcf4fbd2f5_8 e = present check_24bcf4fbd2f5_8.mode ↔ eligible check_24bcf4fbd2f5_8 e ∧
      e.confirms check_24bcf4fbd2f5_8.conduct = .yes ∧ e.refutes check_24bcf4fbd2f5_8.conduct = .no) ∧
    (review check_24bcf4fbd2f5_8 e = absent check_24bcf4fbd2f5_8.mode ↔ eligible check_24bcf4fbd2f5_8 e ∧
      e.confirms check_24bcf4fbd2f5_8.conduct = .no ∧ e.refutes check_24bcf4fbd2f5_8.conduct = .yes) ∧
    (review check_24bcf4fbd2f5_8 e = .conflict ↔ eligible check_24bcf4fbd2f5_8 e ∧
      e.confirms check_24bcf4fbd2f5_8.conduct = .yes ∧ e.refutes check_24bcf4fbd2f5_8.conduct = .yes) :=
  outcomes check_24bcf4fbd2f5_8 e
example : tests check_24bcf4fbd2f5_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第十条（节选）　食盐定点批发企业应当从食盐定点生产企业或者其他食盐定点批发企业购进食盐。
应为事项正反记录核对
-/
def check_3dbf31db2e1d_10 : Rule :=
  ⟨"食盐定点批发企业", .duty, "从食盐定点生产企业或者其他食盐定点批发企业购进食盐"⟩
theorem rule_3dbf31db2e1d_10 (e : Evidence) :
    (review check_3dbf31db2e1d_10 e = present check_3dbf31db2e1d_10.mode ↔ eligible check_3dbf31db2e1d_10 e ∧
      e.confirms check_3dbf31db2e1d_10.conduct = .yes ∧ e.refutes check_3dbf31db2e1d_10.conduct = .no) ∧
    (review check_3dbf31db2e1d_10 e = absent check_3dbf31db2e1d_10.mode ↔ eligible check_3dbf31db2e1d_10 e ∧
      e.confirms check_3dbf31db2e1d_10.conduct = .no ∧ e.refutes check_3dbf31db2e1d_10.conduct = .yes) ∧
    (review check_3dbf31db2e1d_10 e = .conflict ↔ eligible check_3dbf31db2e1d_10 e ∧
      e.confirms check_3dbf31db2e1d_10.conduct = .yes ∧ e.refutes check_3dbf31db2e1d_10.conduct = .yes) :=
  outcomes check_3dbf31db2e1d_10 e
example : tests check_3dbf31db2e1d_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第十一条（节选）　食盐定点批发企业在国家规定的范围内销售食盐，任何单位或者个人不得阻止或者限制。
禁止事项正反记录核对
-/
def check_3dbf31db2e1d_11 : Rule :=
  ⟨"食盐定点批发企业在国家规定的范围内销售食盐，任何单位或者个人", .ban, "阻止或者限制"⟩
theorem rule_3dbf31db2e1d_11 (e : Evidence) :
    (review check_3dbf31db2e1d_11 e = present check_3dbf31db2e1d_11.mode ↔ eligible check_3dbf31db2e1d_11 e ∧
      e.confirms check_3dbf31db2e1d_11.conduct = .yes ∧ e.refutes check_3dbf31db2e1d_11.conduct = .no) ∧
    (review check_3dbf31db2e1d_11 e = absent check_3dbf31db2e1d_11.mode ↔ eligible check_3dbf31db2e1d_11 e ∧
      e.confirms check_3dbf31db2e1d_11.conduct = .no ∧ e.refutes check_3dbf31db2e1d_11.conduct = .yes) ∧
    (review check_3dbf31db2e1d_11 e = .conflict ↔ eligible check_3dbf31db2e1d_11 e ∧
      e.confirms check_3dbf31db2e1d_11.conduct = .yes ∧ e.refutes check_3dbf31db2e1d_11.conduct = .yes) :=
  outcomes check_3dbf31db2e1d_11 e
example : tests check_3dbf31db2e1d_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第二十五条（节选）　经认定的高新技术产业发展项目所在企业，应当按照该项目当年销售收入3%至5%提取研究开发费，用于技术创新。
应为事项正反记录核对
-/
def check_28b65dc24aef_25 : Rule :=
  ⟨"经认定的高新技术产业发展项目所在企业，", .duty, "按照该项目当年销售收入3%至5%提取研究开发费，用于技术创新"⟩
theorem rule_28b65dc24aef_25 (e : Evidence) :
    (review check_28b65dc24aef_25 e = present check_28b65dc24aef_25.mode ↔ eligible check_28b65dc24aef_25 e ∧
      e.confirms check_28b65dc24aef_25.conduct = .yes ∧ e.refutes check_28b65dc24aef_25.conduct = .no) ∧
    (review check_28b65dc24aef_25 e = absent check_28b65dc24aef_25.mode ↔ eligible check_28b65dc24aef_25 e ∧
      e.confirms check_28b65dc24aef_25.conduct = .no ∧ e.refutes check_28b65dc24aef_25.conduct = .yes) ∧
    (review check_28b65dc24aef_25 e = .conflict ↔ eligible check_28b65dc24aef_25 e ∧
      e.confirms check_28b65dc24aef_25.conduct = .yes ∧ e.refutes check_28b65dc24aef_25.conduct = .yes) :=
  outcomes check_28b65dc24aef_25 e
example : tests check_28b65dc24aef_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第三十六条（节选）　单位对拥有自主知识产权职务成果的完成人和职务成果产业化做出重要贡献的人员，应当给予奖励。
应为事项正反记录核对
-/
def check_28b65dc24aef_36 : Rule :=
  ⟨"单位对拥有自主知识产权职务成果的完成人和职务成果产业化做出重要贡献的人员，", .duty, "给予奖励"⟩
theorem rule_28b65dc24aef_36 (e : Evidence) :
    (review check_28b65dc24aef_36 e = present check_28b65dc24aef_36.mode ↔ eligible check_28b65dc24aef_36 e ∧
      e.confirms check_28b65dc24aef_36.conduct = .yes ∧ e.refutes check_28b65dc24aef_36.conduct = .no) ∧
    (review check_28b65dc24aef_36 e = absent check_28b65dc24aef_36.mode ↔ eligible check_28b65dc24aef_36 e ∧
      e.confirms check_28b65dc24aef_36.conduct = .no ∧ e.refutes check_28b65dc24aef_36.conduct = .yes) ∧
    (review check_28b65dc24aef_36 e = .conflict ↔ eligible check_28b65dc24aef_36 e ∧
      e.confirms check_28b65dc24aef_36.conduct = .yes ∧ e.refutes check_28b65dc24aef_36.conduct = .yes) :=
  outcomes check_28b65dc24aef_36 e
example : tests check_28b65dc24aef_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
