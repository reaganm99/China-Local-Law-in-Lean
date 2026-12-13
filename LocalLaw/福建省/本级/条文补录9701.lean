import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第四条（节选）　居家养老服务应当以居家老年人的服务需求为导向，坚持政府主导、家庭尽责、社会参与、保障基本、适度普惠、自愿选择、就近便利的原则。
应为事项正反记录核对
-/
def check_d74f3835b931_4 : Rule :=
  ⟨"居家养老服务", .duty, "以居家老年人的服务需求为导向，坚持政府主导、家庭尽责、社会参与、保障基本、适度普惠、自愿选择、就近便利的原则"⟩
theorem rule_d74f3835b931_4 (e : Evidence) :
    (review check_d74f3835b931_4 e = present check_d74f3835b931_4.mode ↔ eligible check_d74f3835b931_4 e ∧
      e.confirms check_d74f3835b931_4.conduct = .yes ∧ e.refutes check_d74f3835b931_4.conduct = .no) ∧
    (review check_d74f3835b931_4 e = absent check_d74f3835b931_4.mode ↔ eligible check_d74f3835b931_4 e ∧
      e.confirms check_d74f3835b931_4.conduct = .no ∧ e.refutes check_d74f3835b931_4.conduct = .yes) ∧
    (review check_d74f3835b931_4 e = .conflict ↔ eligible check_d74f3835b931_4 e ∧
      e.confirms check_d74f3835b931_4.conduct = .yes ∧ e.refutes check_d74f3835b931_4.conduct = .yes) :=
  outcomes check_d74f3835b931_4 e
example : tests check_d74f3835b931_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第十一条（节选）　财政出资设立的农业信贷担保机构应当为农业经营主体服务。
应为事项正反记录核对
-/
def check_08a28d5b3716_11 : Rule :=
  ⟨"财政出资设立的农业信贷担保机构", .duty, "为农业经营主体服务"⟩
theorem rule_08a28d5b3716_11 (e : Evidence) :
    (review check_08a28d5b3716_11 e = present check_08a28d5b3716_11.mode ↔ eligible check_08a28d5b3716_11 e ∧
      e.confirms check_08a28d5b3716_11.conduct = .yes ∧ e.refutes check_08a28d5b3716_11.conduct = .no) ∧
    (review check_08a28d5b3716_11 e = absent check_08a28d5b3716_11.mode ↔ eligible check_08a28d5b3716_11 e ∧
      e.confirms check_08a28d5b3716_11.conduct = .no ∧ e.refutes check_08a28d5b3716_11.conduct = .yes) ∧
    (review check_08a28d5b3716_11 e = .conflict ↔ eligible check_08a28d5b3716_11 e ∧
      e.confirms check_08a28d5b3716_11.conduct = .yes ∧ e.refutes check_08a28d5b3716_11.conduct = .yes) :=
  outcomes check_08a28d5b3716_11 e
example : tests check_08a28d5b3716_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第三条（节选）　代表建议、批评和意见的提出和办理工作应当坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，践行全过程人民民主，始终同人民群众保持密切联系，着力推动解决人民群众最关心、最直接、最现实的利益问题。
应为事项正反记录核对
-/
def check_99fcf72dac5d_3 : Rule :=
  ⟨"代表建议、批评和意见的提出和办理工作", .duty, "坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，践行全过程人民民主，始终同人民群众保持密切联系，着力推动解决人民群众最关心、最直接、最现实的利益问题"⟩
theorem rule_99fcf72dac5d_3 (e : Evidence) :
    (review check_99fcf72dac5d_3 e = present check_99fcf72dac5d_3.mode ↔ eligible check_99fcf72dac5d_3 e ∧
      e.confirms check_99fcf72dac5d_3.conduct = .yes ∧ e.refutes check_99fcf72dac5d_3.conduct = .no) ∧
    (review check_99fcf72dac5d_3 e = absent check_99fcf72dac5d_3.mode ↔ eligible check_99fcf72dac5d_3 e ∧
      e.confirms check_99fcf72dac5d_3.conduct = .no ∧ e.refutes check_99fcf72dac5d_3.conduct = .yes) ∧
    (review check_99fcf72dac5d_3 e = .conflict ↔ eligible check_99fcf72dac5d_3 e ∧
      e.confirms check_99fcf72dac5d_3.conduct = .yes ∧ e.refutes check_99fcf72dac5d_3.conduct = .yes) :=
  outcomes check_99fcf72dac5d_3 e
example : tests check_99fcf72dac5d_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第十三条（节选）　对上述情形，向代表说明情况后，可以退回代表或者视情作为代表来信转送有关方面研究处理。
可选事项正反记录核对
-/
def check_99fcf72dac5d_13 : Rule :=
  ⟨"对上述情形，向代表说明情况后，", .choice, "退回代表或者视情作为代表来信转送有关方面研究处理"⟩
theorem rule_99fcf72dac5d_13 (e : Evidence) :
    (review check_99fcf72dac5d_13 e = present check_99fcf72dac5d_13.mode ↔ eligible check_99fcf72dac5d_13 e ∧
      e.confirms check_99fcf72dac5d_13.conduct = .yes ∧ e.refutes check_99fcf72dac5d_13.conduct = .no) ∧
    (review check_99fcf72dac5d_13 e = absent check_99fcf72dac5d_13.mode ↔ eligible check_99fcf72dac5d_13 e ∧
      e.confirms check_99fcf72dac5d_13.conduct = .no ∧ e.refutes check_99fcf72dac5d_13.conduct = .yes) ∧
    (review check_99fcf72dac5d_13 e = .conflict ↔ eligible check_99fcf72dac5d_13 e ∧
      e.confirms check_99fcf72dac5d_13.conduct = .yes ∧ e.refutes check_99fcf72dac5d_13.conduct = .yes) :=
  outcomes check_99fcf72dac5d_13 e
example : tests check_99fcf72dac5d_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第三十三条（节选）　承办单位应当将当年度的代表建议、批评和意见办理情况书面报省人大有关专门委员会、常委会工作机构。
应为事项正反记录核对
-/
def check_99fcf72dac5d_33 : Rule :=
  ⟨"承办单位", .duty, "将当年度的代表建议、批评和意见办理情况书面报省人大有关专门委员会、常委会工作机构"⟩
theorem rule_99fcf72dac5d_33 (e : Evidence) :
    (review check_99fcf72dac5d_33 e = present check_99fcf72dac5d_33.mode ↔ eligible check_99fcf72dac5d_33 e ∧
      e.confirms check_99fcf72dac5d_33.conduct = .yes ∧ e.refutes check_99fcf72dac5d_33.conduct = .no) ∧
    (review check_99fcf72dac5d_33 e = absent check_99fcf72dac5d_33.mode ↔ eligible check_99fcf72dac5d_33 e ∧
      e.confirms check_99fcf72dac5d_33.conduct = .no ∧ e.refutes check_99fcf72dac5d_33.conduct = .yes) ∧
    (review check_99fcf72dac5d_33 e = .conflict ↔ eligible check_99fcf72dac5d_33 e ∧
      e.confirms check_99fcf72dac5d_33.conduct = .yes ∧ e.refutes check_99fcf72dac5d_33.conduct = .yes) :=
  outcomes check_99fcf72dac5d_33 e
example : tests check_99fcf72dac5d_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第十条（节选）　新的一届省人民政府领导人员依法选举产生后，应当在两个月内提请省人大常委会任命省人民政府秘书长和省人民政府组成部门的厅长、主任。
应为事项正反记录核对
-/
def check_810702b3ed5d_10 : Rule :=
  ⟨"新的一届省人民政府领导人员依法选举产生后，", .duty, "在两个月内提请省人大常委会任命省人民政府秘书长和省人民政府组成部门的厅长、主任"⟩
theorem rule_810702b3ed5d_10 (e : Evidence) :
    (review check_810702b3ed5d_10 e = present check_810702b3ed5d_10.mode ↔ eligible check_810702b3ed5d_10 e ∧
      e.confirms check_810702b3ed5d_10.conduct = .yes ∧ e.refutes check_810702b3ed5d_10.conduct = .no) ∧
    (review check_810702b3ed5d_10 e = absent check_810702b3ed5d_10.mode ↔ eligible check_810702b3ed5d_10 e ∧
      e.confirms check_810702b3ed5d_10.conduct = .no ∧ e.refutes check_810702b3ed5d_10.conduct = .yes) ∧
    (review check_810702b3ed5d_10 e = .conflict ↔ eligible check_810702b3ed5d_10 e ∧
      e.confirms check_810702b3ed5d_10.conduct = .yes ∧ e.refutes check_810702b3ed5d_10.conduct = .yes) :=
  outcomes check_810702b3ed5d_10 e
example : tests check_810702b3ed5d_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第十八条（节选）　审议时，提名人或者其委托的人员应当到会听取意见，回答询问。
应为事项正反记录核对
-/
def check_810702b3ed5d_18 : Rule :=
  ⟨"审议时，提名人或者其委托的人员", .duty, "到会听取意见，回答询问"⟩
theorem rule_810702b3ed5d_18 (e : Evidence) :
    (review check_810702b3ed5d_18 e = present check_810702b3ed5d_18.mode ↔ eligible check_810702b3ed5d_18 e ∧
      e.confirms check_810702b3ed5d_18.conduct = .yes ∧ e.refutes check_810702b3ed5d_18.conduct = .no) ∧
    (review check_810702b3ed5d_18 e = absent check_810702b3ed5d_18.mode ↔ eligible check_810702b3ed5d_18 e ∧
      e.confirms check_810702b3ed5d_18.conduct = .no ∧ e.refutes check_810702b3ed5d_18.conduct = .yes) ∧
    (review check_810702b3ed5d_18 e = .conflict ↔ eligible check_810702b3ed5d_18 e ∧
      e.confirms check_810702b3ed5d_18.conduct = .yes ∧ e.refutes check_810702b3ed5d_18.conduct = .yes) :=
  outcomes check_810702b3ed5d_18 e
example : tests check_810702b3ed5d_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第八条（节选）　常务委员会会议举行七日前，常务委员会办公厅应当将开会日期、建议会议讨论的主要事项，通知常务委员会组成人员和列席会议的人员。
应为事项正反记录核对
-/
def check_4a0f2003a56d_8 : Rule :=
  ⟨"常务委员会会议举行七日前，常务委员会办公厅", .duty, "将开会日期、建议会议讨论的主要事项，通知常务委员会组成人员和列席会议的人员"⟩
theorem rule_4a0f2003a56d_8 (e : Evidence) :
    (review check_4a0f2003a56d_8 e = present check_4a0f2003a56d_8.mode ↔ eligible check_4a0f2003a56d_8 e ∧
      e.confirms check_4a0f2003a56d_8.conduct = .yes ∧ e.refutes check_4a0f2003a56d_8.conduct = .no) ∧
    (review check_4a0f2003a56d_8 e = absent check_4a0f2003a56d_8.mode ↔ eligible check_4a0f2003a56d_8 e ∧
      e.confirms check_4a0f2003a56d_8.conduct = .no ∧ e.refutes check_4a0f2003a56d_8.conduct = .yes) ∧
    (review check_4a0f2003a56d_8 e = .conflict ↔ eligible check_4a0f2003a56d_8 e ∧
      e.confirms check_4a0f2003a56d_8.conduct = .yes ∧ e.refutes check_4a0f2003a56d_8.conduct = .yes) :=
  outcomes check_4a0f2003a56d_8 e
example : tests check_4a0f2003a56d_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第十九条（节选）　建设单位未执行本条例第十三条第一款、第二款，第十四条第二款、第三款规定的，规划行政主管部门不得发放建设工程规划许可证。
禁止事项正反记录核对
-/
def check_2dcc2e042df1_19 : Rule :=
  ⟨"建设单位未执行本条例第十三条第一款、第二款，第十四条第二款、第三款规定的，规划行政主管部门", .ban, "发放建设工程规划许可证"⟩
theorem rule_2dcc2e042df1_19 (e : Evidence) :
    (review check_2dcc2e042df1_19 e = present check_2dcc2e042df1_19.mode ↔ eligible check_2dcc2e042df1_19 e ∧
      e.confirms check_2dcc2e042df1_19.conduct = .yes ∧ e.refutes check_2dcc2e042df1_19.conduct = .no) ∧
    (review check_2dcc2e042df1_19 e = absent check_2dcc2e042df1_19.mode ↔ eligible check_2dcc2e042df1_19 e ∧
      e.confirms check_2dcc2e042df1_19.conduct = .no ∧ e.refutes check_2dcc2e042df1_19.conduct = .yes) ∧
    (review check_2dcc2e042df1_19 e = .conflict ↔ eligible check_2dcc2e042df1_19 e ∧
      e.confirms check_2dcc2e042df1_19.conduct = .yes ∧ e.refutes check_2dcc2e042df1_19.conduct = .yes) :=
  outcomes check_2dcc2e042df1_19 e
example : tests check_2dcc2e042df1_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第二十条（节选）　扣押易变质物品的，应当及时妥善处理。
应为事项正反记录核对
-/
def check_88be323fca16_20 : Rule :=
  ⟨"扣押易变质物品的，", .duty, "及时妥善处理"⟩
theorem rule_88be323fca16_20 (e : Evidence) :
    (review check_88be323fca16_20 e = present check_88be323fca16_20.mode ↔ eligible check_88be323fca16_20 e ∧
      e.confirms check_88be323fca16_20.conduct = .yes ∧ e.refutes check_88be323fca16_20.conduct = .no) ∧
    (review check_88be323fca16_20 e = absent check_88be323fca16_20.mode ↔ eligible check_88be323fca16_20 e ∧
      e.confirms check_88be323fca16_20.conduct = .no ∧ e.refutes check_88be323fca16_20.conduct = .yes) ∧
    (review check_88be323fca16_20 e = .conflict ↔ eligible check_88be323fca16_20 e ∧
      e.confirms check_88be323fca16_20.conduct = .yes ∧ e.refutes check_88be323fca16_20.conduct = .yes) :=
  outcomes check_88be323fca16_20 e
example : tests check_88be323fca16_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第十七条（节选）　传统风貌建筑保护责任人应当履行保护义务。
应为事项正反记录核对
-/
def check_541ff0189d65_17 : Rule :=
  ⟨"传统风貌建筑保护责任人", .duty, "履行保护义务"⟩
theorem rule_541ff0189d65_17 (e : Evidence) :
    (review check_541ff0189d65_17 e = present check_541ff0189d65_17.mode ↔ eligible check_541ff0189d65_17 e ∧
      e.confirms check_541ff0189d65_17.conduct = .yes ∧ e.refutes check_541ff0189d65_17.conduct = .no) ∧
    (review check_541ff0189d65_17 e = absent check_541ff0189d65_17.mode ↔ eligible check_541ff0189d65_17 e ∧
      e.confirms check_541ff0189d65_17.conduct = .no ∧ e.refutes check_541ff0189d65_17.conduct = .yes) ∧
    (review check_541ff0189d65_17 e = .conflict ↔ eligible check_541ff0189d65_17 e ∧
      e.confirms check_541ff0189d65_17.conduct = .yes ∧ e.refutes check_541ff0189d65_17.conduct = .yes) :=
  outcomes check_541ff0189d65_17 e
example : tests check_541ff0189d65_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第二十八条（节选）　旧城改造和乡村建设应当延续传统空间格局和风貌特征，强化和塑造地方特色。
应为事项正反记录核对
-/
def check_541ff0189d65_28 : Rule :=
  ⟨"旧城改造和乡村建设", .duty, "延续传统空间格局和风貌特征，强化和塑造地方特色"⟩
theorem rule_541ff0189d65_28 (e : Evidence) :
    (review check_541ff0189d65_28 e = present check_541ff0189d65_28.mode ↔ eligible check_541ff0189d65_28 e ∧
      e.confirms check_541ff0189d65_28.conduct = .yes ∧ e.refutes check_541ff0189d65_28.conduct = .no) ∧
    (review check_541ff0189d65_28 e = absent check_541ff0189d65_28.mode ↔ eligible check_541ff0189d65_28 e ∧
      e.confirms check_541ff0189d65_28.conduct = .no ∧ e.refutes check_541ff0189d65_28.conduct = .yes) ∧
    (review check_541ff0189d65_28 e = .conflict ↔ eligible check_541ff0189d65_28 e ∧
      e.confirms check_541ff0189d65_28.conduct = .yes ∧ e.refutes check_541ff0189d65_28.conduct = .yes) :=
  outcomes check_541ff0189d65_28 e
example : tests check_541ff0189d65_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第四十四条（节选）　县级以上地方人民政府根据实际需要扶持建立的中小企业服务机构，应当建立为中小企业提供信息服务的电子平台，引导行业协会、商会以及各类市场中介组织，为中小企业提供市场营销、产权交易、技术支持、人才引进、劳务用工、财务指导、政策咨询、法律咨询等专业服务。
应为事项正反记录核对
-/
def check_26a4d8af53d9_44 : Rule :=
  ⟨"县级以上地方人民政府根据实际需要扶持建立的中小企业服务机构，", .duty, "建立为中小企业提供信息服务的电子平台，引导行业协会、商会以及各类市场中介组织，为中小企业提供市场营销、产权交易、技术支持、人才引进、劳务用工、财务指导、政策咨询、法律咨询等专业服务"⟩
theorem rule_26a4d8af53d9_44 (e : Evidence) :
    (review check_26a4d8af53d9_44 e = present check_26a4d8af53d9_44.mode ↔ eligible check_26a4d8af53d9_44 e ∧
      e.confirms check_26a4d8af53d9_44.conduct = .yes ∧ e.refutes check_26a4d8af53d9_44.conduct = .no) ∧
    (review check_26a4d8af53d9_44 e = absent check_26a4d8af53d9_44.mode ↔ eligible check_26a4d8af53d9_44 e ∧
      e.confirms check_26a4d8af53d9_44.conduct = .no ∧ e.refutes check_26a4d8af53d9_44.conduct = .yes) ∧
    (review check_26a4d8af53d9_44 e = .conflict ↔ eligible check_26a4d8af53d9_44 e ∧
      e.confirms check_26a4d8af53d9_44.conduct = .yes ∧ e.refutes check_26a4d8af53d9_44.conduct = .yes) :=
  outcomes check_26a4d8af53d9_44 e
example : tests check_26a4d8af53d9_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第十条（节选）　向境外组织、个人转化科技成果的，应当遵守国家有关规定。
应为事项正反记录核对
-/
def check_36b1793e431f_10 : Rule :=
  ⟨"向境外组织、个人转化科技成果的，", .duty, "遵守国家有关规定"⟩
theorem rule_36b1793e431f_10 (e : Evidence) :
    (review check_36b1793e431f_10 e = present check_36b1793e431f_10.mode ↔ eligible check_36b1793e431f_10 e ∧
      e.confirms check_36b1793e431f_10.conduct = .yes ∧ e.refutes check_36b1793e431f_10.conduct = .no) ∧
    (review check_36b1793e431f_10 e = absent check_36b1793e431f_10.mode ↔ eligible check_36b1793e431f_10 e ∧
      e.confirms check_36b1793e431f_10.conduct = .no ∧ e.refutes check_36b1793e431f_10.conduct = .yes) ∧
    (review check_36b1793e431f_10 e = .conflict ↔ eligible check_36b1793e431f_10 e ∧
      e.confirms check_36b1793e431f_10.conduct = .yes ∧ e.refutes check_36b1793e431f_10.conduct = .yes) :=
  outcomes check_36b1793e431f_10 e
example : tests check_36b1793e431f_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第十二条（节选）　鼓励现有各类园区、企业设立闽台职业技能师资培训基地和学生实训基地，县级以上地方人民政府及有关部门应当给予政策支持。
应为事项正反记录核对
-/
def check_52a10519b3e4_12 : Rule :=
  ⟨"鼓励现有各类园区、企业设立闽台职业技能师资培训基地和学生实训基地，县级以上地方人民政府及有关部门", .duty, "给予政策支持"⟩
theorem rule_52a10519b3e4_12 (e : Evidence) :
    (review check_52a10519b3e4_12 e = present check_52a10519b3e4_12.mode ↔ eligible check_52a10519b3e4_12 e ∧
      e.confirms check_52a10519b3e4_12.conduct = .yes ∧ e.refutes check_52a10519b3e4_12.conduct = .no) ∧
    (review check_52a10519b3e4_12 e = absent check_52a10519b3e4_12.mode ↔ eligible check_52a10519b3e4_12 e ∧
      e.confirms check_52a10519b3e4_12.conduct = .no ∧ e.refutes check_52a10519b3e4_12.conduct = .yes) ∧
    (review check_52a10519b3e4_12 e = .conflict ↔ eligible check_52a10519b3e4_12 e ∧
      e.confirms check_52a10519b3e4_12.conduct = .yes ∧ e.refutes check_52a10519b3e4_12.conduct = .yes) :=
  outcomes check_52a10519b3e4_12 e
example : tests check_52a10519b3e4_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省保障企业职工民主参与权利规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805207446c9
原文节选
第四条（节选）　国有企业、集体所有制企业应当实行厂务公开等民主监督制度。
应为事项正反记录核对
-/
def check_2adbb8a66a25_4 : Rule :=
  ⟨"国有企业、集体所有制企业", .duty, "实行厂务公开等民主监督制度"⟩
theorem rule_2adbb8a66a25_4 (e : Evidence) :
    (review check_2adbb8a66a25_4 e = present check_2adbb8a66a25_4.mode ↔ eligible check_2adbb8a66a25_4 e ∧
      e.confirms check_2adbb8a66a25_4.conduct = .yes ∧ e.refutes check_2adbb8a66a25_4.conduct = .no) ∧
    (review check_2adbb8a66a25_4 e = absent check_2adbb8a66a25_4.mode ↔ eligible check_2adbb8a66a25_4 e ∧
      e.confirms check_2adbb8a66a25_4.conduct = .no ∧ e.refutes check_2adbb8a66a25_4.conduct = .yes) ∧
    (review check_2adbb8a66a25_4 e = .conflict ↔ eligible check_2adbb8a66a25_4 e ∧
      e.confirms check_2adbb8a66a25_4.conduct = .yes ∧ e.refutes check_2adbb8a66a25_4.conduct = .yes) :=
  outcomes check_2adbb8a66a25_4 e
example : tests check_2adbb8a66a25_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第十六条（节选）　需要在建筑控制区内埋设管线、电缆等设施，以及修建公路服务设施的，应当事先经县级以上人民政府交通主管部门批准。
应为事项正反记录核对
-/
def check_aafcd7199ffd_16 : Rule :=
  ⟨"需要在建筑控制区内埋设管线、电缆等设施，以及修建公路服务设施的，", .duty, "事先经县级以上人民政府交通主管部门批准"⟩
theorem rule_aafcd7199ffd_16 (e : Evidence) :
    (review check_aafcd7199ffd_16 e = present check_aafcd7199ffd_16.mode ↔ eligible check_aafcd7199ffd_16 e ∧
      e.confirms check_aafcd7199ffd_16.conduct = .yes ∧ e.refutes check_aafcd7199ffd_16.conduct = .no) ∧
    (review check_aafcd7199ffd_16 e = absent check_aafcd7199ffd_16.mode ↔ eligible check_aafcd7199ffd_16 e ∧
      e.confirms check_aafcd7199ffd_16.conduct = .no ∧ e.refutes check_aafcd7199ffd_16.conduct = .yes) ∧
    (review check_aafcd7199ffd_16 e = .conflict ↔ eligible check_aafcd7199ffd_16 e ∧
      e.confirms check_aafcd7199ffd_16.conduct = .yes ∧ e.refutes check_aafcd7199ffd_16.conduct = .yes) :=
  outcomes check_aafcd7199ffd_16 e
example : tests check_aafcd7199ffd_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第二十条（节选）　农村合作基金会筹集的资金应当主要用于农业生产和农产品的加工、流通。
应为事项正反记录核对
-/
def check_f9c95c2d7e41_20 : Rule :=
  ⟨"农村合作基金会筹集的资金", .duty, "主要用于农业生产和农产品的加工、流通"⟩
theorem rule_f9c95c2d7e41_20 (e : Evidence) :
    (review check_f9c95c2d7e41_20 e = present check_f9c95c2d7e41_20.mode ↔ eligible check_f9c95c2d7e41_20 e ∧
      e.confirms check_f9c95c2d7e41_20.conduct = .yes ∧ e.refutes check_f9c95c2d7e41_20.conduct = .no) ∧
    (review check_f9c95c2d7e41_20 e = absent check_f9c95c2d7e41_20.mode ↔ eligible check_f9c95c2d7e41_20 e ∧
      e.confirms check_f9c95c2d7e41_20.conduct = .no ∧ e.refutes check_f9c95c2d7e41_20.conduct = .yes) ∧
    (review check_f9c95c2d7e41_20 e = .conflict ↔ eligible check_f9c95c2d7e41_20 e ∧
      e.confirms check_f9c95c2d7e41_20.conduct = .yes ∧ e.refutes check_f9c95c2d7e41_20.conduct = .yes) :=
  outcomes check_f9c95c2d7e41_20 e
example : tests check_f9c95c2d7e41_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第八条（节选）　在农业生态环境保护工作中做出显著成绩的单位和个人，县级以上地方各级人民政府应当给予表彰和奖励。
应为事项正反记录核对
-/
def check_c793095b1b84_8 : Rule :=
  ⟨"在农业生态环境保护工作中做出显著成绩的单位和个人，县级以上地方各级人民政府", .duty, "给予表彰和奖励"⟩
theorem rule_c793095b1b84_8 (e : Evidence) :
    (review check_c793095b1b84_8 e = present check_c793095b1b84_8.mode ↔ eligible check_c793095b1b84_8 e ∧
      e.confirms check_c793095b1b84_8.conduct = .yes ∧ e.refutes check_c793095b1b84_8.conduct = .no) ∧
    (review check_c793095b1b84_8 e = absent check_c793095b1b84_8.mode ↔ eligible check_c793095b1b84_8 e ∧
      e.confirms check_c793095b1b84_8.conduct = .no ∧ e.refutes check_c793095b1b84_8.conduct = .yes) ∧
    (review check_c793095b1b84_8 e = .conflict ↔ eligible check_c793095b1b84_8 e ∧
      e.confirms check_c793095b1b84_8.conduct = .yes ∧ e.refutes check_c793095b1b84_8.conduct = .yes) :=
  outcomes check_c793095b1b84_8 e
example : tests check_c793095b1b84_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第十六条（节选）　法律、法规、规章未规定的收费项目，各级人民政府及其业务主管部门不得设立或批准。
禁止事项正反记录核对
-/
def check_0e82387f850e_16 : Rule :=
  ⟨"法律、法规、规章未规定的收费项目，各级人民政府及其业务主管部门", .ban, "设立或批准"⟩
theorem rule_0e82387f850e_16 (e : Evidence) :
    (review check_0e82387f850e_16 e = present check_0e82387f850e_16.mode ↔ eligible check_0e82387f850e_16 e ∧
      e.confirms check_0e82387f850e_16.conduct = .yes ∧ e.refutes check_0e82387f850e_16.conduct = .no) ∧
    (review check_0e82387f850e_16 e = absent check_0e82387f850e_16.mode ↔ eligible check_0e82387f850e_16 e ∧
      e.confirms check_0e82387f850e_16.conduct = .no ∧ e.refutes check_0e82387f850e_16.conduct = .yes) ∧
    (review check_0e82387f850e_16 e = .conflict ↔ eligible check_0e82387f850e_16 e ∧
      e.confirms check_0e82387f850e_16.conduct = .yes ∧ e.refutes check_0e82387f850e_16.conduct = .yes) :=
  outcomes check_0e82387f850e_16 e
example : tests check_0e82387f850e_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第二十五条（节选）　对于捐建的工程项目，所在地人民政府应当给予支持，计划、土地等部门按照规定优先办理有关手续。
应为事项正反记录核对
-/
def check_6549541c9c36_25 : Rule :=
  ⟨"对于捐建的工程项目，所在地人民政府", .duty, "给予支持，计划、土地等部门按照规定优先办理有关手续"⟩
theorem rule_6549541c9c36_25 (e : Evidence) :
    (review check_6549541c9c36_25 e = present check_6549541c9c36_25.mode ↔ eligible check_6549541c9c36_25 e ∧
      e.confirms check_6549541c9c36_25.conduct = .yes ∧ e.refutes check_6549541c9c36_25.conduct = .no) ∧
    (review check_6549541c9c36_25 e = absent check_6549541c9c36_25.mode ↔ eligible check_6549541c9c36_25 e ∧
      e.confirms check_6549541c9c36_25.conduct = .no ∧ e.refutes check_6549541c9c36_25.conduct = .yes) ∧
    (review check_6549541c9c36_25 e = .conflict ↔ eligible check_6549541c9c36_25 e ∧
      e.confirms check_6549541c9c36_25.conduct = .yes ∧ e.refutes check_6549541c9c36_25.conduct = .yes) :=
  outcomes check_6549541c9c36_25 e
example : tests check_6549541c9c36_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第二十六条（节选）　华侨依法取得用于生产经营的土地，县级以上地方人民政府不动产登记机构应当为其办理登记。
应为事项正反记录核对
-/
def check_adcfa1acd905_26 : Rule :=
  ⟨"华侨依法取得用于生产经营的土地，县级以上地方人民政府不动产登记机构", .duty, "为其办理登记"⟩
theorem rule_adcfa1acd905_26 (e : Evidence) :
    (review check_adcfa1acd905_26 e = present check_adcfa1acd905_26.mode ↔ eligible check_adcfa1acd905_26 e ∧
      e.confirms check_adcfa1acd905_26.conduct = .yes ∧ e.refutes check_adcfa1acd905_26.conduct = .no) ∧
    (review check_adcfa1acd905_26 e = absent check_adcfa1acd905_26.mode ↔ eligible check_adcfa1acd905_26 e ∧
      e.confirms check_adcfa1acd905_26.conduct = .no ∧ e.refutes check_adcfa1acd905_26.conduct = .yes) ∧
    (review check_adcfa1acd905_26 e = .conflict ↔ eligible check_adcfa1acd905_26 e ∧
      e.confirms check_adcfa1acd905_26.conduct = .yes ∧ e.refutes check_adcfa1acd905_26.conduct = .yes) :=
  outcomes check_adcfa1acd905_26 e
example : tests check_adcfa1acd905_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第三十四条（节选）　选举委员会应当向选民介绍代表候选人的情况。
应为事项正反记录核对
-/
def check_27c48bbf3fdd_34 : Rule :=
  ⟨"选举委员会", .duty, "向选民介绍代表候选人的情况"⟩
theorem rule_27c48bbf3fdd_34 (e : Evidence) :
    (review check_27c48bbf3fdd_34 e = present check_27c48bbf3fdd_34.mode ↔ eligible check_27c48bbf3fdd_34 e ∧
      e.confirms check_27c48bbf3fdd_34.conduct = .yes ∧ e.refutes check_27c48bbf3fdd_34.conduct = .no) ∧
    (review check_27c48bbf3fdd_34 e = absent check_27c48bbf3fdd_34.mode ↔ eligible check_27c48bbf3fdd_34 e ∧
      e.confirms check_27c48bbf3fdd_34.conduct = .no ∧ e.refutes check_27c48bbf3fdd_34.conduct = .yes) ∧
    (review check_27c48bbf3fdd_34 e = .conflict ↔ eligible check_27c48bbf3fdd_34 e ∧
      e.confirms check_27c48bbf3fdd_34.conduct = .yes ∧ e.refutes check_27c48bbf3fdd_34.conduct = .yes) :=
  outcomes check_27c48bbf3fdd_34 e
example : tests check_27c48bbf3fdd_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第十六条（节选）　产生、收集、贮存、运输、利用、处置固体废物的单位，应当通过便于公众知晓的方式，依法及时公开固体废物污染环境防治信息。
应为事项正反记录核对
-/
def check_6ab292aad60d_16 : Rule :=
  ⟨"产生、收集、贮存、运输、利用、处置固体废物的单位，", .duty, "通过便于公众知晓的方式，依法及时公开固体废物污染环境防治信息"⟩
theorem rule_6ab292aad60d_16 (e : Evidence) :
    (review check_6ab292aad60d_16 e = present check_6ab292aad60d_16.mode ↔ eligible check_6ab292aad60d_16 e ∧
      e.confirms check_6ab292aad60d_16.conduct = .yes ∧ e.refutes check_6ab292aad60d_16.conduct = .no) ∧
    (review check_6ab292aad60d_16 e = absent check_6ab292aad60d_16.mode ↔ eligible check_6ab292aad60d_16 e ∧
      e.confirms check_6ab292aad60d_16.conduct = .no ∧ e.refutes check_6ab292aad60d_16.conduct = .yes) ∧
    (review check_6ab292aad60d_16 e = .conflict ↔ eligible check_6ab292aad60d_16 e ∧
      e.confirms check_6ab292aad60d_16.conduct = .yes ∧ e.refutes check_6ab292aad60d_16.conduct = .yes) :=
  outcomes check_6ab292aad60d_16 e
example : tests check_6ab292aad60d_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第二十二条（节选）　列入目录的建设项目和重要产品，需要改变用途或报废处理的，必须报原审批单位批准。
应为事项正反记录核对
-/
def check_d3a595e3c30e_22 : Rule :=
  ⟨"列入目录的建设项目和重要产品，需要改变用途或报废处理的，", .duty, "报原审批单位批准"⟩
theorem rule_d3a595e3c30e_22 (e : Evidence) :
    (review check_d3a595e3c30e_22 e = present check_d3a595e3c30e_22.mode ↔ eligible check_d3a595e3c30e_22 e ∧
      e.confirms check_d3a595e3c30e_22.conduct = .yes ∧ e.refutes check_d3a595e3c30e_22.conduct = .no) ∧
    (review check_d3a595e3c30e_22 e = absent check_d3a595e3c30e_22.mode ↔ eligible check_d3a595e3c30e_22 e ∧
      e.confirms check_d3a595e3c30e_22.conduct = .no ∧ e.refutes check_d3a595e3c30e_22.conduct = .yes) ∧
    (review check_d3a595e3c30e_22 e = .conflict ↔ eligible check_d3a595e3c30e_22 e ∧
      e.confirms check_d3a595e3c30e_22.conduct = .yes ∧ e.refutes check_d3a595e3c30e_22.conduct = .yes) :=
  outcomes check_d3a595e3c30e_22 e
example : tests check_d3a595e3c30e_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第三十四条（节选）　土地权属变更登记应当在变更事实发生之日起三十日内，向登记部门办理。
应为事项正反记录核对
-/
def check_2e6325da2d62_34 : Rule :=
  ⟨"土地权属变更登记", .duty, "在变更事实发生之日起三十日内，向登记部门办理"⟩
theorem rule_2e6325da2d62_34 (e : Evidence) :
    (review check_2e6325da2d62_34 e = present check_2e6325da2d62_34.mode ↔ eligible check_2e6325da2d62_34 e ∧
      e.confirms check_2e6325da2d62_34.conduct = .yes ∧ e.refutes check_2e6325da2d62_34.conduct = .no) ∧
    (review check_2e6325da2d62_34 e = absent check_2e6325da2d62_34.mode ↔ eligible check_2e6325da2d62_34 e ∧
      e.confirms check_2e6325da2d62_34.conduct = .no ∧ e.refutes check_2e6325da2d62_34.conduct = .yes) ∧
    (review check_2e6325da2d62_34 e = .conflict ↔ eligible check_2e6325da2d62_34 e ∧
      e.confirms check_2e6325da2d62_34.conduct = .yes ∧ e.refutes check_2e6325da2d62_34.conduct = .yes) :=
  outcomes check_2e6325da2d62_34 e
example : tests check_2e6325da2d62_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第三十六条（节选）　收集、运输单位应当对可回收物、有害垃圾、大件垃圾、废弃电器电子产品实行预约或者定期收集、运输，对厨余垃圾和其他垃圾实行每日定时收集、运输。
应为事项正反记录核对
-/
def check_d29a035b8004_36 : Rule :=
  ⟨"收集、运输单位", .duty, "对可回收物、有害垃圾、大件垃圾、废弃电器电子产品实行预约或者定期收集、运输，对厨余垃圾和其他垃圾实行每日定时收集、运输"⟩
theorem rule_d29a035b8004_36 (e : Evidence) :
    (review check_d29a035b8004_36 e = present check_d29a035b8004_36.mode ↔ eligible check_d29a035b8004_36 e ∧
      e.confirms check_d29a035b8004_36.conduct = .yes ∧ e.refutes check_d29a035b8004_36.conduct = .no) ∧
    (review check_d29a035b8004_36 e = absent check_d29a035b8004_36.mode ↔ eligible check_d29a035b8004_36 e ∧
      e.confirms check_d29a035b8004_36.conduct = .no ∧ e.refutes check_d29a035b8004_36.conduct = .yes) ∧
    (review check_d29a035b8004_36 e = .conflict ↔ eligible check_d29a035b8004_36 e ∧
      e.confirms check_d29a035b8004_36.conduct = .yes ∧ e.refutes check_d29a035b8004_36.conduct = .yes) :=
  outcomes check_d29a035b8004_36 e
example : tests check_d29a035b8004_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第二十三条（节选）　调解组织应当将调解规范、流程等内容在办公场所醒目位置公布，便于当事人查询，并在当事人提交调解申请后详细说明，为当事人提供清晰、便捷的途径引导。
应为事项正反记录核对
-/
def check_9f21feb486e4_23 : Rule :=
  ⟨"调解组织", .duty, "将调解规范、流程等内容在办公场所醒目位置公布，便于当事人查询，并在当事人提交调解申请后详细说明，为当事人提供清晰、便捷的途径引导"⟩
theorem rule_9f21feb486e4_23 (e : Evidence) :
    (review check_9f21feb486e4_23 e = present check_9f21feb486e4_23.mode ↔ eligible check_9f21feb486e4_23 e ∧
      e.confirms check_9f21feb486e4_23.conduct = .yes ∧ e.refutes check_9f21feb486e4_23.conduct = .no) ∧
    (review check_9f21feb486e4_23 e = absent check_9f21feb486e4_23.mode ↔ eligible check_9f21feb486e4_23 e ∧
      e.confirms check_9f21feb486e4_23.conduct = .no ∧ e.refutes check_9f21feb486e4_23.conduct = .yes) ∧
    (review check_9f21feb486e4_23 e = .conflict ↔ eligible check_9f21feb486e4_23 e ∧
      e.confirms check_9f21feb486e4_23.conduct = .yes ∧ e.refutes check_9f21feb486e4_23.conduct = .yes) :=
  outcomes check_9f21feb486e4_23 e
example : tests check_9f21feb486e4_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第二十七条（节选）　当事人提出的行政调解申请不属于本机关管辖的，应当告知当事人向有管辖权的行政机关申请行政调解。
应为事项正反记录核对
-/
def check_9f21feb486e4_27 : Rule :=
  ⟨"当事人提出的行政调解申请不属于本机关管辖的，", .duty, "告知当事人向有管辖权的行政机关申请行政调解"⟩
theorem rule_9f21feb486e4_27 (e : Evidence) :
    (review check_9f21feb486e4_27 e = present check_9f21feb486e4_27.mode ↔ eligible check_9f21feb486e4_27 e ∧
      e.confirms check_9f21feb486e4_27.conduct = .yes ∧ e.refutes check_9f21feb486e4_27.conduct = .no) ∧
    (review check_9f21feb486e4_27 e = absent check_9f21feb486e4_27.mode ↔ eligible check_9f21feb486e4_27 e ∧
      e.confirms check_9f21feb486e4_27.conduct = .no ∧ e.refutes check_9f21feb486e4_27.conduct = .yes) ∧
    (review check_9f21feb486e4_27 e = .conflict ↔ eligible check_9f21feb486e4_27 e ∧
      e.confirms check_9f21feb486e4_27.conduct = .yes ∧ e.refutes check_9f21feb486e4_27.conduct = .yes) :=
  outcomes check_9f21feb486e4_27 e
example : tests check_9f21feb486e4_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第三十七条（节选）　保险行业应当运用和发挥责任保险的社会服务和经济补偿功能，为化解纠纷提供新的途径。
应为事项正反记录核对
-/
def check_9f21feb486e4_37 : Rule :=
  ⟨"保险行业", .duty, "运用和发挥责任保险的社会服务和经济补偿功能，为化解纠纷提供新的途径"⟩
theorem rule_9f21feb486e4_37 (e : Evidence) :
    (review check_9f21feb486e4_37 e = present check_9f21feb486e4_37.mode ↔ eligible check_9f21feb486e4_37 e ∧
      e.confirms check_9f21feb486e4_37.conduct = .yes ∧ e.refutes check_9f21feb486e4_37.conduct = .no) ∧
    (review check_9f21feb486e4_37 e = absent check_9f21feb486e4_37.mode ↔ eligible check_9f21feb486e4_37 e ∧
      e.confirms check_9f21feb486e4_37.conduct = .no ∧ e.refutes check_9f21feb486e4_37.conduct = .yes) ∧
    (review check_9f21feb486e4_37 e = .conflict ↔ eligible check_9f21feb486e4_37 e ∧
      e.confirms check_9f21feb486e4_37.conduct = .yes ∧ e.refutes check_9f21feb486e4_37.conduct = .yes) :=
  outcomes check_9f21feb486e4_37 e
example : tests check_9f21feb486e4_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第三十五条（节选）　人力资源和社会保障部门应当将招聘、录取、晋职、晋级、评聘专业技术职称和职务、培训、辞退等过程中的性别歧视行为纳入劳动保障监察范围。
应为事项正反记录核对
-/
def check_6b6067f62677_35 : Rule :=
  ⟨"人力资源和社会保障部门", .duty, "将招聘、录取、晋职、晋级、评聘专业技术职称和职务、培训、辞退等过程中的性别歧视行为纳入劳动保障监察范围"⟩
theorem rule_6b6067f62677_35 (e : Evidence) :
    (review check_6b6067f62677_35 e = present check_6b6067f62677_35.mode ↔ eligible check_6b6067f62677_35 e ∧
      e.confirms check_6b6067f62677_35.conduct = .yes ∧ e.refutes check_6b6067f62677_35.conduct = .no) ∧
    (review check_6b6067f62677_35 e = absent check_6b6067f62677_35.mode ↔ eligible check_6b6067f62677_35 e ∧
      e.confirms check_6b6067f62677_35.conduct = .no ∧ e.refutes check_6b6067f62677_35.conduct = .yes) ∧
    (review check_6b6067f62677_35 e = .conflict ↔ eligible check_6b6067f62677_35 e ∧
      e.confirms check_6b6067f62677_35.conduct = .yes ∧ e.refutes check_6b6067f62677_35.conduct = .yes) :=
  outcomes check_6b6067f62677_35 e
example : tests check_6b6067f62677_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第十五条（节选）　幼儿园、中小学校应当建立健全家校联系制度，向学生监护人告知学校安全管理制度以及学生遵守情况，听取学生监护人对学校安全管理工作的意见、建议。
应为事项正反记录核对
-/
def check_b5496b09eb24_15 : Rule :=
  ⟨"幼儿园、中小学校", .duty, "建立健全家校联系制度，向学生监护人告知学校安全管理制度以及学生遵守情况，听取学生监护人对学校安全管理工作的意见、建议"⟩
theorem rule_b5496b09eb24_15 (e : Evidence) :
    (review check_b5496b09eb24_15 e = present check_b5496b09eb24_15.mode ↔ eligible check_b5496b09eb24_15 e ∧
      e.confirms check_b5496b09eb24_15.conduct = .yes ∧ e.refutes check_b5496b09eb24_15.conduct = .no) ∧
    (review check_b5496b09eb24_15 e = absent check_b5496b09eb24_15.mode ↔ eligible check_b5496b09eb24_15 e ∧
      e.confirms check_b5496b09eb24_15.conduct = .no ∧ e.refutes check_b5496b09eb24_15.conduct = .yes) ∧
    (review check_b5496b09eb24_15 e = .conflict ↔ eligible check_b5496b09eb24_15 e ∧
      e.confirms check_b5496b09eb24_15.conduct = .yes ∧ e.refutes check_b5496b09eb24_15.conduct = .yes) :=
  outcomes check_b5496b09eb24_15 e
example : tests check_b5496b09eb24_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第三十五条（节选）　对于不符合本条例第三十条、第三十一条、第三十四条规定的建设项目，县级以上地方人民政府有关部门不得批准建设。
禁止事项正反记录核对
-/
def check_9fd29a9da5cc_35 : Rule :=
  ⟨"对于不符合本条例第三十条、第三十一条、第三十四条规定的建设项目，县级以上地方人民政府有关部门", .ban, "批准建设"⟩
theorem rule_9fd29a9da5cc_35 (e : Evidence) :
    (review check_9fd29a9da5cc_35 e = present check_9fd29a9da5cc_35.mode ↔ eligible check_9fd29a9da5cc_35 e ∧
      e.confirms check_9fd29a9da5cc_35.conduct = .yes ∧ e.refutes check_9fd29a9da5cc_35.conduct = .no) ∧
    (review check_9fd29a9da5cc_35 e = absent check_9fd29a9da5cc_35.mode ↔ eligible check_9fd29a9da5cc_35 e ∧
      e.confirms check_9fd29a9da5cc_35.conduct = .no ∧ e.refutes check_9fd29a9da5cc_35.conduct = .yes) ∧
    (review check_9fd29a9da5cc_35 e = .conflict ↔ eligible check_9fd29a9da5cc_35 e ∧
      e.confirms check_9fd29a9da5cc_35.conduct = .yes ∧ e.refutes check_9fd29a9da5cc_35.conduct = .yes) :=
  outcomes check_9fd29a9da5cc_35 e
example : tests check_9fd29a9da5cc_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第二十四条（节选）　宗教活动场所应当成立管理组织，完善内部管理制度，实行民主管理，规范宗教活动和财务管理。
应为事项正反记录核对
-/
def check_ac423f2b220e_24 : Rule :=
  ⟨"宗教活动场所", .duty, "成立管理组织，完善内部管理制度，实行民主管理，规范宗教活动和财务管理"⟩
theorem rule_ac423f2b220e_24 (e : Evidence) :
    (review check_ac423f2b220e_24 e = present check_ac423f2b220e_24.mode ↔ eligible check_ac423f2b220e_24 e ∧
      e.confirms check_ac423f2b220e_24.conduct = .yes ∧ e.refutes check_ac423f2b220e_24.conduct = .no) ∧
    (review check_ac423f2b220e_24 e = absent check_ac423f2b220e_24.mode ↔ eligible check_ac423f2b220e_24 e ∧
      e.confirms check_ac423f2b220e_24.conduct = .no ∧ e.refutes check_ac423f2b220e_24.conduct = .yes) ∧
    (review check_ac423f2b220e_24 e = .conflict ↔ eligible check_ac423f2b220e_24 e ∧
      e.confirms check_ac423f2b220e_24.conduct = .yes ∧ e.refutes check_ac423f2b220e_24.conduct = .yes) :=
  outcomes check_ac423f2b220e_24 e
example : tests check_ac423f2b220e_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第三十四条（节选）　风景名胜区的规划建设，涉及宗教活动场所、宗教团体、宗教院校的，应当征求县级以上地方人民政府宗教事务部门和所涉宗教活动场所、宗教团体、宗教院校的意见。
应为事项正反记录核对
-/
def check_ac423f2b220e_34 : Rule :=
  ⟨"风景名胜区的规划建设，涉及宗教活动场所、宗教团体、宗教院校的，", .duty, "征求县级以上地方人民政府宗教事务部门和所涉宗教活动场所、宗教团体、宗教院校的意见"⟩
theorem rule_ac423f2b220e_34 (e : Evidence) :
    (review check_ac423f2b220e_34 e = present check_ac423f2b220e_34.mode ↔ eligible check_ac423f2b220e_34 e ∧
      e.confirms check_ac423f2b220e_34.conduct = .yes ∧ e.refutes check_ac423f2b220e_34.conduct = .no) ∧
    (review check_ac423f2b220e_34 e = absent check_ac423f2b220e_34.mode ↔ eligible check_ac423f2b220e_34 e ∧
      e.confirms check_ac423f2b220e_34.conduct = .no ∧ e.refutes check_ac423f2b220e_34.conduct = .yes) ∧
    (review check_ac423f2b220e_34 e = .conflict ↔ eligible check_ac423f2b220e_34 e ∧
      e.confirms check_ac423f2b220e_34.conduct = .yes ∧ e.refutes check_ac423f2b220e_34.conduct = .yes) :=
  outcomes check_ac423f2b220e_34 e
example : tests check_ac423f2b220e_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第四十九条（节选）　省域城镇体系规划、城市总体规划、镇总体规划的组织编制机关应当自规划批准实施之日起，每五年进行一次评估。
应为事项正反记录核对
-/
def check_8bb9819fece5_49 : Rule :=
  ⟨"省域城镇体系规划、城市总体规划、镇总体规划的组织编制机关", .duty, "自规划批准实施之日起，每五年进行一次评估"⟩
theorem rule_8bb9819fece5_49 (e : Evidence) :
    (review check_8bb9819fece5_49 e = present check_8bb9819fece5_49.mode ↔ eligible check_8bb9819fece5_49 e ∧
      e.confirms check_8bb9819fece5_49.conduct = .yes ∧ e.refutes check_8bb9819fece5_49.conduct = .no) ∧
    (review check_8bb9819fece5_49 e = absent check_8bb9819fece5_49.mode ↔ eligible check_8bb9819fece5_49 e ∧
      e.confirms check_8bb9819fece5_49.conduct = .no ∧ e.refutes check_8bb9819fece5_49.conduct = .yes) ∧
    (review check_8bb9819fece5_49 e = .conflict ↔ eligible check_8bb9819fece5_49 e ∧
      e.confirms check_8bb9819fece5_49.conduct = .yes ∧ e.refutes check_8bb9819fece5_49.conduct = .yes) :=
  outcomes check_8bb9819fece5_49 e
example : tests check_8bb9819fece5_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第十条（节选）　建立工会组织，应当报上一级工会批准。
应为事项正反记录核对
-/
def check_e6a3cf3b0c02_10 : Rule :=
  ⟨"建立工会组织，", .duty, "报上一级工会批准"⟩
theorem rule_e6a3cf3b0c02_10 (e : Evidence) :
    (review check_e6a3cf3b0c02_10 e = present check_e6a3cf3b0c02_10.mode ↔ eligible check_e6a3cf3b0c02_10 e ∧
      e.confirms check_e6a3cf3b0c02_10.conduct = .yes ∧ e.refutes check_e6a3cf3b0c02_10.conduct = .no) ∧
    (review check_e6a3cf3b0c02_10 e = absent check_e6a3cf3b0c02_10.mode ↔ eligible check_e6a3cf3b0c02_10 e ∧
      e.confirms check_e6a3cf3b0c02_10.conduct = .no ∧ e.refutes check_e6a3cf3b0c02_10.conduct = .yes) ∧
    (review check_e6a3cf3b0c02_10 e = .conflict ↔ eligible check_e6a3cf3b0c02_10 e ∧
      e.confirms check_e6a3cf3b0c02_10.conduct = .yes ∧ e.refutes check_e6a3cf3b0c02_10.conduct = .yes) :=
  outcomes check_e6a3cf3b0c02_10 e
example : tests check_e6a3cf3b0c02_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第十九条（节选）　教师应当每二至三年或与当地公务员同时进行身体健康检查。
应为事项正反记录核对
-/
def check_cff8c7c62e58_19 : Rule :=
  ⟨"教师", .duty, "每二至三年或与当地公务员同时进行身体健康检查"⟩
theorem rule_cff8c7c62e58_19 (e : Evidence) :
    (review check_cff8c7c62e58_19 e = present check_cff8c7c62e58_19.mode ↔ eligible check_cff8c7c62e58_19 e ∧
      e.confirms check_cff8c7c62e58_19.conduct = .yes ∧ e.refutes check_cff8c7c62e58_19.conduct = .no) ∧
    (review check_cff8c7c62e58_19 e = absent check_cff8c7c62e58_19.mode ↔ eligible check_cff8c7c62e58_19 e ∧
      e.confirms check_cff8c7c62e58_19.conduct = .no ∧ e.refutes check_cff8c7c62e58_19.conduct = .yes) ∧
    (review check_cff8c7c62e58_19 e = .conflict ↔ eligible check_cff8c7c62e58_19 e ∧
      e.confirms check_cff8c7c62e58_19.conduct = .yes ∧ e.refutes check_cff8c7c62e58_19.conduct = .yes) :=
  outcomes check_cff8c7c62e58_19 e
example : tests check_cff8c7c62e58_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第五条（节选）　乡、民族乡、镇的人民政府对村民委员会协助政府开展工作应当提供必要的经费和条件。
应为事项正反记录核对
-/
def check_e013f4ca8f2e_5 : Rule :=
  ⟨"乡、民族乡、镇的人民政府对村民委员会协助政府开展工作", .duty, "提供必要的经费和条件"⟩
theorem rule_e013f4ca8f2e_5 (e : Evidence) :
    (review check_e013f4ca8f2e_5 e = present check_e013f4ca8f2e_5.mode ↔ eligible check_e013f4ca8f2e_5 e ∧
      e.confirms check_e013f4ca8f2e_5.conduct = .yes ∧ e.refutes check_e013f4ca8f2e_5.conduct = .no) ∧
    (review check_e013f4ca8f2e_5 e = absent check_e013f4ca8f2e_5.mode ↔ eligible check_e013f4ca8f2e_5 e ∧
      e.confirms check_e013f4ca8f2e_5.conduct = .no ∧ e.refutes check_e013f4ca8f2e_5.conduct = .yes) ∧
    (review check_e013f4ca8f2e_5 e = .conflict ↔ eligible check_e013f4ca8f2e_5 e ∧
      e.confirms check_e013f4ca8f2e_5.conduct = .yes ∧ e.refutes check_e013f4ca8f2e_5.conduct = .yes) :=
  outcomes check_e013f4ca8f2e_5 e
example : tests check_e013f4ca8f2e_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第七条（节选）　村民委员会成员和村党组织领导班子成员可以交叉任职。
可选事项正反记录核对
-/
def check_e013f4ca8f2e_7 : Rule :=
  ⟨"村民委员会成员和村党组织领导班子成员", .choice, "交叉任职"⟩
theorem rule_e013f4ca8f2e_7 (e : Evidence) :
    (review check_e013f4ca8f2e_7 e = present check_e013f4ca8f2e_7.mode ↔ eligible check_e013f4ca8f2e_7 e ∧
      e.confirms check_e013f4ca8f2e_7.conduct = .yes ∧ e.refutes check_e013f4ca8f2e_7.conduct = .no) ∧
    (review check_e013f4ca8f2e_7 e = absent check_e013f4ca8f2e_7.mode ↔ eligible check_e013f4ca8f2e_7 e ∧
      e.confirms check_e013f4ca8f2e_7.conduct = .no ∧ e.refutes check_e013f4ca8f2e_7.conduct = .yes) ∧
    (review check_e013f4ca8f2e_7 e = .conflict ↔ eligible check_e013f4ca8f2e_7 e ∧
      e.confirms check_e013f4ca8f2e_7.conduct = .yes ∧ e.refutes check_e013f4ca8f2e_7.conduct = .yes) :=
  outcomes check_e013f4ca8f2e_7 e
example : tests check_e013f4ca8f2e_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第二十一条（节选）　制定和修改的村民自治章程、村规民约，村民会议、村民代表会议的决定涉及土地使用、农民负担的，村民委员会应当报乡、民族乡、镇的人民政府备案。
应为事项正反记录核对
-/
def check_e013f4ca8f2e_21 : Rule :=
  ⟨"制定和修改的村民自治章程、村规民约，村民会议、村民代表会议的决定涉及土地使用、农民负担的，村民委员会", .duty, "报乡、民族乡、镇的人民政府备案"⟩
theorem rule_e013f4ca8f2e_21 (e : Evidence) :
    (review check_e013f4ca8f2e_21 e = present check_e013f4ca8f2e_21.mode ↔ eligible check_e013f4ca8f2e_21 e ∧
      e.confirms check_e013f4ca8f2e_21.conduct = .yes ∧ e.refutes check_e013f4ca8f2e_21.conduct = .no) ∧
    (review check_e013f4ca8f2e_21 e = absent check_e013f4ca8f2e_21.mode ↔ eligible check_e013f4ca8f2e_21 e ∧
      e.confirms check_e013f4ca8f2e_21.conduct = .no ∧ e.refutes check_e013f4ca8f2e_21.conduct = .yes) ∧
    (review check_e013f4ca8f2e_21 e = .conflict ↔ eligible check_e013f4ca8f2e_21 e ∧
      e.confirms check_e013f4ca8f2e_21.conduct = .yes ∧ e.refutes check_e013f4ca8f2e_21.conduct = .yes) :=
  outcomes check_e013f4ca8f2e_21 e
example : tests check_e013f4ca8f2e_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第四十四条（节选）　有关部门或者单位应当依法查处并及时答复。
应为事项正反记录核对
-/
def check_1b7ae0a399a8_44 : Rule :=
  ⟨"有关部门或者单位", .duty, "依法查处并及时答复"⟩
theorem rule_1b7ae0a399a8_44 (e : Evidence) :
    (review check_1b7ae0a399a8_44 e = present check_1b7ae0a399a8_44.mode ↔ eligible check_1b7ae0a399a8_44 e ∧
      e.confirms check_1b7ae0a399a8_44.conduct = .yes ∧ e.refutes check_1b7ae0a399a8_44.conduct = .no) ∧
    (review check_1b7ae0a399a8_44 e = absent check_1b7ae0a399a8_44.mode ↔ eligible check_1b7ae0a399a8_44 e ∧
      e.confirms check_1b7ae0a399a8_44.conduct = .no ∧ e.refutes check_1b7ae0a399a8_44.conduct = .yes) ∧
    (review check_1b7ae0a399a8_44 e = .conflict ↔ eligible check_1b7ae0a399a8_44 e ∧
      e.confirms check_1b7ae0a399a8_44.conduct = .yes ∧ e.refutes check_1b7ae0a399a8_44.conduct = .yes) :=
  outcomes check_1b7ae0a399a8_44 e
example : tests check_1b7ae0a399a8_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第十九条（节选）　经营者应当在经营场所的显著位置标明其真实名称和标记，悬挂行政许可证照。
应为事项正反记录核对
-/
def check_daa5c4dc28a9_19 : Rule :=
  ⟨"经营者", .duty, "在经营场所的显著位置标明其真实名称和标记，悬挂行政许可证照"⟩
theorem rule_daa5c4dc28a9_19 (e : Evidence) :
    (review check_daa5c4dc28a9_19 e = present check_daa5c4dc28a9_19.mode ↔ eligible check_daa5c4dc28a9_19 e ∧
      e.confirms check_daa5c4dc28a9_19.conduct = .yes ∧ e.refutes check_daa5c4dc28a9_19.conduct = .no) ∧
    (review check_daa5c4dc28a9_19 e = absent check_daa5c4dc28a9_19.mode ↔ eligible check_daa5c4dc28a9_19 e ∧
      e.confirms check_daa5c4dc28a9_19.conduct = .no ∧ e.refutes check_daa5c4dc28a9_19.conduct = .yes) ∧
    (review check_daa5c4dc28a9_19 e = .conflict ↔ eligible check_daa5c4dc28a9_19 e ∧
      e.confirms check_daa5c4dc28a9_19.conduct = .yes ∧ e.refutes check_daa5c4dc28a9_19.conduct = .yes) :=
  outcomes check_daa5c4dc28a9_19 e
example : tests check_daa5c4dc28a9_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第二十五条（节选）　经营者应当按照与消费者的约定提供商品或者服务。
应为事项正反记录核对
-/
def check_daa5c4dc28a9_25 : Rule :=
  ⟨"经营者", .duty, "按照与消费者的约定提供商品或者服务"⟩
theorem rule_daa5c4dc28a9_25 (e : Evidence) :
    (review check_daa5c4dc28a9_25 e = present check_daa5c4dc28a9_25.mode ↔ eligible check_daa5c4dc28a9_25 e ∧
      e.confirms check_daa5c4dc28a9_25.conduct = .yes ∧ e.refutes check_daa5c4dc28a9_25.conduct = .no) ∧
    (review check_daa5c4dc28a9_25 e = absent check_daa5c4dc28a9_25.mode ↔ eligible check_daa5c4dc28a9_25 e ∧
      e.confirms check_daa5c4dc28a9_25.conduct = .no ∧ e.refutes check_daa5c4dc28a9_25.conduct = .yes) ∧
    (review check_daa5c4dc28a9_25 e = .conflict ↔ eligible check_daa5c4dc28a9_25 e ∧
      e.confirms check_daa5c4dc28a9_25.conduct = .yes ∧ e.refutes check_daa5c4dc28a9_25.conduct = .yes) :=
  outcomes check_daa5c4dc28a9_25 e
example : tests check_daa5c4dc28a9_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第三十五条（节选）　其他机动车在借用公交专用车道行驶时，应当避让专用车道上行驶的公共汽车和校车，并在借道后迅速驶离专用车道。
应为事项正反记录核对
-/
def check_cfc84faa2a5f_35 : Rule :=
  ⟨"其他机动车在借用公交专用车道行驶时，", .duty, "避让专用车道上行驶的公共汽车和校车，并在借道后迅速驶离专用车道"⟩
theorem rule_cfc84faa2a5f_35 (e : Evidence) :
    (review check_cfc84faa2a5f_35 e = present check_cfc84faa2a5f_35.mode ↔ eligible check_cfc84faa2a5f_35 e ∧
      e.confirms check_cfc84faa2a5f_35.conduct = .yes ∧ e.refutes check_cfc84faa2a5f_35.conduct = .no) ∧
    (review check_cfc84faa2a5f_35 e = absent check_cfc84faa2a5f_35.mode ↔ eligible check_cfc84faa2a5f_35 e ∧
      e.confirms check_cfc84faa2a5f_35.conduct = .no ∧ e.refutes check_cfc84faa2a5f_35.conduct = .yes) ∧
    (review check_cfc84faa2a5f_35 e = .conflict ↔ eligible check_cfc84faa2a5f_35 e ∧
      e.confirms check_cfc84faa2a5f_35.conduct = .yes ∧ e.refutes check_cfc84faa2a5f_35.conduct = .yes) :=
  outcomes check_cfc84faa2a5f_35 e
example : tests check_cfc84faa2a5f_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第九条（节选）　家庭成员应当互相尊重、互相关爱、互相帮助，创造平等、和睦、文明的家庭教育环境。
应为事项正反记录核对
-/
def check_a6192947366f_9 : Rule :=
  ⟨"家庭成员", .duty, "互相尊重、互相关爱、互相帮助，创造平等、和睦、文明的家庭教育环境"⟩
theorem rule_a6192947366f_9 (e : Evidence) :
    (review check_a6192947366f_9 e = present check_a6192947366f_9.mode ↔ eligible check_a6192947366f_9 e ∧
      e.confirms check_a6192947366f_9.conduct = .yes ∧ e.refutes check_a6192947366f_9.conduct = .no) ∧
    (review check_a6192947366f_9 e = absent check_a6192947366f_9.mode ↔ eligible check_a6192947366f_9 e ∧
      e.confirms check_a6192947366f_9.conduct = .no ∧ e.refutes check_a6192947366f_9.conduct = .yes) ∧
    (review check_a6192947366f_9 e = .conflict ↔ eligible check_a6192947366f_9 e ∧
      e.confirms check_a6192947366f_9.conduct = .yes ∧ e.refutes check_a6192947366f_9.conduct = .yes) :=
  outcomes check_a6192947366f_9 e
example : tests check_a6192947366f_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第二十一条（节选）　在民族乡、民族村依法保护和开发资源、兴办企业，应当带动和发展民族乡、民族村经济，照顾当地利益，互惠互利，实现可持续发展。
应为事项正反记录核对
-/
def check_1c6b2fd5b196_21 : Rule :=
  ⟨"在民族乡、民族村依法保护和开发资源、兴办企业，", .duty, "带动和发展民族乡、民族村经济，照顾当地利益，互惠互利，实现可持续发展"⟩
theorem rule_1c6b2fd5b196_21 (e : Evidence) :
    (review check_1c6b2fd5b196_21 e = present check_1c6b2fd5b196_21.mode ↔ eligible check_1c6b2fd5b196_21 e ∧
      e.confirms check_1c6b2fd5b196_21.conduct = .yes ∧ e.refutes check_1c6b2fd5b196_21.conduct = .no) ∧
    (review check_1c6b2fd5b196_21 e = absent check_1c6b2fd5b196_21.mode ↔ eligible check_1c6b2fd5b196_21 e ∧
      e.confirms check_1c6b2fd5b196_21.conduct = .no ∧ e.refutes check_1c6b2fd5b196_21.conduct = .yes) ∧
    (review check_1c6b2fd5b196_21 e = .conflict ↔ eligible check_1c6b2fd5b196_21 e ∧
      e.confirms check_1c6b2fd5b196_21.conduct = .yes ∧ e.refutes check_1c6b2fd5b196_21.conduct = .yes) :=
  outcomes check_1c6b2fd5b196_21 e
example : tests check_1c6b2fd5b196_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第五条（节选）　居民委员会成员和社区党组织领导班子成员可以交叉任职。
可选事项正反记录核对
-/
def check_0e1c11fbaba7_5 : Rule :=
  ⟨"居民委员会成员和社区党组织领导班子成员", .choice, "交叉任职"⟩
theorem rule_0e1c11fbaba7_5 (e : Evidence) :
    (review check_0e1c11fbaba7_5 e = present check_0e1c11fbaba7_5.mode ↔ eligible check_0e1c11fbaba7_5 e ∧
      e.confirms check_0e1c11fbaba7_5.conduct = .yes ∧ e.refutes check_0e1c11fbaba7_5.conduct = .no) ∧
    (review check_0e1c11fbaba7_5 e = absent check_0e1c11fbaba7_5.mode ↔ eligible check_0e1c11fbaba7_5 e ∧
      e.confirms check_0e1c11fbaba7_5.conduct = .no ∧ e.refutes check_0e1c11fbaba7_5.conduct = .yes) ∧
    (review check_0e1c11fbaba7_5 e = .conflict ↔ eligible check_0e1c11fbaba7_5 e ∧
      e.confirms check_0e1c11fbaba7_5.conduct = .yes ∧ e.refutes check_0e1c11fbaba7_5.conduct = .yes) :=
  outcomes check_0e1c11fbaba7_5 e
example : tests check_0e1c11fbaba7_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第二十一条（节选）　工会劳动法律监督员只有一名，或者未设立工会的用人单位，地方总工会、行业工会劳动法律监督委员会可以派员开展现场调查。
可选事项正反记录核对
-/
def check_65c6174df4a3_21 : Rule :=
  ⟨"工会劳动法律监督员只有一名，或者未设立工会的用人单位，地方总工会、行业工会劳动法律监督委员会", .choice, "派员开展现场调查"⟩
theorem rule_65c6174df4a3_21 (e : Evidence) :
    (review check_65c6174df4a3_21 e = present check_65c6174df4a3_21.mode ↔ eligible check_65c6174df4a3_21 e ∧
      e.confirms check_65c6174df4a3_21.conduct = .yes ∧ e.refutes check_65c6174df4a3_21.conduct = .no) ∧
    (review check_65c6174df4a3_21 e = absent check_65c6174df4a3_21.mode ↔ eligible check_65c6174df4a3_21 e ∧
      e.confirms check_65c6174df4a3_21.conduct = .no ∧ e.refutes check_65c6174df4a3_21.conduct = .yes) ∧
    (review check_65c6174df4a3_21 e = .conflict ↔ eligible check_65c6174df4a3_21 e ∧
      e.confirms check_65c6174df4a3_21.conduct = .yes ∧ e.refutes check_65c6174df4a3_21.conduct = .yes) :=
  outcomes check_65c6174df4a3_21 e
example : tests check_65c6174df4a3_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第十四条（节选）　文物保护单位、宗教活动场所应当在出入口等明显位置挂牌公示房屋使用安全责任人，并根据实际变化情况及时更新。
应为事项正反记录核对
-/
def check_acc8978a5a84_14 : Rule :=
  ⟨"文物保护单位、宗教活动场所", .duty, "在出入口等明显位置挂牌公示房屋使用安全责任人，并根据实际变化情况及时更新"⟩
theorem rule_acc8978a5a84_14 (e : Evidence) :
    (review check_acc8978a5a84_14 e = present check_acc8978a5a84_14.mode ↔ eligible check_acc8978a5a84_14 e ∧
      e.confirms check_acc8978a5a84_14.conduct = .yes ∧ e.refutes check_acc8978a5a84_14.conduct = .no) ∧
    (review check_acc8978a5a84_14 e = absent check_acc8978a5a84_14.mode ↔ eligible check_acc8978a5a84_14 e ∧
      e.confirms check_acc8978a5a84_14.conduct = .no ∧ e.refutes check_acc8978a5a84_14.conduct = .yes) ∧
    (review check_acc8978a5a84_14 e = .conflict ↔ eligible check_acc8978a5a84_14 e ∧
      e.confirms check_acc8978a5a84_14.conduct = .yes ∧ e.refutes check_acc8978a5a84_14.conduct = .yes) :=
  outcomes check_acc8978a5a84_14 e
example : tests check_acc8978a5a84_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省招收台湾学生若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287119122f2f
原文节选
第十条（节选）　经批准招收台湾学生的福建省高等学校，可以为台湾学生举办补习班、进修班、培训班和函授班等。
可选事项正反记录核对
-/
def check_51b8f05c8d4d_10 : Rule :=
  ⟨"经批准招收台湾学生的福建省高等学校，", .choice, "为台湾学生举办补习班、进修班、培训班和函授班等"⟩
theorem rule_51b8f05c8d4d_10 (e : Evidence) :
    (review check_51b8f05c8d4d_10 e = present check_51b8f05c8d4d_10.mode ↔ eligible check_51b8f05c8d4d_10 e ∧
      e.confirms check_51b8f05c8d4d_10.conduct = .yes ∧ e.refutes check_51b8f05c8d4d_10.conduct = .no) ∧
    (review check_51b8f05c8d4d_10 e = absent check_51b8f05c8d4d_10.mode ↔ eligible check_51b8f05c8d4d_10 e ∧
      e.confirms check_51b8f05c8d4d_10.conduct = .no ∧ e.refutes check_51b8f05c8d4d_10.conduct = .yes) ∧
    (review check_51b8f05c8d4d_10 e = .conflict ↔ eligible check_51b8f05c8d4d_10 e ∧
      e.confirms check_51b8f05c8d4d_10.conduct = .yes ∧ e.refutes check_51b8f05c8d4d_10.conduct = .yes) :=
  outcomes check_51b8f05c8d4d_10 e
example : tests check_51b8f05c8d4d_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省招收台湾学生若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287119122f2f
原文节选
第十二条（节选）　按国家规定招收台湾学生的学校，培养台湾学生所需的经费，各级人民政府可以比照所在学校的学生经费标准予以安排。
可选事项正反记录核对
-/
def check_51b8f05c8d4d_12 : Rule :=
  ⟨"按国家规定招收台湾学生的学校，培养台湾学生所需的经费，各级人民政府", .choice, "比照所在学校的学生经费标准予以安排"⟩
theorem rule_51b8f05c8d4d_12 (e : Evidence) :
    (review check_51b8f05c8d4d_12 e = present check_51b8f05c8d4d_12.mode ↔ eligible check_51b8f05c8d4d_12 e ∧
      e.confirms check_51b8f05c8d4d_12.conduct = .yes ∧ e.refutes check_51b8f05c8d4d_12.conduct = .no) ∧
    (review check_51b8f05c8d4d_12 e = absent check_51b8f05c8d4d_12.mode ↔ eligible check_51b8f05c8d4d_12 e ∧
      e.confirms check_51b8f05c8d4d_12.conduct = .no ∧ e.refutes check_51b8f05c8d4d_12.conduct = .yes) ∧
    (review check_51b8f05c8d4d_12 e = .conflict ↔ eligible check_51b8f05c8d4d_12 e ∧
      e.confirms check_51b8f05c8d4d_12.conduct = .yes ∧ e.refutes check_51b8f05c8d4d_12.conduct = .yes) :=
  outcomes check_51b8f05c8d4d_12 e
example : tests check_51b8f05c8d4d_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第五十一条（节选）　招标人和中标人就同一招标事项另行订立合同或者擅自变更中标合同，导致与经过备案的中标合同实质性内容不一致的，应当以备案的中标合同为结算有关价款的依据。
应为事项正反记录核对
-/
def check_e6718b0a6d5c_51 : Rule :=
  ⟨"招标人和中标人就同一招标事项另行订立合同或者擅自变更中标合同，导致与经过备案的中标合同实质性内容不一致的，", .duty, "以备案的中标合同为结算有关价款的依据"⟩
theorem rule_e6718b0a6d5c_51 (e : Evidence) :
    (review check_e6718b0a6d5c_51 e = present check_e6718b0a6d5c_51.mode ↔ eligible check_e6718b0a6d5c_51 e ∧
      e.confirms check_e6718b0a6d5c_51.conduct = .yes ∧ e.refutes check_e6718b0a6d5c_51.conduct = .no) ∧
    (review check_e6718b0a6d5c_51 e = absent check_e6718b0a6d5c_51.mode ↔ eligible check_e6718b0a6d5c_51 e ∧
      e.confirms check_e6718b0a6d5c_51.conduct = .no ∧ e.refutes check_e6718b0a6d5c_51.conduct = .yes) ∧
    (review check_e6718b0a6d5c_51 e = .conflict ↔ eligible check_e6718b0a6d5c_51 e ∧
      e.confirms check_e6718b0a6d5c_51.conduct = .yes ∧ e.refutes check_e6718b0a6d5c_51.conduct = .yes) :=
  outcomes check_e6718b0a6d5c_51 e
example : tests check_e6718b0a6d5c_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第五十二条（节选）　设有投标保证金的，招标人应当在发出中标通知书后的五日内，将投标保证金退还中标候选人以外的投标人，并在与中标人签订合同后的五日内，将投标保证金退还中标人以及其他中标候选人。
应为事项正反记录核对
-/
def check_e6718b0a6d5c_52 : Rule :=
  ⟨"设有投标保证金的，招标人", .duty, "在发出中标通知书后的五日内，将投标保证金退还中标候选人以外的投标人，并在与中标人签订合同后的五日内，将投标保证金退还中标人以及其他中标候选人"⟩
theorem rule_e6718b0a6d5c_52 (e : Evidence) :
    (review check_e6718b0a6d5c_52 e = present check_e6718b0a6d5c_52.mode ↔ eligible check_e6718b0a6d5c_52 e ∧
      e.confirms check_e6718b0a6d5c_52.conduct = .yes ∧ e.refutes check_e6718b0a6d5c_52.conduct = .no) ∧
    (review check_e6718b0a6d5c_52 e = absent check_e6718b0a6d5c_52.mode ↔ eligible check_e6718b0a6d5c_52 e ∧
      e.confirms check_e6718b0a6d5c_52.conduct = .no ∧ e.refutes check_e6718b0a6d5c_52.conduct = .yes) ∧
    (review check_e6718b0a6d5c_52 e = .conflict ↔ eligible check_e6718b0a6d5c_52 e ∧
      e.confirms check_e6718b0a6d5c_52.conduct = .yes ∧ e.refutes check_e6718b0a6d5c_52.conduct = .yes) :=
  outcomes check_e6718b0a6d5c_52 e
example : tests check_e6718b0a6d5c_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第三十四条（节选）　经营者应当在显著位置设置未成年人禁入、限入标志和相关行业主管部门举报电话。
应为事项正反记录核对
-/
def check_db4030f7699c_34 : Rule :=
  ⟨"经营者", .duty, "在显著位置设置未成年人禁入、限入标志和相关行业主管部门举报电话"⟩
theorem rule_db4030f7699c_34 (e : Evidence) :
    (review check_db4030f7699c_34 e = present check_db4030f7699c_34.mode ↔ eligible check_db4030f7699c_34 e ∧
      e.confirms check_db4030f7699c_34.conduct = .yes ∧ e.refutes check_db4030f7699c_34.conduct = .no) ∧
    (review check_db4030f7699c_34 e = absent check_db4030f7699c_34.mode ↔ eligible check_db4030f7699c_34 e ∧
      e.confirms check_db4030f7699c_34.conduct = .no ∧ e.refutes check_db4030f7699c_34.conduct = .yes) ∧
    (review check_db4030f7699c_34 e = .conflict ↔ eligible check_db4030f7699c_34 e ∧
      e.confirms check_db4030f7699c_34.conduct = .yes ∧ e.refutes check_db4030f7699c_34.conduct = .yes) :=
  outcomes check_db4030f7699c_34 e
example : tests check_db4030f7699c_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第三十六条（节选）　烟、酒和彩票经营者应当在显著位置设置不向未成年人销售烟、酒或者彩票的标志。
应为事项正反记录核对
-/
def check_db4030f7699c_36 : Rule :=
  ⟨"烟、酒和彩票经营者", .duty, "在显著位置设置不向未成年人销售烟、酒或者彩票的标志"⟩
theorem rule_db4030f7699c_36 (e : Evidence) :
    (review check_db4030f7699c_36 e = present check_db4030f7699c_36.mode ↔ eligible check_db4030f7699c_36 e ∧
      e.confirms check_db4030f7699c_36.conduct = .yes ∧ e.refutes check_db4030f7699c_36.conduct = .no) ∧
    (review check_db4030f7699c_36 e = absent check_db4030f7699c_36.mode ↔ eligible check_db4030f7699c_36 e ∧
      e.confirms check_db4030f7699c_36.conduct = .no ∧ e.refutes check_db4030f7699c_36.conduct = .yes) ∧
    (review check_db4030f7699c_36 e = .conflict ↔ eligible check_db4030f7699c_36 e ∧
      e.confirms check_db4030f7699c_36.conduct = .yes ∧ e.refutes check_db4030f7699c_36.conduct = .yes) :=
  outcomes check_db4030f7699c_36 e
example : tests check_db4030f7699c_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第十二条（节选）　政务服务管理机构应当对入驻单位的线上线下政务服务等情况进行日常监督管理和年度综合考评。
应为事项正反记录核对
-/
def check_711703063382_12 : Rule :=
  ⟨"政务服务管理机构", .duty, "对入驻单位的线上线下政务服务等情况进行日常监督管理和年度综合考评"⟩
theorem rule_711703063382_12 (e : Evidence) :
    (review check_711703063382_12 e = present check_711703063382_12.mode ↔ eligible check_711703063382_12 e ∧
      e.confirms check_711703063382_12.conduct = .yes ∧ e.refutes check_711703063382_12.conduct = .no) ∧
    (review check_711703063382_12 e = absent check_711703063382_12.mode ↔ eligible check_711703063382_12 e ∧
      e.confirms check_711703063382_12.conduct = .no ∧ e.refutes check_711703063382_12.conduct = .yes) ∧
    (review check_711703063382_12 e = .conflict ↔ eligible check_711703063382_12 e ∧
      e.confirms check_711703063382_12.conduct = .yes ∧ e.refutes check_711703063382_12.conduct = .yes) :=
  outcomes check_711703063382_12 e
example : tests check_711703063382_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第四条（节选）　县级以上地方人民政府林业主管部门应当明确专门的林权管理机构，承办林权登记具体工作。
应为事项正反记录核对
-/
def check_b1c0ba6a5e92_4 : Rule :=
  ⟨"县级以上地方人民政府林业主管部门", .duty, "明确专门的林权管理机构，承办林权登记具体工作"⟩
theorem rule_b1c0ba6a5e92_4 (e : Evidence) :
    (review check_b1c0ba6a5e92_4 e = present check_b1c0ba6a5e92_4.mode ↔ eligible check_b1c0ba6a5e92_4 e ∧
      e.confirms check_b1c0ba6a5e92_4.conduct = .yes ∧ e.refutes check_b1c0ba6a5e92_4.conduct = .no) ∧
    (review check_b1c0ba6a5e92_4 e = absent check_b1c0ba6a5e92_4.mode ↔ eligible check_b1c0ba6a5e92_4 e ∧
      e.confirms check_b1c0ba6a5e92_4.conduct = .no ∧ e.refutes check_b1c0ba6a5e92_4.conduct = .yes) ∧
    (review check_b1c0ba6a5e92_4 e = .conflict ↔ eligible check_b1c0ba6a5e92_4 e ∧
      e.confirms check_b1c0ba6a5e92_4.conduct = .yes ∧ e.refutes check_b1c0ba6a5e92_4.conduct = .yes) :=
  outcomes check_b1c0ba6a5e92_4 e
example : tests check_b1c0ba6a5e92_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第三条（节选）　武夷山国家公园的保护、建设和管理应当践行绿水青山就是金山银山的理念，坚持生态保护第一、国家代表性、全民公益性，坚持政府主导、社会参与、全民共享，注重文化和自然遗产共同保护，实现生态保护、绿色发展、民生改善相统一。
应为事项正反记录核对
-/
def check_3111ea86d4ef_3 : Rule :=
  ⟨"武夷山国家公园的保护、建设和管理", .duty, "践行绿水青山就是金山银山的理念，坚持生态保护第一、国家代表性、全民公益性，坚持政府主导、社会参与、全民共享，注重文化和自然遗产共同保护，实现生态保护、绿色发展、民生改善相统一"⟩
theorem rule_3111ea86d4ef_3 (e : Evidence) :
    (review check_3111ea86d4ef_3 e = present check_3111ea86d4ef_3.mode ↔ eligible check_3111ea86d4ef_3 e ∧
      e.confirms check_3111ea86d4ef_3.conduct = .yes ∧ e.refutes check_3111ea86d4ef_3.conduct = .no) ∧
    (review check_3111ea86d4ef_3 e = absent check_3111ea86d4ef_3.mode ↔ eligible check_3111ea86d4ef_3 e ∧
      e.confirms check_3111ea86d4ef_3.conduct = .no ∧ e.refutes check_3111ea86d4ef_3.conduct = .yes) ∧
    (review check_3111ea86d4ef_3 e = .conflict ↔ eligible check_3111ea86d4ef_3 e ∧
      e.confirms check_3111ea86d4ef_3.conduct = .yes ∧ e.refutes check_3111ea86d4ef_3.conduct = .yes) :=
  outcomes check_3111ea86d4ef_3 e
example : tests check_3111ea86d4ef_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第四十条（节选）　地方各级人民政府及其有关部门应当按照鼓励创新的原则，对新技术、新产业、新业态、新模式的民营经济组织，实施包容审慎的监管政策，分类制定监管规则和标准，引导其健康规范发展。
应为事项正反记录核对
-/
def check_7598e0f34fdd_40 : Rule :=
  ⟨"地方各级人民政府及其有关部门", .duty, "按照鼓励创新的原则，对新技术、新产业、新业态、新模式的民营经济组织，实施包容审慎的监管政策，分类制定监管规则和标准，引导其健康规范发展"⟩
theorem rule_7598e0f34fdd_40 (e : Evidence) :
    (review check_7598e0f34fdd_40 e = present check_7598e0f34fdd_40.mode ↔ eligible check_7598e0f34fdd_40 e ∧
      e.confirms check_7598e0f34fdd_40.conduct = .yes ∧ e.refutes check_7598e0f34fdd_40.conduct = .no) ∧
    (review check_7598e0f34fdd_40 e = absent check_7598e0f34fdd_40.mode ↔ eligible check_7598e0f34fdd_40 e ∧
      e.confirms check_7598e0f34fdd_40.conduct = .no ∧ e.refutes check_7598e0f34fdd_40.conduct = .yes) ∧
    (review check_7598e0f34fdd_40 e = .conflict ↔ eligible check_7598e0f34fdd_40 e ∧
      e.confirms check_7598e0f34fdd_40.conduct = .yes ∧ e.refutes check_7598e0f34fdd_40.conduct = .yes) :=
  outcomes check_7598e0f34fdd_40 e
example : tests check_7598e0f34fdd_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第十六条（节选）　水环境质量不达标的水功能区，省、设区的市人民政府生态环境主管部门及其派出机构应当实施更加严格的水污染物排放总量削减措施，限期实现水环境质量达标。
应为事项正反记录核对
-/
def check_2cd644869775_16 : Rule :=
  ⟨"水环境质量不达标的水功能区，省、设区的市人民政府生态环境主管部门及其派出机构", .duty, "实施更加严格的水污染物排放总量削减措施，限期实现水环境质量达标"⟩
theorem rule_2cd644869775_16 (e : Evidence) :
    (review check_2cd644869775_16 e = present check_2cd644869775_16.mode ↔ eligible check_2cd644869775_16 e ∧
      e.confirms check_2cd644869775_16.conduct = .yes ∧ e.refutes check_2cd644869775_16.conduct = .no) ∧
    (review check_2cd644869775_16 e = absent check_2cd644869775_16.mode ↔ eligible check_2cd644869775_16 e ∧
      e.confirms check_2cd644869775_16.conduct = .no ∧ e.refutes check_2cd644869775_16.conduct = .yes) ∧
    (review check_2cd644869775_16 e = .conflict ↔ eligible check_2cd644869775_16 e ∧
      e.confirms check_2cd644869775_16.conduct = .yes ∧ e.refutes check_2cd644869775_16.conduct = .yes) :=
  outcomes check_2cd644869775_16 e
example : tests check_2cd644869775_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第十六条（节选）　涉及填海的，应当会同国土资源、城乡规划主管部门编制。
应为事项正反记录核对
-/
def check_5d90097a694d_16 : Rule :=
  ⟨"涉及填海的，", .duty, "会同国土资源、城乡规划主管部门编制"⟩
theorem rule_5d90097a694d_16 (e : Evidence) :
    (review check_5d90097a694d_16 e = present check_5d90097a694d_16.mode ↔ eligible check_5d90097a694d_16 e ∧
      e.confirms check_5d90097a694d_16.conduct = .yes ∧ e.refutes check_5d90097a694d_16.conduct = .no) ∧
    (review check_5d90097a694d_16 e = absent check_5d90097a694d_16.mode ↔ eligible check_5d90097a694d_16 e ∧
      e.confirms check_5d90097a694d_16.conduct = .no ∧ e.refutes check_5d90097a694d_16.conduct = .yes) ∧
    (review check_5d90097a694d_16 e = .conflict ↔ eligible check_5d90097a694d_16 e ∧
      e.confirms check_5d90097a694d_16.conduct = .yes ∧ e.refutes check_5d90097a694d_16.conduct = .yes) :=
  outcomes check_5d90097a694d_16 e
example : tests check_5d90097a694d_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第二十条（节选）　从事海域使用论证或者海域评估活动的机构，应当按照国家有关技术规范和标准要求进行论证或者评估。
应为事项正反记录核对
-/
def check_5d90097a694d_20 : Rule :=
  ⟨"从事海域使用论证或者海域评估活动的机构，", .duty, "按照国家有关技术规范和标准要求进行论证或者评估"⟩
theorem rule_5d90097a694d_20 (e : Evidence) :
    (review check_5d90097a694d_20 e = present check_5d90097a694d_20.mode ↔ eligible check_5d90097a694d_20 e ∧
      e.confirms check_5d90097a694d_20.conduct = .yes ∧ e.refutes check_5d90097a694d_20.conduct = .no) ∧
    (review check_5d90097a694d_20 e = absent check_5d90097a694d_20.mode ↔ eligible check_5d90097a694d_20 e ∧
      e.confirms check_5d90097a694d_20.conduct = .no ∧ e.refutes check_5d90097a694d_20.conduct = .yes) ∧
    (review check_5d90097a694d_20 e = .conflict ↔ eligible check_5d90097a694d_20 e ∧
      e.confirms check_5d90097a694d_20.conduct = .yes ∧ e.refutes check_5d90097a694d_20.conduct = .yes) :=
  outcomes check_5d90097a694d_20 e
example : tests check_5d90097a694d_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第九条（节选）　编制海岸带保护与利用规划应当根据生态环境和资源承载力，结合各设区的市实际情况，将海岸带划分为严格保护区域、限制开发区域和优化利用区域，实行分类保护利用。
应为事项正反记录核对
-/
def check_f2574a4b8563_9 : Rule :=
  ⟨"编制海岸带保护与利用规划", .duty, "根据生态环境和资源承载力，结合各设区的市实际情况，将海岸带划分为严格保护区域、限制开发区域和优化利用区域，实行分类保护利用"⟩
theorem rule_f2574a4b8563_9 (e : Evidence) :
    (review check_f2574a4b8563_9 e = present check_f2574a4b8563_9.mode ↔ eligible check_f2574a4b8563_9 e ∧
      e.confirms check_f2574a4b8563_9.conduct = .yes ∧ e.refutes check_f2574a4b8563_9.conduct = .no) ∧
    (review check_f2574a4b8563_9 e = absent check_f2574a4b8563_9.mode ↔ eligible check_f2574a4b8563_9 e ∧
      e.confirms check_f2574a4b8563_9.conduct = .no ∧ e.refutes check_f2574a4b8563_9.conduct = .yes) ∧
    (review check_f2574a4b8563_9 e = .conflict ↔ eligible check_f2574a4b8563_9 e ∧
      e.confirms check_f2574a4b8563_9.conduct = .yes ∧ e.refutes check_f2574a4b8563_9.conduct = .yes) :=
  outcomes check_f2574a4b8563_9 e
example : tests check_f2574a4b8563_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第二十八条（节选）　提供码头装卸作业或者为船舶提供泊位服务的港口经营人，应当按照港口行政管理部门指定的靠泊泊位，优先安排上述船舶靠泊作业。
应为事项正反记录核对
-/
def check_5ab1fd097ab2_28 : Rule :=
  ⟨"提供码头装卸作业或者为船舶提供泊位服务的港口经营人，", .duty, "按照港口行政管理部门指定的靠泊泊位，优先安排上述船舶靠泊作业"⟩
theorem rule_5ab1fd097ab2_28 (e : Evidence) :
    (review check_5ab1fd097ab2_28 e = present check_5ab1fd097ab2_28.mode ↔ eligible check_5ab1fd097ab2_28 e ∧
      e.confirms check_5ab1fd097ab2_28.conduct = .yes ∧ e.refutes check_5ab1fd097ab2_28.conduct = .no) ∧
    (review check_5ab1fd097ab2_28 e = absent check_5ab1fd097ab2_28.mode ↔ eligible check_5ab1fd097ab2_28 e ∧
      e.confirms check_5ab1fd097ab2_28.conduct = .no ∧ e.refutes check_5ab1fd097ab2_28.conduct = .yes) ∧
    (review check_5ab1fd097ab2_28 e = .conflict ↔ eligible check_5ab1fd097ab2_28 e ∧
      e.confirms check_5ab1fd097ab2_28.conduct = .yes ∧ e.refutes check_5ab1fd097ab2_28.conduct = .yes) :=
  outcomes check_5ab1fd097ab2_28 e
example : tests check_5ab1fd097ab2_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第二十一条（节选）　社会信用综合管理部门和行业领域信用管理部门应当依托省、设区的市公共数据汇聚共享平台，建立公共信用信息互联互通和共享机制，依法开展部门间公共信用信息共享应用。
应为事项正反记录核对
-/
def check_57dff31da651_21 : Rule :=
  ⟨"社会信用综合管理部门和行业领域信用管理部门", .duty, "依托省、设区的市公共数据汇聚共享平台，建立公共信用信息互联互通和共享机制，依法开展部门间公共信用信息共享应用"⟩
theorem rule_57dff31da651_21 (e : Evidence) :
    (review check_57dff31da651_21 e = present check_57dff31da651_21.mode ↔ eligible check_57dff31da651_21 e ∧
      e.confirms check_57dff31da651_21.conduct = .yes ∧ e.refutes check_57dff31da651_21.conduct = .no) ∧
    (review check_57dff31da651_21 e = absent check_57dff31da651_21.mode ↔ eligible check_57dff31da651_21 e ∧
      e.confirms check_57dff31da651_21.conduct = .no ∧ e.refutes check_57dff31da651_21.conduct = .yes) ∧
    (review check_57dff31da651_21 e = .conflict ↔ eligible check_57dff31da651_21 e ∧
      e.confirms check_57dff31da651_21.conduct = .yes ∧ e.refutes check_57dff31da651_21.conduct = .yes) :=
  outcomes check_57dff31da651_21 e
example : tests check_57dff31da651_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853b3a21349
原文节选
第六条（节选）　私营企业工会应当依法积极开展活动，参与协调本企业劳动关系，维护职工的合法权益，支持企业搞好生产经营。
应为事项正反记录核对
-/
def check_1c002fee1a01_6 : Rule :=
  ⟨"私营企业工会", .duty, "依法积极开展活动，参与协调本企业劳动关系，维护职工的合法权益，支持企业搞好生产经营"⟩
theorem rule_1c002fee1a01_6 (e : Evidence) :
    (review check_1c002fee1a01_6 e = present check_1c002fee1a01_6.mode ↔ eligible check_1c002fee1a01_6 e ∧
      e.confirms check_1c002fee1a01_6.conduct = .yes ∧ e.refutes check_1c002fee1a01_6.conduct = .no) ∧
    (review check_1c002fee1a01_6 e = absent check_1c002fee1a01_6.mode ↔ eligible check_1c002fee1a01_6 e ∧
      e.confirms check_1c002fee1a01_6.conduct = .no ∧ e.refutes check_1c002fee1a01_6.conduct = .yes) ∧
    (review check_1c002fee1a01_6 e = .conflict ↔ eligible check_1c002fee1a01_6 e ∧
      e.confirms check_1c002fee1a01_6.conduct = .yes ∧ e.refutes check_1c002fee1a01_6.conduct = .yes) :=
  outcomes check_1c002fee1a01_6 e
example : tests check_1c002fee1a01_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第四条（节选）　各级地方人民政府应当把科普放在与科技创新同等重要的位置，加强科普工作总体布局、统筹部署，推动科普与科技创新紧密协同，充分发挥科普在一体推进教育科技人才事业发展中的作用。
应为事项正反记录核对
-/
def check_d253e906b541_4 : Rule :=
  ⟨"各级地方人民政府", .duty, "把科普放在与科技创新同等重要的位置，加强科普工作总体布局、统筹部署，推动科普与科技创新紧密协同，充分发挥科普在一体推进教育科技人才事业发展中的作用"⟩
theorem rule_d253e906b541_4 (e : Evidence) :
    (review check_d253e906b541_4 e = present check_d253e906b541_4.mode ↔ eligible check_d253e906b541_4 e ∧
      e.confirms check_d253e906b541_4.conduct = .yes ∧ e.refutes check_d253e906b541_4.conduct = .no) ∧
    (review check_d253e906b541_4 e = absent check_d253e906b541_4.mode ↔ eligible check_d253e906b541_4 e ∧
      e.confirms check_d253e906b541_4.conduct = .no ∧ e.refutes check_d253e906b541_4.conduct = .yes) ∧
    (review check_d253e906b541_4 e = .conflict ↔ eligible check_d253e906b541_4 e ∧
      e.confirms check_d253e906b541_4.conduct = .yes ∧ e.refutes check_d253e906b541_4.conduct = .yes) :=
  outcomes check_d253e906b541_4 e
example : tests check_d253e906b541_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第二十一条（节选）　科普场所应当发挥展示和教育的功能，面向社会开展科普活动。
应为事项正反记录核对
-/
def check_d253e906b541_21 : Rule :=
  ⟨"科普场所", .duty, "发挥展示和教育的功能，面向社会开展科普活动"⟩
theorem rule_d253e906b541_21 (e : Evidence) :
    (review check_d253e906b541_21 e = present check_d253e906b541_21.mode ↔ eligible check_d253e906b541_21 e ∧
      e.confirms check_d253e906b541_21.conduct = .yes ∧ e.refutes check_d253e906b541_21.conduct = .no) ∧
    (review check_d253e906b541_21 e = absent check_d253e906b541_21.mode ↔ eligible check_d253e906b541_21 e ∧
      e.confirms check_d253e906b541_21.conduct = .no ∧ e.refutes check_d253e906b541_21.conduct = .yes) ∧
    (review check_d253e906b541_21 e = .conflict ↔ eligible check_d253e906b541_21 e ∧
      e.confirms check_d253e906b541_21.conduct = .yes ∧ e.refutes check_d253e906b541_21.conduct = .yes) :=
  outcomes check_d253e906b541_21 e
example : tests check_d253e906b541_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第三十一条（节选）　对有突出贡献的专业技术人员可以破格申报评审相应的专业技术职务任职资格。
可选事项正反记录核对
-/
def check_4463078aba46_31 : Rule :=
  ⟨"对有突出贡献的专业技术人员", .choice, "破格申报评审相应的专业技术职务任职资格"⟩
theorem rule_4463078aba46_31 (e : Evidence) :
    (review check_4463078aba46_31 e = present check_4463078aba46_31.mode ↔ eligible check_4463078aba46_31 e ∧
      e.confirms check_4463078aba46_31.conduct = .yes ∧ e.refutes check_4463078aba46_31.conduct = .no) ∧
    (review check_4463078aba46_31 e = absent check_4463078aba46_31.mode ↔ eligible check_4463078aba46_31 e ∧
      e.confirms check_4463078aba46_31.conduct = .no ∧ e.refutes check_4463078aba46_31.conduct = .yes) ∧
    (review check_4463078aba46_31 e = .conflict ↔ eligible check_4463078aba46_31 e ∧
      e.confirms check_4463078aba46_31.conduct = .yes ∧ e.refutes check_4463078aba46_31.conduct = .yes) :=
  outcomes check_4463078aba46_31 e
example : tests check_4463078aba46_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第二十九条（节选）　受移送的机关应当依法及时作出决定，并将结果书面通知县级以上地方人民政府统计机构。
应为事项正反记录核对
-/
def check_94ec5413429e_29 : Rule :=
  ⟨"受移送的机关", .duty, "依法及时作出决定，并将结果书面通知县级以上地方人民政府统计机构"⟩
theorem rule_94ec5413429e_29 (e : Evidence) :
    (review check_94ec5413429e_29 e = present check_94ec5413429e_29.mode ↔ eligible check_94ec5413429e_29 e ∧
      e.confirms check_94ec5413429e_29.conduct = .yes ∧ e.refutes check_94ec5413429e_29.conduct = .no) ∧
    (review check_94ec5413429e_29 e = absent check_94ec5413429e_29.mode ↔ eligible check_94ec5413429e_29 e ∧
      e.confirms check_94ec5413429e_29.conduct = .no ∧ e.refutes check_94ec5413429e_29.conduct = .yes) ∧
    (review check_94ec5413429e_29 e = .conflict ↔ eligible check_94ec5413429e_29 e ∧
      e.confirms check_94ec5413429e_29.conduct = .yes ∧ e.refutes check_94ec5413429e_29.conduct = .yes) :=
  outcomes check_94ec5413429e_29 e
example : tests check_94ec5413429e_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第十条（节选）　新建民用建筑项目可行性研究报告或者项目申请报告应当载明绿色建筑等级要求，明确工程选用的绿色建筑技术、节能减排等内容。
应为事项正反记录核对
-/
def check_86fe564a3c5e_10 : Rule :=
  ⟨"新建民用建筑项目可行性研究报告或者项目申请报告", .duty, "载明绿色建筑等级要求，明确工程选用的绿色建筑技术、节能减排等内容"⟩
theorem rule_86fe564a3c5e_10 (e : Evidence) :
    (review check_86fe564a3c5e_10 e = present check_86fe564a3c5e_10.mode ↔ eligible check_86fe564a3c5e_10 e ∧
      e.confirms check_86fe564a3c5e_10.conduct = .yes ∧ e.refutes check_86fe564a3c5e_10.conduct = .no) ∧
    (review check_86fe564a3c5e_10 e = absent check_86fe564a3c5e_10.mode ↔ eligible check_86fe564a3c5e_10 e ∧
      e.confirms check_86fe564a3c5e_10.conduct = .no ∧ e.refutes check_86fe564a3c5e_10.conduct = .yes) ∧
    (review check_86fe564a3c5e_10 e = .conflict ↔ eligible check_86fe564a3c5e_10 e ∧
      e.confirms check_86fe564a3c5e_10.conduct = .yes ∧ e.refutes check_86fe564a3c5e_10.conduct = .yes) :=
  outcomes check_86fe564a3c5e_10 e
example : tests check_86fe564a3c5e_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第十条（节选）　承担航道建设项目的工程咨询单位、勘察设计单位、施工单位和工程监理单位，应当持有相应的资质证书。
应为事项正反记录核对
-/
def check_8279be21f511_10 : Rule :=
  ⟨"承担航道建设项目的工程咨询单位、勘察设计单位、施工单位和工程监理单位，", .duty, "持有相应的资质证书"⟩
theorem rule_8279be21f511_10 (e : Evidence) :
    (review check_8279be21f511_10 e = present check_8279be21f511_10.mode ↔ eligible check_8279be21f511_10 e ∧
      e.confirms check_8279be21f511_10.conduct = .yes ∧ e.refutes check_8279be21f511_10.conduct = .no) ∧
    (review check_8279be21f511_10 e = absent check_8279be21f511_10.mode ↔ eligible check_8279be21f511_10 e ∧
      e.confirms check_8279be21f511_10.conduct = .no ∧ e.refutes check_8279be21f511_10.conduct = .yes) ∧
    (review check_8279be21f511_10 e = .conflict ↔ eligible check_8279be21f511_10 e ∧
      e.confirms check_8279be21f511_10.conduct = .yes ∧ e.refutes check_8279be21f511_10.conduct = .yes) :=
  outcomes check_8279be21f511_10 e
example : tests check_8279be21f511_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第三十条（节选）　航道是社会公益性基础设施，县级以上地方人民政府应当筹集资金用于航道建设、养护和管理。
应为事项正反记录核对
-/
def check_8279be21f511_30 : Rule :=
  ⟨"航道是社会公益性基础设施，县级以上地方人民政府", .duty, "筹集资金用于航道建设、养护和管理"⟩
theorem rule_8279be21f511_30 (e : Evidence) :
    (review check_8279be21f511_30 e = present check_8279be21f511_30.mode ↔ eligible check_8279be21f511_30 e ∧
      e.confirms check_8279be21f511_30.conduct = .yes ∧ e.refutes check_8279be21f511_30.conduct = .no) ∧
    (review check_8279be21f511_30 e = absent check_8279be21f511_30.mode ↔ eligible check_8279be21f511_30 e ∧
      e.confirms check_8279be21f511_30.conduct = .no ∧ e.refutes check_8279be21f511_30.conduct = .yes) ∧
    (review check_8279be21f511_30 e = .conflict ↔ eligible check_8279be21f511_30 e ∧
      e.confirms check_8279be21f511_30.conduct = .yes ∧ e.refutes check_8279be21f511_30.conduct = .yes) :=
  outcomes check_8279be21f511_30 e
example : tests check_8279be21f511_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第十四条（节选）　行政事业性收费项目设立所依据的规定被废止或者修改而取消收费项目的，原收费项目、标准同时废止，收费单位应当自收费项目废止之日起停止收费。
应为事项正反记录核对
-/
def check_f3d71c1a3787_14 : Rule :=
  ⟨"行政事业性收费项目设立所依据的规定被废止或者修改而取消收费项目的，原收费项目、标准同时废止，收费单位", .duty, "自收费项目废止之日起停止收费"⟩
theorem rule_f3d71c1a3787_14 (e : Evidence) :
    (review check_f3d71c1a3787_14 e = present check_f3d71c1a3787_14.mode ↔ eligible check_f3d71c1a3787_14 e ∧
      e.confirms check_f3d71c1a3787_14.conduct = .yes ∧ e.refutes check_f3d71c1a3787_14.conduct = .no) ∧
    (review check_f3d71c1a3787_14 e = absent check_f3d71c1a3787_14.mode ↔ eligible check_f3d71c1a3787_14 e ∧
      e.confirms check_f3d71c1a3787_14.conduct = .no ∧ e.refutes check_f3d71c1a3787_14.conduct = .yes) ∧
    (review check_f3d71c1a3787_14 e = .conflict ↔ eligible check_f3d71c1a3787_14 e ∧
      e.confirms check_f3d71c1a3787_14.conduct = .yes ∧ e.refutes check_f3d71c1a3787_14.conduct = .yes) :=
  outcomes check_f3d71c1a3787_14 e
example : tests check_f3d71c1a3787_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第三十一条（节选）　特殊情况下，省人民政府防汛指挥机构可以宣布提前或者延长汛期。
可选事项正反记录核对
-/
def check_f0948cd3f72e_31 : Rule :=
  ⟨"特殊情况下，省人民政府防汛指挥机构", .choice, "宣布提前或者延长汛期"⟩
theorem rule_f0948cd3f72e_31 (e : Evidence) :
    (review check_f0948cd3f72e_31 e = present check_f0948cd3f72e_31.mode ↔ eligible check_f0948cd3f72e_31 e ∧
      e.confirms check_f0948cd3f72e_31.conduct = .yes ∧ e.refutes check_f0948cd3f72e_31.conduct = .no) ∧
    (review check_f0948cd3f72e_31 e = absent check_f0948cd3f72e_31.mode ↔ eligible check_f0948cd3f72e_31 e ∧
      e.confirms check_f0948cd3f72e_31.conduct = .no ∧ e.refutes check_f0948cd3f72e_31.conduct = .yes) ∧
    (review check_f0948cd3f72e_31 e = .conflict ↔ eligible check_f0948cd3f72e_31 e ∧
      e.confirms check_f0948cd3f72e_31.conduct = .yes ∧ e.refutes check_f0948cd3f72e_31.conduct = .yes) :=
  outcomes check_f0948cd3f72e_31 e
example : tests check_f0948cd3f72e_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第十八条（节选）　国家机关不得被认定为保护单位。
禁止事项正反记录核对
-/
def check_a7b32e078eb1_18 : Rule :=
  ⟨"国家机关", .ban, "被认定为保护单位"⟩
theorem rule_a7b32e078eb1_18 (e : Evidence) :
    (review check_a7b32e078eb1_18 e = present check_a7b32e078eb1_18.mode ↔ eligible check_a7b32e078eb1_18 e ∧
      e.confirms check_a7b32e078eb1_18.conduct = .yes ∧ e.refutes check_a7b32e078eb1_18.conduct = .no) ∧
    (review check_a7b32e078eb1_18 e = absent check_a7b32e078eb1_18.mode ↔ eligible check_a7b32e078eb1_18 e ∧
      e.confirms check_a7b32e078eb1_18.conduct = .no ∧ e.refutes check_a7b32e078eb1_18.conduct = .yes) ∧
    (review check_a7b32e078eb1_18 e = .conflict ↔ eligible check_a7b32e078eb1_18 e ∧
      e.confirms check_a7b32e078eb1_18.conduct = .yes ∧ e.refutes check_a7b32e078eb1_18.conduct = .yes) :=
  outcomes check_a7b32e078eb1_18 e
example : tests check_a7b32e078eb1_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第二十一条（节选）　对无经济收入来源、生活确有困难的代表性传承人，所在地人民政府应当予以帮助。
应为事项正反记录核对
-/
def check_a7b32e078eb1_21 : Rule :=
  ⟨"对无经济收入来源、生活确有困难的代表性传承人，所在地人民政府", .duty, "予以帮助"⟩
theorem rule_a7b32e078eb1_21 (e : Evidence) :
    (review check_a7b32e078eb1_21 e = present check_a7b32e078eb1_21.mode ↔ eligible check_a7b32e078eb1_21 e ∧
      e.confirms check_a7b32e078eb1_21.conduct = .yes ∧ e.refutes check_a7b32e078eb1_21.conduct = .no) ∧
    (review check_a7b32e078eb1_21 e = absent check_a7b32e078eb1_21.mode ↔ eligible check_a7b32e078eb1_21 e ∧
      e.confirms check_a7b32e078eb1_21.conduct = .no ∧ e.refutes check_a7b32e078eb1_21.conduct = .yes) ∧
    (review check_a7b32e078eb1_21 e = .conflict ↔ eligible check_a7b32e078eb1_21 e ∧
      e.confirms check_a7b32e078eb1_21.conduct = .yes ∧ e.refutes check_a7b32e078eb1_21.conduct = .yes) :=
  outcomes check_a7b32e078eb1_21 e
example : tests check_a7b32e078eb1_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第三十一条（节选）　专项资金应当加强管理，专款专用。
应为事项正反记录核对
-/
def check_a7b32e078eb1_31 : Rule :=
  ⟨"专项资金", .duty, "加强管理，专款专用"⟩
theorem rule_a7b32e078eb1_31 (e : Evidence) :
    (review check_a7b32e078eb1_31 e = present check_a7b32e078eb1_31.mode ↔ eligible check_a7b32e078eb1_31 e ∧
      e.confirms check_a7b32e078eb1_31.conduct = .yes ∧ e.refutes check_a7b32e078eb1_31.conduct = .no) ∧
    (review check_a7b32e078eb1_31 e = absent check_a7b32e078eb1_31.mode ↔ eligible check_a7b32e078eb1_31 e ∧
      e.confirms check_a7b32e078eb1_31.conduct = .no ∧ e.refutes check_a7b32e078eb1_31.conduct = .yes) ∧
    (review check_a7b32e078eb1_31 e = .conflict ↔ eligible check_a7b32e078eb1_31 e ∧
      e.confirms check_a7b32e078eb1_31.conduct = .yes ∧ e.refutes check_a7b32e078eb1_31.conduct = .yes) :=
  outcomes check_a7b32e078eb1_31 e
example : tests check_a7b32e078eb1_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第二十三条（节选）　县级以上地方人民政府及其部门、各预算单位应当严格按照本级人民代表大会批准的预算执行，自觉接受本级人大常委会对其预算执行情况的监督。
应为事项正反记录核对
-/
def check_d4eef2272051_23 : Rule :=
  ⟨"县级以上地方人民政府及其部门、各预算单位", .duty, "严格按照本级人民代表大会批准的预算执行，自觉接受本级人大常委会对其预算执行情况的监督"⟩
theorem rule_d4eef2272051_23 (e : Evidence) :
    (review check_d4eef2272051_23 e = present check_d4eef2272051_23.mode ↔ eligible check_d4eef2272051_23 e ∧
      e.confirms check_d4eef2272051_23.conduct = .yes ∧ e.refutes check_d4eef2272051_23.conduct = .no) ∧
    (review check_d4eef2272051_23 e = absent check_d4eef2272051_23.mode ↔ eligible check_d4eef2272051_23 e ∧
      e.confirms check_d4eef2272051_23.conduct = .no ∧ e.refutes check_d4eef2272051_23.conduct = .yes) ∧
    (review check_d4eef2272051_23 e = .conflict ↔ eligible check_d4eef2272051_23 e ∧
      e.confirms check_d4eef2272051_23.conduct = .yes ∧ e.refutes check_d4eef2272051_23.conduct = .yes) :=
  outcomes check_d4eef2272051_23 e
example : tests check_d4eef2272051_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第三十九条（节选）　县级以上人大及其常委会应当围绕政府预算草案、预算调整方案、决算草案的审查批准和预算执行监督，规范工作程序，完善工作机制，综合运用监督方式方法，加强对地方政府债务的审查监督。
应为事项正反记录核对
-/
def check_d4eef2272051_39 : Rule :=
  ⟨"县级以上人大及其常委会", .duty, "围绕政府预算草案、预算调整方案、决算草案的审查批准和预算执行监督，规范工作程序，完善工作机制，综合运用监督方式方法，加强对地方政府债务的审查监督"⟩
theorem rule_d4eef2272051_39 (e : Evidence) :
    (review check_d4eef2272051_39 e = present check_d4eef2272051_39.mode ↔ eligible check_d4eef2272051_39 e ∧
      e.confirms check_d4eef2272051_39.conduct = .yes ∧ e.refutes check_d4eef2272051_39.conduct = .no) ∧
    (review check_d4eef2272051_39 e = absent check_d4eef2272051_39.mode ↔ eligible check_d4eef2272051_39 e ∧
      e.confirms check_d4eef2272051_39.conduct = .no ∧ e.refutes check_d4eef2272051_39.conduct = .yes) ∧
    (review check_d4eef2272051_39 e = .conflict ↔ eligible check_d4eef2272051_39 e ∧
      e.confirms check_d4eef2272051_39.conduct = .yes ∧ e.refutes check_d4eef2272051_39.conduct = .yes) :=
  outcomes check_d4eef2272051_39 e
example : tests check_d4eef2272051_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第四十九条（节选）　网络交易的食品有保鲜、保温、冷藏或者冷冻等特殊贮存条件要求的，入网食品经营者应当采取能够保证食品安全的贮存、运输措施，或者委托具备相应贮存、运输能力的企业贮存、配送。
应为事项正反记录核对
-/
def check_13c31f72871c_49 : Rule :=
  ⟨"网络交易的食品有保鲜、保温、冷藏或者冷冻等特殊贮存条件要求的，入网食品经营者", .duty, "采取能够保证食品安全的贮存、运输措施，或者委托具备相应贮存、运输能力的企业贮存、配送"⟩
theorem rule_13c31f72871c_49 (e : Evidence) :
    (review check_13c31f72871c_49 e = present check_13c31f72871c_49.mode ↔ eligible check_13c31f72871c_49 e ∧
      e.confirms check_13c31f72871c_49.conduct = .yes ∧ e.refutes check_13c31f72871c_49.conduct = .no) ∧
    (review check_13c31f72871c_49 e = absent check_13c31f72871c_49.mode ↔ eligible check_13c31f72871c_49 e ∧
      e.confirms check_13c31f72871c_49.conduct = .no ∧ e.refutes check_13c31f72871c_49.conduct = .yes) ∧
    (review check_13c31f72871c_49 e = .conflict ↔ eligible check_13c31f72871c_49 e ∧
      e.confirms check_13c31f72871c_49.conduct = .yes ∧ e.refutes check_13c31f72871c_49.conduct = .yes) :=
  outcomes check_13c31f72871c_49 e
example : tests check_13c31f72871c_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
