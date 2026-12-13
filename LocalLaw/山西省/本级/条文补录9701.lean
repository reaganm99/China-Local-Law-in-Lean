import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文节选
第十七条（节选）　引黄工程沿线直接或者间接向水体排放污染物的单位，应当按照国家有关规定限期治理，使排放的污染物符合国家或者地方规定的排放标准。
应为事项正反记录核对
-/
def check_8e94426cd2ad_17 : Rule :=
  ⟨"引黄工程沿线直接或者间接向水体排放污染物的单位，", .duty, "按照国家有关规定限期治理，使排放的污染物符合国家或者地方规定的排放标准"⟩
theorem rule_8e94426cd2ad_17 (e : Evidence) :
    (review check_8e94426cd2ad_17 e = present check_8e94426cd2ad_17.mode ↔ eligible check_8e94426cd2ad_17 e ∧
      e.confirms check_8e94426cd2ad_17.conduct = .yes ∧ e.refutes check_8e94426cd2ad_17.conduct = .no) ∧
    (review check_8e94426cd2ad_17 e = absent check_8e94426cd2ad_17.mode ↔ eligible check_8e94426cd2ad_17 e ∧
      e.confirms check_8e94426cd2ad_17.conduct = .no ∧ e.refutes check_8e94426cd2ad_17.conduct = .yes) ∧
    (review check_8e94426cd2ad_17 e = .conflict ↔ eligible check_8e94426cd2ad_17 e ∧
      e.confirms check_8e94426cd2ad_17.conduct = .yes ∧ e.refutes check_8e94426cd2ad_17.conduct = .yes) :=
  outcomes check_8e94426cd2ad_17 e
example : tests check_8e94426cd2ad_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文节选
第二十四条（节选）　用人单位招用从事涉及公共安全、人身健康、生命财产安全等特殊工种的劳动者，应当招用依法取得相应职业资格证书的人员。
应为事项正反记录核对
-/
def check_39fb2ca919f5_24 : Rule :=
  ⟨"用人单位招用从事涉及公共安全、人身健康、生命财产安全等特殊工种的劳动者，", .duty, "招用依法取得相应职业资格证书的人员"⟩
theorem rule_39fb2ca919f5_24 (e : Evidence) :
    (review check_39fb2ca919f5_24 e = present check_39fb2ca919f5_24.mode ↔ eligible check_39fb2ca919f5_24 e ∧
      e.confirms check_39fb2ca919f5_24.conduct = .yes ∧ e.refutes check_39fb2ca919f5_24.conduct = .no) ∧
    (review check_39fb2ca919f5_24 e = absent check_39fb2ca919f5_24.mode ↔ eligible check_39fb2ca919f5_24 e ∧
      e.confirms check_39fb2ca919f5_24.conduct = .no ∧ e.refutes check_39fb2ca919f5_24.conduct = .yes) ∧
    (review check_39fb2ca919f5_24 e = .conflict ↔ eligible check_39fb2ca919f5_24 e ∧
      e.confirms check_39fb2ca919f5_24.conduct = .yes ∧ e.refutes check_39fb2ca919f5_24.conduct = .yes) :=
  outcomes check_39fb2ca919f5_24 e
example : tests check_39fb2ca919f5_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第四十条（节选）　常务委员会分组会议对议案或者报告进行审议的时候，有关单位应当派人到会听取意见，回答询问。
应为事项正反记录核对
-/
def check_b7c33371cae0_40 : Rule :=
  ⟨"常务委员会分组会议对议案或者报告进行审议的时候，有关单位", .duty, "派人到会听取意见，回答询问"⟩
theorem rule_b7c33371cae0_40 (e : Evidence) :
    (review check_b7c33371cae0_40 e = present check_b7c33371cae0_40.mode ↔ eligible check_b7c33371cae0_40 e ∧
      e.confirms check_b7c33371cae0_40.conduct = .yes ∧ e.refutes check_b7c33371cae0_40.conduct = .no) ∧
    (review check_b7c33371cae0_40 e = absent check_b7c33371cae0_40.mode ↔ eligible check_b7c33371cae0_40 e ∧
      e.confirms check_b7c33371cae0_40.conduct = .no ∧ e.refutes check_b7c33371cae0_40.conduct = .yes) ∧
    (review check_b7c33371cae0_40 e = .conflict ↔ eligible check_b7c33371cae0_40 e ∧
      e.confirms check_b7c33371cae0_40.conduct = .yes ∧ e.refutes check_b7c33371cae0_40.conduct = .yes) :=
  outcomes check_b7c33371cae0_40 e
example : tests check_b7c33371cae0_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第二十二条（节选）　代表大会会议应当推广和运用信息技术，提高会议的信息化水平，为代表履职提供便利和服务。
应为事项正反记录核对
-/
def check_0e2a86c0d302_22 : Rule :=
  ⟨"代表大会会议", .duty, "推广和运用信息技术，提高会议的信息化水平，为代表履职提供便利和服务"⟩
theorem rule_0e2a86c0d302_22 (e : Evidence) :
    (review check_0e2a86c0d302_22 e = present check_0e2a86c0d302_22.mode ↔ eligible check_0e2a86c0d302_22 e ∧
      e.confirms check_0e2a86c0d302_22.conduct = .yes ∧ e.refutes check_0e2a86c0d302_22.conduct = .no) ∧
    (review check_0e2a86c0d302_22 e = absent check_0e2a86c0d302_22.mode ↔ eligible check_0e2a86c0d302_22 e ∧
      e.confirms check_0e2a86c0d302_22.conduct = .no ∧ e.refutes check_0e2a86c0d302_22.conduct = .yes) ∧
    (review check_0e2a86c0d302_22 e = .conflict ↔ eligible check_0e2a86c0d302_22 e ∧
      e.confirms check_0e2a86c0d302_22.conduct = .yes ∧ e.refutes check_0e2a86c0d302_22.conduct = .yes) :=
  outcomes check_0e2a86c0d302_22 e
example : tests check_0e2a86c0d302_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第十条（节选）　依法享有政治权利并与企业建立劳动关系的职工，可以当选为职工代表。
可选事项正反记录核对
-/
def check_eae9ad3893a9_10 : Rule :=
  ⟨"依法享有政治权利并与企业建立劳动关系的职工，", .choice, "当选为职工代表"⟩
theorem rule_eae9ad3893a9_10 (e : Evidence) :
    (review check_eae9ad3893a9_10 e = present check_eae9ad3893a9_10.mode ↔ eligible check_eae9ad3893a9_10 e ∧
      e.confirms check_eae9ad3893a9_10.conduct = .yes ∧ e.refutes check_eae9ad3893a9_10.conduct = .no) ∧
    (review check_eae9ad3893a9_10 e = absent check_eae9ad3893a9_10.mode ↔ eligible check_eae9ad3893a9_10 e ∧
      e.confirms check_eae9ad3893a9_10.conduct = .no ∧ e.refutes check_eae9ad3893a9_10.conduct = .yes) ∧
    (review check_eae9ad3893a9_10 e = .conflict ↔ eligible check_eae9ad3893a9_10 e ∧
      e.confirms check_eae9ad3893a9_10.conduct = .yes ∧ e.refutes check_eae9ad3893a9_10.conduct = .yes) :=
  outcomes check_eae9ad3893a9_10 e
example : tests check_eae9ad3893a9_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第三十二条（节选）　省人民政府应当依托一体化在线政务服务平台，推进全省政务信息系统整合，推动多终端数据对接，实行专业化运营服务。
应为事项正反记录核对
-/
def check_1d01b2bea735_32 : Rule :=
  ⟨"省人民政府", .duty, "依托一体化在线政务服务平台，推进全省政务信息系统整合，推动多终端数据对接，实行专业化运营服务"⟩
theorem rule_1d01b2bea735_32 (e : Evidence) :
    (review check_1d01b2bea735_32 e = present check_1d01b2bea735_32.mode ↔ eligible check_1d01b2bea735_32 e ∧
      e.confirms check_1d01b2bea735_32.conduct = .yes ∧ e.refutes check_1d01b2bea735_32.conduct = .no) ∧
    (review check_1d01b2bea735_32 e = absent check_1d01b2bea735_32.mode ↔ eligible check_1d01b2bea735_32 e ∧
      e.confirms check_1d01b2bea735_32.conduct = .no ∧ e.refutes check_1d01b2bea735_32.conduct = .yes) ∧
    (review check_1d01b2bea735_32 e = .conflict ↔ eligible check_1d01b2bea735_32 e ∧
      e.confirms check_1d01b2bea735_32.conduct = .yes ∧ e.refutes check_1d01b2bea735_32.conduct = .yes) :=
  outcomes check_1d01b2bea735_32 e
example : tests check_1d01b2bea735_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第十三条（节选）　传统村落保护应当对选址格局、传统建筑、历史风貌及其周边环境、景观要素实施整体保护。
应为事项正反记录核对
-/
def check_21c924dc56f4_13 : Rule :=
  ⟨"传统村落保护", .duty, "对选址格局、传统建筑、历史风貌及其周边环境、景观要素实施整体保护"⟩
theorem rule_21c924dc56f4_13 (e : Evidence) :
    (review check_21c924dc56f4_13 e = present check_21c924dc56f4_13.mode ↔ eligible check_21c924dc56f4_13 e ∧
      e.confirms check_21c924dc56f4_13.conduct = .yes ∧ e.refutes check_21c924dc56f4_13.conduct = .no) ∧
    (review check_21c924dc56f4_13 e = absent check_21c924dc56f4_13.mode ↔ eligible check_21c924dc56f4_13 e ∧
      e.confirms check_21c924dc56f4_13.conduct = .no ∧ e.refutes check_21c924dc56f4_13.conduct = .yes) ∧
    (review check_21c924dc56f4_13 e = .conflict ↔ eligible check_21c924dc56f4_13 e ∧
      e.confirms check_21c924dc56f4_13.conduct = .yes ∧ e.refutes check_21c924dc56f4_13.conduct = .yes) :=
  outcomes check_21c924dc56f4_13 e
example : tests check_21c924dc56f4_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第六条（节选）　编制公路规划应当遵循科学合理、注重效益、适度超前、节约资源、保护生态环境的原则，并与国家公路规划和其他方式的交通运输发展规划及城乡规划、土地利用总体规划等专项规划相衔接。
应为事项正反记录核对
-/
def check_42190a381f1e_6 : Rule :=
  ⟨"编制公路规划", .duty, "遵循科学合理、注重效益、适度超前、节约资源、保护生态环境的原则，并与国家公路规划和其他方式的交通运输发展规划及城乡规划、土地利用总体规划等专项规划相衔接"⟩
theorem rule_42190a381f1e_6 (e : Evidence) :
    (review check_42190a381f1e_6 e = present check_42190a381f1e_6.mode ↔ eligible check_42190a381f1e_6 e ∧
      e.confirms check_42190a381f1e_6.conduct = .yes ∧ e.refutes check_42190a381f1e_6.conduct = .no) ∧
    (review check_42190a381f1e_6 e = absent check_42190a381f1e_6.mode ↔ eligible check_42190a381f1e_6 e ∧
      e.confirms check_42190a381f1e_6.conduct = .no ∧ e.refutes check_42190a381f1e_6.conduct = .yes) ∧
    (review check_42190a381f1e_6 e = .conflict ↔ eligible check_42190a381f1e_6 e ∧
      e.confirms check_42190a381f1e_6.conduct = .yes ∧ e.refutes check_42190a381f1e_6.conduct = .yes) :=
  outcomes check_42190a381f1e_6 e
example : tests check_42190a381f1e_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第八条（节选）　公路建设应当按照国家和省规定的基本建设程序、技术标准和建设工程有关规定执行。
应为事项正反记录核对
-/
def check_42190a381f1e_8 : Rule :=
  ⟨"公路建设", .duty, "按照国家和省规定的基本建设程序、技术标准和建设工程有关规定执行"⟩
theorem rule_42190a381f1e_8 (e : Evidence) :
    (review check_42190a381f1e_8 e = present check_42190a381f1e_8.mode ↔ eligible check_42190a381f1e_8 e ∧
      e.confirms check_42190a381f1e_8.conduct = .yes ∧ e.refutes check_42190a381f1e_8.conduct = .no) ∧
    (review check_42190a381f1e_8 e = absent check_42190a381f1e_8.mode ↔ eligible check_42190a381f1e_8 e ∧
      e.confirms check_42190a381f1e_8.conduct = .no ∧ e.refutes check_42190a381f1e_8.conduct = .yes) ∧
    (review check_42190a381f1e_8 e = .conflict ↔ eligible check_42190a381f1e_8 e ∧
      e.confirms check_42190a381f1e_8.conduct = .yes ∧ e.refutes check_42190a381f1e_8.conduct = .yes) :=
  outcomes check_42190a381f1e_8 e
example : tests check_42190a381f1e_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第二十七条（节选）　通过互联网等信息网络销售农作物种子的，经营者应当依法取得农作物种子生产经营许可证或者依法备案，建立和保存种子生产经营档案，出具纸质发票或者电子发票等购货凭证，保证可追溯。
应为事项正反记录核对
-/
def check_9b896986ddf7_27 : Rule :=
  ⟨"通过互联网等信息网络销售农作物种子的，经营者", .duty, "依法取得农作物种子生产经营许可证或者依法备案，建立和保存种子生产经营档案，出具纸质发票或者电子发票等购货凭证，保证可追溯"⟩
theorem rule_9b896986ddf7_27 (e : Evidence) :
    (review check_9b896986ddf7_27 e = present check_9b896986ddf7_27.mode ↔ eligible check_9b896986ddf7_27 e ∧
      e.confirms check_9b896986ddf7_27.conduct = .yes ∧ e.refutes check_9b896986ddf7_27.conduct = .no) ∧
    (review check_9b896986ddf7_27 e = absent check_9b896986ddf7_27.mode ↔ eligible check_9b896986ddf7_27 e ∧
      e.confirms check_9b896986ddf7_27.conduct = .no ∧ e.refutes check_9b896986ddf7_27.conduct = .yes) ∧
    (review check_9b896986ddf7_27 e = .conflict ↔ eligible check_9b896986ddf7_27 e ∧
      e.confirms check_9b896986ddf7_27.conduct = .yes ∧ e.refutes check_9b896986ddf7_27.conduct = .yes) :=
  outcomes check_9b896986ddf7_27 e
example : tests check_9b896986ddf7_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第七条（节选）　各级人民政府应当建立公平竞争的就业制度和城乡统一的劳动力市场，使农民工与城市职工享有同等的权利和义务。
应为事项正反记录核对
-/
def check_18d161dd8ce5_7 : Rule :=
  ⟨"各级人民政府", .duty, "建立公平竞争的就业制度和城乡统一的劳动力市场，使农民工与城市职工享有同等的权利和义务"⟩
theorem rule_18d161dd8ce5_7 (e : Evidence) :
    (review check_18d161dd8ce5_7 e = present check_18d161dd8ce5_7.mode ↔ eligible check_18d161dd8ce5_7 e ∧
      e.confirms check_18d161dd8ce5_7.conduct = .yes ∧ e.refutes check_18d161dd8ce5_7.conduct = .no) ∧
    (review check_18d161dd8ce5_7 e = absent check_18d161dd8ce5_7.mode ↔ eligible check_18d161dd8ce5_7 e ∧
      e.confirms check_18d161dd8ce5_7.conduct = .no ∧ e.refutes check_18d161dd8ce5_7.conduct = .yes) ∧
    (review check_18d161dd8ce5_7 e = .conflict ↔ eligible check_18d161dd8ce5_7 e ∧
      e.confirms check_18d161dd8ce5_7.conduct = .yes ∧ e.refutes check_18d161dd8ce5_7.conduct = .yes) :=
  outcomes check_18d161dd8ce5_7 e
example : tests check_18d161dd8ce5_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第十七条（节选）　在不影响国家安全、国家利益、重大社会公共利益的前提下，科学技术人员可以与项目承担单位依法约定职务创新成果的归属、使用、处置和收益分配等事项。
可选事项正反记录核对
-/
def check_2a89dd8dc4c4_17 : Rule :=
  ⟨"在不影响国家安全、国家利益、重大社会公共利益的前提下，科学技术人员", .choice, "与项目承担单位依法约定职务创新成果的归属、使用、处置和收益分配等事项"⟩
theorem rule_2a89dd8dc4c4_17 (e : Evidence) :
    (review check_2a89dd8dc4c4_17 e = present check_2a89dd8dc4c4_17.mode ↔ eligible check_2a89dd8dc4c4_17 e ∧
      e.confirms check_2a89dd8dc4c4_17.conduct = .yes ∧ e.refutes check_2a89dd8dc4c4_17.conduct = .no) ∧
    (review check_2a89dd8dc4c4_17 e = absent check_2a89dd8dc4c4_17.mode ↔ eligible check_2a89dd8dc4c4_17 e ∧
      e.confirms check_2a89dd8dc4c4_17.conduct = .no ∧ e.refutes check_2a89dd8dc4c4_17.conduct = .yes) ∧
    (review check_2a89dd8dc4c4_17 e = .conflict ↔ eligible check_2a89dd8dc4c4_17 e ∧
      e.confirms check_2a89dd8dc4c4_17.conduct = .yes ∧ e.refutes check_2a89dd8dc4c4_17.conduct = .yes) :=
  outcomes check_2a89dd8dc4c4_17 e
example : tests check_2a89dd8dc4c4_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第四条（节选）　工会应当帮助、指导劳动者与用人单位依法订立和履行劳动合同，对用人单位制定劳动规章制度的情况和履行劳动合同的情况进行监督，并与用人单位建立集体协商机制，维护劳动者的合法权益。
应为事项正反记录核对
-/
def check_7eb5d47f2ead_4 : Rule :=
  ⟨"工会", .duty, "帮助、指导劳动者与用人单位依法订立和履行劳动合同，对用人单位制定劳动规章制度的情况和履行劳动合同的情况进行监督，并与用人单位建立集体协商机制，维护劳动者的合法权益"⟩
theorem rule_7eb5d47f2ead_4 (e : Evidence) :
    (review check_7eb5d47f2ead_4 e = present check_7eb5d47f2ead_4.mode ↔ eligible check_7eb5d47f2ead_4 e ∧
      e.confirms check_7eb5d47f2ead_4.conduct = .yes ∧ e.refutes check_7eb5d47f2ead_4.conduct = .no) ∧
    (review check_7eb5d47f2ead_4 e = absent check_7eb5d47f2ead_4.mode ↔ eligible check_7eb5d47f2ead_4 e ∧
      e.confirms check_7eb5d47f2ead_4.conduct = .no ∧ e.refutes check_7eb5d47f2ead_4.conduct = .yes) ∧
    (review check_7eb5d47f2ead_4 e = .conflict ↔ eligible check_7eb5d47f2ead_4 e ∧
      e.confirms check_7eb5d47f2ead_4.conduct = .yes ∧ e.refutes check_7eb5d47f2ead_4.conduct = .yes) :=
  outcomes check_7eb5d47f2ead_4 e
example : tests check_7eb5d47f2ead_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第二十条（节选）　历史文化名城、名镇、名村和街区保护规划应当依据传统格局和历史风貌，体现地方特色，注重山水林田保护。
应为事项正反记录核对
-/
def check_19d203796cb7_20 : Rule :=
  ⟨"历史文化名城、名镇、名村和街区保护规划", .duty, "依据传统格局和历史风貌，体现地方特色，注重山水林田保护"⟩
theorem rule_19d203796cb7_20 (e : Evidence) :
    (review check_19d203796cb7_20 e = present check_19d203796cb7_20.mode ↔ eligible check_19d203796cb7_20 e ∧
      e.confirms check_19d203796cb7_20.conduct = .yes ∧ e.refutes check_19d203796cb7_20.conduct = .no) ∧
    (review check_19d203796cb7_20 e = absent check_19d203796cb7_20.mode ↔ eligible check_19d203796cb7_20 e ∧
      e.confirms check_19d203796cb7_20.conduct = .no ∧ e.refutes check_19d203796cb7_20.conduct = .yes) ∧
    (review check_19d203796cb7_20 e = .conflict ↔ eligible check_19d203796cb7_20 e ∧
      e.confirms check_19d203796cb7_20.conduct = .yes ∧ e.refutes check_19d203796cb7_20.conduct = .yes) :=
  outcomes check_19d203796cb7_20 e
example : tests check_19d203796cb7_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会监督司法工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8
原文节选
第十四条（节选）　检察机关应当将抗诉书和纠正违法通知书等法律监督文书抄送同级人民代表大会内务司法委员会或者常务委员会有关工作机构。
应为事项正反记录核对
-/
def check_2645c4bd67ee_14 : Rule :=
  ⟨"检察机关", .duty, "将抗诉书和纠正违法通知书等法律监督文书抄送同级人民代表大会内务司法委员会或者常务委员会有关工作机构"⟩
theorem rule_2645c4bd67ee_14 (e : Evidence) :
    (review check_2645c4bd67ee_14 e = present check_2645c4bd67ee_14.mode ↔ eligible check_2645c4bd67ee_14 e ∧
      e.confirms check_2645c4bd67ee_14.conduct = .yes ∧ e.refutes check_2645c4bd67ee_14.conduct = .no) ∧
    (review check_2645c4bd67ee_14 e = absent check_2645c4bd67ee_14.mode ↔ eligible check_2645c4bd67ee_14 e ∧
      e.confirms check_2645c4bd67ee_14.conduct = .no ∧ e.refutes check_2645c4bd67ee_14.conduct = .yes) ∧
    (review check_2645c4bd67ee_14 e = .conflict ↔ eligible check_2645c4bd67ee_14 e ∧
      e.confirms check_2645c4bd67ee_14.conduct = .yes ∧ e.refutes check_2645c4bd67ee_14.conduct = .yes) :=
  outcomes check_2645c4bd67ee_14 e
example : tests check_2645c4bd67ee_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第二十一条（节选）　选举县、不设区的市、市辖区人民代表大会代表和选举乡、镇人民代表大会代表，应当分别划分选区。
应为事项正反记录核对
-/
def check_4d4f4eb0ccae_21 : Rule :=
  ⟨"选举县、不设区的市、市辖区人民代表大会代表和选举乡、镇人民代表大会代表，", .duty, "分别划分选区"⟩
theorem rule_4d4f4eb0ccae_21 (e : Evidence) :
    (review check_4d4f4eb0ccae_21 e = present check_4d4f4eb0ccae_21.mode ↔ eligible check_4d4f4eb0ccae_21 e ∧
      e.confirms check_4d4f4eb0ccae_21.conduct = .yes ∧ e.refutes check_4d4f4eb0ccae_21.conduct = .no) ∧
    (review check_4d4f4eb0ccae_21 e = absent check_4d4f4eb0ccae_21.mode ↔ eligible check_4d4f4eb0ccae_21 e ∧
      e.confirms check_4d4f4eb0ccae_21.conduct = .no ∧ e.refutes check_4d4f4eb0ccae_21.conduct = .yes) ∧
    (review check_4d4f4eb0ccae_21 e = .conflict ↔ eligible check_4d4f4eb0ccae_21 e ∧
      e.confirms check_4d4f4eb0ccae_21.conduct = .yes ∧ e.refutes check_4d4f4eb0ccae_21.conduct = .yes) :=
  outcomes check_4d4f4eb0ccae_21 e
example : tests check_4d4f4eb0ccae_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第三十八条（节选）　选举委员会或者人民代表大会主席团应当采取多种形式向选民或者代表介绍代表候选人的情况。
应为事项正反记录核对
-/
def check_4d4f4eb0ccae_38 : Rule :=
  ⟨"选举委员会或者人民代表大会主席团", .duty, "采取多种形式向选民或者代表介绍代表候选人的情况"⟩
theorem rule_4d4f4eb0ccae_38 (e : Evidence) :
    (review check_4d4f4eb0ccae_38 e = present check_4d4f4eb0ccae_38.mode ↔ eligible check_4d4f4eb0ccae_38 e ∧
      e.confirms check_4d4f4eb0ccae_38.conduct = .yes ∧ e.refutes check_4d4f4eb0ccae_38.conduct = .no) ∧
    (review check_4d4f4eb0ccae_38 e = absent check_4d4f4eb0ccae_38.mode ↔ eligible check_4d4f4eb0ccae_38 e ∧
      e.confirms check_4d4f4eb0ccae_38.conduct = .no ∧ e.refutes check_4d4f4eb0ccae_38.conduct = .yes) ∧
    (review check_4d4f4eb0ccae_38 e = .conflict ↔ eligible check_4d4f4eb0ccae_38 e ∧
      e.confirms check_4d4f4eb0ccae_38.conduct = .yes ∧ e.refutes check_4d4f4eb0ccae_38.conduct = .yes) :=
  outcomes check_4d4f4eb0ccae_38 e
example : tests check_4d4f4eb0ccae_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第四十八条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
应为事项正反记录核对
-/
def check_4d4f4eb0ccae_48 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_4d4f4eb0ccae_48 (e : Evidence) :
    (review check_4d4f4eb0ccae_48 e = present check_4d4f4eb0ccae_48.mode ↔ eligible check_4d4f4eb0ccae_48 e ∧
      e.confirms check_4d4f4eb0ccae_48.conduct = .yes ∧ e.refutes check_4d4f4eb0ccae_48.conduct = .no) ∧
    (review check_4d4f4eb0ccae_48 e = absent check_4d4f4eb0ccae_48.mode ↔ eligible check_4d4f4eb0ccae_48 e ∧
      e.confirms check_4d4f4eb0ccae_48.conduct = .no ∧ e.refutes check_4d4f4eb0ccae_48.conduct = .yes) ∧
    (review check_4d4f4eb0ccae_48 e = .conflict ↔ eligible check_4d4f4eb0ccae_48 e ∧
      e.confirms check_4d4f4eb0ccae_48.conduct = .yes ∧ e.refutes check_4d4f4eb0ccae_48.conduct = .yes) :=
  outcomes check_4d4f4eb0ccae_48 e
example : tests check_4d4f4eb0ccae_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文节选
第二十四条（节选）　社科联或者其他承担哲学社会科学普及工作的机构应当聘任哲学社会科学普及指导员，指导开展哲学社会科学普及活动。
应为事项正反记录核对
-/
def check_2ea40d7bdc68_24 : Rule :=
  ⟨"社科联或者其他承担哲学社会科学普及工作的机构", .duty, "聘任哲学社会科学普及指导员，指导开展哲学社会科学普及活动"⟩
theorem rule_2ea40d7bdc68_24 (e : Evidence) :
    (review check_2ea40d7bdc68_24 e = present check_2ea40d7bdc68_24.mode ↔ eligible check_2ea40d7bdc68_24 e ∧
      e.confirms check_2ea40d7bdc68_24.conduct = .yes ∧ e.refutes check_2ea40d7bdc68_24.conduct = .no) ∧
    (review check_2ea40d7bdc68_24 e = absent check_2ea40d7bdc68_24.mode ↔ eligible check_2ea40d7bdc68_24 e ∧
      e.confirms check_2ea40d7bdc68_24.conduct = .no ∧ e.refutes check_2ea40d7bdc68_24.conduct = .yes) ∧
    (review check_2ea40d7bdc68_24 e = .conflict ↔ eligible check_2ea40d7bdc68_24 e ∧
      e.confirms check_2ea40d7bdc68_24.conduct = .yes ∧ e.refutes check_2ea40d7bdc68_24.conduct = .yes) :=
  outcomes check_2ea40d7bdc68_24 e
example : tests check_2ea40d7bdc68_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第三十三条（节选）　因用水单位和个人造成无法抄表计量的，供水单位有权要求其限期改正。
权利行使正反记录核对
-/
def check_30a492a1f802_33 : Rule :=
  ⟨"因用水单位和个人造成无法抄表计量的，供水单位", .right, "要求其限期改正"⟩
theorem rule_30a492a1f802_33 (e : Evidence) :
    (review check_30a492a1f802_33 e = present check_30a492a1f802_33.mode ↔ eligible check_30a492a1f802_33 e ∧
      e.confirms check_30a492a1f802_33.conduct = .yes ∧ e.refutes check_30a492a1f802_33.conduct = .no) ∧
    (review check_30a492a1f802_33 e = absent check_30a492a1f802_33.mode ↔ eligible check_30a492a1f802_33 e ∧
      e.confirms check_30a492a1f802_33.conduct = .no ∧ e.refutes check_30a492a1f802_33.conduct = .yes) ∧
    (review check_30a492a1f802_33 e = .conflict ↔ eligible check_30a492a1f802_33 e ∧
      e.confirms check_30a492a1f802_33.conduct = .yes ∧ e.refutes check_30a492a1f802_33.conduct = .yes) :=
  outcomes check_30a492a1f802_33 e
example : tests check_30a492a1f802_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第十三条（节选）　房地产转让合同应当载明当事人的姓名或者名称、住所，房地产的基本情况、成交价格，当事人的权利、义务及违约责任，土地使用权取得的方式、使用性质和剩余使用年限等内容。
应为事项正反记录核对
-/
def check_f9c337ff9d6b_13 : Rule :=
  ⟨"房地产转让合同", .duty, "载明当事人的姓名或者名称、住所，房地产的基本情况、成交价格，当事人的权利、义务及违约责任，土地使用权取得的方式、使用性质和剩余使用年限等内容"⟩
theorem rule_f9c337ff9d6b_13 (e : Evidence) :
    (review check_f9c337ff9d6b_13 e = present check_f9c337ff9d6b_13.mode ↔ eligible check_f9c337ff9d6b_13 e ∧
      e.confirms check_f9c337ff9d6b_13.conduct = .yes ∧ e.refutes check_f9c337ff9d6b_13.conduct = .no) ∧
    (review check_f9c337ff9d6b_13 e = absent check_f9c337ff9d6b_13.mode ↔ eligible check_f9c337ff9d6b_13 e ∧
      e.confirms check_f9c337ff9d6b_13.conduct = .no ∧ e.refutes check_f9c337ff9d6b_13.conduct = .yes) ∧
    (review check_f9c337ff9d6b_13 e = .conflict ↔ eligible check_f9c337ff9d6b_13 e ∧
      e.confirms check_f9c337ff9d6b_13.conduct = .yes ∧ e.refutes check_f9c337ff9d6b_13.conduct = .yes) :=
  outcomes check_f9c337ff9d6b_13 e
example : tests check_f9c337ff9d6b_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第二十二条（节选）　商品房交付使用后，买受人认为主体结构质量不合格的，可以委托具有相应资质的工程质量检测机构进行鉴定。
可选事项正反记录核对
-/
def check_f9c337ff9d6b_22 : Rule :=
  ⟨"商品房交付使用后，买受人认为主体结构质量不合格的，", .choice, "委托具有相应资质的工程质量检测机构进行鉴定"⟩
theorem rule_f9c337ff9d6b_22 (e : Evidence) :
    (review check_f9c337ff9d6b_22 e = present check_f9c337ff9d6b_22.mode ↔ eligible check_f9c337ff9d6b_22 e ∧
      e.confirms check_f9c337ff9d6b_22.conduct = .yes ∧ e.refutes check_f9c337ff9d6b_22.conduct = .no) ∧
    (review check_f9c337ff9d6b_22 e = absent check_f9c337ff9d6b_22.mode ↔ eligible check_f9c337ff9d6b_22 e ∧
      e.confirms check_f9c337ff9d6b_22.conduct = .no ∧ e.refutes check_f9c337ff9d6b_22.conduct = .yes) ∧
    (review check_f9c337ff9d6b_22 e = .conflict ↔ eligible check_f9c337ff9d6b_22 e ∧
      e.confirms check_f9c337ff9d6b_22.conduct = .yes ∧ e.refutes check_f9c337ff9d6b_22.conduct = .yes) :=
  outcomes check_f9c337ff9d6b_22 e
example : tests check_f9c337ff9d6b_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第三十五条（节选）　省人民政府自然资源部门应当制定具体规则，明确建筑用途转换和土地用途兼容使用的正负面清单、比例管控等政策要求，报省人民政府批准后实施。
应为事项正反记录核对
-/
def check_4f5332f62436_35 : Rule :=
  ⟨"省人民政府自然资源部门", .duty, "制定具体规则，明确建筑用途转换和土地用途兼容使用的正负面清单、比例管控等政策要求，报省人民政府批准后实施"⟩
theorem rule_4f5332f62436_35 (e : Evidence) :
    (review check_4f5332f62436_35 e = present check_4f5332f62436_35.mode ↔ eligible check_4f5332f62436_35 e ∧
      e.confirms check_4f5332f62436_35.conduct = .yes ∧ e.refutes check_4f5332f62436_35.conduct = .no) ∧
    (review check_4f5332f62436_35 e = absent check_4f5332f62436_35.mode ↔ eligible check_4f5332f62436_35 e ∧
      e.confirms check_4f5332f62436_35.conduct = .no ∧ e.refutes check_4f5332f62436_35.conduct = .yes) ∧
    (review check_4f5332f62436_35 e = .conflict ↔ eligible check_4f5332f62436_35 e ∧
      e.confirms check_4f5332f62436_35.conduct = .yes ∧ e.refutes check_4f5332f62436_35.conduct = .yes) :=
  outcomes check_4f5332f62436_35 e
example : tests check_4f5332f62436_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第二十六条（节选）　外商投资企业工会应当教育职工遵守法律、法规和政策，认真履行劳动合同，遵守劳动纪律，爱护企业财产，完成劳动任务。
应为事项正反记录核对
-/
def check_0fb94d727ff2_26 : Rule :=
  ⟨"外商投资企业工会", .duty, "教育职工遵守法律、法规和政策，认真履行劳动合同，遵守劳动纪律，爱护企业财产，完成劳动任务"⟩
theorem rule_0fb94d727ff2_26 (e : Evidence) :
    (review check_0fb94d727ff2_26 e = present check_0fb94d727ff2_26.mode ↔ eligible check_0fb94d727ff2_26 e ∧
      e.confirms check_0fb94d727ff2_26.conduct = .yes ∧ e.refutes check_0fb94d727ff2_26.conduct = .no) ∧
    (review check_0fb94d727ff2_26 e = absent check_0fb94d727ff2_26.mode ↔ eligible check_0fb94d727ff2_26 e ∧
      e.confirms check_0fb94d727ff2_26.conduct = .no ∧ e.refutes check_0fb94d727ff2_26.conduct = .yes) ∧
    (review check_0fb94d727ff2_26 e = .conflict ↔ eligible check_0fb94d727ff2_26 e ∧
      e.confirms check_0fb94d727ff2_26.conduct = .yes ∧ e.refutes check_0fb94d727ff2_26.conduct = .yes) :=
  outcomes check_0fb94d727ff2_26 e
example : tests check_0fb94d727ff2_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第二十九条（节选）　外商投资企业工会应当关心职工生活，协助企业合理使用福利基金、奖励基金，办好职工集体福利事业，开展有益于职工身心健康的业余文娱、体育活动。
应为事项正反记录核对
-/
def check_0fb94d727ff2_29 : Rule :=
  ⟨"外商投资企业工会", .duty, "关心职工生活，协助企业合理使用福利基金、奖励基金，办好职工集体福利事业，开展有益于职工身心健康的业余文娱、体育活动"⟩
theorem rule_0fb94d727ff2_29 (e : Evidence) :
    (review check_0fb94d727ff2_29 e = present check_0fb94d727ff2_29.mode ↔ eligible check_0fb94d727ff2_29 e ∧
      e.confirms check_0fb94d727ff2_29.conduct = .yes ∧ e.refutes check_0fb94d727ff2_29.conduct = .no) ∧
    (review check_0fb94d727ff2_29 e = absent check_0fb94d727ff2_29.mode ↔ eligible check_0fb94d727ff2_29 e ∧
      e.confirms check_0fb94d727ff2_29.conduct = .no ∧ e.refutes check_0fb94d727ff2_29.conduct = .yes) ∧
    (review check_0fb94d727ff2_29 e = .conflict ↔ eligible check_0fb94d727ff2_29 e ∧
      e.confirms check_0fb94d727ff2_29.conduct = .yes ∧ e.refutes check_0fb94d727ff2_29.conduct = .yes) :=
  outcomes check_0fb94d727ff2_29 e
example : tests check_0fb94d727ff2_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第十二条（节选）　省人民政府应当将国务院下达的重点大气污染物排放总量控制指标分解到设区的市人民政府。
应为事项正反记录核对
-/
def check_224eedd27f0b_12 : Rule :=
  ⟨"省人民政府", .duty, "将国务院下达的重点大气污染物排放总量控制指标分解到设区的市人民政府"⟩
theorem rule_224eedd27f0b_12 (e : Evidence) :
    (review check_224eedd27f0b_12 e = present check_224eedd27f0b_12.mode ↔ eligible check_224eedd27f0b_12 e ∧
      e.confirms check_224eedd27f0b_12.conduct = .yes ∧ e.refutes check_224eedd27f0b_12.conduct = .no) ∧
    (review check_224eedd27f0b_12 e = absent check_224eedd27f0b_12.mode ↔ eligible check_224eedd27f0b_12 e ∧
      e.confirms check_224eedd27f0b_12.conduct = .no ∧ e.refutes check_224eedd27f0b_12.conduct = .yes) ∧
    (review check_224eedd27f0b_12 e = .conflict ↔ eligible check_224eedd27f0b_12 e ∧
      e.confirms check_224eedd27f0b_12.conduct = .yes ∧ e.refutes check_224eedd27f0b_12.conduct = .yes) :=
  outcomes check_224eedd27f0b_12 e
example : tests check_224eedd27f0b_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文节选
第十二条（节选）　经本人提出，用人单位对已婚待孕女职工可以按照孕期禁忌从事的劳动范围予以保护。
可选事项正反记录核对
-/
def check_3dd6d638f74d_12 : Rule :=
  ⟨"经本人提出，用人单位对已婚待孕女职工", .choice, "按照孕期禁忌从事的劳动范围予以保护"⟩
theorem rule_3dd6d638f74d_12 (e : Evidence) :
    (review check_3dd6d638f74d_12 e = present check_3dd6d638f74d_12.mode ↔ eligible check_3dd6d638f74d_12 e ∧
      e.confirms check_3dd6d638f74d_12.conduct = .yes ∧ e.refutes check_3dd6d638f74d_12.conduct = .no) ∧
    (review check_3dd6d638f74d_12 e = absent check_3dd6d638f74d_12.mode ↔ eligible check_3dd6d638f74d_12 e ∧
      e.confirms check_3dd6d638f74d_12.conduct = .no ∧ e.refutes check_3dd6d638f74d_12.conduct = .yes) ∧
    (review check_3dd6d638f74d_12 e = .conflict ↔ eligible check_3dd6d638f74d_12 e ∧
      e.confirms check_3dd6d638f74d_12.conduct = .yes ∧ e.refutes check_3dd6d638f74d_12.conduct = .yes) :=
  outcomes check_3dd6d638f74d_12 e
example : tests check_3dd6d638f74d_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第四十三条（节选）　由选民直接选举的代表应当以多种方式向原选区选民报告执行职务情况。
应为事项正反记录核对
-/
def check_7c3410b654ad_43 : Rule :=
  ⟨"由选民直接选举的代表", .duty, "以多种方式向原选区选民报告执行职务情况"⟩
theorem rule_7c3410b654ad_43 (e : Evidence) :
    (review check_7c3410b654ad_43 e = present check_7c3410b654ad_43.mode ↔ eligible check_7c3410b654ad_43 e ∧
      e.confirms check_7c3410b654ad_43.conduct = .yes ∧ e.refutes check_7c3410b654ad_43.conduct = .no) ∧
    (review check_7c3410b654ad_43 e = absent check_7c3410b654ad_43.mode ↔ eligible check_7c3410b654ad_43 e ∧
      e.confirms check_7c3410b654ad_43.conduct = .no ∧ e.refutes check_7c3410b654ad_43.conduct = .yes) ∧
    (review check_7c3410b654ad_43 e = .conflict ↔ eligible check_7c3410b654ad_43 e ∧
      e.confirms check_7c3410b654ad_43.conduct = .yes ∧ e.refutes check_7c3410b654ad_43.conduct = .yes) :=
  outcomes check_7c3410b654ad_43 e
example : tests check_7c3410b654ad_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第二十四条（节选）　人民政府、人民法院和人民检察院及相关单位应当向执法检查组如实汇报有关情况，提供相关资料。
应为事项正反记录核对
-/
def check_3b4db355cb08_24 : Rule :=
  ⟨"人民政府、人民法院和人民检察院及相关单位", .duty, "向执法检查组如实汇报有关情况，提供相关资料"⟩
theorem rule_3b4db355cb08_24 (e : Evidence) :
    (review check_3b4db355cb08_24 e = present check_3b4db355cb08_24.mode ↔ eligible check_3b4db355cb08_24 e ∧
      e.confirms check_3b4db355cb08_24.conduct = .yes ∧ e.refutes check_3b4db355cb08_24.conduct = .no) ∧
    (review check_3b4db355cb08_24 e = absent check_3b4db355cb08_24.mode ↔ eligible check_3b4db355cb08_24 e ∧
      e.confirms check_3b4db355cb08_24.conduct = .no ∧ e.refutes check_3b4db355cb08_24.conduct = .yes) ∧
    (review check_3b4db355cb08_24 e = .conflict ↔ eligible check_3b4db355cb08_24 e ∧
      e.confirms check_3b4db355cb08_24.conduct = .yes ∧ e.refutes check_3b4db355cb08_24.conduct = .yes) :=
  outcomes check_3b4db355cb08_24 e
example : tests check_3b4db355cb08_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第十条（节选）　编制国土空间规划应当细化落实同级国民经济和社会发展规划提出的国土空间开发保护要求，统筹安排农业、生态、城镇等功能空间，划定耕地和永久基本农田、生态保护红线、城镇开发边界。
应为事项正反记录核对
-/
def check_d2a70db78af1_10 : Rule :=
  ⟨"编制国土空间规划", .duty, "细化落实同级国民经济和社会发展规划提出的国土空间开发保护要求，统筹安排农业、生态、城镇等功能空间，划定耕地和永久基本农田、生态保护红线、城镇开发边界"⟩
theorem rule_d2a70db78af1_10 (e : Evidence) :
    (review check_d2a70db78af1_10 e = present check_d2a70db78af1_10.mode ↔ eligible check_d2a70db78af1_10 e ∧
      e.confirms check_d2a70db78af1_10.conduct = .yes ∧ e.refutes check_d2a70db78af1_10.conduct = .no) ∧
    (review check_d2a70db78af1_10 e = absent check_d2a70db78af1_10.mode ↔ eligible check_d2a70db78af1_10 e ∧
      e.confirms check_d2a70db78af1_10.conduct = .no ∧ e.refutes check_d2a70db78af1_10.conduct = .yes) ∧
    (review check_d2a70db78af1_10 e = .conflict ↔ eligible check_d2a70db78af1_10 e ∧
      e.confirms check_d2a70db78af1_10.conduct = .yes ∧ e.refutes check_d2a70db78af1_10.conduct = .yes) :=
  outcomes check_d2a70db78af1_10 e
example : tests check_d2a70db78af1_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第三十二条（节选）　人力资源和社会保障部门应当受理劳动法律监督建议书，在处理完毕之日起十五日内将结果书面通知工会。
应为事项正反记录核对
-/
def check_d71271ee31c6_32 : Rule :=
  ⟨"人力资源和社会保障部门", .duty, "受理劳动法律监督建议书，在处理完毕之日起十五日内将结果书面通知工会"⟩
theorem rule_d71271ee31c6_32 (e : Evidence) :
    (review check_d71271ee31c6_32 e = present check_d71271ee31c6_32.mode ↔ eligible check_d71271ee31c6_32 e ∧
      e.confirms check_d71271ee31c6_32.conduct = .yes ∧ e.refutes check_d71271ee31c6_32.conduct = .no) ∧
    (review check_d71271ee31c6_32 e = absent check_d71271ee31c6_32.mode ↔ eligible check_d71271ee31c6_32 e ∧
      e.confirms check_d71271ee31c6_32.conduct = .no ∧ e.refutes check_d71271ee31c6_32.conduct = .yes) ∧
    (review check_d71271ee31c6_32 e = .conflict ↔ eligible check_d71271ee31c6_32 e ∧
      e.confirms check_d71271ee31c6_32.conduct = .yes ∧ e.refutes check_d71271ee31c6_32.conduct = .yes) :=
  outcomes check_d71271ee31c6_32 e
example : tests check_d71271ee31c6_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11
原文节选
第十三条（节选）　对因丧失劳动能力、受灾、鳏寡孤独等原因导致生活困难的归侨、侨眷，政府应当给予救济和扶助。
应为事项正反记录核对
-/
def check_17149e0ce26b_13 : Rule :=
  ⟨"对因丧失劳动能力、受灾、鳏寡孤独等原因导致生活困难的归侨、侨眷，政府", .duty, "给予救济和扶助"⟩
theorem rule_17149e0ce26b_13 (e : Evidence) :
    (review check_17149e0ce26b_13 e = present check_17149e0ce26b_13.mode ↔ eligible check_17149e0ce26b_13 e ∧
      e.confirms check_17149e0ce26b_13.conduct = .yes ∧ e.refutes check_17149e0ce26b_13.conduct = .no) ∧
    (review check_17149e0ce26b_13 e = absent check_17149e0ce26b_13.mode ↔ eligible check_17149e0ce26b_13 e ∧
      e.confirms check_17149e0ce26b_13.conduct = .no ∧ e.refutes check_17149e0ce26b_13.conduct = .yes) ∧
    (review check_17149e0ce26b_13 e = .conflict ↔ eligible check_17149e0ce26b_13 e ∧
      e.confirms check_17149e0ce26b_13.conduct = .yes ∧ e.refutes check_17149e0ce26b_13.conduct = .yes) :=
  outcomes check_17149e0ce26b_13 e
example : tests check_17149e0ce26b_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11
原文节选
第十六条（节选）　财政、审计等行政主管部门应当对侨务专项经费的使用加强监督。
应为事项正反记录核对
-/
def check_17149e0ce26b_16 : Rule :=
  ⟨"财政、审计等行政主管部门", .duty, "对侨务专项经费的使用加强监督"⟩
theorem rule_17149e0ce26b_16 (e : Evidence) :
    (review check_17149e0ce26b_16 e = present check_17149e0ce26b_16.mode ↔ eligible check_17149e0ce26b_16 e ∧
      e.confirms check_17149e0ce26b_16.conduct = .yes ∧ e.refutes check_17149e0ce26b_16.conduct = .no) ∧
    (review check_17149e0ce26b_16 e = absent check_17149e0ce26b_16.mode ↔ eligible check_17149e0ce26b_16 e ∧
      e.confirms check_17149e0ce26b_16.conduct = .no ∧ e.refutes check_17149e0ce26b_16.conduct = .yes) ∧
    (review check_17149e0ce26b_16 e = .conflict ↔ eligible check_17149e0ce26b_16 e ∧
      e.confirms check_17149e0ce26b_16.conduct = .yes ∧ e.refutes check_17149e0ce26b_16.conduct = .yes) :=
  outcomes check_17149e0ce26b_16 e
example : tests check_17149e0ce26b_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第十二条（节选）　由人民政府劳动和社会保障行政部门审批的民办学校，劳动和社会保障行政部门作出批准决定后，应当抄送同级教育行政部门备案。
应为事项正反记录核对
-/
def check_047247a013ef_12 : Rule :=
  ⟨"由人民政府劳动和社会保障行政部门审批的民办学校，劳动和社会保障行政部门作出批准决定后，", .duty, "抄送同级教育行政部门备案"⟩
theorem rule_047247a013ef_12 (e : Evidence) :
    (review check_047247a013ef_12 e = present check_047247a013ef_12.mode ↔ eligible check_047247a013ef_12 e ∧
      e.confirms check_047247a013ef_12.conduct = .yes ∧ e.refutes check_047247a013ef_12.conduct = .no) ∧
    (review check_047247a013ef_12 e = absent check_047247a013ef_12.mode ↔ eligible check_047247a013ef_12 e ∧
      e.confirms check_047247a013ef_12.conduct = .no ∧ e.refutes check_047247a013ef_12.conduct = .yes) ∧
    (review check_047247a013ef_12 e = .conflict ↔ eligible check_047247a013ef_12 e ∧
      e.confirms check_047247a013ef_12.conduct = .yes ∧ e.refutes check_047247a013ef_12.conduct = .yes) :=
  outcomes check_047247a013ef_12 e
example : tests check_047247a013ef_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第三条（节选）　建设工程抗震设防工作应当坚持以人为本、预防为主、政府统筹、社会参与、城乡并重、分类推进的原则。
应为事项正反记录核对
-/
def check_638e27c35494_3 : Rule :=
  ⟨"建设工程抗震设防工作", .duty, "坚持以人为本、预防为主、政府统筹、社会参与、城乡并重、分类推进的原则"⟩
theorem rule_638e27c35494_3 (e : Evidence) :
    (review check_638e27c35494_3 e = present check_638e27c35494_3.mode ↔ eligible check_638e27c35494_3 e ∧
      e.confirms check_638e27c35494_3.conduct = .yes ∧ e.refutes check_638e27c35494_3.conduct = .no) ∧
    (review check_638e27c35494_3 e = absent check_638e27c35494_3.mode ↔ eligible check_638e27c35494_3 e ∧
      e.confirms check_638e27c35494_3.conduct = .no ∧ e.refutes check_638e27c35494_3.conduct = .yes) ∧
    (review check_638e27c35494_3 e = .conflict ↔ eligible check_638e27c35494_3 e ∧
      e.confirms check_638e27c35494_3.conduct = .yes ∧ e.refutes check_638e27c35494_3.conduct = .yes) :=
  outcomes check_638e27c35494_3 e
example : tests check_638e27c35494_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第十三条（节选）　在旧城区改建、城中村改造、土地成片开发前，县级以上人民政府应当结合文物普查、专项调查等工作，事先组织进行相关区域内不可移动文物调查，对于新发现的文物，及时开展核定、登记、公布工作，并依法采取保护措施。
应为事项正反记录核对
-/
def check_b8ccdbd0218a_13 : Rule :=
  ⟨"在旧城区改建、城中村改造、土地成片开发前，县级以上人民政府", .duty, "结合文物普查、专项调查等工作，事先组织进行相关区域内不可移动文物调查，对于新发现的文物，及时开展核定、登记、公布工作，并依法采取保护措施"⟩
theorem rule_b8ccdbd0218a_13 (e : Evidence) :
    (review check_b8ccdbd0218a_13 e = present check_b8ccdbd0218a_13.mode ↔ eligible check_b8ccdbd0218a_13 e ∧
      e.confirms check_b8ccdbd0218a_13.conduct = .yes ∧ e.refutes check_b8ccdbd0218a_13.conduct = .no) ∧
    (review check_b8ccdbd0218a_13 e = absent check_b8ccdbd0218a_13.mode ↔ eligible check_b8ccdbd0218a_13 e ∧
      e.confirms check_b8ccdbd0218a_13.conduct = .no ∧ e.refutes check_b8ccdbd0218a_13.conduct = .yes) ∧
    (review check_b8ccdbd0218a_13 e = .conflict ↔ eligible check_b8ccdbd0218a_13 e ∧
      e.confirms check_b8ccdbd0218a_13.conduct = .yes ∧ e.refutes check_b8ccdbd0218a_13.conduct = .yes) :=
  outcomes check_b8ccdbd0218a_13 e
example : tests check_b8ccdbd0218a_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第五条（节选）　机关运行保障工作应当按照法律法规和国家有关规定，结合经济社会发展水平，确定服务内容，优化服务方式，提升服务满意度。
应为事项正反记录核对
-/
def check_4f43aa8b1966_5 : Rule :=
  ⟨"机关运行保障工作", .duty, "按照法律法规和国家有关规定，结合经济社会发展水平，确定服务内容，优化服务方式，提升服务满意度"⟩
theorem rule_4f43aa8b1966_5 (e : Evidence) :
    (review check_4f43aa8b1966_5 e = present check_4f43aa8b1966_5.mode ↔ eligible check_4f43aa8b1966_5 e ∧
      e.confirms check_4f43aa8b1966_5.conduct = .yes ∧ e.refutes check_4f43aa8b1966_5.conduct = .no) ∧
    (review check_4f43aa8b1966_5 e = absent check_4f43aa8b1966_5.mode ↔ eligible check_4f43aa8b1966_5 e ∧
      e.confirms check_4f43aa8b1966_5.conduct = .no ∧ e.refutes check_4f43aa8b1966_5.conduct = .yes) ∧
    (review check_4f43aa8b1966_5 e = .conflict ↔ eligible check_4f43aa8b1966_5 e ∧
      e.confirms check_4f43aa8b1966_5.conduct = .yes ∧ e.refutes check_4f43aa8b1966_5.conduct = .yes) :=
  outcomes check_4f43aa8b1966_5 e
example : tests check_4f43aa8b1966_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第三十三条（节选）　残疾人所在家庭、城乡基层群众性自治组织，应当鼓励、帮助残疾人参加社会保险。
应为事项正反记录核对
-/
def check_1f7b732711b3_33 : Rule :=
  ⟨"残疾人所在家庭、城乡基层群众性自治组织，", .duty, "鼓励、帮助残疾人参加社会保险"⟩
theorem rule_1f7b732711b3_33 (e : Evidence) :
    (review check_1f7b732711b3_33 e = present check_1f7b732711b3_33.mode ↔ eligible check_1f7b732711b3_33 e ∧
      e.confirms check_1f7b732711b3_33.conduct = .yes ∧ e.refutes check_1f7b732711b3_33.conduct = .no) ∧
    (review check_1f7b732711b3_33 e = absent check_1f7b732711b3_33.mode ↔ eligible check_1f7b732711b3_33 e ∧
      e.confirms check_1f7b732711b3_33.conduct = .no ∧ e.refutes check_1f7b732711b3_33.conduct = .yes) ∧
    (review check_1f7b732711b3_33 e = .conflict ↔ eligible check_1f7b732711b3_33 e ∧
      e.confirms check_1f7b732711b3_33.conduct = .yes ∧ e.refutes check_1f7b732711b3_33.conduct = .yes) :=
  outcomes check_1f7b732711b3_33 e
example : tests check_1f7b732711b3_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第二十八条（节选）　省人民政府燃气管理部门应当建立管道燃气临时接管企业库，实行动态调整，并向社会公示。
应为事项正反记录核对
-/
def check_4af4c06e380b_28 : Rule :=
  ⟨"省人民政府燃气管理部门", .duty, "建立管道燃气临时接管企业库，实行动态调整，并向社会公示"⟩
theorem rule_4af4c06e380b_28 (e : Evidence) :
    (review check_4af4c06e380b_28 e = present check_4af4c06e380b_28.mode ↔ eligible check_4af4c06e380b_28 e ∧
      e.confirms check_4af4c06e380b_28.conduct = .yes ∧ e.refutes check_4af4c06e380b_28.conduct = .no) ∧
    (review check_4af4c06e380b_28 e = absent check_4af4c06e380b_28.mode ↔ eligible check_4af4c06e380b_28 e ∧
      e.confirms check_4af4c06e380b_28.conduct = .no ∧ e.refutes check_4af4c06e380b_28.conduct = .yes) ∧
    (review check_4af4c06e380b_28 e = .conflict ↔ eligible check_4af4c06e380b_28 e ∧
      e.confirms check_4af4c06e380b_28.conduct = .yes ∧ e.refutes check_4af4c06e380b_28.conduct = .yes) :=
  outcomes check_4af4c06e380b_28 e
example : tests check_4af4c06e380b_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第六十四条（节选）　街道办事处或者乡镇人民政府应当根据物业服务项目管理情况、业主满意度等指标，每两年组织开展一次物业服务项目的质量评价，并将结果向县级人民政府物业管理主管部门推送，作为服务等级核定、信用评价、星级评价等的重要依据。
应为事项正反记录核对
-/
def check_17b1f4937134_64 : Rule :=
  ⟨"街道办事处或者乡镇人民政府", .duty, "根据物业服务项目管理情况、业主满意度等指标，每两年组织开展一次物业服务项目的质量评价，并将结果向县级人民政府物业管理主管部门推送，作为服务等级核定、信用评价、星级评价等的重要依据"⟩
theorem rule_17b1f4937134_64 (e : Evidence) :
    (review check_17b1f4937134_64 e = present check_17b1f4937134_64.mode ↔ eligible check_17b1f4937134_64 e ∧
      e.confirms check_17b1f4937134_64.conduct = .yes ∧ e.refutes check_17b1f4937134_64.conduct = .no) ∧
    (review check_17b1f4937134_64 e = absent check_17b1f4937134_64.mode ↔ eligible check_17b1f4937134_64 e ∧
      e.confirms check_17b1f4937134_64.conduct = .no ∧ e.refutes check_17b1f4937134_64.conduct = .yes) ∧
    (review check_17b1f4937134_64 e = .conflict ↔ eligible check_17b1f4937134_64 e ∧
      e.confirms check_17b1f4937134_64.conduct = .yes ∧ e.refutes check_17b1f4937134_64.conduct = .yes) :=
  outcomes check_17b1f4937134_64 e
example : tests check_17b1f4937134_64 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第十三条（节选）　私营企业工会应当教育职工遵守劳动纪律，遵守企业依法制定的规章制度，认真履行劳动合同，努力完成生产任务和工作任务。
应为事项正反记录核对
-/
def check_8ebf19f43179_13 : Rule :=
  ⟨"私营企业工会", .duty, "教育职工遵守劳动纪律，遵守企业依法制定的规章制度，认真履行劳动合同，努力完成生产任务和工作任务"⟩
theorem rule_8ebf19f43179_13 (e : Evidence) :
    (review check_8ebf19f43179_13 e = present check_8ebf19f43179_13.mode ↔ eligible check_8ebf19f43179_13 e ∧
      e.confirms check_8ebf19f43179_13.conduct = .yes ∧ e.refutes check_8ebf19f43179_13.conduct = .no) ∧
    (review check_8ebf19f43179_13 e = absent check_8ebf19f43179_13.mode ↔ eligible check_8ebf19f43179_13 e ∧
      e.confirms check_8ebf19f43179_13.conduct = .no ∧ e.refutes check_8ebf19f43179_13.conduct = .yes) ∧
    (review check_8ebf19f43179_13 e = .conflict ↔ eligible check_8ebf19f43179_13 e ∧
      e.confirms check_8ebf19f43179_13.conduct = .yes ∧ e.refutes check_8ebf19f43179_13.conduct = .yes) :=
  outcomes check_8ebf19f43179_13 e
example : tests check_8ebf19f43179_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第三条（节选）　科技创新促进活动应当坚持以企业为主体、市场为导向、产学研相结合、政府引导扶持、全社会参与的原则。
应为事项正反记录核对
-/
def check_e0be0ffad8fe_3 : Rule :=
  ⟨"科技创新促进活动", .duty, "坚持以企业为主体、市场为导向、产学研相结合、政府引导扶持、全社会参与的原则"⟩
theorem rule_e0be0ffad8fe_3 (e : Evidence) :
    (review check_e0be0ffad8fe_3 e = present check_e0be0ffad8fe_3.mode ↔ eligible check_e0be0ffad8fe_3 e ∧
      e.confirms check_e0be0ffad8fe_3.conduct = .yes ∧ e.refutes check_e0be0ffad8fe_3.conduct = .no) ∧
    (review check_e0be0ffad8fe_3 e = absent check_e0be0ffad8fe_3.mode ↔ eligible check_e0be0ffad8fe_3 e ∧
      e.confirms check_e0be0ffad8fe_3.conduct = .no ∧ e.refutes check_e0be0ffad8fe_3.conduct = .yes) ∧
    (review check_e0be0ffad8fe_3 e = .conflict ↔ eligible check_e0be0ffad8fe_3 e ∧
      e.confirms check_e0be0ffad8fe_3.conduct = .yes ∧ e.refutes check_e0be0ffad8fe_3.conduct = .yes) :=
  outcomes check_e0be0ffad8fe_3 e
example : tests check_e0be0ffad8fe_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第十三条（节选）　有受益人的，受益人应当依法给予见义勇为人员适当补偿。
应为事项正反记录核对
-/
def check_bc1593e02c5e_13 : Rule :=
  ⟨"有受益人的，受益人", .duty, "依法给予见义勇为人员适当补偿"⟩
theorem rule_bc1593e02c5e_13 (e : Evidence) :
    (review check_bc1593e02c5e_13 e = present check_bc1593e02c5e_13.mode ↔ eligible check_bc1593e02c5e_13 e ∧
      e.confirms check_bc1593e02c5e_13.conduct = .yes ∧ e.refutes check_bc1593e02c5e_13.conduct = .no) ∧
    (review check_bc1593e02c5e_13 e = absent check_bc1593e02c5e_13.mode ↔ eligible check_bc1593e02c5e_13 e ∧
      e.confirms check_bc1593e02c5e_13.conduct = .no ∧ e.refutes check_bc1593e02c5e_13.conduct = .yes) ∧
    (review check_bc1593e02c5e_13 e = .conflict ↔ eligible check_bc1593e02c5e_13 e ∧
      e.confirms check_bc1593e02c5e_13.conduct = .yes ∧ e.refutes check_bc1593e02c5e_13.conduct = .yes) :=
  outcomes check_bc1593e02c5e_13 e
example : tests check_bc1593e02c5e_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第二十一条（节选）　各级技术监督行政部门应当对用户、消费者和有关组织举报、反映的计量违法行为和强制检定的计量器具进行重点监督检查。
应为事项正反记录核对
-/
def check_e2127be64680_21 : Rule :=
  ⟨"各级技术监督行政部门", .duty, "对用户、消费者和有关组织举报、反映的计量违法行为和强制检定的计量器具进行重点监督检查"⟩
theorem rule_e2127be64680_21 (e : Evidence) :
    (review check_e2127be64680_21 e = present check_e2127be64680_21.mode ↔ eligible check_e2127be64680_21 e ∧
      e.confirms check_e2127be64680_21.conduct = .yes ∧ e.refutes check_e2127be64680_21.conduct = .no) ∧
    (review check_e2127be64680_21 e = absent check_e2127be64680_21.mode ↔ eligible check_e2127be64680_21 e ∧
      e.confirms check_e2127be64680_21.conduct = .no ∧ e.refutes check_e2127be64680_21.conduct = .yes) ∧
    (review check_e2127be64680_21 e = .conflict ↔ eligible check_e2127be64680_21 e ∧
      e.confirms check_e2127be64680_21.conduct = .yes ∧ e.refutes check_e2127be64680_21.conduct = .yes) :=
  outcomes check_e2127be64680_21 e
example : tests check_e2127be64680_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第十三条（节选）　县级以上人民政府规划建设城市地下综合管廊工程时，应当为通信线路进入管廊提供条件。
应为事项正反记录核对
-/
def check_c877cf91a0ca_13 : Rule :=
  ⟨"县级以上人民政府规划建设城市地下综合管廊工程时，", .duty, "为通信线路进入管廊提供条件"⟩
theorem rule_c877cf91a0ca_13 (e : Evidence) :
    (review check_c877cf91a0ca_13 e = present check_c877cf91a0ca_13.mode ↔ eligible check_c877cf91a0ca_13 e ∧
      e.confirms check_c877cf91a0ca_13.conduct = .yes ∧ e.refutes check_c877cf91a0ca_13.conduct = .no) ∧
    (review check_c877cf91a0ca_13 e = absent check_c877cf91a0ca_13.mode ↔ eligible check_c877cf91a0ca_13 e ∧
      e.confirms check_c877cf91a0ca_13.conduct = .no ∧ e.refutes check_c877cf91a0ca_13.conduct = .yes) ∧
    (review check_c877cf91a0ca_13 e = .conflict ↔ eligible check_c877cf91a0ca_13 e ∧
      e.confirms check_c877cf91a0ca_13.conduct = .yes ∧ e.refutes check_c877cf91a0ca_13.conduct = .yes) :=
  outcomes check_c877cf91a0ca_13 e
example : tests check_c877cf91a0ca_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第四十七条（节选）　县级以上人民政府、各部门、各单位应当将政府采购的情况及时向社会公开。
应为事项正反记录核对
-/
def check_b4b156ea0d40_47 : Rule :=
  ⟨"县级以上人民政府、各部门、各单位", .duty, "将政府采购的情况及时向社会公开"⟩
theorem rule_b4b156ea0d40_47 (e : Evidence) :
    (review check_b4b156ea0d40_47 e = present check_b4b156ea0d40_47.mode ↔ eligible check_b4b156ea0d40_47 e ∧
      e.confirms check_b4b156ea0d40_47.conduct = .yes ∧ e.refutes check_b4b156ea0d40_47.conduct = .no) ∧
    (review check_b4b156ea0d40_47 e = absent check_b4b156ea0d40_47.mode ↔ eligible check_b4b156ea0d40_47 e ∧
      e.confirms check_b4b156ea0d40_47.conduct = .no ∧ e.refutes check_b4b156ea0d40_47.conduct = .yes) ∧
    (review check_b4b156ea0d40_47 e = .conflict ↔ eligible check_b4b156ea0d40_47 e ∧
      e.confirms check_b4b156ea0d40_47.conduct = .yes ∧ e.refutes check_b4b156ea0d40_47.conduct = .yes) :=
  outcomes check_b4b156ea0d40_47 e
example : tests check_b4b156ea0d40_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第十一条（节选）　共同生活的具有完全民事行为能力的其他成年家庭成员应当协助和配合未成年人的父母或者其他监护人实施家庭教育。
应为事项正反记录核对
-/
def check_e2e5ce352c7f_11 : Rule :=
  ⟨"共同生活的具有完全民事行为能力的其他成年家庭成员", .duty, "协助和配合未成年人的父母或者其他监护人实施家庭教育"⟩
theorem rule_e2e5ce352c7f_11 (e : Evidence) :
    (review check_e2e5ce352c7f_11 e = present check_e2e5ce352c7f_11.mode ↔ eligible check_e2e5ce352c7f_11 e ∧
      e.confirms check_e2e5ce352c7f_11.conduct = .yes ∧ e.refutes check_e2e5ce352c7f_11.conduct = .no) ∧
    (review check_e2e5ce352c7f_11 e = absent check_e2e5ce352c7f_11.mode ↔ eligible check_e2e5ce352c7f_11 e ∧
      e.confirms check_e2e5ce352c7f_11.conduct = .no ∧ e.refutes check_e2e5ce352c7f_11.conduct = .yes) ∧
    (review check_e2e5ce352c7f_11 e = .conflict ↔ eligible check_e2e5ce352c7f_11 e ∧
      e.confirms check_e2e5ce352c7f_11.conduct = .yes ∧ e.refutes check_e2e5ce352c7f_11.conduct = .yes) :=
  outcomes check_e2e5ce352c7f_11 e
example : tests check_e2e5ce352c7f_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
