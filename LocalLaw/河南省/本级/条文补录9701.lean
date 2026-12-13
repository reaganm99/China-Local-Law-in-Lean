import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第二十条（节选）　企业、高等院校、科研机构、新型研发机构等创新主体利用财政性资金设立的科学技术计划项目所形成的专利，自授权公告之日起满三年无正当理由未实施的，应当纳入公开实施清单，并由专利权人合理确定专利公开实施的方式和费用标准。
应为事项正反记录核对
-/
def check_7c9c807c1a6a_20 : Rule :=
  ⟨"企业、高等院校、科研机构、新型研发机构等创新主体利用财政性资金设立的科学技术计划项目所形成的专利，自授权公告之日起满三年无正当理由未实施的，", .duty, "纳入公开实施清单，并由专利权人合理确定专利公开实施的方式和费用标准"⟩
theorem rule_7c9c807c1a6a_20 (e : Evidence) :
    (review check_7c9c807c1a6a_20 e = present check_7c9c807c1a6a_20.mode ↔ eligible check_7c9c807c1a6a_20 e ∧
      e.confirms check_7c9c807c1a6a_20.conduct = .yes ∧ e.refutes check_7c9c807c1a6a_20.conduct = .no) ∧
    (review check_7c9c807c1a6a_20 e = absent check_7c9c807c1a6a_20.mode ↔ eligible check_7c9c807c1a6a_20 e ∧
      e.confirms check_7c9c807c1a6a_20.conduct = .no ∧ e.refutes check_7c9c807c1a6a_20.conduct = .yes) ∧
    (review check_7c9c807c1a6a_20 e = .conflict ↔ eligible check_7c9c807c1a6a_20 e ∧
      e.confirms check_7c9c807c1a6a_20.conduct = .yes ∧ e.refutes check_7c9c807c1a6a_20.conduct = .yes) :=
  outcomes check_7c9c807c1a6a_20 e
example : tests check_7c9c807c1a6a_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第十一条（节选）　中原农谷属地县级以上人民政府发展改革、教育、科技、财政、人力资源和社会保障、自然资源、生态环境、交通运输、水利、农业农村、林业、商务、市场监管等相关部门以及气象、海关等单位，应当在各自职责范围内，做好中原农谷发展促进的相关工作。
应为事项正反记录核对
-/
def check_1fe9cc259ca2_11 : Rule :=
  ⟨"中原农谷属地县级以上人民政府发展改革、教育、科技、财政、人力资源和社会保障、自然资源、生态环境、交通运输、水利、农业农村、林业、商务、市场监管等相关部门以及气象、海关等单位，", .duty, "在各自职责范围内，做好中原农谷发展促进的相关工作"⟩
theorem rule_1fe9cc259ca2_11 (e : Evidence) :
    (review check_1fe9cc259ca2_11 e = present check_1fe9cc259ca2_11.mode ↔ eligible check_1fe9cc259ca2_11 e ∧
      e.confirms check_1fe9cc259ca2_11.conduct = .yes ∧ e.refutes check_1fe9cc259ca2_11.conduct = .no) ∧
    (review check_1fe9cc259ca2_11 e = absent check_1fe9cc259ca2_11.mode ↔ eligible check_1fe9cc259ca2_11 e ∧
      e.confirms check_1fe9cc259ca2_11.conduct = .no ∧ e.refutes check_1fe9cc259ca2_11.conduct = .yes) ∧
    (review check_1fe9cc259ca2_11 e = .conflict ↔ eligible check_1fe9cc259ca2_11 e ∧
      e.confirms check_1fe9cc259ca2_11.conduct = .yes ∧ e.refutes check_1fe9cc259ca2_11.conduct = .yes) :=
  outcomes check_1fe9cc259ca2_11 e
example : tests check_1fe9cc259ca2_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128459f9104df
原文节选
第五条（节选）　根据工作需要，主席团可以要求乡镇人民政府和有关单位负责人列席主席团会议。
可选事项正反记录核对
-/
def check_5e05bcc8fbce_5 : Rule :=
  ⟨"根据工作需要，主席团", .choice, "要求乡镇人民政府和有关单位负责人列席主席团会议"⟩
theorem rule_5e05bcc8fbce_5 (e : Evidence) :
    (review check_5e05bcc8fbce_5 e = present check_5e05bcc8fbce_5.mode ↔ eligible check_5e05bcc8fbce_5 e ∧
      e.confirms check_5e05bcc8fbce_5.conduct = .yes ∧ e.refutes check_5e05bcc8fbce_5.conduct = .no) ∧
    (review check_5e05bcc8fbce_5 e = absent check_5e05bcc8fbce_5.mode ↔ eligible check_5e05bcc8fbce_5 e ∧
      e.confirms check_5e05bcc8fbce_5.conduct = .no ∧ e.refutes check_5e05bcc8fbce_5.conduct = .yes) ∧
    (review check_5e05bcc8fbce_5 e = .conflict ↔ eligible check_5e05bcc8fbce_5 e ∧
      e.confirms check_5e05bcc8fbce_5.conduct = .yes ∧ e.refutes check_5e05bcc8fbce_5.conduct = .yes) :=
  outcomes check_5e05bcc8fbce_5 e
example : tests check_5e05bcc8fbce_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第四条（节选）　事业单位改革发展应当创新机构编制管理，按照严控总量、统筹使用、有减有增、动态平衡、保证重点、服务发展的要求，提高机构编制资源使用效益。
应为事项正反记录核对
-/
def check_c5bf98457382_4 : Rule :=
  ⟨"事业单位改革发展", .duty, "创新机构编制管理，按照严控总量、统筹使用、有减有增、动态平衡、保证重点、服务发展的要求，提高机构编制资源使用效益"⟩
theorem rule_c5bf98457382_4 (e : Evidence) :
    (review check_c5bf98457382_4 e = present check_c5bf98457382_4.mode ↔ eligible check_c5bf98457382_4 e ∧
      e.confirms check_c5bf98457382_4.conduct = .yes ∧ e.refutes check_c5bf98457382_4.conduct = .no) ∧
    (review check_c5bf98457382_4 e = absent check_c5bf98457382_4.mode ↔ eligible check_c5bf98457382_4 e ∧
      e.confirms check_c5bf98457382_4.conduct = .no ∧ e.refutes check_c5bf98457382_4.conduct = .yes) ∧
    (review check_c5bf98457382_4 e = .conflict ↔ eligible check_c5bf98457382_4 e ∧
      e.confirms check_c5bf98457382_4.conduct = .yes ∧ e.refutes check_c5bf98457382_4.conduct = .yes) :=
  outcomes check_c5bf98457382_4 e
example : tests check_c5bf98457382_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第十三条（节选）　抽样前，抽样人员应当出示有关该产品的抽样方法、抽样数量的规定。
应为事项正反记录核对
-/
def check_b58a1ca4ad30_13 : Rule :=
  ⟨"抽样前，抽样人员", .duty, "出示有关该产品的抽样方法、抽样数量的规定"⟩
theorem rule_b58a1ca4ad30_13 (e : Evidence) :
    (review check_b58a1ca4ad30_13 e = present check_b58a1ca4ad30_13.mode ↔ eligible check_b58a1ca4ad30_13 e ∧
      e.confirms check_b58a1ca4ad30_13.conduct = .yes ∧ e.refutes check_b58a1ca4ad30_13.conduct = .no) ∧
    (review check_b58a1ca4ad30_13 e = absent check_b58a1ca4ad30_13.mode ↔ eligible check_b58a1ca4ad30_13 e ∧
      e.confirms check_b58a1ca4ad30_13.conduct = .no ∧ e.refutes check_b58a1ca4ad30_13.conduct = .yes) ∧
    (review check_b58a1ca4ad30_13 e = .conflict ↔ eligible check_b58a1ca4ad30_13 e ∧
      e.confirms check_b58a1ca4ad30_13.conduct = .yes ∧ e.refutes check_b58a1ca4ad30_13.conduct = .yes) :=
  outcomes check_b58a1ca4ad30_13 e
example : tests check_b58a1ca4ad30_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第四十八条（节选）　省人民代表大会换届后，应当重新任命新的一届省人大常委会代表资格审查委员会组成人员。
应为事项正反记录核对
-/
def check_a3d9d05d8c08_48 : Rule :=
  ⟨"省人民代表大会换届后，", .duty, "重新任命新的一届省人大常委会代表资格审查委员会组成人员"⟩
theorem rule_a3d9d05d8c08_48 (e : Evidence) :
    (review check_a3d9d05d8c08_48 e = present check_a3d9d05d8c08_48.mode ↔ eligible check_a3d9d05d8c08_48 e ∧
      e.confirms check_a3d9d05d8c08_48.conduct = .yes ∧ e.refutes check_a3d9d05d8c08_48.conduct = .no) ∧
    (review check_a3d9d05d8c08_48 e = absent check_a3d9d05d8c08_48.mode ↔ eligible check_a3d9d05d8c08_48 e ∧
      e.confirms check_a3d9d05d8c08_48.conduct = .no ∧ e.refutes check_a3d9d05d8c08_48.conduct = .yes) ∧
    (review check_a3d9d05d8c08_48 e = .conflict ↔ eligible check_a3d9d05d8c08_48 e ∧
      e.confirms check_a3d9d05d8c08_48.conduct = .yes ∧ e.refutes check_a3d9d05d8c08_48.conduct = .yes) :=
  outcomes check_a3d9d05d8c08_48 e
example : tests check_a3d9d05d8c08_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会关于办理省人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ffe8e4f7143e
原文节选
第二条（节选）　承办代表建议、批评和意见是有关机关、组织应尽的职责，是自觉接受人民群众监督的具体体现，各承办单位必须认真办理，及时向提出建议、批评和意见的代表作出负责的答复。
应为事项正反记录核对
-/
def check_a88871655d06_2 : Rule :=
  ⟨"承办代表建议、批评和意见是有关机关、组织应尽的职责，是自觉接受人民群众监督的具体体现，各承办单位", .duty, "认真办理，及时向提出建议、批评和意见的代表作出负责的答复"⟩
theorem rule_a88871655d06_2 (e : Evidence) :
    (review check_a88871655d06_2 e = present check_a88871655d06_2.mode ↔ eligible check_a88871655d06_2 e ∧
      e.confirms check_a88871655d06_2.conduct = .yes ∧ e.refutes check_a88871655d06_2.conduct = .no) ∧
    (review check_a88871655d06_2 e = absent check_a88871655d06_2.mode ↔ eligible check_a88871655d06_2 e ∧
      e.confirms check_a88871655d06_2.conduct = .no ∧ e.refutes check_a88871655d06_2.conduct = .yes) ∧
    (review check_a88871655d06_2 e = .conflict ↔ eligible check_a88871655d06_2 e ∧
      e.confirms check_a88871655d06_2.conduct = .yes ∧ e.refutes check_a88871655d06_2.conduct = .yes) :=
  outcomes check_a88871655d06_2 e
example : tests check_a88871655d06_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第十三条（节选）　经省人大常委会主任会议同意，有关单位和人员可以列席或者旁听会议。
可选事项正反记录核对
-/
def check_3f32698cdd79_13 : Rule :=
  ⟨"经省人大常委会主任会议同意，有关单位和人员", .choice, "列席或者旁听会议"⟩
theorem rule_3f32698cdd79_13 (e : Evidence) :
    (review check_3f32698cdd79_13 e = present check_3f32698cdd79_13.mode ↔ eligible check_3f32698cdd79_13 e ∧
      e.confirms check_3f32698cdd79_13.conduct = .yes ∧ e.refutes check_3f32698cdd79_13.conduct = .no) ∧
    (review check_3f32698cdd79_13 e = absent check_3f32698cdd79_13.mode ↔ eligible check_3f32698cdd79_13 e ∧
      e.confirms check_3f32698cdd79_13.conduct = .no ∧ e.refutes check_3f32698cdd79_13.conduct = .yes) ∧
    (review check_3f32698cdd79_13 e = .conflict ↔ eligible check_3f32698cdd79_13 e ∧
      e.confirms check_3f32698cdd79_13.conduct = .yes ∧ e.refutes check_3f32698cdd79_13.conduct = .yes) :=
  outcomes check_3f32698cdd79_13 e
example : tests check_3f32698cdd79_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第十条（节选）　省人大常委会举行会议前，应当将开会日期、建议会议讨论的主要事项，通知常委会组成人员和列席会议的人员，同时将拟提请审议的主要文件发送常委会组成人员。
应为事项正反记录核对
-/
def check_eeb93629a5ec_10 : Rule :=
  ⟨"省人大常委会举行会议前，", .duty, "将开会日期、建议会议讨论的主要事项，通知常委会组成人员和列席会议的人员，同时将拟提请审议的主要文件发送常委会组成人员"⟩
theorem rule_eeb93629a5ec_10 (e : Evidence) :
    (review check_eeb93629a5ec_10 e = present check_eeb93629a5ec_10.mode ↔ eligible check_eeb93629a5ec_10 e ∧
      e.confirms check_eeb93629a5ec_10.conduct = .yes ∧ e.refutes check_eeb93629a5ec_10.conduct = .no) ∧
    (review check_eeb93629a5ec_10 e = absent check_eeb93629a5ec_10.mode ↔ eligible check_eeb93629a5ec_10 e ∧
      e.confirms check_eeb93629a5ec_10.conduct = .no ∧ e.refutes check_eeb93629a5ec_10.conduct = .yes) ∧
    (review check_eeb93629a5ec_10 e = .conflict ↔ eligible check_eeb93629a5ec_10 e ∧
      e.confirms check_eeb93629a5ec_10.conduct = .yes ∧ e.refutes check_eeb93629a5ec_10.conduct = .yes) :=
  outcomes check_eeb93629a5ec_10 e
example : tests check_eeb93629a5ec_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第十条（节选）　省人民代表大会会议举行前，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院应当通过多种形式，征求代表对有关工作报告的意见。
应为事项正反记录核对
-/
def check_f58f26040028_10 : Rule :=
  ⟨"省人民代表大会会议举行前，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院", .duty, "通过多种形式，征求代表对有关工作报告的意见"⟩
theorem rule_f58f26040028_10 (e : Evidence) :
    (review check_f58f26040028_10 e = present check_f58f26040028_10.mode ↔ eligible check_f58f26040028_10 e ∧
      e.confirms check_f58f26040028_10.conduct = .yes ∧ e.refutes check_f58f26040028_10.conduct = .no) ∧
    (review check_f58f26040028_10 e = absent check_f58f26040028_10.mode ↔ eligible check_f58f26040028_10 e ∧
      e.confirms check_f58f26040028_10.conduct = .no ∧ e.refutes check_f58f26040028_10.conduct = .yes) ∧
    (review check_f58f26040028_10 e = .conflict ↔ eligible check_f58f26040028_10 e ∧
      e.confirms check_f58f26040028_10.conduct = .yes ∧ e.refutes check_f58f26040028_10.conduct = .yes) :=
  outcomes check_f58f26040028_10 e
example : tests check_f58f26040028_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第六十三条（节选）　省人民代表大会认为必要时，可以组织关于特定问题的调查委员会。
可选事项正反记录核对
-/
def check_f58f26040028_63 : Rule :=
  ⟨"省人民代表大会认为必要时，", .choice, "组织关于特定问题的调查委员会"⟩
theorem rule_f58f26040028_63 (e : Evidence) :
    (review check_f58f26040028_63 e = present check_f58f26040028_63.mode ↔ eligible check_f58f26040028_63 e ∧
      e.confirms check_f58f26040028_63.conduct = .yes ∧ e.refutes check_f58f26040028_63.conduct = .no) ∧
    (review check_f58f26040028_63 e = absent check_f58f26040028_63.mode ↔ eligible check_f58f26040028_63 e ∧
      e.confirms check_f58f26040028_63.conduct = .no ∧ e.refutes check_f58f26040028_63.conduct = .yes) ∧
    (review check_f58f26040028_63 e = .conflict ↔ eligible check_f58f26040028_63 e ∧
      e.confirms check_f58f26040028_63.conduct = .yes ∧ e.refutes check_f58f26040028_63.conduct = .yes) :=
  outcomes check_f58f26040028_63 e
example : tests check_f58f26040028_63 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第十七条（节选）　价格检查人员应当依法行使职权，文明执法，自觉接受监督。
应为事项正反记录核对
-/
def check_36cc2c82e290_17 : Rule :=
  ⟨"价格检查人员", .duty, "依法行使职权，文明执法，自觉接受监督"⟩
theorem rule_36cc2c82e290_17 (e : Evidence) :
    (review check_36cc2c82e290_17 e = present check_36cc2c82e290_17.mode ↔ eligible check_36cc2c82e290_17 e ∧
      e.confirms check_36cc2c82e290_17.conduct = .yes ∧ e.refutes check_36cc2c82e290_17.conduct = .no) ∧
    (review check_36cc2c82e290_17 e = absent check_36cc2c82e290_17.mode ↔ eligible check_36cc2c82e290_17 e ∧
      e.confirms check_36cc2c82e290_17.conduct = .no ∧ e.refutes check_36cc2c82e290_17.conduct = .yes) ∧
    (review check_36cc2c82e290_17 e = .conflict ↔ eligible check_36cc2c82e290_17 e ∧
      e.confirms check_36cc2c82e290_17.conduct = .yes ∧ e.refutes check_36cc2c82e290_17.conduct = .yes) :=
  outcomes check_36cc2c82e290_17 e
example : tests check_36cc2c82e290_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第十八条（节选）　价格监督检查机构及其价格检查人员应当为当事人保守商业秘密。
应为事项正反记录核对
-/
def check_36cc2c82e290_18 : Rule :=
  ⟨"价格监督检查机构及其价格检查人员", .duty, "为当事人保守商业秘密"⟩
theorem rule_36cc2c82e290_18 (e : Evidence) :
    (review check_36cc2c82e290_18 e = present check_36cc2c82e290_18.mode ↔ eligible check_36cc2c82e290_18 e ∧
      e.confirms check_36cc2c82e290_18.conduct = .yes ∧ e.refutes check_36cc2c82e290_18.conduct = .no) ∧
    (review check_36cc2c82e290_18 e = absent check_36cc2c82e290_18.mode ↔ eligible check_36cc2c82e290_18 e ∧
      e.confirms check_36cc2c82e290_18.conduct = .no ∧ e.refutes check_36cc2c82e290_18.conduct = .yes) ∧
    (review check_36cc2c82e290_18 e = .conflict ↔ eligible check_36cc2c82e290_18 e ∧
      e.confirms check_36cc2c82e290_18.conduct = .yes ∧ e.refutes check_36cc2c82e290_18.conduct = .yes) :=
  outcomes check_36cc2c82e290_18 e
example : tests check_36cc2c82e290_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第四十一条（节选）　职工方无正当理由始终以唯一方案或者立场排斥企业方合理意见和主张，上级工会应当协调处理。
应为事项正反记录核对
-/
def check_1cd99d1303c2_41 : Rule :=
  ⟨"职工方无正当理由始终以唯一方案或者立场排斥企业方合理意见和主张，上级工会", .duty, "协调处理"⟩
theorem rule_1cd99d1303c2_41 (e : Evidence) :
    (review check_1cd99d1303c2_41 e = present check_1cd99d1303c2_41.mode ↔ eligible check_1cd99d1303c2_41 e ∧
      e.confirms check_1cd99d1303c2_41.conduct = .yes ∧ e.refutes check_1cd99d1303c2_41.conduct = .no) ∧
    (review check_1cd99d1303c2_41 e = absent check_1cd99d1303c2_41.mode ↔ eligible check_1cd99d1303c2_41 e ∧
      e.confirms check_1cd99d1303c2_41.conduct = .no ∧ e.refutes check_1cd99d1303c2_41.conduct = .yes) ∧
    (review check_1cd99d1303c2_41 e = .conflict ↔ eligible check_1cd99d1303c2_41 e ∧
      e.confirms check_1cd99d1303c2_41.conduct = .yes ∧ e.refutes check_1cd99d1303c2_41.conduct = .yes) :=
  outcomes check_1cd99d1303c2_41 e
example : tests check_1cd99d1303c2_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第八条（节选）　签订集体合同必须经过集体协商。
应为事项正反记录核对
-/
def check_7badb2e6bccf_8 : Rule :=
  ⟨"签订集体合同", .duty, "经过集体协商"⟩
theorem rule_7badb2e6bccf_8 (e : Evidence) :
    (review check_7badb2e6bccf_8 e = present check_7badb2e6bccf_8.mode ↔ eligible check_7badb2e6bccf_8 e ∧
      e.confirms check_7badb2e6bccf_8.conduct = .yes ∧ e.refutes check_7badb2e6bccf_8.conduct = .no) ∧
    (review check_7badb2e6bccf_8 e = absent check_7badb2e6bccf_8.mode ↔ eligible check_7badb2e6bccf_8 e ∧
      e.confirms check_7badb2e6bccf_8.conduct = .no ∧ e.refutes check_7badb2e6bccf_8.conduct = .yes) ∧
    (review check_7badb2e6bccf_8 e = .conflict ↔ eligible check_7badb2e6bccf_8 e ∧
      e.confirms check_7badb2e6bccf_8.conduct = .yes ∧ e.refutes check_7badb2e6bccf_8.conduct = .yes) :=
  outcomes check_7badb2e6bccf_8 e
example : tests check_7badb2e6bccf_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第二十七条（节选）　企业工会应当教育和组织职工认真履行集体合同，遵守劳动纪律和企业的规章制度，努力完成生产和工作任务，促进企业的发展。
应为事项正反记录核对
-/
def check_7badb2e6bccf_27 : Rule :=
  ⟨"企业工会", .duty, "教育和组织职工认真履行集体合同，遵守劳动纪律和企业的规章制度，努力完成生产和工作任务，促进企业的发展"⟩
theorem rule_7badb2e6bccf_27 (e : Evidence) :
    (review check_7badb2e6bccf_27 e = present check_7badb2e6bccf_27.mode ↔ eligible check_7badb2e6bccf_27 e ∧
      e.confirms check_7badb2e6bccf_27.conduct = .yes ∧ e.refutes check_7badb2e6bccf_27.conduct = .no) ∧
    (review check_7badb2e6bccf_27 e = absent check_7badb2e6bccf_27.mode ↔ eligible check_7badb2e6bccf_27 e ∧
      e.confirms check_7badb2e6bccf_27.conduct = .no ∧ e.refutes check_7badb2e6bccf_27.conduct = .yes) ∧
    (review check_7badb2e6bccf_27 e = .conflict ↔ eligible check_7badb2e6bccf_27 e ∧
      e.confirms check_7badb2e6bccf_27.conduct = .yes ∧ e.refutes check_7badb2e6bccf_27.conduct = .yes) :=
  outcomes check_7badb2e6bccf_27 e
example : tests check_7badb2e6bccf_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第六十三条（节选）　行政执法机关开展行政检查确需第三方进行专业技术协助的，应当与第三方签订协议，明确工作内容和要求。
应为事项正反记录核对
-/
def check_691b26ad3739_63 : Rule :=
  ⟨"行政执法机关开展行政检查确需第三方进行专业技术协助的，", .duty, "与第三方签订协议，明确工作内容和要求"⟩
theorem rule_691b26ad3739_63 (e : Evidence) :
    (review check_691b26ad3739_63 e = present check_691b26ad3739_63.mode ↔ eligible check_691b26ad3739_63 e ∧
      e.confirms check_691b26ad3739_63.conduct = .yes ∧ e.refutes check_691b26ad3739_63.conduct = .no) ∧
    (review check_691b26ad3739_63 e = absent check_691b26ad3739_63.mode ↔ eligible check_691b26ad3739_63 e ∧
      e.confirms check_691b26ad3739_63.conduct = .no ∧ e.refutes check_691b26ad3739_63.conduct = .yes) ∧
    (review check_691b26ad3739_63 e = .conflict ↔ eligible check_691b26ad3739_63 e ∧
      e.confirms check_691b26ad3739_63.conduct = .yes ∧ e.refutes check_691b26ad3739_63.conduct = .yes) :=
  outcomes check_691b26ad3739_63 e
example : tests check_691b26ad3739_63 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第三条（节选）　体育工作应当以开展全民健身活动为基础，普及与提高相结合，不断提高竞技体育水平，发展体育产业，促进体育事业全面发展。
应为事项正反记录核对
-/
def check_4568346432a9_3 : Rule :=
  ⟨"体育工作", .duty, "以开展全民健身活动为基础，普及与提高相结合，不断提高竞技体育水平，发展体育产业，促进体育事业全面发展"⟩
theorem rule_4568346432a9_3 (e : Evidence) :
    (review check_4568346432a9_3 e = present check_4568346432a9_3.mode ↔ eligible check_4568346432a9_3 e ∧
      e.confirms check_4568346432a9_3.conduct = .yes ∧ e.refutes check_4568346432a9_3.conduct = .no) ∧
    (review check_4568346432a9_3 e = absent check_4568346432a9_3.mode ↔ eligible check_4568346432a9_3 e ∧
      e.confirms check_4568346432a9_3.conduct = .no ∧ e.refutes check_4568346432a9_3.conduct = .yes) ∧
    (review check_4568346432a9_3 e = .conflict ↔ eligible check_4568346432a9_3 e ∧
      e.confirms check_4568346432a9_3.conduct = .yes ∧ e.refutes check_4568346432a9_3.conduct = .yes) :=
  outcomes check_4568346432a9_3 e
example : tests check_4568346432a9_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第三十二条（节选）　招收适龄儿童、少年进行体育专业训练的单位，应当保证所招收的适龄儿童、少年接受义务教育。
应为事项正反记录核对
-/
def check_4568346432a9_32 : Rule :=
  ⟨"招收适龄儿童、少年进行体育专业训练的单位，", .duty, "保证所招收的适龄儿童、少年接受义务教育"⟩
theorem rule_4568346432a9_32 (e : Evidence) :
    (review check_4568346432a9_32 e = present check_4568346432a9_32.mode ↔ eligible check_4568346432a9_32 e ∧
      e.confirms check_4568346432a9_32.conduct = .yes ∧ e.refutes check_4568346432a9_32.conduct = .no) ∧
    (review check_4568346432a9_32 e = absent check_4568346432a9_32.mode ↔ eligible check_4568346432a9_32 e ∧
      e.confirms check_4568346432a9_32.conduct = .no ∧ e.refutes check_4568346432a9_32.conduct = .yes) ∧
    (review check_4568346432a9_32 e = .conflict ↔ eligible check_4568346432a9_32 e ∧
      e.confirms check_4568346432a9_32.conduct = .yes ∧ e.refutes check_4568346432a9_32.conduct = .yes) :=
  outcomes check_4568346432a9_32 e
example : tests check_4568346432a9_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第十二条（节选）　对单位和个人研发的高新技术申请国内外专利、形成的技术标准等，有关部门应当予以支持。
应为事项正反记录核对
-/
def check_5e5278600723_12 : Rule :=
  ⟨"对单位和个人研发的高新技术申请国内外专利、形成的技术标准等，有关部门", .duty, "予以支持"⟩
theorem rule_5e5278600723_12 (e : Evidence) :
    (review check_5e5278600723_12 e = present check_5e5278600723_12.mode ↔ eligible check_5e5278600723_12 e ∧
      e.confirms check_5e5278600723_12.conduct = .yes ∧ e.refutes check_5e5278600723_12.conduct = .no) ∧
    (review check_5e5278600723_12 e = absent check_5e5278600723_12.mode ↔ eligible check_5e5278600723_12 e ∧
      e.confirms check_5e5278600723_12.conduct = .no ∧ e.refutes check_5e5278600723_12.conduct = .yes) ∧
    (review check_5e5278600723_12 e = .conflict ↔ eligible check_5e5278600723_12 e ∧
      e.confirms check_5e5278600723_12.conduct = .yes ∧ e.refutes check_5e5278600723_12.conduct = .yes) :=
  outcomes check_5e5278600723_12 e
example : tests check_5e5278600723_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第三十三条（节选）　实施高新技术产业发展项目以及高新技术企业引进的高新技术人才，有关部门应当在其户口迁入、子女入学等方面给予照顾。
应为事项正反记录核对
-/
def check_5e5278600723_33 : Rule :=
  ⟨"实施高新技术产业发展项目以及高新技术企业引进的高新技术人才，有关部门", .duty, "在其户口迁入、子女入学等方面给予照顾"⟩
theorem rule_5e5278600723_33 (e : Evidence) :
    (review check_5e5278600723_33 e = present check_5e5278600723_33.mode ↔ eligible check_5e5278600723_33 e ∧
      e.confirms check_5e5278600723_33.conduct = .yes ∧ e.refutes check_5e5278600723_33.conduct = .no) ∧
    (review check_5e5278600723_33 e = absent check_5e5278600723_33.mode ↔ eligible check_5e5278600723_33 e ∧
      e.confirms check_5e5278600723_33.conduct = .no ∧ e.refutes check_5e5278600723_33.conduct = .yes) ∧
    (review check_5e5278600723_33 e = .conflict ↔ eligible check_5e5278600723_33 e ∧
      e.confirms check_5e5278600723_33.conduct = .yes ∧ e.refutes check_5e5278600723_33.conduct = .yes) :=
  outcomes check_5e5278600723_33 e
example : tests check_5e5278600723_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第三条（节选）　公共文化服务应当以习近平新时代中国特色社会主义思想为指导，遵循政府主导、社会参与、统筹推进、均衡发展、开放共享、提升效能的原则。
应为事项正反记录核对
-/
def check_b66457cdcfc8_3 : Rule :=
  ⟨"公共文化服务", .duty, "以习近平新时代中国特色社会主义思想为指导，遵循政府主导、社会参与、统筹推进、均衡发展、开放共享、提升效能的原则"⟩
theorem rule_b66457cdcfc8_3 (e : Evidence) :
    (review check_b66457cdcfc8_3 e = present check_b66457cdcfc8_3.mode ↔ eligible check_b66457cdcfc8_3 e ∧
      e.confirms check_b66457cdcfc8_3.conduct = .yes ∧ e.refutes check_b66457cdcfc8_3.conduct = .no) ∧
    (review check_b66457cdcfc8_3 e = absent check_b66457cdcfc8_3.mode ↔ eligible check_b66457cdcfc8_3 e ∧
      e.confirms check_b66457cdcfc8_3.conduct = .no ∧ e.refutes check_b66457cdcfc8_3.conduct = .yes) ∧
    (review check_b66457cdcfc8_3 e = .conflict ↔ eligible check_b66457cdcfc8_3 e ∧
      e.confirms check_b66457cdcfc8_3.conduct = .yes ∧ e.refutes check_b66457cdcfc8_3.conduct = .yes) :=
  outcomes check_b66457cdcfc8_3 e
example : tests check_b66457cdcfc8_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第十条（节选）　公路建设应当根据规划的等级和线路，按照国家规定的技术标准和基本建设程序修建。
应为事项正反记录核对
-/
def check_23b4da955db5_10 : Rule :=
  ⟨"公路建设", .duty, "根据规划的等级和线路，按照国家规定的技术标准和基本建设程序修建"⟩
theorem rule_23b4da955db5_10 (e : Evidence) :
    (review check_23b4da955db5_10 e = present check_23b4da955db5_10.mode ↔ eligible check_23b4da955db5_10 e ∧
      e.confirms check_23b4da955db5_10.conduct = .yes ∧ e.refutes check_23b4da955db5_10.conduct = .no) ∧
    (review check_23b4da955db5_10 e = absent check_23b4da955db5_10.mode ↔ eligible check_23b4da955db5_10 e ∧
      e.confirms check_23b4da955db5_10.conduct = .no ∧ e.refutes check_23b4da955db5_10.conduct = .yes) ∧
    (review check_23b4da955db5_10 e = .conflict ↔ eligible check_23b4da955db5_10 e ∧
      e.confirms check_23b4da955db5_10.conduct = .yes ∧ e.refutes check_23b4da955db5_10.conduct = .yes) :=
  outcomes check_23b4da955db5_10 e
example : tests check_23b4da955db5_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第二十五条（节选）　涉及航道的河道采砂规划，水行政主管部门应当会同自然资源、交通运输等部门编制。
应为事项正反记录核对
-/
def check_35f68b6191dd_25 : Rule :=
  ⟨"涉及航道的河道采砂规划，水行政主管部门", .duty, "会同自然资源、交通运输等部门编制"⟩
theorem rule_35f68b6191dd_25 (e : Evidence) :
    (review check_35f68b6191dd_25 e = present check_35f68b6191dd_25.mode ↔ eligible check_35f68b6191dd_25 e ∧
      e.confirms check_35f68b6191dd_25.conduct = .yes ∧ e.refutes check_35f68b6191dd_25.conduct = .no) ∧
    (review check_35f68b6191dd_25 e = absent check_35f68b6191dd_25.mode ↔ eligible check_35f68b6191dd_25 e ∧
      e.confirms check_35f68b6191dd_25.conduct = .no ∧ e.refutes check_35f68b6191dd_25.conduct = .yes) ∧
    (review check_35f68b6191dd_25 e = .conflict ↔ eligible check_35f68b6191dd_25 e ∧
      e.confirms check_35f68b6191dd_25.conduct = .yes ∧ e.refutes check_35f68b6191dd_25.conduct = .yes) :=
  outcomes check_35f68b6191dd_25 e
example : tests check_35f68b6191dd_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第十七条（节选）　高等学校应当聚焦产业发展需求，加强校企合作，创新教育科研与产业需求对接模式，提升服务经济社会发展能效。
应为事项正反记录核对
-/
def check_10eb2a81027e_17 : Rule :=
  ⟨"高等学校", .duty, "聚焦产业发展需求，加强校企合作，创新教育科研与产业需求对接模式，提升服务经济社会发展能效"⟩
theorem rule_10eb2a81027e_17 (e : Evidence) :
    (review check_10eb2a81027e_17 e = present check_10eb2a81027e_17.mode ↔ eligible check_10eb2a81027e_17 e ∧
      e.confirms check_10eb2a81027e_17.conduct = .yes ∧ e.refutes check_10eb2a81027e_17.conduct = .no) ∧
    (review check_10eb2a81027e_17 e = absent check_10eb2a81027e_17.mode ↔ eligible check_10eb2a81027e_17 e ∧
      e.confirms check_10eb2a81027e_17.conduct = .no ∧ e.refutes check_10eb2a81027e_17.conduct = .yes) ∧
    (review check_10eb2a81027e_17 e = .conflict ↔ eligible check_10eb2a81027e_17 e ∧
      e.confirms check_10eb2a81027e_17.conduct = .yes ∧ e.refutes check_10eb2a81027e_17.conduct = .yes) :=
  outcomes check_10eb2a81027e_17 e
example : tests check_10eb2a81027e_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第四十七条（节选）　科学技术研究开发项目承担单位依法依规制定的管理办法可以作为巡视、审计、检查等工作的重要依据。
可选事项正反记录核对
-/
def check_10eb2a81027e_47 : Rule :=
  ⟨"科学技术研究开发项目承担单位依法依规制定的管理办法", .choice, "作为巡视、审计、检查等工作的重要依据"⟩
theorem rule_10eb2a81027e_47 (e : Evidence) :
    (review check_10eb2a81027e_47 e = present check_10eb2a81027e_47.mode ↔ eligible check_10eb2a81027e_47 e ∧
      e.confirms check_10eb2a81027e_47.conduct = .yes ∧ e.refutes check_10eb2a81027e_47.conduct = .no) ∧
    (review check_10eb2a81027e_47 e = absent check_10eb2a81027e_47.mode ↔ eligible check_10eb2a81027e_47 e ∧
      e.confirms check_10eb2a81027e_47.conduct = .no ∧ e.refutes check_10eb2a81027e_47.conduct = .yes) ∧
    (review check_10eb2a81027e_47 e = .conflict ↔ eligible check_10eb2a81027e_47 e ∧
      e.confirms check_10eb2a81027e_47.conduct = .yes ∧ e.refutes check_10eb2a81027e_47.conduct = .yes) :=
  outcomes check_10eb2a81027e_47 e
example : tests check_10eb2a81027e_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文节选
第二十一条（节选）　用人单位支付劳动者经济补偿应当按有关规定执行。
应为事项正反记录核对
-/
def check_693524add130_21 : Rule :=
  ⟨"用人单位支付劳动者经济补偿", .duty, "按有关规定执行"⟩
theorem rule_693524add130_21 (e : Evidence) :
    (review check_693524add130_21 e = present check_693524add130_21.mode ↔ eligible check_693524add130_21 e ∧
      e.confirms check_693524add130_21.conduct = .yes ∧ e.refutes check_693524add130_21.conduct = .no) ∧
    (review check_693524add130_21 e = absent check_693524add130_21.mode ↔ eligible check_693524add130_21 e ∧
      e.confirms check_693524add130_21.conduct = .no ∧ e.refutes check_693524add130_21.conduct = .yes) ∧
    (review check_693524add130_21 e = .conflict ↔ eligible check_693524add130_21 e ∧
      e.confirms check_693524add130_21.conduct = .yes ∧ e.refutes check_693524add130_21.conduct = .yes) :=
  outcomes check_693524add130_21 e
example : tests check_693524add130_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第十条（节选）　民营科技企业聘用拥有重大科技成果和具有较高技术水平的外地科技人员，当地人民政府应当在落户和子女入学等方面给予照顾。
应为事项正反记录核对
-/
def check_dbcb42a5546b_10 : Rule :=
  ⟨"民营科技企业聘用拥有重大科技成果和具有较高技术水平的外地科技人员，当地人民政府", .duty, "在落户和子女入学等方面给予照顾"⟩
theorem rule_dbcb42a5546b_10 (e : Evidence) :
    (review check_dbcb42a5546b_10 e = present check_dbcb42a5546b_10.mode ↔ eligible check_dbcb42a5546b_10 e ∧
      e.confirms check_dbcb42a5546b_10.conduct = .yes ∧ e.refutes check_dbcb42a5546b_10.conduct = .no) ∧
    (review check_dbcb42a5546b_10 e = absent check_dbcb42a5546b_10.mode ↔ eligible check_dbcb42a5546b_10 e ∧
      e.confirms check_dbcb42a5546b_10.conduct = .no ∧ e.refutes check_dbcb42a5546b_10.conduct = .yes) ∧
    (review check_dbcb42a5546b_10 e = .conflict ↔ eligible check_dbcb42a5546b_10 e ∧
      e.confirms check_dbcb42a5546b_10.conduct = .yes ∧ e.refutes check_dbcb42a5546b_10.conduct = .yes) :=
  outcomes check_dbcb42a5546b_10 e
example : tests check_dbcb42a5546b_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第七条（节选）　地方立法应当从本行政区域的具体情况和实际需要出发，适应经济社会发展和全面深化改革的要求。
应为事项正反记录核对
-/
def check_8f72b9c1c125_7 : Rule :=
  ⟨"地方立法", .duty, "从本行政区域的具体情况和实际需要出发，适应经济社会发展和全面深化改革的要求"⟩
theorem rule_8f72b9c1c125_7 (e : Evidence) :
    (review check_8f72b9c1c125_7 e = present check_8f72b9c1c125_7.mode ↔ eligible check_8f72b9c1c125_7 e ∧
      e.confirms check_8f72b9c1c125_7.conduct = .yes ∧ e.refutes check_8f72b9c1c125_7.conduct = .no) ∧
    (review check_8f72b9c1c125_7 e = absent check_8f72b9c1c125_7.mode ↔ eligible check_8f72b9c1c125_7 e ∧
      e.confirms check_8f72b9c1c125_7.conduct = .no ∧ e.refutes check_8f72b9c1c125_7.conduct = .yes) ∧
    (review check_8f72b9c1c125_7 e = .conflict ↔ eligible check_8f72b9c1c125_7 e ∧
      e.confirms check_8f72b9c1c125_7.conduct = .yes ∧ e.refutes check_8f72b9c1c125_7.conduct = .yes) :=
  outcomes check_8f72b9c1c125_7 e
example : tests check_8f72b9c1c125_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_8f72b9c1c125_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_8f72b9c1c125_8 (e : Evidence) :
    (review check_8f72b9c1c125_8 e = present check_8f72b9c1c125_8.mode ↔ eligible check_8f72b9c1c125_8 e ∧
      e.confirms check_8f72b9c1c125_8.conduct = .yes ∧ e.refutes check_8f72b9c1c125_8.conduct = .no) ∧
    (review check_8f72b9c1c125_8 e = absent check_8f72b9c1c125_8.mode ↔ eligible check_8f72b9c1c125_8 e ∧
      e.confirms check_8f72b9c1c125_8.conduct = .no ∧ e.refutes check_8f72b9c1c125_8.conduct = .yes) ∧
    (review check_8f72b9c1c125_8 e = .conflict ↔ eligible check_8f72b9c1c125_8 e ∧
      e.confirms check_8f72b9c1c125_8.conduct = .yes ∧ e.refutes check_8f72b9c1c125_8.conduct = .yes) :=
  outcomes check_8f72b9c1c125_8 e
example : tests check_8f72b9c1c125_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第五十八条（节选）　地方性法规部分条文被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_8f72b9c1c125_58 : Rule :=
  ⟨"地方性法规部分条文被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_8f72b9c1c125_58 (e : Evidence) :
    (review check_8f72b9c1c125_58 e = present check_8f72b9c1c125_58.mode ↔ eligible check_8f72b9c1c125_58 e ∧
      e.confirms check_8f72b9c1c125_58.conduct = .yes ∧ e.refutes check_8f72b9c1c125_58.conduct = .no) ∧
    (review check_8f72b9c1c125_58 e = absent check_8f72b9c1c125_58.mode ↔ eligible check_8f72b9c1c125_58 e ∧
      e.confirms check_8f72b9c1c125_58.conduct = .no ∧ e.refutes check_8f72b9c1c125_58.conduct = .yes) ∧
    (review check_8f72b9c1c125_58 e = .conflict ↔ eligible check_8f72b9c1c125_58 e ∧
      e.confirms check_8f72b9c1c125_58.conduct = .yes ∧ e.refutes check_8f72b9c1c125_58.conduct = .yes) :=
  outcomes check_8f72b9c1c125_58 e
example : tests check_8f72b9c1c125_58 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第三条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治。
应为事项正反记录核对
-/
def check_770015c23e98_3 : Rule :=
  ⟨"大气污染防治", .duty, "以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治"⟩
theorem rule_770015c23e98_3 (e : Evidence) :
    (review check_770015c23e98_3 e = present check_770015c23e98_3.mode ↔ eligible check_770015c23e98_3 e ∧
      e.confirms check_770015c23e98_3.conduct = .yes ∧ e.refutes check_770015c23e98_3.conduct = .no) ∧
    (review check_770015c23e98_3 e = absent check_770015c23e98_3.mode ↔ eligible check_770015c23e98_3 e ∧
      e.confirms check_770015c23e98_3.conduct = .no ∧ e.refutes check_770015c23e98_3.conduct = .yes) ∧
    (review check_770015c23e98_3 e = .conflict ↔ eligible check_770015c23e98_3 e ∧
      e.confirms check_770015c23e98_3.conduct = .yes ∧ e.refutes check_770015c23e98_3.conduct = .yes) :=
  outcomes check_770015c23e98_3 e
example : tests check_770015c23e98_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第二十一条（节选）　失业人员领取失业保险金期间，可以免费享受职业培训、职业介绍服务。
可选事项正反记录核对
-/
def check_7cb307de9bd4_21 : Rule :=
  ⟨"失业人员领取失业保险金期间，", .choice, "免费享受职业培训、职业介绍服务"⟩
theorem rule_7cb307de9bd4_21 (e : Evidence) :
    (review check_7cb307de9bd4_21 e = present check_7cb307de9bd4_21.mode ↔ eligible check_7cb307de9bd4_21 e ∧
      e.confirms check_7cb307de9bd4_21.conduct = .yes ∧ e.refutes check_7cb307de9bd4_21.conduct = .no) ∧
    (review check_7cb307de9bd4_21 e = absent check_7cb307de9bd4_21.mode ↔ eligible check_7cb307de9bd4_21 e ∧
      e.confirms check_7cb307de9bd4_21.conduct = .no ∧ e.refutes check_7cb307de9bd4_21.conduct = .yes) ∧
    (review check_7cb307de9bd4_21 e = .conflict ↔ eligible check_7cb307de9bd4_21 e ∧
      e.confirms check_7cb307de9bd4_21.conduct = .yes ∧ e.refutes check_7cb307de9bd4_21.conduct = .yes) :=
  outcomes check_7cb307de9bd4_21 e
example : tests check_7cb307de9bd4_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第八条（节选）　宗教事务部门审查同意后，申请人应当依照国家社会团体管理的有关规定，到同级民政部门办理登记。
应为事项正反记录核对
-/
def check_8ac7202f8442_8 : Rule :=
  ⟨"宗教事务部门审查同意后，申请人", .duty, "依照国家社会团体管理的有关规定，到同级民政部门办理登记"⟩
theorem rule_8ac7202f8442_8 (e : Evidence) :
    (review check_8ac7202f8442_8 e = present check_8ac7202f8442_8.mode ↔ eligible check_8ac7202f8442_8 e ∧
      e.confirms check_8ac7202f8442_8.conduct = .yes ∧ e.refutes check_8ac7202f8442_8.conduct = .no) ∧
    (review check_8ac7202f8442_8 e = absent check_8ac7202f8442_8.mode ↔ eligible check_8ac7202f8442_8 e ∧
      e.confirms check_8ac7202f8442_8.conduct = .no ∧ e.refutes check_8ac7202f8442_8.conduct = .yes) ∧
    (review check_8ac7202f8442_8 e = .conflict ↔ eligible check_8ac7202f8442_8 e ∧
      e.confirms check_8ac7202f8442_8.conduct = .yes ∧ e.refutes check_8ac7202f8442_8.conduct = .yes) :=
  outcomes check_8ac7202f8442_8 e
example : tests check_8ac7202f8442_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第十条（节选）　宗教教育培训应当在人民政府宗教事务部门审批或者备案的地点进行。
应为事项正反记录核对
-/
def check_8ac7202f8442_10 : Rule :=
  ⟨"宗教教育培训", .duty, "在人民政府宗教事务部门审批或者备案的地点进行"⟩
theorem rule_8ac7202f8442_10 (e : Evidence) :
    (review check_8ac7202f8442_10 e = present check_8ac7202f8442_10.mode ↔ eligible check_8ac7202f8442_10 e ∧
      e.confirms check_8ac7202f8442_10.conduct = .yes ∧ e.refutes check_8ac7202f8442_10.conduct = .no) ∧
    (review check_8ac7202f8442_10 e = absent check_8ac7202f8442_10.mode ↔ eligible check_8ac7202f8442_10 e ∧
      e.confirms check_8ac7202f8442_10.conduct = .no ∧ e.refutes check_8ac7202f8442_10.conduct = .yes) ∧
    (review check_8ac7202f8442_10 e = .conflict ↔ eligible check_8ac7202f8442_10 e ∧
      e.confirms check_8ac7202f8442_10.conduct = .yes ∧ e.refutes check_8ac7202f8442_10.conduct = .yes) :=
  outcomes check_8ac7202f8442_10 e
example : tests check_8ac7202f8442_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第四十一条（节选）　信教公民集体举行的宗教活动应当由宗教教职人员或者符合本宗教规定条件的人员主持。
应为事项正反记录核对
-/
def check_8ac7202f8442_41 : Rule :=
  ⟨"信教公民集体举行的宗教活动", .duty, "由宗教教职人员或者符合本宗教规定条件的人员主持"⟩
theorem rule_8ac7202f8442_41 (e : Evidence) :
    (review check_8ac7202f8442_41 e = present check_8ac7202f8442_41.mode ↔ eligible check_8ac7202f8442_41 e ∧
      e.confirms check_8ac7202f8442_41.conduct = .yes ∧ e.refutes check_8ac7202f8442_41.conduct = .no) ∧
    (review check_8ac7202f8442_41 e = absent check_8ac7202f8442_41.mode ↔ eligible check_8ac7202f8442_41 e ∧
      e.confirms check_8ac7202f8442_41.conduct = .no ∧ e.refutes check_8ac7202f8442_41.conduct = .yes) ∧
    (review check_8ac7202f8442_41 e = .conflict ↔ eligible check_8ac7202f8442_41 e ∧
      e.confirms check_8ac7202f8442_41.conduct = .yes ∧ e.refutes check_8ac7202f8442_41.conduct = .yes) :=
  outcomes check_8ac7202f8442_41 e
example : tests check_8ac7202f8442_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第三十八条（节选）　选举委员会或者人民代表大会主席团应当向选民或者代表介绍代表候选人的情况。
应为事项正反记录核对
-/
def check_e172c3ca7463_38 : Rule :=
  ⟨"选举委员会或者人民代表大会主席团", .duty, "向选民或者代表介绍代表候选人的情况"⟩
theorem rule_e172c3ca7463_38 (e : Evidence) :
    (review check_e172c3ca7463_38 e = present check_e172c3ca7463_38.mode ↔ eligible check_e172c3ca7463_38 e ∧
      e.confirms check_e172c3ca7463_38.conduct = .yes ∧ e.refutes check_e172c3ca7463_38.conduct = .no) ∧
    (review check_e172c3ca7463_38 e = absent check_e172c3ca7463_38.mode ↔ eligible check_e172c3ca7463_38 e ∧
      e.confirms check_e172c3ca7463_38.conduct = .no ∧ e.refutes check_e172c3ca7463_38.conduct = .yes) ∧
    (review check_e172c3ca7463_38 e = .conflict ↔ eligible check_e172c3ca7463_38 e ∧
      e.confirms check_e172c3ca7463_38.conduct = .yes ∧ e.refutes check_e172c3ca7463_38.conduct = .yes) :=
  outcomes check_e172c3ca7463_38 e
example : tests check_e172c3ca7463_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第三十条（节选）　对不适宜包装的农产品，生产者和经营者应当采取附加标签、标识牌、标识带、说明书等形式，标明农产品的品名、产地、生产日期、保质期以及生产者或者经营者名称、地址、联系方式等内容。
应为事项正反记录核对
-/
def check_b94ffa642ef2_30 : Rule :=
  ⟨"对不适宜包装的农产品，生产者和经营者", .duty, "采取附加标签、标识牌、标识带、说明书等形式，标明农产品的品名、产地、生产日期、保质期以及生产者或者经营者名称、地址、联系方式等内容"⟩
theorem rule_b94ffa642ef2_30 (e : Evidence) :
    (review check_b94ffa642ef2_30 e = present check_b94ffa642ef2_30.mode ↔ eligible check_b94ffa642ef2_30 e ∧
      e.confirms check_b94ffa642ef2_30.conduct = .yes ∧ e.refutes check_b94ffa642ef2_30.conduct = .no) ∧
    (review check_b94ffa642ef2_30 e = absent check_b94ffa642ef2_30.mode ↔ eligible check_b94ffa642ef2_30 e ∧
      e.confirms check_b94ffa642ef2_30.conduct = .no ∧ e.refutes check_b94ffa642ef2_30.conduct = .yes) ∧
    (review check_b94ffa642ef2_30 e = .conflict ↔ eligible check_b94ffa642ef2_30 e ∧
      e.confirms check_b94ffa642ef2_30.conduct = .yes ∧ e.refutes check_b94ffa642ef2_30.conduct = .yes) :=
  outcomes check_b94ffa642ef2_30 e
example : tests check_b94ffa642ef2_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第十七条（节选）　有关专门委员会或者常务委员会工作机构应当根据年度监督工作计划中听取和审议专项工作报告的时间安排，按照职责分工制定具体工作方案。
应为事项正反记录核对
-/
def check_139da42093eb_17 : Rule :=
  ⟨"有关专门委员会或者常务委员会工作机构", .duty, "根据年度监督工作计划中听取和审议专项工作报告的时间安排，按照职责分工制定具体工作方案"⟩
theorem rule_139da42093eb_17 (e : Evidence) :
    (review check_139da42093eb_17 e = present check_139da42093eb_17.mode ↔ eligible check_139da42093eb_17 e ∧
      e.confirms check_139da42093eb_17.conduct = .yes ∧ e.refutes check_139da42093eb_17.conduct = .no) ∧
    (review check_139da42093eb_17 e = absent check_139da42093eb_17.mode ↔ eligible check_139da42093eb_17 e ∧
      e.confirms check_139da42093eb_17.conduct = .no ∧ e.refutes check_139da42093eb_17.conduct = .yes) ∧
    (review check_139da42093eb_17 e = .conflict ↔ eligible check_139da42093eb_17 e ∧
      e.confirms check_139da42093eb_17.conduct = .yes ∧ e.refutes check_139da42093eb_17.conduct = .yes) :=
  outcomes check_139da42093eb_17 e
example : tests check_139da42093eb_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第四十一条（节选）　常务委员会可以通过常务委员会机关网站和新闻媒体公开征集执法检查的议题建议。
可选事项正反记录核对
-/
def check_139da42093eb_41 : Rule :=
  ⟨"常务委员会", .choice, "通过常务委员会机关网站和新闻媒体公开征集执法检查的议题建议"⟩
theorem rule_139da42093eb_41 (e : Evidence) :
    (review check_139da42093eb_41 e = present check_139da42093eb_41.mode ↔ eligible check_139da42093eb_41 e ∧
      e.confirms check_139da42093eb_41.conduct = .yes ∧ e.refutes check_139da42093eb_41.conduct = .no) ∧
    (review check_139da42093eb_41 e = absent check_139da42093eb_41.mode ↔ eligible check_139da42093eb_41 e ∧
      e.confirms check_139da42093eb_41.conduct = .no ∧ e.refutes check_139da42093eb_41.conduct = .yes) ∧
    (review check_139da42093eb_41 e = .conflict ↔ eligible check_139da42093eb_41 e ∧
      e.confirms check_139da42093eb_41.conduct = .yes ∧ e.refutes check_139da42093eb_41.conduct = .yes) :=
  outcomes check_139da42093eb_41 e
example : tests check_139da42093eb_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第八条（节选）　居民委员会成员和社区党组织领导班子成员可以交叉任职。
可选事项正反记录核对
-/
def check_d2dd28b37cc8_8 : Rule :=
  ⟨"居民委员会成员和社区党组织领导班子成员", .choice, "交叉任职"⟩
theorem rule_d2dd28b37cc8_8 (e : Evidence) :
    (review check_d2dd28b37cc8_8 e = present check_d2dd28b37cc8_8.mode ↔ eligible check_d2dd28b37cc8_8 e ∧
      e.confirms check_d2dd28b37cc8_8.conduct = .yes ∧ e.refutes check_d2dd28b37cc8_8.conduct = .no) ∧
    (review check_d2dd28b37cc8_8 e = absent check_d2dd28b37cc8_8.mode ↔ eligible check_d2dd28b37cc8_8 e ∧
      e.confirms check_d2dd28b37cc8_8.conduct = .no ∧ e.refutes check_d2dd28b37cc8_8.conduct = .yes) ∧
    (review check_d2dd28b37cc8_8 e = .conflict ↔ eligible check_d2dd28b37cc8_8 e ∧
      e.confirms check_d2dd28b37cc8_8.conduct = .yes ∧ e.refutes check_d2dd28b37cc8_8.conduct = .yes) :=
  outcomes check_d2dd28b37cc8_8 e
example : tests check_d2dd28b37cc8_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第二十九条（节选）　居民代表应当占居民代表会议组成人员的五分之四以上。
应为事项正反记录核对
-/
def check_d2dd28b37cc8_29 : Rule :=
  ⟨"居民代表", .duty, "占居民代表会议组成人员的五分之四以上"⟩
theorem rule_d2dd28b37cc8_29 (e : Evidence) :
    (review check_d2dd28b37cc8_29 e = present check_d2dd28b37cc8_29.mode ↔ eligible check_d2dd28b37cc8_29 e ∧
      e.confirms check_d2dd28b37cc8_29.conduct = .yes ∧ e.refutes check_d2dd28b37cc8_29.conduct = .no) ∧
    (review check_d2dd28b37cc8_29 e = absent check_d2dd28b37cc8_29.mode ↔ eligible check_d2dd28b37cc8_29 e ∧
      e.confirms check_d2dd28b37cc8_29.conduct = .no ∧ e.refutes check_d2dd28b37cc8_29.conduct = .yes) ∧
    (review check_d2dd28b37cc8_29 e = .conflict ↔ eligible check_d2dd28b37cc8_29 e ∧
      e.confirms check_d2dd28b37cc8_29.conduct = .yes ∧ e.refutes check_d2dd28b37cc8_29.conduct = .yes) :=
  outcomes check_d2dd28b37cc8_29 e
example : tests check_d2dd28b37cc8_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第三十一条（节选）　居民应当遵守居民委员会的决议、居民自治章程和居民公约。
应为事项正反记录核对
-/
def check_d2dd28b37cc8_31 : Rule :=
  ⟨"居民", .duty, "遵守居民委员会的决议、居民自治章程和居民公约"⟩
theorem rule_d2dd28b37cc8_31 (e : Evidence) :
    (review check_d2dd28b37cc8_31 e = present check_d2dd28b37cc8_31.mode ↔ eligible check_d2dd28b37cc8_31 e ∧
      e.confirms check_d2dd28b37cc8_31.conduct = .yes ∧ e.refutes check_d2dd28b37cc8_31.conduct = .no) ∧
    (review check_d2dd28b37cc8_31 e = absent check_d2dd28b37cc8_31.mode ↔ eligible check_d2dd28b37cc8_31 e ∧
      e.confirms check_d2dd28b37cc8_31.conduct = .no ∧ e.refutes check_d2dd28b37cc8_31.conduct = .yes) ∧
    (review check_d2dd28b37cc8_31 e = .conflict ↔ eligible check_d2dd28b37cc8_31 e ∧
      e.confirms check_d2dd28b37cc8_31.conduct = .yes ∧ e.refutes check_d2dd28b37cc8_31.conduct = .yes) :=
  outcomes check_d2dd28b37cc8_31 e
example : tests check_d2dd28b37cc8_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第七条（节选）　有关行政监督部门不得向招标投标当事人、招标代理机构收取费用。
禁止事项正反记录核对
-/
def check_25a91bd07b24_7 : Rule :=
  ⟨"有关行政监督部门", .ban, "向招标投标当事人、招标代理机构收取费用"⟩
theorem rule_25a91bd07b24_7 (e : Evidence) :
    (review check_25a91bd07b24_7 e = present check_25a91bd07b24_7.mode ↔ eligible check_25a91bd07b24_7 e ∧
      e.confirms check_25a91bd07b24_7.conduct = .yes ∧ e.refutes check_25a91bd07b24_7.conduct = .no) ∧
    (review check_25a91bd07b24_7 e = absent check_25a91bd07b24_7.mode ↔ eligible check_25a91bd07b24_7 e ∧
      e.confirms check_25a91bd07b24_7.conduct = .no ∧ e.refutes check_25a91bd07b24_7.conduct = .yes) ∧
    (review check_25a91bd07b24_7 e = .conflict ↔ eligible check_25a91bd07b24_7 e ∧
      e.confirms check_25a91bd07b24_7.conduct = .yes ∧ e.refutes check_25a91bd07b24_7.conduct = .yes) :=
  outcomes check_25a91bd07b24_7 e
example : tests check_25a91bd07b24_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第八条（节选）　村民委员会成员和村党组织领导班子成员可以交叉任职。
可选事项正反记录核对
-/
def check_d0c5150030bb_8 : Rule :=
  ⟨"村民委员会成员和村党组织领导班子成员", .choice, "交叉任职"⟩
theorem rule_d0c5150030bb_8 (e : Evidence) :
    (review check_d0c5150030bb_8 e = present check_d0c5150030bb_8.mode ↔ eligible check_d0c5150030bb_8 e ∧
      e.confirms check_d0c5150030bb_8.conduct = .yes ∧ e.refutes check_d0c5150030bb_8.conduct = .no) ∧
    (review check_d0c5150030bb_8 e = absent check_d0c5150030bb_8.mode ↔ eligible check_d0c5150030bb_8 e ∧
      e.confirms check_d0c5150030bb_8.conduct = .no ∧ e.refutes check_d0c5150030bb_8.conduct = .yes) ∧
    (review check_d0c5150030bb_8 e = .conflict ↔ eligible check_d0c5150030bb_8 e ∧
      e.confirms check_d0c5150030bb_8.conduct = .yes ∧ e.refutes check_d0c5150030bb_8.conduct = .yes) :=
  outcomes check_d0c5150030bb_8 e
example : tests check_d0c5150030bb_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第九条（节选）　水土保持规划应当在水土流失调查结果及水土流失重点预防区和重点治理区划定的基础上，遵循统筹协调、分类指导的原则编制，并与土地利用总体规划、水资源规划、城乡规划和环境保护规划等相协调。
应为事项正反记录核对
-/
def check_2b68b592b27e_9 : Rule :=
  ⟨"水土保持规划", .duty, "在水土流失调查结果及水土流失重点预防区和重点治理区划定的基础上，遵循统筹协调、分类指导的原则编制，并与土地利用总体规划、水资源规划、城乡规划和环境保护规划等相协调"⟩
theorem rule_2b68b592b27e_9 (e : Evidence) :
    (review check_2b68b592b27e_9 e = present check_2b68b592b27e_9.mode ↔ eligible check_2b68b592b27e_9 e ∧
      e.confirms check_2b68b592b27e_9.conduct = .yes ∧ e.refutes check_2b68b592b27e_9.conduct = .no) ∧
    (review check_2b68b592b27e_9 e = absent check_2b68b592b27e_9.mode ↔ eligible check_2b68b592b27e_9 e ∧
      e.confirms check_2b68b592b27e_9.conduct = .no ∧ e.refutes check_2b68b592b27e_9.conduct = .yes) ∧
    (review check_2b68b592b27e_9 e = .conflict ↔ eligible check_2b68b592b27e_9 e ∧
      e.confirms check_2b68b592b27e_9.conduct = .yes ∧ e.refutes check_2b68b592b27e_9.conduct = .yes) :=
  outcomes check_2b68b592b27e_9 e
example : tests check_2b68b592b27e_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第十三条（节选）　专门经营不分装种子和受委托经营种子的经营者，应当到工商行政管理机关登记注册，办理营业执照。
应为事项正反记录核对
-/
def check_58f859f8a158_13 : Rule :=
  ⟨"专门经营不分装种子和受委托经营种子的经营者，", .duty, "到工商行政管理机关登记注册，办理营业执照"⟩
theorem rule_58f859f8a158_13 (e : Evidence) :
    (review check_58f859f8a158_13 e = present check_58f859f8a158_13.mode ↔ eligible check_58f859f8a158_13 e ∧
      e.confirms check_58f859f8a158_13.conduct = .yes ∧ e.refutes check_58f859f8a158_13.conduct = .no) ∧
    (review check_58f859f8a158_13 e = absent check_58f859f8a158_13.mode ↔ eligible check_58f859f8a158_13 e ∧
      e.confirms check_58f859f8a158_13.conduct = .no ∧ e.refutes check_58f859f8a158_13.conduct = .yes) ∧
    (review check_58f859f8a158_13 e = .conflict ↔ eligible check_58f859f8a158_13 e ∧
      e.confirms check_58f859f8a158_13.conduct = .yes ∧ e.refutes check_58f859f8a158_13.conduct = .yes) :=
  outcomes check_58f859f8a158_13 e
example : tests check_58f859f8a158_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第十五条（节选）　各级红十字会兴办的与其宗旨相符的社会福利事业，各级人民政府应当给予扶持，有关行政管理部门减收、免收管理费。
应为事项正反记录核对
-/
def check_43d84fba478b_15 : Rule :=
  ⟨"各级红十字会兴办的与其宗旨相符的社会福利事业，各级人民政府", .duty, "给予扶持，有关行政管理部门减收、免收管理费"⟩
theorem rule_43d84fba478b_15 (e : Evidence) :
    (review check_43d84fba478b_15 e = present check_43d84fba478b_15.mode ↔ eligible check_43d84fba478b_15 e ∧
      e.confirms check_43d84fba478b_15.conduct = .yes ∧ e.refutes check_43d84fba478b_15.conduct = .no) ∧
    (review check_43d84fba478b_15 e = absent check_43d84fba478b_15.mode ↔ eligible check_43d84fba478b_15 e ∧
      e.confirms check_43d84fba478b_15.conduct = .no ∧ e.refutes check_43d84fba478b_15.conduct = .yes) ∧
    (review check_43d84fba478b_15 e = .conflict ↔ eligible check_43d84fba478b_15 e ∧
      e.confirms check_43d84fba478b_15.conduct = .yes ∧ e.refutes check_43d84fba478b_15.conduct = .yes) :=
  outcomes check_43d84fba478b_15 e
example : tests check_43d84fba478b_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第二十二条（节选）　省人民政府水利、发展改革、自然资源、生态环境、农业农村等部门和黄河河务部门以及黄河流域有关设区的市人民政府应当以流域为单元，统筹推进伊洛河、沁河、金堤河、天然文岩渠等黄河主要支流生态整治修复、河湖水库清淤、水系连通，改善河湖水循环和水动力条件，提高黄河流域水资源承载能力。
应为事项正反记录核对
-/
def check_4cc19201a494_22 : Rule :=
  ⟨"省人民政府水利、发展改革、自然资源、生态环境、农业农村等部门和黄河河务部门以及黄河流域有关设区的市人民政府", .duty, "以流域为单元，统筹推进伊洛河、沁河、金堤河、天然文岩渠等黄河主要支流生态整治修复、河湖水库清淤、水系连通，改善河湖水循环和水动力条件，提高黄河流域水资源承载能力"⟩
theorem rule_4cc19201a494_22 (e : Evidence) :
    (review check_4cc19201a494_22 e = present check_4cc19201a494_22.mode ↔ eligible check_4cc19201a494_22 e ∧
      e.confirms check_4cc19201a494_22.conduct = .yes ∧ e.refutes check_4cc19201a494_22.conduct = .no) ∧
    (review check_4cc19201a494_22 e = absent check_4cc19201a494_22.mode ↔ eligible check_4cc19201a494_22 e ∧
      e.confirms check_4cc19201a494_22.conduct = .no ∧ e.refutes check_4cc19201a494_22.conduct = .yes) ∧
    (review check_4cc19201a494_22 e = .conflict ↔ eligible check_4cc19201a494_22 e ∧
      e.confirms check_4cc19201a494_22.conduct = .yes ∧ e.refutes check_4cc19201a494_22.conduct = .yes) :=
  outcomes check_4cc19201a494_22 e
example : tests check_4cc19201a494_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第三十五条（节选）　国有、集体矿山企业出售、转让探矿权、采矿权，或者以租赁经营方式、承包经营方式开采矿产资源的，应当采用招标方式进行。
应为事项正反记录核对
-/
def check_82a48a07c49f_35 : Rule :=
  ⟨"国有、集体矿山企业出售、转让探矿权、采矿权，或者以租赁经营方式、承包经营方式开采矿产资源的，", .duty, "采用招标方式进行"⟩
theorem rule_82a48a07c49f_35 (e : Evidence) :
    (review check_82a48a07c49f_35 e = present check_82a48a07c49f_35.mode ↔ eligible check_82a48a07c49f_35 e ∧
      e.confirms check_82a48a07c49f_35.conduct = .yes ∧ e.refutes check_82a48a07c49f_35.conduct = .no) ∧
    (review check_82a48a07c49f_35 e = absent check_82a48a07c49f_35.mode ↔ eligible check_82a48a07c49f_35 e ∧
      e.confirms check_82a48a07c49f_35.conduct = .no ∧ e.refutes check_82a48a07c49f_35.conduct = .yes) ∧
    (review check_82a48a07c49f_35 e = .conflict ↔ eligible check_82a48a07c49f_35 e ∧
      e.confirms check_82a48a07c49f_35.conduct = .yes ∧ e.refutes check_82a48a07c49f_35.conduct = .yes) :=
  outcomes check_82a48a07c49f_35 e
example : tests check_82a48a07c49f_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第二十七条（节选）　民族教育专项补助资金应当专款专用，帮助民族学校改善办学条件，提高教育质量。
应为事项正反记录核对
-/
def check_07f843d22685_27 : Rule :=
  ⟨"民族教育专项补助资金", .duty, "专款专用，帮助民族学校改善办学条件，提高教育质量"⟩
theorem rule_07f843d22685_27 (e : Evidence) :
    (review check_07f843d22685_27 e = present check_07f843d22685_27.mode ↔ eligible check_07f843d22685_27 e ∧
      e.confirms check_07f843d22685_27.conduct = .yes ∧ e.refutes check_07f843d22685_27.conduct = .no) ∧
    (review check_07f843d22685_27 e = absent check_07f843d22685_27.mode ↔ eligible check_07f843d22685_27 e ∧
      e.confirms check_07f843d22685_27.conduct = .no ∧ e.refutes check_07f843d22685_27.conduct = .yes) ∧
    (review check_07f843d22685_27 e = .conflict ↔ eligible check_07f843d22685_27 e ∧
      e.confirms check_07f843d22685_27.conduct = .yes ∧ e.refutes check_07f843d22685_27.conduct = .yes) :=
  outcomes check_07f843d22685_27 e
example : tests check_07f843d22685_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第三十一条（节选）　在有清真饮食习惯的少数民族人口较多的城镇街道和企业、事业单位，应当根据实际情况兴办民族托儿所和幼儿园。
应为事项正反记录核对
-/
def check_07f843d22685_31 : Rule :=
  ⟨"在有清真饮食习惯的少数民族人口较多的城镇街道和企业、事业单位，", .duty, "根据实际情况兴办民族托儿所和幼儿园"⟩
theorem rule_07f843d22685_31 (e : Evidence) :
    (review check_07f843d22685_31 e = present check_07f843d22685_31.mode ↔ eligible check_07f843d22685_31 e ∧
      e.confirms check_07f843d22685_31.conduct = .yes ∧ e.refutes check_07f843d22685_31.conduct = .no) ∧
    (review check_07f843d22685_31 e = absent check_07f843d22685_31.mode ↔ eligible check_07f843d22685_31 e ∧
      e.confirms check_07f843d22685_31.conduct = .no ∧ e.refutes check_07f843d22685_31.conduct = .yes) ∧
    (review check_07f843d22685_31 e = .conflict ↔ eligible check_07f843d22685_31 e ∧
      e.confirms check_07f843d22685_31.conduct = .yes ∧ e.refutes check_07f843d22685_31.conduct = .yes) :=
  outcomes check_07f843d22685_31 e
example : tests check_07f843d22685_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第五十四条（节选）　县级以上人民政府设立的产业扶持、科技创新、生态环保等专项资金应当向开发区倾斜。
应为事项正反记录核对
-/
def check_1674a4dea68b_54 : Rule :=
  ⟨"县级以上人民政府设立的产业扶持、科技创新、生态环保等专项资金", .duty, "向开发区倾斜"⟩
theorem rule_1674a4dea68b_54 (e : Evidence) :
    (review check_1674a4dea68b_54 e = present check_1674a4dea68b_54.mode ↔ eligible check_1674a4dea68b_54 e ∧
      e.confirms check_1674a4dea68b_54.conduct = .yes ∧ e.refutes check_1674a4dea68b_54.conduct = .no) ∧
    (review check_1674a4dea68b_54 e = absent check_1674a4dea68b_54.mode ↔ eligible check_1674a4dea68b_54 e ∧
      e.confirms check_1674a4dea68b_54.conduct = .no ∧ e.refutes check_1674a4dea68b_54.conduct = .yes) ∧
    (review check_1674a4dea68b_54 e = .conflict ↔ eligible check_1674a4dea68b_54 e ∧
      e.confirms check_1674a4dea68b_54.conduct = .yes ∧ e.refutes check_1674a4dea68b_54.conduct = .yes) :=
  outcomes check_1674a4dea68b_54 e
example : tests check_1674a4dea68b_54 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第三条（节选）　扶贫开发应当坚持创新、协调、绿色、开放、共享的发展理念，遵循政府主导、社会参与、多元投入、因地制宜、分类指导、精准扶贫、精准脱贫的原则，实行开发式扶贫和保障式扶贫相结合，扶贫同扶志、扶智相结合，实现脱真贫、真脱贫。
应为事项正反记录核对
-/
def check_67d22869f36d_3 : Rule :=
  ⟨"扶贫开发", .duty, "坚持创新、协调、绿色、开放、共享的发展理念，遵循政府主导、社会参与、多元投入、因地制宜、分类指导、精准扶贫、精准脱贫的原则，实行开发式扶贫和保障式扶贫相结合，扶贫同扶志、扶智相结合，实现脱真贫、真脱贫"⟩
theorem rule_67d22869f36d_3 (e : Evidence) :
    (review check_67d22869f36d_3 e = present check_67d22869f36d_3.mode ↔ eligible check_67d22869f36d_3 e ∧
      e.confirms check_67d22869f36d_3.conduct = .yes ∧ e.refutes check_67d22869f36d_3.conduct = .no) ∧
    (review check_67d22869f36d_3 e = absent check_67d22869f36d_3.mode ↔ eligible check_67d22869f36d_3 e ∧
      e.confirms check_67d22869f36d_3.conduct = .no ∧ e.refutes check_67d22869f36d_3.conduct = .yes) ∧
    (review check_67d22869f36d_3 e = .conflict ↔ eligible check_67d22869f36d_3 e ∧
      e.confirms check_67d22869f36d_3.conduct = .yes ∧ e.refutes check_67d22869f36d_3.conduct = .yes) :=
  outcomes check_67d22869f36d_3 e
example : tests check_67d22869f36d_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第五十七条（节选）　社会扶贫资金应当按照帮扶单位或者捐助者的意愿使用，及时向帮扶单位或者捐助者反馈使用情况，并依照有关法律、法规进行管理和监督。
应为事项正反记录核对
-/
def check_67d22869f36d_57 : Rule :=
  ⟨"社会扶贫资金", .duty, "按照帮扶单位或者捐助者的意愿使用，及时向帮扶单位或者捐助者反馈使用情况，并依照有关法律、法规进行管理和监督"⟩
theorem rule_67d22869f36d_57 (e : Evidence) :
    (review check_67d22869f36d_57 e = present check_67d22869f36d_57.mode ↔ eligible check_67d22869f36d_57 e ∧
      e.confirms check_67d22869f36d_57.conduct = .yes ∧ e.refutes check_67d22869f36d_57.conduct = .no) ∧
    (review check_67d22869f36d_57 e = absent check_67d22869f36d_57.mode ↔ eligible check_67d22869f36d_57 e ∧
      e.confirms check_67d22869f36d_57.conduct = .no ∧ e.refutes check_67d22869f36d_57.conduct = .yes) ∧
    (review check_67d22869f36d_57 e = .conflict ↔ eligible check_67d22869f36d_57 e ∧
      e.confirms check_67d22869f36d_57.conduct = .yes ∧ e.refutes check_67d22869f36d_57.conduct = .yes) :=
  outcomes check_67d22869f36d_57 e
example : tests check_67d22869f36d_57 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第二十六条（节选）　拨付政府非税收入资金应当按照国库管理制度实行国库集中支付，提高资金拨付效率。
应为事项正反记录核对
-/
def check_f9862573d194_26 : Rule :=
  ⟨"拨付政府非税收入资金", .duty, "按照国库管理制度实行国库集中支付，提高资金拨付效率"⟩
theorem rule_f9862573d194_26 (e : Evidence) :
    (review check_f9862573d194_26 e = present check_f9862573d194_26.mode ↔ eligible check_f9862573d194_26 e ∧
      e.confirms check_f9862573d194_26.conduct = .yes ∧ e.refutes check_f9862573d194_26.conduct = .no) ∧
    (review check_f9862573d194_26 e = absent check_f9862573d194_26.mode ↔ eligible check_f9862573d194_26 e ∧
      e.confirms check_f9862573d194_26.conduct = .no ∧ e.refutes check_f9862573d194_26.conduct = .yes) ∧
    (review check_f9862573d194_26 e = .conflict ↔ eligible check_f9862573d194_26 e ∧
      e.confirms check_f9862573d194_26.conduct = .yes ∧ e.refutes check_f9862573d194_26.conduct = .yes) :=
  outcomes check_f9862573d194_26 e
example : tests check_f9862573d194_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第二十三条（节选）　公共数据提供单位应当按照需求导向、分类分级、统一标准、安全可控、便捷高效的原则共享开放公共数据，注明数据共享的条件和方式，并按照规定逐步扩大公共数据开放范围。
应为事项正反记录核对
-/
def check_377cd21f679c_23 : Rule :=
  ⟨"公共数据提供单位", .duty, "按照需求导向、分类分级、统一标准、安全可控、便捷高效的原则共享开放公共数据，注明数据共享的条件和方式，并按照规定逐步扩大公共数据开放范围"⟩
theorem rule_377cd21f679c_23 (e : Evidence) :
    (review check_377cd21f679c_23 e = present check_377cd21f679c_23.mode ↔ eligible check_377cd21f679c_23 e ∧
      e.confirms check_377cd21f679c_23.conduct = .yes ∧ e.refutes check_377cd21f679c_23.conduct = .no) ∧
    (review check_377cd21f679c_23 e = absent check_377cd21f679c_23.mode ↔ eligible check_377cd21f679c_23 e ∧
      e.confirms check_377cd21f679c_23.conduct = .no ∧ e.refutes check_377cd21f679c_23.conduct = .yes) ∧
    (review check_377cd21f679c_23 e = .conflict ↔ eligible check_377cd21f679c_23 e ∧
      e.confirms check_377cd21f679c_23.conduct = .yes ∧ e.refutes check_377cd21f679c_23.conduct = .yes) :=
  outcomes check_377cd21f679c_23 e
example : tests check_377cd21f679c_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第四条（节选）　文明行为促进工作应当坚持党的全面领导，深入学习贯彻习近平新时代中国特色社会主义思想，坚持以人民为中心，遵循规范与倡导相结合、政府主导与社会共治相结合、重点治理与统筹推进相结合、激励与惩戒相结合的原则。
应为事项正反记录核对
-/
def check_ac54bbdeaf28_4 : Rule :=
  ⟨"文明行为促进工作", .duty, "坚持党的全面领导，深入学习贯彻习近平新时代中国特色社会主义思想，坚持以人民为中心，遵循规范与倡导相结合、政府主导与社会共治相结合、重点治理与统筹推进相结合、激励与惩戒相结合的原则"⟩
theorem rule_ac54bbdeaf28_4 (e : Evidence) :
    (review check_ac54bbdeaf28_4 e = present check_ac54bbdeaf28_4.mode ↔ eligible check_ac54bbdeaf28_4 e ∧
      e.confirms check_ac54bbdeaf28_4.conduct = .yes ∧ e.refutes check_ac54bbdeaf28_4.conduct = .no) ∧
    (review check_ac54bbdeaf28_4 e = absent check_ac54bbdeaf28_4.mode ↔ eligible check_ac54bbdeaf28_4 e ∧
      e.confirms check_ac54bbdeaf28_4.conduct = .no ∧ e.refutes check_ac54bbdeaf28_4.conduct = .yes) ∧
    (review check_ac54bbdeaf28_4 e = .conflict ↔ eligible check_ac54bbdeaf28_4 e ∧
      e.confirms check_ac54bbdeaf28_4.conduct = .yes ∧ e.refutes check_ac54bbdeaf28_4.conduct = .yes) :=
  outcomes check_ac54bbdeaf28_4 e
example : tests check_ac54bbdeaf28_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文节选
第九条（节选）　潞简王墓保护区域由新乡市人民政府设置保护标志和界桩，任何单位和个人不得擅自移动和破坏。
禁止事项正反记录核对
-/
def check_380f58847a3a_9 : Rule :=
  ⟨"潞简王墓保护区域由新乡市人民政府设置保护标志和界桩，任何单位和个人", .ban, "擅自移动和破坏"⟩
theorem rule_380f58847a3a_9 (e : Evidence) :
    (review check_380f58847a3a_9 e = present check_380f58847a3a_9.mode ↔ eligible check_380f58847a3a_9 e ∧
      e.confirms check_380f58847a3a_9.conduct = .yes ∧ e.refutes check_380f58847a3a_9.conduct = .no) ∧
    (review check_380f58847a3a_9 e = absent check_380f58847a3a_9.mode ↔ eligible check_380f58847a3a_9 e ∧
      e.confirms check_380f58847a3a_9.conduct = .no ∧ e.refutes check_380f58847a3a_9.conduct = .yes) ∧
    (review check_380f58847a3a_9 e = .conflict ↔ eligible check_380f58847a3a_9 e ∧
      e.confirms check_380f58847a3a_9.conduct = .yes ∧ e.refutes check_380f58847a3a_9.conduct = .yes) :=
  outcomes check_380f58847a3a_9 e
example : tests check_380f58847a3a_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第三条（节选）　旅游业发展应当发挥资源优势，突出地方特色，坚持政府引导、社会参与、市场运作、行业自律的原则，实现社会效益、经济效益和生态效益相统一。
应为事项正反记录核对
-/
def check_3a12a0ee0679_3 : Rule :=
  ⟨"旅游业发展", .duty, "发挥资源优势，突出地方特色，坚持政府引导、社会参与、市场运作、行业自律的原则，实现社会效益、经济效益和生态效益相统一"⟩
theorem rule_3a12a0ee0679_3 (e : Evidence) :
    (review check_3a12a0ee0679_3 e = present check_3a12a0ee0679_3.mode ↔ eligible check_3a12a0ee0679_3 e ∧
      e.confirms check_3a12a0ee0679_3.conduct = .yes ∧ e.refutes check_3a12a0ee0679_3.conduct = .no) ∧
    (review check_3a12a0ee0679_3 e = absent check_3a12a0ee0679_3.mode ↔ eligible check_3a12a0ee0679_3 e ∧
      e.confirms check_3a12a0ee0679_3.conduct = .no ∧ e.refutes check_3a12a0ee0679_3.conduct = .yes) ∧
    (review check_3a12a0ee0679_3 e = .conflict ↔ eligible check_3a12a0ee0679_3 e ∧
      e.confirms check_3a12a0ee0679_3.conduct = .yes ∧ e.refutes check_3a12a0ee0679_3.conduct = .yes) :=
  outcomes check_3a12a0ee0679_3 e
example : tests check_3a12a0ee0679_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第二十三条（节选）　各级人民政府及有关部门对保护利用林地资源发展林业的，应当给予扶持。
应为事项正反记录核对
-/
def check_d27e3fa95473_23 : Rule :=
  ⟨"各级人民政府及有关部门对保护利用林地资源发展林业的，", .duty, "给予扶持"⟩
theorem rule_d27e3fa95473_23 (e : Evidence) :
    (review check_d27e3fa95473_23 e = present check_d27e3fa95473_23.mode ↔ eligible check_d27e3fa95473_23 e ∧
      e.confirms check_d27e3fa95473_23.conduct = .yes ∧ e.refutes check_d27e3fa95473_23.conduct = .no) ∧
    (review check_d27e3fa95473_23 e = absent check_d27e3fa95473_23.mode ↔ eligible check_d27e3fa95473_23 e ∧
      e.confirms check_d27e3fa95473_23.conduct = .no ∧ e.refutes check_d27e3fa95473_23.conduct = .yes) ∧
    (review check_d27e3fa95473_23 e = .conflict ↔ eligible check_d27e3fa95473_23 e ∧
      e.confirms check_d27e3fa95473_23.conduct = .yes ∧ e.refutes check_d27e3fa95473_23.conduct = .yes) :=
  outcomes check_d27e3fa95473_23 e
example : tests check_d27e3fa95473_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第四十二条（节选）　省、设区的市人民政府标准化行政主管部门应当对地方标准项目计划执行情况进行跟踪检查，对同级人民政府有关行政主管部门开展地方标准评估、复审等情况进行指导。
应为事项正反记录核对
-/
def check_e1751eec006a_42 : Rule :=
  ⟨"省、设区的市人民政府标准化行政主管部门", .duty, "对地方标准项目计划执行情况进行跟踪检查，对同级人民政府有关行政主管部门开展地方标准评估、复审等情况进行指导"⟩
theorem rule_e1751eec006a_42 (e : Evidence) :
    (review check_e1751eec006a_42 e = present check_e1751eec006a_42.mode ↔ eligible check_e1751eec006a_42 e ∧
      e.confirms check_e1751eec006a_42.conduct = .yes ∧ e.refutes check_e1751eec006a_42.conduct = .no) ∧
    (review check_e1751eec006a_42 e = absent check_e1751eec006a_42.mode ↔ eligible check_e1751eec006a_42 e ∧
      e.confirms check_e1751eec006a_42.conduct = .no ∧ e.refutes check_e1751eec006a_42.conduct = .yes) ∧
    (review check_e1751eec006a_42 e = .conflict ↔ eligible check_e1751eec006a_42 e ∧
      e.confirms check_e1751eec006a_42.conduct = .yes ∧ e.refutes check_e1751eec006a_42.conduct = .yes) :=
  outcomes check_e1751eec006a_42 e
example : tests check_e1751eec006a_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第三条（节选）　殡葬活动及其管理必须积极地、有步骤地实行火葬，改革土葬，节约殡葬用地，革除丧葬陋俗，提倡文明节俭办丧事。
应为事项正反记录核对
-/
def check_64bafba1d763_3 : Rule :=
  ⟨"殡葬活动及其管理", .duty, "积极地、有步骤地实行火葬，改革土葬，节约殡葬用地，革除丧葬陋俗，提倡文明节俭办丧事"⟩
theorem rule_64bafba1d763_3 (e : Evidence) :
    (review check_64bafba1d763_3 e = present check_64bafba1d763_3.mode ↔ eligible check_64bafba1d763_3 e ∧
      e.confirms check_64bafba1d763_3.conduct = .yes ∧ e.refutes check_64bafba1d763_3.conduct = .no) ∧
    (review check_64bafba1d763_3 e = absent check_64bafba1d763_3.mode ↔ eligible check_64bafba1d763_3 e ∧
      e.confirms check_64bafba1d763_3.conduct = .no ∧ e.refutes check_64bafba1d763_3.conduct = .yes) ∧
    (review check_64bafba1d763_3 e = .conflict ↔ eligible check_64bafba1d763_3 e ∧
      e.confirms check_64bafba1d763_3.conduct = .yes ∧ e.refutes check_64bafba1d763_3.conduct = .yes) :=
  outcomes check_64bafba1d763_3 e
example : tests check_64bafba1d763_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第二十五条（节选）　确因国家或者地方重要工程建设需要在水文测验河段保护范围内修建工程设施，建设单位应当在工程立项前报省人民政府水行政主管部门审查并签署意见。
应为事项正反记录核对
-/
def check_458597ad7836_25 : Rule :=
  ⟨"确因国家或者地方重要工程建设需要在水文测验河段保护范围内修建工程设施，建设单位", .duty, "在工程立项前报省人民政府水行政主管部门审查并签署意见"⟩
theorem rule_458597ad7836_25 (e : Evidence) :
    (review check_458597ad7836_25 e = present check_458597ad7836_25.mode ↔ eligible check_458597ad7836_25 e ∧
      e.confirms check_458597ad7836_25.conduct = .yes ∧ e.refutes check_458597ad7836_25.conduct = .no) ∧
    (review check_458597ad7836_25 e = absent check_458597ad7836_25.mode ↔ eligible check_458597ad7836_25 e ∧
      e.confirms check_458597ad7836_25.conduct = .no ∧ e.refutes check_458597ad7836_25.conduct = .yes) ∧
    (review check_458597ad7836_25 e = .conflict ↔ eligible check_458597ad7836_25 e ∧
      e.confirms check_458597ad7836_25.conduct = .yes ∧ e.refutes check_458597ad7836_25.conduct = .yes) :=
  outcomes check_458597ad7836_25 e
example : tests check_458597ad7836_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第三十五条（节选）　受援人因办理法律援助事项需要公证、司法鉴定的，公证机构、司法鉴定机构应当按照规定减收或者免收公证费、鉴定费。
应为事项正反记录核对
-/
def check_72ee10df47e5_35 : Rule :=
  ⟨"受援人因办理法律援助事项需要公证、司法鉴定的，公证机构、司法鉴定机构", .duty, "按照规定减收或者免收公证费、鉴定费"⟩
theorem rule_72ee10df47e5_35 (e : Evidence) :
    (review check_72ee10df47e5_35 e = present check_72ee10df47e5_35.mode ↔ eligible check_72ee10df47e5_35 e ∧
      e.confirms check_72ee10df47e5_35.conduct = .yes ∧ e.refutes check_72ee10df47e5_35.conduct = .no) ∧
    (review check_72ee10df47e5_35 e = absent check_72ee10df47e5_35.mode ↔ eligible check_72ee10df47e5_35 e ∧
      e.confirms check_72ee10df47e5_35.conduct = .no ∧ e.refutes check_72ee10df47e5_35.conduct = .yes) ∧
    (review check_72ee10df47e5_35 e = .conflict ↔ eligible check_72ee10df47e5_35 e ∧
      e.confirms check_72ee10df47e5_35.conduct = .yes ∧ e.refutes check_72ee10df47e5_35.conduct = .yes) :=
  outcomes check_72ee10df47e5_35 e
example : tests check_72ee10df47e5_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第三十六条（节选）　对任何干涉法律援助人员履行职责的行为，法律援助人员有权拒绝，并按照规定如实记录和报告。
权利行使正反记录核对
-/
def check_72ee10df47e5_36 : Rule :=
  ⟨"对任何干涉法律援助人员履行职责的行为，法律援助人员", .right, "拒绝，并按照规定如实记录和报告"⟩
theorem rule_72ee10df47e5_36 (e : Evidence) :
    (review check_72ee10df47e5_36 e = present check_72ee10df47e5_36.mode ↔ eligible check_72ee10df47e5_36 e ∧
      e.confirms check_72ee10df47e5_36.conduct = .yes ∧ e.refutes check_72ee10df47e5_36.conduct = .no) ∧
    (review check_72ee10df47e5_36 e = absent check_72ee10df47e5_36.mode ↔ eligible check_72ee10df47e5_36 e ∧
      e.confirms check_72ee10df47e5_36.conduct = .no ∧ e.refutes check_72ee10df47e5_36.conduct = .yes) ∧
    (review check_72ee10df47e5_36 e = .conflict ↔ eligible check_72ee10df47e5_36 e ∧
      e.confirms check_72ee10df47e5_36.conduct = .yes ∧ e.refutes check_72ee10df47e5_36.conduct = .yes) :=
  outcomes check_72ee10df47e5_36 e
example : tests check_72ee10df47e5_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第三条（节选）　涉案财物管理工作应当坚持办案与管理相分离、财物上缴与经费保障相分离，公正与效率相统一、改革创新与于法有据相统一的原则。
应为事项正反记录核对
-/
def check_7a7a9e3bc31f_3 : Rule :=
  ⟨"涉案财物管理工作", .duty, "坚持办案与管理相分离、财物上缴与经费保障相分离，公正与效率相统一、改革创新与于法有据相统一的原则"⟩
theorem rule_7a7a9e3bc31f_3 (e : Evidence) :
    (review check_7a7a9e3bc31f_3 e = present check_7a7a9e3bc31f_3.mode ↔ eligible check_7a7a9e3bc31f_3 e ∧
      e.confirms check_7a7a9e3bc31f_3.conduct = .yes ∧ e.refutes check_7a7a9e3bc31f_3.conduct = .no) ∧
    (review check_7a7a9e3bc31f_3 e = absent check_7a7a9e3bc31f_3.mode ↔ eligible check_7a7a9e3bc31f_3 e ∧
      e.confirms check_7a7a9e3bc31f_3.conduct = .no ∧ e.refutes check_7a7a9e3bc31f_3.conduct = .yes) ∧
    (review check_7a7a9e3bc31f_3 e = .conflict ↔ eligible check_7a7a9e3bc31f_3 e ∧
      e.confirms check_7a7a9e3bc31f_3.conduct = .yes ∧ e.refutes check_7a7a9e3bc31f_3.conduct = .yes) :=
  outcomes check_7a7a9e3bc31f_3 e
example : tests check_7a7a9e3bc31f_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第二十八条（节选）　价格认定机构受理复核后，应当指定两名以上价格认定人员办理复核，三十日内作出复核决定。
应为事项正反记录核对
-/
def check_7a7a9e3bc31f_28 : Rule :=
  ⟨"价格认定机构受理复核后，", .duty, "指定两名以上价格认定人员办理复核，三十日内作出复核决定"⟩
theorem rule_7a7a9e3bc31f_28 (e : Evidence) :
    (review check_7a7a9e3bc31f_28 e = present check_7a7a9e3bc31f_28.mode ↔ eligible check_7a7a9e3bc31f_28 e ∧
      e.confirms check_7a7a9e3bc31f_28.conduct = .yes ∧ e.refutes check_7a7a9e3bc31f_28.conduct = .no) ∧
    (review check_7a7a9e3bc31f_28 e = absent check_7a7a9e3bc31f_28.mode ↔ eligible check_7a7a9e3bc31f_28 e ∧
      e.confirms check_7a7a9e3bc31f_28.conduct = .no ∧ e.refutes check_7a7a9e3bc31f_28.conduct = .yes) ∧
    (review check_7a7a9e3bc31f_28 e = .conflict ↔ eligible check_7a7a9e3bc31f_28 e ∧
      e.confirms check_7a7a9e3bc31f_28.conduct = .yes ∧ e.refutes check_7a7a9e3bc31f_28.conduct = .yes) :=
  outcomes check_7a7a9e3bc31f_28 e
example : tests check_7a7a9e3bc31f_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第二十一条（节选）　对尚未建立自然保护区、湿地公园的一般湿地，所在地县级以上人民政府应当根据湿地保护实际情况，采取必要的管理和技术措施，保持湿地的自然特性和生态特征，防止湿地面积减少和生态功能退化。
应为事项正反记录核对
-/
def check_759913f3cad4_21 : Rule :=
  ⟨"对尚未建立自然保护区、湿地公园的一般湿地，所在地县级以上人民政府", .duty, "根据湿地保护实际情况，采取必要的管理和技术措施，保持湿地的自然特性和生态特征，防止湿地面积减少和生态功能退化"⟩
theorem rule_759913f3cad4_21 (e : Evidence) :
    (review check_759913f3cad4_21 e = present check_759913f3cad4_21.mode ↔ eligible check_759913f3cad4_21 e ∧
      e.confirms check_759913f3cad4_21.conduct = .yes ∧ e.refutes check_759913f3cad4_21.conduct = .no) ∧
    (review check_759913f3cad4_21 e = absent check_759913f3cad4_21.mode ↔ eligible check_759913f3cad4_21 e ∧
      e.confirms check_759913f3cad4_21.conduct = .no ∧ e.refutes check_759913f3cad4_21.conduct = .yes) ∧
    (review check_759913f3cad4_21 e = .conflict ↔ eligible check_759913f3cad4_21 e ∧
      e.confirms check_759913f3cad4_21.conduct = .yes ∧ e.refutes check_759913f3cad4_21.conduct = .yes) :=
  outcomes check_759913f3cad4_21 e
example : tests check_759913f3cad4_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第四十六条（节选）　建设单位在办理商品房预售许可或者现房销售备案前，应当按照划定的物业管理区域，通过招投标方式选聘物业服务企业，签订前期物业服务合同，提供前期物业服务。
应为事项正反记录核对
-/
def check_f97e84ca3def_46 : Rule :=
  ⟨"建设单位在办理商品房预售许可或者现房销售备案前，", .duty, "按照划定的物业管理区域，通过招投标方式选聘物业服务企业，签订前期物业服务合同，提供前期物业服务"⟩
theorem rule_f97e84ca3def_46 (e : Evidence) :
    (review check_f97e84ca3def_46 e = present check_f97e84ca3def_46.mode ↔ eligible check_f97e84ca3def_46 e ∧
      e.confirms check_f97e84ca3def_46.conduct = .yes ∧ e.refutes check_f97e84ca3def_46.conduct = .no) ∧
    (review check_f97e84ca3def_46 e = absent check_f97e84ca3def_46.mode ↔ eligible check_f97e84ca3def_46 e ∧
      e.confirms check_f97e84ca3def_46.conduct = .no ∧ e.refutes check_f97e84ca3def_46.conduct = .yes) ∧
    (review check_f97e84ca3def_46 e = .conflict ↔ eligible check_f97e84ca3def_46 e ∧
      e.confirms check_f97e84ca3def_46.conduct = .yes ∧ e.refutes check_f97e84ca3def_46.conduct = .yes) :=
  outcomes check_f97e84ca3def_46 e
example : tests check_f97e84ca3def_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第三条（节选）　促进畜牧业高质量发展应当坚持因地制宜、科学规划，龙头带动、集群发展，规模为主、分散补充，绿色低碳、创新引领，安全优先、质效并重的原则。
应为事项正反记录核对
-/
def check_f4d2cdaac189_3 : Rule :=
  ⟨"促进畜牧业高质量发展", .duty, "坚持因地制宜、科学规划，龙头带动、集群发展，规模为主、分散补充，绿色低碳、创新引领，安全优先、质效并重的原则"⟩
theorem rule_f4d2cdaac189_3 (e : Evidence) :
    (review check_f4d2cdaac189_3 e = present check_f4d2cdaac189_3.mode ↔ eligible check_f4d2cdaac189_3 e ∧
      e.confirms check_f4d2cdaac189_3.conduct = .yes ∧ e.refutes check_f4d2cdaac189_3.conduct = .no) ∧
    (review check_f4d2cdaac189_3 e = absent check_f4d2cdaac189_3.mode ↔ eligible check_f4d2cdaac189_3 e ∧
      e.confirms check_f4d2cdaac189_3.conduct = .no ∧ e.refutes check_f4d2cdaac189_3.conduct = .yes) ∧
    (review check_f4d2cdaac189_3 e = .conflict ↔ eligible check_f4d2cdaac189_3 e ∧
      e.confirms check_f4d2cdaac189_3.conduct = .yes ∧ e.refutes check_f4d2cdaac189_3.conduct = .yes) :=
  outcomes check_f4d2cdaac189_3 e
example : tests check_f4d2cdaac189_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第三十六条（节选）　人民法院应当积极推行智能化诉讼风险评估，对婚姻家庭、抚养继承、劳动争议、民间借贷等纠纷提供评估服务，引导当事人合理选择矛盾纠纷化解途径。
应为事项正反记录核对
-/
def check_2b4ffb3c0643_36 : Rule :=
  ⟨"人民法院", .duty, "积极推行智能化诉讼风险评估，对婚姻家庭、抚养继承、劳动争议、民间借贷等纠纷提供评估服务，引导当事人合理选择矛盾纠纷化解途径"⟩
theorem rule_2b4ffb3c0643_36 (e : Evidence) :
    (review check_2b4ffb3c0643_36 e = present check_2b4ffb3c0643_36.mode ↔ eligible check_2b4ffb3c0643_36 e ∧
      e.confirms check_2b4ffb3c0643_36.conduct = .yes ∧ e.refutes check_2b4ffb3c0643_36.conduct = .no) ∧
    (review check_2b4ffb3c0643_36 e = absent check_2b4ffb3c0643_36.mode ↔ eligible check_2b4ffb3c0643_36 e ∧
      e.confirms check_2b4ffb3c0643_36.conduct = .no ∧ e.refutes check_2b4ffb3c0643_36.conduct = .yes) ∧
    (review check_2b4ffb3c0643_36 e = .conflict ↔ eligible check_2b4ffb3c0643_36 e ∧
      e.confirms check_2b4ffb3c0643_36.conduct = .yes ∧ e.refutes check_2b4ffb3c0643_36.conduct = .yes) :=
  outcomes check_2b4ffb3c0643_36 e
example : tests check_2b4ffb3c0643_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第三十七条（节选）　人民法院应当畅通司法确认渠道，完善相关审查程序和考核机制，加强调解协议司法确认工作，并通过在线司法确认等方式，提高司法确认效率。
应为事项正反记录核对
-/
def check_2b4ffb3c0643_37 : Rule :=
  ⟨"人民法院", .duty, "畅通司法确认渠道，完善相关审查程序和考核机制，加强调解协议司法确认工作，并通过在线司法确认等方式，提高司法确认效率"⟩
theorem rule_2b4ffb3c0643_37 (e : Evidence) :
    (review check_2b4ffb3c0643_37 e = present check_2b4ffb3c0643_37.mode ↔ eligible check_2b4ffb3c0643_37 e ∧
      e.confirms check_2b4ffb3c0643_37.conduct = .yes ∧ e.refutes check_2b4ffb3c0643_37.conduct = .no) ∧
    (review check_2b4ffb3c0643_37 e = absent check_2b4ffb3c0643_37.mode ↔ eligible check_2b4ffb3c0643_37 e ∧
      e.confirms check_2b4ffb3c0643_37.conduct = .no ∧ e.refutes check_2b4ffb3c0643_37.conduct = .yes) ∧
    (review check_2b4ffb3c0643_37 e = .conflict ↔ eligible check_2b4ffb3c0643_37 e ∧
      e.confirms check_2b4ffb3c0643_37.conduct = .yes ∧ e.refutes check_2b4ffb3c0643_37.conduct = .yes) :=
  outcomes check_2b4ffb3c0643_37 e
example : tests check_2b4ffb3c0643_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第十八条（节选）　高等院校、社会科学研究机构应当结合学科优势，组织、指导、支持本单位社会科学工作者开展社会科学普及和研究成果的推广应用，面向公众举办讲座、提供咨询，发挥示范带动作用。
应为事项正反记录核对
-/
def check_6dc7fcfb8e83_18 : Rule :=
  ⟨"高等院校、社会科学研究机构", .duty, "结合学科优势，组织、指导、支持本单位社会科学工作者开展社会科学普及和研究成果的推广应用，面向公众举办讲座、提供咨询，发挥示范带动作用"⟩
theorem rule_6dc7fcfb8e83_18 (e : Evidence) :
    (review check_6dc7fcfb8e83_18 e = present check_6dc7fcfb8e83_18.mode ↔ eligible check_6dc7fcfb8e83_18 e ∧
      e.confirms check_6dc7fcfb8e83_18.conduct = .yes ∧ e.refutes check_6dc7fcfb8e83_18.conduct = .no) ∧
    (review check_6dc7fcfb8e83_18 e = absent check_6dc7fcfb8e83_18.mode ↔ eligible check_6dc7fcfb8e83_18 e ∧
      e.confirms check_6dc7fcfb8e83_18.conduct = .no ∧ e.refutes check_6dc7fcfb8e83_18.conduct = .yes) ∧
    (review check_6dc7fcfb8e83_18 e = .conflict ↔ eligible check_6dc7fcfb8e83_18 e ∧
      e.confirms check_6dc7fcfb8e83_18.conduct = .yes ∧ e.refutes check_6dc7fcfb8e83_18.conduct = .yes) :=
  outcomes check_6dc7fcfb8e83_18 e
example : tests check_6dc7fcfb8e83_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第十四条（节选）　城镇基层组织及社区应当利用所在地的科技、教育、卫生、旅游等资源，围绕提高居民生活质量，改善生活环境，宣传和倡导科学、文明、健康的生活方式，组织开展多种形式的科普活动。
应为事项正反记录核对
-/
def check_0f80bf35f19a_14 : Rule :=
  ⟨"城镇基层组织及社区", .duty, "利用所在地的科技、教育、卫生、旅游等资源，围绕提高居民生活质量，改善生活环境，宣传和倡导科学、文明、健康的生活方式，组织开展多种形式的科普活动"⟩
theorem rule_0f80bf35f19a_14 (e : Evidence) :
    (review check_0f80bf35f19a_14 e = present check_0f80bf35f19a_14.mode ↔ eligible check_0f80bf35f19a_14 e ∧
      e.confirms check_0f80bf35f19a_14.conduct = .yes ∧ e.refutes check_0f80bf35f19a_14.conduct = .no) ∧
    (review check_0f80bf35f19a_14 e = absent check_0f80bf35f19a_14.mode ↔ eligible check_0f80bf35f19a_14 e ∧
      e.confirms check_0f80bf35f19a_14.conduct = .no ∧ e.refutes check_0f80bf35f19a_14.conduct = .yes) ∧
    (review check_0f80bf35f19a_14 e = .conflict ↔ eligible check_0f80bf35f19a_14 e ∧
      e.confirms check_0f80bf35f19a_14.conduct = .yes ∧ e.refutes check_0f80bf35f19a_14.conduct = .yes) :=
  outcomes check_0f80bf35f19a_14 e
example : tests check_0f80bf35f19a_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第二十条（节选）　科普组织应当坚持科学精神，改进科普工作方式，提高科普工作质量，维护科普工作者的合法权益，反对和抵制伪科学。
应为事项正反记录核对
-/
def check_0f80bf35f19a_20 : Rule :=
  ⟨"科普组织", .duty, "坚持科学精神，改进科普工作方式，提高科普工作质量，维护科普工作者的合法权益，反对和抵制伪科学"⟩
theorem rule_0f80bf35f19a_20 (e : Evidence) :
    (review check_0f80bf35f19a_20 e = present check_0f80bf35f19a_20.mode ↔ eligible check_0f80bf35f19a_20 e ∧
      e.confirms check_0f80bf35f19a_20.conduct = .yes ∧ e.refutes check_0f80bf35f19a_20.conduct = .no) ∧
    (review check_0f80bf35f19a_20 e = absent check_0f80bf35f19a_20.mode ↔ eligible check_0f80bf35f19a_20 e ∧
      e.confirms check_0f80bf35f19a_20.conduct = .no ∧ e.refutes check_0f80bf35f19a_20.conduct = .yes) ∧
    (review check_0f80bf35f19a_20 e = .conflict ↔ eligible check_0f80bf35f19a_20 e ∧
      e.confirms check_0f80bf35f19a_20.conduct = .yes ∧ e.refutes check_0f80bf35f19a_20.conduct = .yes) :=
  outcomes check_0f80bf35f19a_20 e
example : tests check_0f80bf35f19a_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第七条（节选）　省人民政府发展改革、教育、科技、工业和信息化、财政、人力资源社会保障、自然资源、审计、市场监管、机关事务管理等相关部门，应当在各自职责范围内，支持河南省科学院发展。
应为事项正反记录核对
-/
def check_beedab703199_7 : Rule :=
  ⟨"省人民政府发展改革、教育、科技、工业和信息化、财政、人力资源社会保障、自然资源、审计、市场监管、机关事务管理等相关部门，", .duty, "在各自职责范围内，支持河南省科学院发展"⟩
theorem rule_beedab703199_7 (e : Evidence) :
    (review check_beedab703199_7 e = present check_beedab703199_7.mode ↔ eligible check_beedab703199_7 e ∧
      e.confirms check_beedab703199_7.conduct = .yes ∧ e.refutes check_beedab703199_7.conduct = .no) ∧
    (review check_beedab703199_7 e = absent check_beedab703199_7.mode ↔ eligible check_beedab703199_7 e ∧
      e.confirms check_beedab703199_7.conduct = .no ∧ e.refutes check_beedab703199_7.conduct = .yes) ∧
    (review check_beedab703199_7 e = .conflict ↔ eligible check_beedab703199_7 e ∧
      e.confirms check_beedab703199_7.conduct = .yes ∧ e.refutes check_beedab703199_7.conduct = .yes) :=
  outcomes check_beedab703199_7 e
example : tests check_beedab703199_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第十二条（节选）　按照绿色建筑发展专项规划等相关规划，需要进行绿色建筑建设或者改造的建设、设计、施工、施工图设计文件审查、监理等单位，应当按照绿色建筑等级和标准的要求实施。
应为事项正反记录核对
-/
def check_9e22f5844bb1_12 : Rule :=
  ⟨"按照绿色建筑发展专项规划等相关规划，需要进行绿色建筑建设或者改造的建设、设计、施工、施工图设计文件审查、监理等单位，", .duty, "按照绿色建筑等级和标准的要求实施"⟩
theorem rule_9e22f5844bb1_12 (e : Evidence) :
    (review check_9e22f5844bb1_12 e = present check_9e22f5844bb1_12.mode ↔ eligible check_9e22f5844bb1_12 e ∧
      e.confirms check_9e22f5844bb1_12.conduct = .yes ∧ e.refutes check_9e22f5844bb1_12.conduct = .no) ∧
    (review check_9e22f5844bb1_12 e = absent check_9e22f5844bb1_12.mode ↔ eligible check_9e22f5844bb1_12 e ∧
      e.confirms check_9e22f5844bb1_12.conduct = .no ∧ e.refutes check_9e22f5844bb1_12.conduct = .yes) ∧
    (review check_9e22f5844bb1_12 e = .conflict ↔ eligible check_9e22f5844bb1_12 e ∧
      e.confirms check_9e22f5844bb1_12.conduct = .yes ∧ e.refutes check_9e22f5844bb1_12.conduct = .yes) :=
  outcomes check_9e22f5844bb1_12 e
example : tests check_9e22f5844bb1_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第三十条（节选）　物业服务人应当按照物业服务合同约定，建立保障绿色建筑设施设备正常运行的管理制度，设置绿色建筑专业化管理岗位，配备具有相应技术能力的人员或者委托专业服务单位负责绿色建筑设备系统的维护和记录，确保其正常运行。
应为事项正反记录核对
-/
def check_9e22f5844bb1_30 : Rule :=
  ⟨"物业服务人", .duty, "按照物业服务合同约定，建立保障绿色建筑设施设备正常运行的管理制度，设置绿色建筑专业化管理岗位，配备具有相应技术能力的人员或者委托专业服务单位负责绿色建筑设备系统的维护和记录，确保其正常运行"⟩
theorem rule_9e22f5844bb1_30 (e : Evidence) :
    (review check_9e22f5844bb1_30 e = present check_9e22f5844bb1_30.mode ↔ eligible check_9e22f5844bb1_30 e ∧
      e.confirms check_9e22f5844bb1_30.conduct = .yes ∧ e.refutes check_9e22f5844bb1_30.conduct = .no) ∧
    (review check_9e22f5844bb1_30 e = absent check_9e22f5844bb1_30.mode ↔ eligible check_9e22f5844bb1_30 e ∧
      e.confirms check_9e22f5844bb1_30.conduct = .no ∧ e.refutes check_9e22f5844bb1_30.conduct = .yes) ∧
    (review check_9e22f5844bb1_30 e = .conflict ↔ eligible check_9e22f5844bb1_30 e ∧
      e.confirms check_9e22f5844bb1_30.conduct = .yes ∧ e.refutes check_9e22f5844bb1_30.conduct = .yes) :=
  outcomes check_9e22f5844bb1_30 e
example : tests check_9e22f5844bb1_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第十二条（节选）　职业培训可以由相应的职业培训机构、职业学校实施。
可选事项正反记录核对
-/
def check_c0c90a627d25_12 : Rule :=
  ⟨"职业培训", .choice, "由相应的职业培训机构、职业学校实施"⟩
theorem rule_c0c90a627d25_12 (e : Evidence) :
    (review check_c0c90a627d25_12 e = present check_c0c90a627d25_12.mode ↔ eligible check_c0c90a627d25_12 e ∧
      e.confirms check_c0c90a627d25_12.conduct = .yes ∧ e.refutes check_c0c90a627d25_12.conduct = .no) ∧
    (review check_c0c90a627d25_12 e = absent check_c0c90a627d25_12.mode ↔ eligible check_c0c90a627d25_12 e ∧
      e.confirms check_c0c90a627d25_12.conduct = .no ∧ e.refutes check_c0c90a627d25_12.conduct = .yes) ∧
    (review check_c0c90a627d25_12 e = .conflict ↔ eligible check_c0c90a627d25_12 e ∧
      e.confirms check_c0c90a627d25_12.conduct = .yes ∧ e.refutes check_c0c90a627d25_12.conduct = .yes) :=
  outcomes check_c0c90a627d25_12 e
example : tests check_c0c90a627d25_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第六条（节选）　行政执法机关应当将执法依据、执法权限、执法程序、执法结果、监督方式等事项依法公开。
应为事项正反记录核对
-/
def check_65b80b004d44_6 : Rule :=
  ⟨"行政执法机关", .duty, "将执法依据、执法权限、执法程序、执法结果、监督方式等事项依法公开"⟩
theorem rule_65b80b004d44_6 (e : Evidence) :
    (review check_65b80b004d44_6 e = present check_65b80b004d44_6.mode ↔ eligible check_65b80b004d44_6 e ∧
      e.confirms check_65b80b004d44_6.conduct = .yes ∧ e.refutes check_65b80b004d44_6.conduct = .no) ∧
    (review check_65b80b004d44_6 e = absent check_65b80b004d44_6.mode ↔ eligible check_65b80b004d44_6 e ∧
      e.confirms check_65b80b004d44_6.conduct = .no ∧ e.refutes check_65b80b004d44_6.conduct = .yes) ∧
    (review check_65b80b004d44_6 e = .conflict ↔ eligible check_65b80b004d44_6 e ∧
      e.confirms check_65b80b004d44_6.conduct = .yes ∧ e.refutes check_65b80b004d44_6.conduct = .yes) :=
  outcomes check_65b80b004d44_6 e
example : tests check_65b80b004d44_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第二十九条（节选）　行政执法决定应当以书面形式作出。
应为事项正反记录核对
-/
def check_65b80b004d44_29 : Rule :=
  ⟨"行政执法决定", .duty, "以书面形式作出"⟩
theorem rule_65b80b004d44_29 (e : Evidence) :
    (review check_65b80b004d44_29 e = present check_65b80b004d44_29.mode ↔ eligible check_65b80b004d44_29 e ∧
      e.confirms check_65b80b004d44_29.conduct = .yes ∧ e.refutes check_65b80b004d44_29.conduct = .no) ∧
    (review check_65b80b004d44_29 e = absent check_65b80b004d44_29.mode ↔ eligible check_65b80b004d44_29 e ∧
      e.confirms check_65b80b004d44_29.conduct = .no ∧ e.refutes check_65b80b004d44_29.conduct = .yes) ∧
    (review check_65b80b004d44_29 e = .conflict ↔ eligible check_65b80b004d44_29 e ∧
      e.confirms check_65b80b004d44_29.conduct = .yes ∧ e.refutes check_65b80b004d44_29.conduct = .yes) :=
  outcomes check_65b80b004d44_29 e
example : tests check_65b80b004d44_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第三十三条（节选）　行政执法机关应当建立行政执法案卷，将办理完毕的行政执法事项的有关材料编目装订、立卷归档。
应为事项正反记录核对
-/
def check_65b80b004d44_33 : Rule :=
  ⟨"行政执法机关", .duty, "建立行政执法案卷，将办理完毕的行政执法事项的有关材料编目装订、立卷归档"⟩
theorem rule_65b80b004d44_33 (e : Evidence) :
    (review check_65b80b004d44_33 e = present check_65b80b004d44_33.mode ↔ eligible check_65b80b004d44_33 e ∧
      e.confirms check_65b80b004d44_33.conduct = .yes ∧ e.refutes check_65b80b004d44_33.conduct = .no) ∧
    (review check_65b80b004d44_33 e = absent check_65b80b004d44_33.mode ↔ eligible check_65b80b004d44_33 e ∧
      e.confirms check_65b80b004d44_33.conduct = .no ∧ e.refutes check_65b80b004d44_33.conduct = .yes) ∧
    (review check_65b80b004d44_33 e = .conflict ↔ eligible check_65b80b004d44_33 e ∧
      e.confirms check_65b80b004d44_33.conduct = .yes ∧ e.refutes check_65b80b004d44_33.conduct = .yes) :=
  outcomes check_65b80b004d44_33 e
example : tests check_65b80b004d44_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第三十四条（节选）　计量监督行政执法人员执行公务时，应当有两人以上参加，并出示行政执法证件，严格执行法定程序，公正、文明、廉洁执法。
应为事项正反记录核对
-/
def check_12406aee531a_34 : Rule :=
  ⟨"计量监督行政执法人员执行公务时，", .duty, "有两人以上参加，并出示行政执法证件，严格执行法定程序，公正、文明、廉洁执法"⟩
theorem rule_12406aee531a_34 (e : Evidence) :
    (review check_12406aee531a_34 e = present check_12406aee531a_34.mode ↔ eligible check_12406aee531a_34 e ∧
      e.confirms check_12406aee531a_34.conduct = .yes ∧ e.refutes check_12406aee531a_34.conduct = .no) ∧
    (review check_12406aee531a_34 e = absent check_12406aee531a_34.mode ↔ eligible check_12406aee531a_34 e ∧
      e.confirms check_12406aee531a_34.conduct = .no ∧ e.refutes check_12406aee531a_34.conduct = .yes) ∧
    (review check_12406aee531a_34 e = .conflict ↔ eligible check_12406aee531a_34 e ∧
      e.confirms check_12406aee531a_34.conduct = .yes ∧ e.refutes check_12406aee531a_34.conduct = .yes) :=
  outcomes check_12406aee531a_34 e
example : tests check_12406aee531a_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第十六条（节选）　利用人工培育的与野生植物同种的植物进行生产、经营的单位和个人，应当到县级野生植物主管部门备案。
应为事项正反记录核对
-/
def check_172c9066cf00_16 : Rule :=
  ⟨"利用人工培育的与野生植物同种的植物进行生产、经营的单位和个人，", .duty, "到县级野生植物主管部门备案"⟩
theorem rule_172c9066cf00_16 (e : Evidence) :
    (review check_172c9066cf00_16 e = present check_172c9066cf00_16.mode ↔ eligible check_172c9066cf00_16 e ∧
      e.confirms check_172c9066cf00_16.conduct = .yes ∧ e.refutes check_172c9066cf00_16.conduct = .no) ∧
    (review check_172c9066cf00_16 e = absent check_172c9066cf00_16.mode ↔ eligible check_172c9066cf00_16 e ∧
      e.confirms check_172c9066cf00_16.conduct = .no ∧ e.refutes check_172c9066cf00_16.conduct = .yes) ∧
    (review check_172c9066cf00_16 e = .conflict ↔ eligible check_172c9066cf00_16 e ∧
      e.confirms check_172c9066cf00_16.conduct = .yes ∧ e.refutes check_172c9066cf00_16.conduct = .yes) :=
  outcomes check_172c9066cf00_16 e
example : tests check_172c9066cf00_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第二十条（节选）　人民政府财政部门应当按要求及时反馈处理情况。
应为事项正反记录核对
-/
def check_cf2a0aa1c7dd_20 : Rule :=
  ⟨"人民政府财政部门", .duty, "按要求及时反馈处理情况"⟩
theorem rule_cf2a0aa1c7dd_20 (e : Evidence) :
    (review check_cf2a0aa1c7dd_20 e = present check_cf2a0aa1c7dd_20.mode ↔ eligible check_cf2a0aa1c7dd_20 e ∧
      e.confirms check_cf2a0aa1c7dd_20.conduct = .yes ∧ e.refutes check_cf2a0aa1c7dd_20.conduct = .no) ∧
    (review check_cf2a0aa1c7dd_20 e = absent check_cf2a0aa1c7dd_20.mode ↔ eligible check_cf2a0aa1c7dd_20 e ∧
      e.confirms check_cf2a0aa1c7dd_20.conduct = .no ∧ e.refutes check_cf2a0aa1c7dd_20.conduct = .yes) ∧
    (review check_cf2a0aa1c7dd_20 e = .conflict ↔ eligible check_cf2a0aa1c7dd_20 e ∧
      e.confirms check_cf2a0aa1c7dd_20.conduct = .yes ∧ e.refutes check_cf2a0aa1c7dd_20.conduct = .yes) :=
  outcomes check_cf2a0aa1c7dd_20 e
example : tests check_cf2a0aa1c7dd_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第二十五条（节选）　在预算执行中，县级以上人民政府财政部门应当按季度向本级人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构通报接受上级转移支付的情况。
应为事项正反记录核对
-/
def check_cf2a0aa1c7dd_25 : Rule :=
  ⟨"在预算执行中，县级以上人民政府财政部门", .duty, "按季度向本级人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构通报接受上级转移支付的情况"⟩
theorem rule_cf2a0aa1c7dd_25 (e : Evidence) :
    (review check_cf2a0aa1c7dd_25 e = present check_cf2a0aa1c7dd_25.mode ↔ eligible check_cf2a0aa1c7dd_25 e ∧
      e.confirms check_cf2a0aa1c7dd_25.conduct = .yes ∧ e.refutes check_cf2a0aa1c7dd_25.conduct = .no) ∧
    (review check_cf2a0aa1c7dd_25 e = absent check_cf2a0aa1c7dd_25.mode ↔ eligible check_cf2a0aa1c7dd_25 e ∧
      e.confirms check_cf2a0aa1c7dd_25.conduct = .no ∧ e.refutes check_cf2a0aa1c7dd_25.conduct = .yes) ∧
    (review check_cf2a0aa1c7dd_25 e = .conflict ↔ eligible check_cf2a0aa1c7dd_25 e ∧
      e.confirms check_cf2a0aa1c7dd_25.conduct = .yes ∧ e.refutes check_cf2a0aa1c7dd_25.conduct = .yes) :=
  outcomes check_cf2a0aa1c7dd_25 e
example : tests check_cf2a0aa1c7dd_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第二十五条（节选）　特殊情况下，省防汛指挥机构可以宣布提前或者延长汛期时间。
可选事项正反记录核对
-/
def check_ae42efeacc0d_25 : Rule :=
  ⟨"特殊情况下，省防汛指挥机构", .choice, "宣布提前或者延长汛期时间"⟩
theorem rule_ae42efeacc0d_25 (e : Evidence) :
    (review check_ae42efeacc0d_25 e = present check_ae42efeacc0d_25.mode ↔ eligible check_ae42efeacc0d_25 e ∧
      e.confirms check_ae42efeacc0d_25.conduct = .yes ∧ e.refutes check_ae42efeacc0d_25.conduct = .no) ∧
    (review check_ae42efeacc0d_25 e = absent check_ae42efeacc0d_25.mode ↔ eligible check_ae42efeacc0d_25 e ∧
      e.confirms check_ae42efeacc0d_25.conduct = .no ∧ e.refutes check_ae42efeacc0d_25.conduct = .yes) ∧
    (review check_ae42efeacc0d_25 e = .conflict ↔ eligible check_ae42efeacc0d_25 e ∧
      e.confirms check_ae42efeacc0d_25.conduct = .yes ∧ e.refutes check_ae42efeacc0d_25.conduct = .yes) :=
  outcomes check_ae42efeacc0d_25 e
example : tests check_ae42efeacc0d_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第十六条（节选）　省人民政府、自主创新示范区所在地省辖市人民政府应当加大对自主创新示范区建设的投入力度，并列入同级政府财政预算，鼓励、引导社会资金参与，统筹推动自主创新示范区建设发展。
应为事项正反记录核对
-/
def check_031ee4911312_16 : Rule :=
  ⟨"省人民政府、自主创新示范区所在地省辖市人民政府", .duty, "加大对自主创新示范区建设的投入力度，并列入同级政府财政预算，鼓励、引导社会资金参与，统筹推动自主创新示范区建设发展"⟩
theorem rule_031ee4911312_16 (e : Evidence) :
    (review check_031ee4911312_16 e = present check_031ee4911312_16.mode ↔ eligible check_031ee4911312_16 e ∧
      e.confirms check_031ee4911312_16.conduct = .yes ∧ e.refutes check_031ee4911312_16.conduct = .no) ∧
    (review check_031ee4911312_16 e = absent check_031ee4911312_16.mode ↔ eligible check_031ee4911312_16 e ∧
      e.confirms check_031ee4911312_16.conduct = .no ∧ e.refutes check_031ee4911312_16.conduct = .yes) ∧
    (review check_031ee4911312_16 e = .conflict ↔ eligible check_031ee4911312_16 e ∧
      e.confirms check_031ee4911312_16.conduct = .yes ∧ e.refutes check_031ee4911312_16.conduct = .yes) :=
  outcomes check_031ee4911312_16 e
example : tests check_031ee4911312_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
