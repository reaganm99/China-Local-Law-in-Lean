import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第三条（节选）　自贸试验区建设应当坚持党的全面领导，坚持解放思想、改革创新，先行先试、示范引领，系统集成、协同配套，优化布局、高效联动的基本原则。
应为事项正反记录核对
-/
def check_9698b9dfea35_3 : Rule :=
  ⟨"自贸试验区建设", .duty, "坚持党的全面领导，坚持解放思想、改革创新，先行先试、示范引领，系统集成、协同配套，优化布局、高效联动的基本原则"⟩
theorem rule_9698b9dfea35_3 (e : Evidence) :
    (review check_9698b9dfea35_3 e = present check_9698b9dfea35_3.mode ↔ eligible check_9698b9dfea35_3 e ∧
      e.confirms check_9698b9dfea35_3.conduct = .yes ∧ e.refutes check_9698b9dfea35_3.conduct = .no) ∧
    (review check_9698b9dfea35_3 e = absent check_9698b9dfea35_3.mode ↔ eligible check_9698b9dfea35_3 e ∧
      e.confirms check_9698b9dfea35_3.conduct = .no ∧ e.refutes check_9698b9dfea35_3.conduct = .yes) ∧
    (review check_9698b9dfea35_3 e = .conflict ↔ eligible check_9698b9dfea35_3 e ∧
      e.confirms check_9698b9dfea35_3.conduct = .yes ∧ e.refutes check_9698b9dfea35_3.conduct = .yes) :=
  outcomes check_9698b9dfea35_3 e
example : tests check_9698b9dfea35_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第三十六条（节选）　被约见的有关国家机关负责人或者由他委托的负责人员应当听取代表的建议、批评和意见。
应为事项正反记录核对
-/
def check_c2c6ff74b783_36 : Rule :=
  ⟨"被约见的有关国家机关负责人或者由他委托的负责人员", .duty, "听取代表的建议、批评和意见"⟩
theorem rule_c2c6ff74b783_36 (e : Evidence) :
    (review check_c2c6ff74b783_36 e = present check_c2c6ff74b783_36.mode ↔ eligible check_c2c6ff74b783_36 e ∧
      e.confirms check_c2c6ff74b783_36.conduct = .yes ∧ e.refutes check_c2c6ff74b783_36.conduct = .no) ∧
    (review check_c2c6ff74b783_36 e = absent check_c2c6ff74b783_36.mode ↔ eligible check_c2c6ff74b783_36 e ∧
      e.confirms check_c2c6ff74b783_36.conduct = .no ∧ e.refutes check_c2c6ff74b783_36.conduct = .yes) ∧
    (review check_c2c6ff74b783_36 e = .conflict ↔ eligible check_c2c6ff74b783_36 e ∧
      e.confirms check_c2c6ff74b783_36.conduct = .yes ∧ e.refutes check_c2c6ff74b783_36.conduct = .yes) :=
  outcomes check_c2c6ff74b783_36 e
example : tests check_c2c6ff74b783_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第五十五条（节选）　省人民代表大会常务委员会审议报请批准的法规，制定机关应当向省人民代表大会常务委员会全体会议作说明。
应为事项正反记录核对
-/
def check_f6f074ff7291_55 : Rule :=
  ⟨"省人民代表大会常务委员会审议报请批准的法规，制定机关", .duty, "向省人民代表大会常务委员会全体会议作说明"⟩
theorem rule_f6f074ff7291_55 (e : Evidence) :
    (review check_f6f074ff7291_55 e = present check_f6f074ff7291_55.mode ↔ eligible check_f6f074ff7291_55 e ∧
      e.confirms check_f6f074ff7291_55.conduct = .yes ∧ e.refutes check_f6f074ff7291_55.conduct = .no) ∧
    (review check_f6f074ff7291_55 e = absent check_f6f074ff7291_55.mode ↔ eligible check_f6f074ff7291_55 e ∧
      e.confirms check_f6f074ff7291_55.conduct = .no ∧ e.refutes check_f6f074ff7291_55.conduct = .yes) ∧
    (review check_f6f074ff7291_55 e = .conflict ↔ eligible check_f6f074ff7291_55 e ∧
      e.confirms check_f6f074ff7291_55.conduct = .yes ∧ e.refutes check_f6f074ff7291_55.conduct = .yes) :=
  outcomes check_f6f074ff7291_55 e
example : tests check_f6f074ff7291_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第八条（节选）　主任会议认为必要时，可以对听取和审议专项工作报告的年度计划进行调整。
可选事项正反记录核对
-/
def check_00c214b84e8b_8 : Rule :=
  ⟨"主任会议认为必要时，", .choice, "对听取和审议专项工作报告的年度计划进行调整"⟩
theorem rule_00c214b84e8b_8 (e : Evidence) :
    (review check_00c214b84e8b_8 e = present check_00c214b84e8b_8.mode ↔ eligible check_00c214b84e8b_8 e ∧
      e.confirms check_00c214b84e8b_8.conduct = .yes ∧ e.refutes check_00c214b84e8b_8.conduct = .no) ∧
    (review check_00c214b84e8b_8 e = absent check_00c214b84e8b_8.mode ↔ eligible check_00c214b84e8b_8 e ∧
      e.confirms check_00c214b84e8b_8.conduct = .no ∧ e.refutes check_00c214b84e8b_8.conduct = .yes) ∧
    (review check_00c214b84e8b_8 e = .conflict ↔ eligible check_00c214b84e8b_8 e ∧
      e.confirms check_00c214b84e8b_8.conduct = .yes ∧ e.refutes check_00c214b84e8b_8.conduct = .yes) :=
  outcomes check_00c214b84e8b_8 e
example : tests check_00c214b84e8b_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第十八条（节选）　常委会认为必要时，可以对专项工作作出决议、决定。
可选事项正反记录核对
-/
def check_00c214b84e8b_18 : Rule :=
  ⟨"常委会认为必要时，", .choice, "对专项工作作出决议、决定"⟩
theorem rule_00c214b84e8b_18 (e : Evidence) :
    (review check_00c214b84e8b_18 e = present check_00c214b84e8b_18.mode ↔ eligible check_00c214b84e8b_18 e ∧
      e.confirms check_00c214b84e8b_18.conduct = .yes ∧ e.refutes check_00c214b84e8b_18.conduct = .no) ∧
    (review check_00c214b84e8b_18 e = absent check_00c214b84e8b_18.mode ↔ eligible check_00c214b84e8b_18 e ∧
      e.confirms check_00c214b84e8b_18.conduct = .no ∧ e.refutes check_00c214b84e8b_18.conduct = .yes) ∧
    (review check_00c214b84e8b_18 e = .conflict ↔ eligible check_00c214b84e8b_18 e ∧
      e.confirms check_00c214b84e8b_18.conduct = .yes ∧ e.refutes check_00c214b84e8b_18.conduct = .yes) :=
  outcomes check_00c214b84e8b_18 e
example : tests check_00c214b84e8b_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第二十二条（节选）　主任会议认为必要时，可以提请常委会会议审议。
可选事项正反记录核对
-/
def check_00c214b84e8b_22 : Rule :=
  ⟨"主任会议认为必要时，", .choice, "提请常委会会议审议"⟩
theorem rule_00c214b84e8b_22 (e : Evidence) :
    (review check_00c214b84e8b_22 e = present check_00c214b84e8b_22.mode ↔ eligible check_00c214b84e8b_22 e ∧
      e.confirms check_00c214b84e8b_22.conduct = .yes ∧ e.refutes check_00c214b84e8b_22.conduct = .no) ∧
    (review check_00c214b84e8b_22 e = absent check_00c214b84e8b_22.mode ↔ eligible check_00c214b84e8b_22 e ∧
      e.confirms check_00c214b84e8b_22.conduct = .no ∧ e.refutes check_00c214b84e8b_22.conduct = .yes) ∧
    (review check_00c214b84e8b_22 e = .conflict ↔ eligible check_00c214b84e8b_22 e ∧
      e.confirms check_00c214b84e8b_22.conduct = .yes ∧ e.refutes check_00c214b84e8b_22.conduct = .yes) :=
  outcomes check_00c214b84e8b_22 e
example : tests check_00c214b84e8b_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dce578ea3239
原文节选
第十三条（节选）　常务委员会组成人员应当就会议有关建议议题开展调查研究，听取省人民代表大会代表、人民群众以及有关方面的意见和建议，认真研究会议材料，做好审议准备。
应为事项正反记录核对
-/
def check_31e115af7719_13 : Rule :=
  ⟨"常务委员会组成人员", .duty, "就会议有关建议议题开展调查研究，听取省人民代表大会代表、人民群众以及有关方面的意见和建议，认真研究会议材料，做好审议准备"⟩
theorem rule_31e115af7719_13 (e : Evidence) :
    (review check_31e115af7719_13 e = present check_31e115af7719_13.mode ↔ eligible check_31e115af7719_13 e ∧
      e.confirms check_31e115af7719_13.conduct = .yes ∧ e.refutes check_31e115af7719_13.conduct = .no) ∧
    (review check_31e115af7719_13 e = absent check_31e115af7719_13.mode ↔ eligible check_31e115af7719_13 e ∧
      e.confirms check_31e115af7719_13.conduct = .no ∧ e.refutes check_31e115af7719_13.conduct = .yes) ∧
    (review check_31e115af7719_13 e = .conflict ↔ eligible check_31e115af7719_13 e ∧
      e.confirms check_31e115af7719_13.conduct = .yes ∧ e.refutes check_31e115af7719_13.conduct = .yes) :=
  outcomes check_31e115af7719_13 e
example : tests check_31e115af7719_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第三十条（节选）　常务委员会会议表决议案，采用无记名按电子表决器方式，常务委员会组成人员应当按表决器。
应为事项正反记录核对
-/
def check_2ae63ddb6c9a_30 : Rule :=
  ⟨"常务委员会会议表决议案，采用无记名按电子表决器方式，常务委员会组成人员", .duty, "按表决器"⟩
theorem rule_2ae63ddb6c9a_30 (e : Evidence) :
    (review check_2ae63ddb6c9a_30 e = present check_2ae63ddb6c9a_30.mode ↔ eligible check_2ae63ddb6c9a_30 e ∧
      e.confirms check_2ae63ddb6c9a_30.conduct = .yes ∧ e.refutes check_2ae63ddb6c9a_30.conduct = .no) ∧
    (review check_2ae63ddb6c9a_30 e = absent check_2ae63ddb6c9a_30.mode ↔ eligible check_2ae63ddb6c9a_30 e ∧
      e.confirms check_2ae63ddb6c9a_30.conduct = .no ∧ e.refutes check_2ae63ddb6c9a_30.conduct = .yes) ∧
    (review check_2ae63ddb6c9a_30 e = .conflict ↔ eligible check_2ae63ddb6c9a_30 e ∧
      e.confirms check_2ae63ddb6c9a_30.conduct = .yes ∧ e.refutes check_2ae63ddb6c9a_30.conduct = .yes) :=
  outcomes check_2ae63ddb6c9a_30 e
example : tests check_2ae63ddb6c9a_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第七十七条（节选）　表决议案采用无记名按表决器方式，代表应当按表决器。
应为事项正反记录核对
-/
def check_718df954bca4_77 : Rule :=
  ⟨"表决议案采用无记名按表决器方式，代表", .duty, "按表决器"⟩
theorem rule_718df954bca4_77 (e : Evidence) :
    (review check_718df954bca4_77 e = present check_718df954bca4_77.mode ↔ eligible check_718df954bca4_77 e ∧
      e.confirms check_718df954bca4_77.conduct = .yes ∧ e.refutes check_718df954bca4_77.conduct = .no) ∧
    (review check_718df954bca4_77 e = absent check_718df954bca4_77.mode ↔ eligible check_718df954bca4_77 e ∧
      e.confirms check_718df954bca4_77.conduct = .no ∧ e.refutes check_718df954bca4_77.conduct = .yes) ∧
    (review check_718df954bca4_77 e = .conflict ↔ eligible check_718df954bca4_77 e ∧
      e.confirms check_718df954bca4_77.conduct = .yes ∧ e.refutes check_718df954bca4_77.conduct = .yes) :=
  outcomes check_718df954bca4_77 e
example : tests check_718df954bca4_77 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第四十二条（节选）　企业事业单位、社会团体和其他组织设立的调解组织，可以参照本条例进行民间纠纷调解。
可选事项正反记录核对
-/
def check_d4b4f63cb8ab_42 : Rule :=
  ⟨"企业事业单位、社会团体和其他组织设立的调解组织，", .choice, "参照本条例进行民间纠纷调解"⟩
theorem rule_d4b4f63cb8ab_42 (e : Evidence) :
    (review check_d4b4f63cb8ab_42 e = present check_d4b4f63cb8ab_42.mode ↔ eligible check_d4b4f63cb8ab_42 e ∧
      e.confirms check_d4b4f63cb8ab_42.conduct = .yes ∧ e.refutes check_d4b4f63cb8ab_42.conduct = .no) ∧
    (review check_d4b4f63cb8ab_42 e = absent check_d4b4f63cb8ab_42.mode ↔ eligible check_d4b4f63cb8ab_42 e ∧
      e.confirms check_d4b4f63cb8ab_42.conduct = .no ∧ e.refutes check_d4b4f63cb8ab_42.conduct = .yes) ∧
    (review check_d4b4f63cb8ab_42 e = .conflict ↔ eligible check_d4b4f63cb8ab_42 e ∧
      e.confirms check_d4b4f63cb8ab_42.conduct = .yes ∧ e.refutes check_d4b4f63cb8ab_42.conduct = .yes) :=
  outcomes check_d4b4f63cb8ab_42 e
example : tests check_d4b4f63cb8ab_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第二十三条（节选）　对实行政府指导价、政府定价的商品和服务，县级以上人民政府价格主管部门应当进行价格跟踪调查和评估，根据定价依据的变化情况，按照规定的定价权限和程序，适时调整价格。
应为事项正反记录核对
-/
def check_a3d6ad48f021_23 : Rule :=
  ⟨"对实行政府指导价、政府定价的商品和服务，县级以上人民政府价格主管部门", .duty, "进行价格跟踪调查和评估，根据定价依据的变化情况，按照规定的定价权限和程序，适时调整价格"⟩
theorem rule_a3d6ad48f021_23 (e : Evidence) :
    (review check_a3d6ad48f021_23 e = present check_a3d6ad48f021_23.mode ↔ eligible check_a3d6ad48f021_23 e ∧
      e.confirms check_a3d6ad48f021_23.conduct = .yes ∧ e.refutes check_a3d6ad48f021_23.conduct = .no) ∧
    (review check_a3d6ad48f021_23 e = absent check_a3d6ad48f021_23.mode ↔ eligible check_a3d6ad48f021_23 e ∧
      e.confirms check_a3d6ad48f021_23.conduct = .no ∧ e.refutes check_a3d6ad48f021_23.conduct = .yes) ∧
    (review check_a3d6ad48f021_23 e = .conflict ↔ eligible check_a3d6ad48f021_23 e ∧
      e.confirms check_a3d6ad48f021_23.conduct = .yes ∧ e.refutes check_a3d6ad48f021_23.conduct = .yes) :=
  outcomes check_a3d6ad48f021_23 e
example : tests check_a3d6ad48f021_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第十三条（节选）　机场、车站、码头、高速公路服务区、景区、大型展览区、学校等相对封闭区域内的经营者或者管理单位，应当依据生产经营成本等因素合理制定其经营的商品或者服务价格，在经营场所醒目位置明码标价。
应为事项正反记录核对
-/
def check_5ab207dc2548_13 : Rule :=
  ⟨"机场、车站、码头、高速公路服务区、景区、大型展览区、学校等相对封闭区域内的经营者或者管理单位，", .duty, "依据生产经营成本等因素合理制定其经营的商品或者服务价格，在经营场所醒目位置明码标价"⟩
theorem rule_5ab207dc2548_13 (e : Evidence) :
    (review check_5ab207dc2548_13 e = present check_5ab207dc2548_13.mode ↔ eligible check_5ab207dc2548_13 e ∧
      e.confirms check_5ab207dc2548_13.conduct = .yes ∧ e.refutes check_5ab207dc2548_13.conduct = .no) ∧
    (review check_5ab207dc2548_13 e = absent check_5ab207dc2548_13.mode ↔ eligible check_5ab207dc2548_13 e ∧
      e.confirms check_5ab207dc2548_13.conduct = .no ∧ e.refutes check_5ab207dc2548_13.conduct = .yes) ∧
    (review check_5ab207dc2548_13 e = .conflict ↔ eligible check_5ab207dc2548_13 e ∧
      e.confirms check_5ab207dc2548_13.conduct = .yes ∧ e.refutes check_5ab207dc2548_13.conduct = .yes) :=
  outcomes check_5ab207dc2548_13 e
example : tests check_5ab207dc2548_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d4cd6700045
原文节选
第十条（节选）　技术改造实施应当聚焦消费升级需求开发新产品，增加高端产品供给，推进消费品以旧换新，推动供给和需求良性互动。
应为事项正反记录核对
-/
def check_df579f29d354_10 : Rule :=
  ⟨"技术改造实施", .duty, "聚焦消费升级需求开发新产品，增加高端产品供给，推进消费品以旧换新，推动供给和需求良性互动"⟩
theorem rule_df579f29d354_10 (e : Evidence) :
    (review check_df579f29d354_10 e = present check_df579f29d354_10.mode ↔ eligible check_df579f29d354_10 e ∧
      e.confirms check_df579f29d354_10.conduct = .yes ∧ e.refutes check_df579f29d354_10.conduct = .no) ∧
    (review check_df579f29d354_10 e = absent check_df579f29d354_10.mode ↔ eligible check_df579f29d354_10 e ∧
      e.confirms check_df579f29d354_10.conduct = .no ∧ e.refutes check_df579f29d354_10.conduct = .yes) ∧
    (review check_df579f29d354_10 e = .conflict ↔ eligible check_df579f29d354_10 e ∧
      e.confirms check_df579f29d354_10.conduct = .yes ∧ e.refutes check_df579f29d354_10.conduct = .yes) :=
  outcomes check_df579f29d354_10 e
example : tests check_df579f29d354_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d4cd6700045
原文节选
第十一条（节选）　技术改造实施应当聚焦基础零部件、基础元器件、基础材料、基础软件、基础工艺、产业技术基础等关键薄弱领域，加快攻关突破和产业化应用，提升产业链供应链韧性和安全水平。
应为事项正反记录核对
-/
def check_df579f29d354_11 : Rule :=
  ⟨"技术改造实施", .duty, "聚焦基础零部件、基础元器件、基础材料、基础软件、基础工艺、产业技术基础等关键薄弱领域，加快攻关突破和产业化应用，提升产业链供应链韧性和安全水平"⟩
theorem rule_df579f29d354_11 (e : Evidence) :
    (review check_df579f29d354_11 e = present check_df579f29d354_11.mode ↔ eligible check_df579f29d354_11 e ∧
      e.confirms check_df579f29d354_11.conduct = .yes ∧ e.refutes check_df579f29d354_11.conduct = .no) ∧
    (review check_df579f29d354_11 e = absent check_df579f29d354_11.mode ↔ eligible check_df579f29d354_11 e ∧
      e.confirms check_df579f29d354_11.conduct = .no ∧ e.refutes check_df579f29d354_11.conduct = .yes) ∧
    (review check_df579f29d354_11 e = .conflict ↔ eligible check_df579f29d354_11 e ∧
      e.confirms check_df579f29d354_11.conduct = .yes ∧ e.refutes check_df579f29d354_11.conduct = .yes) :=
  outcomes check_df579f29d354_11 e
example : tests check_df579f29d354_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d4cd6700045
原文节选
第十三条（节选）　技术改造实施应当以节能降碳、超低排放、节约集约用地为重要方向，推广应用节能、节水等装备，运用新技术、新工艺、新设备、新材料防治环境污染和生态破坏。
应为事项正反记录核对
-/
def check_df579f29d354_13 : Rule :=
  ⟨"技术改造实施", .duty, "以节能降碳、超低排放、节约集约用地为重要方向，推广应用节能、节水等装备，运用新技术、新工艺、新设备、新材料防治环境污染和生态破坏"⟩
theorem rule_df579f29d354_13 (e : Evidence) :
    (review check_df579f29d354_13 e = present check_df579f29d354_13.mode ↔ eligible check_df579f29d354_13 e ∧
      e.confirms check_df579f29d354_13.conduct = .yes ∧ e.refutes check_df579f29d354_13.conduct = .no) ∧
    (review check_df579f29d354_13 e = absent check_df579f29d354_13.mode ↔ eligible check_df579f29d354_13 e ∧
      e.confirms check_df579f29d354_13.conduct = .no ∧ e.refutes check_df579f29d354_13.conduct = .yes) ∧
    (review check_df579f29d354_13 e = .conflict ↔ eligible check_df579f29d354_13 e ∧
      e.confirms check_df579f29d354_13.conduct = .yes ∧ e.refutes check_df579f29d354_13.conduct = .yes) :=
  outcomes check_df579f29d354_13 e
example : tests check_df579f29d354_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第六条（节选）　企业民主管理应当依法进行，尊重职工参与民主管理的权利，支持股东会或者股东大会、董事会、监事会依法行使职权，维护企业所有者、经营者、劳动者合法权益。
应为事项正反记录核对
-/
def check_a57eea822575_6 : Rule :=
  ⟨"企业民主管理", .duty, "依法进行，尊重职工参与民主管理的权利，支持股东会或者股东大会、董事会、监事会依法行使职权，维护企业所有者、经营者、劳动者合法权益"⟩
theorem rule_a57eea822575_6 (e : Evidence) :
    (review check_a57eea822575_6 e = present check_a57eea822575_6.mode ↔ eligible check_a57eea822575_6 e ∧
      e.confirms check_a57eea822575_6.conduct = .yes ∧ e.refutes check_a57eea822575_6.conduct = .no) ∧
    (review check_a57eea822575_6 e = absent check_a57eea822575_6.mode ↔ eligible check_a57eea822575_6 e ∧
      e.confirms check_a57eea822575_6.conduct = .no ∧ e.refutes check_a57eea822575_6.conduct = .yes) ∧
    (review check_a57eea822575_6 e = .conflict ↔ eligible check_a57eea822575_6 e ∧
      e.confirms check_a57eea822575_6.conduct = .yes ∧ e.refutes check_a57eea822575_6.conduct = .yes) :=
  outcomes check_a57eea822575_6 e
example : tests check_a57eea822575_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第十一条（节选）　主席团成员从职工代表中选举产生，其中工人、技术人员、中级以下管理人员应当超过半数。
应为事项正反记录核对
-/
def check_a57eea822575_11 : Rule :=
  ⟨"主席团成员从职工代表中选举产生，其中工人、技术人员、中级以下管理人员", .duty, "超过半数"⟩
theorem rule_a57eea822575_11 (e : Evidence) :
    (review check_a57eea822575_11 e = present check_a57eea822575_11.mode ↔ eligible check_a57eea822575_11 e ∧
      e.confirms check_a57eea822575_11.conduct = .yes ∧ e.refutes check_a57eea822575_11.conduct = .no) ∧
    (review check_a57eea822575_11 e = absent check_a57eea822575_11.mode ↔ eligible check_a57eea822575_11 e ∧
      e.confirms check_a57eea822575_11.conduct = .no ∧ e.refutes check_a57eea822575_11.conduct = .yes) ∧
    (review check_a57eea822575_11 e = .conflict ↔ eligible check_a57eea822575_11 e ∧
      e.confirms check_a57eea822575_11.conduct = .yes ∧ e.refutes check_a57eea822575_11.conduct = .yes) :=
  outcomes check_a57eea822575_11 e
example : tests check_a57eea822575_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第三十五条（节选）　职工代表大会闭会期间，可以通过企业事务公开栏、企业情况发布会、联席会议以及单位内部报纸、刊物、板报、广播、电视、网络、手机短信等形式进行公开。
可选事项正反记录核对
-/
def check_a57eea822575_35 : Rule :=
  ⟨"职工代表大会闭会期间，", .choice, "通过企业事务公开栏、企业情况发布会、联席会议以及单位内部报纸、刊物、板报、广播、电视、网络、手机短信等形式进行公开"⟩
theorem rule_a57eea822575_35 (e : Evidence) :
    (review check_a57eea822575_35 e = present check_a57eea822575_35.mode ↔ eligible check_a57eea822575_35 e ∧
      e.confirms check_a57eea822575_35.conduct = .yes ∧ e.refutes check_a57eea822575_35.conduct = .no) ∧
    (review check_a57eea822575_35 e = absent check_a57eea822575_35.mode ↔ eligible check_a57eea822575_35 e ∧
      e.confirms check_a57eea822575_35.conduct = .no ∧ e.refutes check_a57eea822575_35.conduct = .yes) ∧
    (review check_a57eea822575_35 e = .conflict ↔ eligible check_a57eea822575_35 e ∧
      e.confirms check_a57eea822575_35.conduct = .yes ∧ e.refutes check_a57eea822575_35.conduct = .yes) :=
  outcomes check_a57eea822575_35 e
example : tests check_a57eea822575_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第二十五条（节选）　县级以上人民政府住房城乡建设主管部门应当加强对传统建筑维护和修缮的指导。
应为事项正反记录核对
-/
def check_83b51928d353_25 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门", .duty, "加强对传统建筑维护和修缮的指导"⟩
theorem rule_83b51928d353_25 (e : Evidence) :
    (review check_83b51928d353_25 e = present check_83b51928d353_25.mode ↔ eligible check_83b51928d353_25 e ∧
      e.confirms check_83b51928d353_25.conduct = .yes ∧ e.refutes check_83b51928d353_25.conduct = .no) ∧
    (review check_83b51928d353_25 e = absent check_83b51928d353_25.mode ↔ eligible check_83b51928d353_25 e ∧
      e.confirms check_83b51928d353_25.conduct = .no ∧ e.refutes check_83b51928d353_25.conduct = .yes) ∧
    (review check_83b51928d353_25 e = .conflict ↔ eligible check_83b51928d353_25 e ∧
      e.confirms check_83b51928d353_25.conduct = .yes ∧ e.refutes check_83b51928d353_25.conduct = .yes) :=
  outcomes check_83b51928d353_25 e
example : tests check_83b51928d353_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第八条（节选）　战略性新兴产业发展规划和实施方案应当突出龙头企业带动，围绕龙头企业发展，加强产业链上下游配套，支持企业间战略合作，培育具有核心竞争力的企业集团。
应为事项正反记录核对
-/
def check_7e7f5cd456b2_8 : Rule :=
  ⟨"战略性新兴产业发展规划和实施方案", .duty, "突出龙头企业带动，围绕龙头企业发展，加强产业链上下游配套，支持企业间战略合作，培育具有核心竞争力的企业集团"⟩
theorem rule_7e7f5cd456b2_8 (e : Evidence) :
    (review check_7e7f5cd456b2_8 e = present check_7e7f5cd456b2_8.mode ↔ eligible check_7e7f5cd456b2_8 e ∧
      e.confirms check_7e7f5cd456b2_8.conduct = .yes ∧ e.refutes check_7e7f5cd456b2_8.conduct = .no) ∧
    (review check_7e7f5cd456b2_8 e = absent check_7e7f5cd456b2_8.mode ↔ eligible check_7e7f5cd456b2_8 e ∧
      e.confirms check_7e7f5cd456b2_8.conduct = .no ∧ e.refutes check_7e7f5cd456b2_8.conduct = .yes) ∧
    (review check_7e7f5cd456b2_8 e = .conflict ↔ eligible check_7e7f5cd456b2_8 e ∧
      e.confirms check_7e7f5cd456b2_8.conduct = .yes ∧ e.refutes check_7e7f5cd456b2_8.conduct = .yes) :=
  outcomes check_7e7f5cd456b2_8 e
example : tests check_7e7f5cd456b2_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第十一条（节选）　省及茶叶产区设区的市、县级人民政府农业农村主管部门应当根据区域资源禀赋、生态条件、产业基础，坚持适区适种、适品适种，确立主导品种和主推技术，优化茶叶生产布局。
应为事项正反记录核对
-/
def check_0bfba7b0e29b_11 : Rule :=
  ⟨"省及茶叶产区设区的市、县级人民政府农业农村主管部门", .duty, "根据区域资源禀赋、生态条件、产业基础，坚持适区适种、适品适种，确立主导品种和主推技术，优化茶叶生产布局"⟩
theorem rule_0bfba7b0e29b_11 (e : Evidence) :
    (review check_0bfba7b0e29b_11 e = present check_0bfba7b0e29b_11.mode ↔ eligible check_0bfba7b0e29b_11 e ∧
      e.confirms check_0bfba7b0e29b_11.conduct = .yes ∧ e.refutes check_0bfba7b0e29b_11.conduct = .no) ∧
    (review check_0bfba7b0e29b_11 e = absent check_0bfba7b0e29b_11.mode ↔ eligible check_0bfba7b0e29b_11 e ∧
      e.confirms check_0bfba7b0e29b_11.conduct = .no ∧ e.refutes check_0bfba7b0e29b_11.conduct = .yes) ∧
    (review check_0bfba7b0e29b_11 e = .conflict ↔ eligible check_0bfba7b0e29b_11 e ∧
      e.confirms check_0bfba7b0e29b_11.conduct = .yes ∧ e.refutes check_0bfba7b0e29b_11.conduct = .yes) :=
  outcomes check_0bfba7b0e29b_11 e
example : tests check_0bfba7b0e29b_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第十九条（节选）　设区的市、县级人民政府应当根据国家和省基本公共文化服务标准，结合本地实际和公众需求，制定本地公共文化服务目录，向社会公布并组织实施。
应为事项正反记录核对
-/
def check_295adec6670b_19 : Rule :=
  ⟨"设区的市、县级人民政府", .duty, "根据国家和省基本公共文化服务标准，结合本地实际和公众需求，制定本地公共文化服务目录，向社会公布并组织实施"⟩
theorem rule_295adec6670b_19 (e : Evidence) :
    (review check_295adec6670b_19 e = present check_295adec6670b_19.mode ↔ eligible check_295adec6670b_19 e ∧
      e.confirms check_295adec6670b_19.conduct = .yes ∧ e.refutes check_295adec6670b_19.conduct = .no) ∧
    (review check_295adec6670b_19 e = absent check_295adec6670b_19.mode ↔ eligible check_295adec6670b_19 e ∧
      e.confirms check_295adec6670b_19.conduct = .no ∧ e.refutes check_295adec6670b_19.conduct = .yes) ∧
    (review check_295adec6670b_19 e = .conflict ↔ eligible check_295adec6670b_19 e ∧
      e.confirms check_295adec6670b_19.conduct = .yes ∧ e.refutes check_295adec6670b_19.conduct = .yes) :=
  outcomes check_295adec6670b_19 e
example : tests check_295adec6670b_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第二十一条（节选）　经审查不需要回避的，公证机构应当向当事人说明理由。
应为事项正反记录核对
-/
def check_76c26e2caae5_21 : Rule :=
  ⟨"经审查不需要回避的，公证机构", .duty, "向当事人说明理由"⟩
theorem rule_76c26e2caae5_21 (e : Evidence) :
    (review check_76c26e2caae5_21 e = present check_76c26e2caae5_21.mode ↔ eligible check_76c26e2caae5_21 e ∧
      e.confirms check_76c26e2caae5_21.conduct = .yes ∧ e.refutes check_76c26e2caae5_21.conduct = .no) ∧
    (review check_76c26e2caae5_21 e = absent check_76c26e2caae5_21.mode ↔ eligible check_76c26e2caae5_21 e ∧
      e.confirms check_76c26e2caae5_21.conduct = .no ∧ e.refutes check_76c26e2caae5_21.conduct = .yes) ∧
    (review check_76c26e2caae5_21 e = .conflict ↔ eligible check_76c26e2caae5_21 e ∧
      e.confirms check_76c26e2caae5_21.conduct = .yes ∧ e.refutes check_76c26e2caae5_21.conduct = .yes) :=
  outcomes check_76c26e2caae5_21 e
example : tests check_76c26e2caae5_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第二十条（节选）　人民法院、人民检察院、行政复议机关、仲裁机构在将法律文书送达当事人的同时，应当送达律师或者其所在的律师事务所。
应为事项正反记录核对
-/
def check_24e6fb19d3e7_20 : Rule :=
  ⟨"人民法院、人民检察院、行政复议机关、仲裁机构在将法律文书送达当事人的同时，", .duty, "送达律师或者其所在的律师事务所"⟩
theorem rule_24e6fb19d3e7_20 (e : Evidence) :
    (review check_24e6fb19d3e7_20 e = present check_24e6fb19d3e7_20.mode ↔ eligible check_24e6fb19d3e7_20 e ∧
      e.confirms check_24e6fb19d3e7_20.conduct = .yes ∧ e.refutes check_24e6fb19d3e7_20.conduct = .no) ∧
    (review check_24e6fb19d3e7_20 e = absent check_24e6fb19d3e7_20.mode ↔ eligible check_24e6fb19d3e7_20 e ∧
      e.confirms check_24e6fb19d3e7_20.conduct = .no ∧ e.refutes check_24e6fb19d3e7_20.conduct = .yes) ∧
    (review check_24e6fb19d3e7_20 e = .conflict ↔ eligible check_24e6fb19d3e7_20 e ∧
      e.confirms check_24e6fb19d3e7_20.conduct = .yes ∧ e.refutes check_24e6fb19d3e7_20.conduct = .yes) :=
  outcomes check_24e6fb19d3e7_20 e
example : tests check_24e6fb19d3e7_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第十二条（节选）　农村公路建设应当优先利用现有道路改建和扩建，并按照国家和省规定的基本建设程序进行建设。
应为事项正反记录核对
-/
def check_77511b143c63_12 : Rule :=
  ⟨"农村公路建设", .duty, "优先利用现有道路改建和扩建，并按照国家和省规定的基本建设程序进行建设"⟩
theorem rule_77511b143c63_12 (e : Evidence) :
    (review check_77511b143c63_12 e = present check_77511b143c63_12.mode ↔ eligible check_77511b143c63_12 e ∧
      e.confirms check_77511b143c63_12.conduct = .yes ∧ e.refutes check_77511b143c63_12.conduct = .no) ∧
    (review check_77511b143c63_12 e = absent check_77511b143c63_12.mode ↔ eligible check_77511b143c63_12 e ∧
      e.confirms check_77511b143c63_12.conduct = .no ∧ e.refutes check_77511b143c63_12.conduct = .yes) ∧
    (review check_77511b143c63_12 e = .conflict ↔ eligible check_77511b143c63_12 e ∧
      e.confirms check_77511b143c63_12.conduct = .yes ∧ e.refutes check_77511b143c63_12.conduct = .yes) :=
  outcomes check_77511b143c63_12 e
example : tests check_77511b143c63_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第三十七条（节选）　对农村公路造成损坏的，应当按照损坏程度给予补偿。
应为事项正反记录核对
-/
def check_77511b143c63_37 : Rule :=
  ⟨"对农村公路造成损坏的，", .duty, "按照损坏程度给予补偿"⟩
theorem rule_77511b143c63_37 (e : Evidence) :
    (review check_77511b143c63_37 e = present check_77511b143c63_37.mode ↔ eligible check_77511b143c63_37 e ∧
      e.confirms check_77511b143c63_37.conduct = .yes ∧ e.refutes check_77511b143c63_37.conduct = .no) ∧
    (review check_77511b143c63_37 e = absent check_77511b143c63_37.mode ↔ eligible check_77511b143c63_37 e ∧
      e.confirms check_77511b143c63_37.conduct = .no ∧ e.refutes check_77511b143c63_37.conduct = .yes) ∧
    (review check_77511b143c63_37 e = .conflict ↔ eligible check_77511b143c63_37 e ∧
      e.confirms check_77511b143c63_37.conduct = .yes ∧ e.refutes check_77511b143c63_37.conduct = .yes) :=
  outcomes check_77511b143c63_37 e
example : tests check_77511b143c63_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第四条（节选）　农村能源建设必须坚持因地制宜、多能互补、综合利用、讲求效益和开发与节约并举的方针。
应为事项正反记录核对
-/
def check_4d620c48defe_4 : Rule :=
  ⟨"农村能源建设", .duty, "坚持因地制宜、多能互补、综合利用、讲求效益和开发与节约并举的方针"⟩
theorem rule_4d620c48defe_4 (e : Evidence) :
    (review check_4d620c48defe_4 e = present check_4d620c48defe_4.mode ↔ eligible check_4d620c48defe_4 e ∧
      e.confirms check_4d620c48defe_4.conduct = .yes ∧ e.refutes check_4d620c48defe_4.conduct = .no) ∧
    (review check_4d620c48defe_4 e = absent check_4d620c48defe_4.mode ↔ eligible check_4d620c48defe_4 e ∧
      e.confirms check_4d620c48defe_4.conduct = .no ∧ e.refutes check_4d620c48defe_4.conduct = .yes) ∧
    (review check_4d620c48defe_4 e = .conflict ↔ eligible check_4d620c48defe_4 e ∧
      e.confirms check_4d620c48defe_4.conduct = .yes ∧ e.refutes check_4d620c48defe_4.conduct = .yes) :=
  outcomes check_4d620c48defe_4 e
example : tests check_4d620c48defe_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第二十九条（节选）　从事农村能源开发利用及农村生产用能的单位，应当按农村能源管理机构的要求及时如实提供有关统计资料和数据。
应为事项正反记录核对
-/
def check_4d620c48defe_29 : Rule :=
  ⟨"从事农村能源开发利用及农村生产用能的单位，", .duty, "按农村能源管理机构的要求及时如实提供有关统计资料和数据"⟩
theorem rule_4d620c48defe_29 (e : Evidence) :
    (review check_4d620c48defe_29 e = present check_4d620c48defe_29.mode ↔ eligible check_4d620c48defe_29 e ∧
      e.confirms check_4d620c48defe_29.conduct = .yes ∧ e.refutes check_4d620c48defe_29.conduct = .no) ∧
    (review check_4d620c48defe_29 e = absent check_4d620c48defe_29.mode ↔ eligible check_4d620c48defe_29 e ∧
      e.confirms check_4d620c48defe_29.conduct = .no ∧ e.refutes check_4d620c48defe_29.conduct = .yes) ∧
    (review check_4d620c48defe_29 e = .conflict ↔ eligible check_4d620c48defe_29 e ∧
      e.confirms check_4d620c48defe_29.conduct = .yes ∧ e.refutes check_4d620c48defe_29.conduct = .yes) :=
  outcomes check_4d620c48defe_29 e
example : tests check_4d620c48defe_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第四条（节选）　劳动保护工作必须坚持安全第一、预防为主的方针。
应为事项正反记录核对
-/
def check_4c8391f57392_4 : Rule :=
  ⟨"劳动保护工作", .duty, "坚持安全第一、预防为主的方针"⟩
theorem rule_4c8391f57392_4 (e : Evidence) :
    (review check_4c8391f57392_4 e = present check_4c8391f57392_4.mode ↔ eligible check_4c8391f57392_4 e ∧
      e.confirms check_4c8391f57392_4.conduct = .yes ∧ e.refutes check_4c8391f57392_4.conduct = .no) ∧
    (review check_4c8391f57392_4 e = absent check_4c8391f57392_4.mode ↔ eligible check_4c8391f57392_4 e ∧
      e.confirms check_4c8391f57392_4.conduct = .no ∧ e.refutes check_4c8391f57392_4.conduct = .yes) ∧
    (review check_4c8391f57392_4 e = .conflict ↔ eligible check_4c8391f57392_4 e ∧
      e.confirms check_4c8391f57392_4.conduct = .yes ∧ e.refutes check_4c8391f57392_4.conduct = .yes) :=
  outcomes check_4c8391f57392_4 e
example : tests check_4c8391f57392_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第二十七条（节选）　用人单位的法定代表人、负责人和劳动安全卫生管理人员，应当首先接受劳动安全卫生教育，掌握劳动安全卫生方面的法律法规和规章以及有关知识。
应为事项正反记录核对
-/
def check_4c8391f57392_27 : Rule :=
  ⟨"用人单位的法定代表人、负责人和劳动安全卫生管理人员，", .duty, "首先接受劳动安全卫生教育，掌握劳动安全卫生方面的法律法规和规章以及有关知识"⟩
theorem rule_4c8391f57392_27 (e : Evidence) :
    (review check_4c8391f57392_27 e = present check_4c8391f57392_27.mode ↔ eligible check_4c8391f57392_27 e ∧
      e.confirms check_4c8391f57392_27.conduct = .yes ∧ e.refutes check_4c8391f57392_27.conduct = .no) ∧
    (review check_4c8391f57392_27 e = absent check_4c8391f57392_27.mode ↔ eligible check_4c8391f57392_27 e ∧
      e.confirms check_4c8391f57392_27.conduct = .no ∧ e.refutes check_4c8391f57392_27.conduct = .yes) ∧
    (review check_4c8391f57392_27 e = .conflict ↔ eligible check_4c8391f57392_27 e ∧
      e.confirms check_4c8391f57392_27.conduct = .yes ∧ e.refutes check_4c8391f57392_27.conduct = .yes) :=
  outcomes check_4c8391f57392_27 e
example : tests check_4c8391f57392_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文节选
第十五条（节选）　县级以上人民政府林业、城市绿化行政主管部门应当根据具体情况，对古树名木养护责任单位或者个人给予适当补助。
应为事项正反记录核对
-/
def check_9b05e902156a_15 : Rule :=
  ⟨"县级以上人民政府林业、城市绿化行政主管部门", .duty, "根据具体情况，对古树名木养护责任单位或者个人给予适当补助"⟩
theorem rule_9b05e902156a_15 (e : Evidence) :
    (review check_9b05e902156a_15 e = present check_9b05e902156a_15.mode ↔ eligible check_9b05e902156a_15 e ∧
      e.confirms check_9b05e902156a_15.conduct = .yes ∧ e.refutes check_9b05e902156a_15.conduct = .no) ∧
    (review check_9b05e902156a_15 e = absent check_9b05e902156a_15.mode ↔ eligible check_9b05e902156a_15 e ∧
      e.confirms check_9b05e902156a_15.conduct = .no ∧ e.refutes check_9b05e902156a_15.conduct = .yes) ∧
    (review check_9b05e902156a_15 e = .conflict ↔ eligible check_9b05e902156a_15 e ∧
      e.confirms check_9b05e902156a_15.conduct = .yes ∧ e.refutes check_9b05e902156a_15.conduct = .yes) :=
  outcomes check_9b05e902156a_15 e
example : tests check_9b05e902156a_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会及其常务委员会执行地方组织法的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4307b92d9d
原文节选
第八条（节选）　换届选举时，在地方各级人民政府挂职的副职领导人员应当由本级人民代表大会选举。
应为事项正反记录核对
-/
def check_9f16616b1ed6_8 : Rule :=
  ⟨"换届选举时，在地方各级人民政府挂职的副职领导人员", .duty, "由本级人民代表大会选举"⟩
theorem rule_9f16616b1ed6_8 (e : Evidence) :
    (review check_9f16616b1ed6_8 e = present check_9f16616b1ed6_8.mode ↔ eligible check_9f16616b1ed6_8 e ∧
      e.confirms check_9f16616b1ed6_8.conduct = .yes ∧ e.refutes check_9f16616b1ed6_8.conduct = .no) ∧
    (review check_9f16616b1ed6_8 e = absent check_9f16616b1ed6_8.mode ↔ eligible check_9f16616b1ed6_8 e ∧
      e.confirms check_9f16616b1ed6_8.conduct = .no ∧ e.refutes check_9f16616b1ed6_8.conduct = .yes) ∧
    (review check_9f16616b1ed6_8 e = .conflict ↔ eligible check_9f16616b1ed6_8 e ∧
      e.confirms check_9f16616b1ed6_8.conduct = .yes ∧ e.refutes check_9f16616b1ed6_8.conduct = .yes) :=
  outcomes check_9f16616b1ed6_8 e
example : tests check_9f16616b1ed6_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第十七条（节选）　执法检查工作应当深入基层、深入群众、深入实际，紧紧围绕执法检查主题，实事求是、科学合理安排调查研究内容，力求准确、全面、深入了解情况。
应为事项正反记录核对
-/
def check_f14b4dd1680f_17 : Rule :=
  ⟨"执法检查工作", .duty, "深入基层、深入群众、深入实际，紧紧围绕执法检查主题，实事求是、科学合理安排调查研究内容，力求准确、全面、深入了解情况"⟩
theorem rule_f14b4dd1680f_17 (e : Evidence) :
    (review check_f14b4dd1680f_17 e = present check_f14b4dd1680f_17.mode ↔ eligible check_f14b4dd1680f_17 e ∧
      e.confirms check_f14b4dd1680f_17.conduct = .yes ∧ e.refutes check_f14b4dd1680f_17.conduct = .no) ∧
    (review check_f14b4dd1680f_17 e = absent check_f14b4dd1680f_17.mode ↔ eligible check_f14b4dd1680f_17 e ∧
      e.confirms check_f14b4dd1680f_17.conduct = .no ∧ e.refutes check_f14b4dd1680f_17.conduct = .yes) ∧
    (review check_f14b4dd1680f_17 e = .conflict ↔ eligible check_f14b4dd1680f_17 e ∧
      e.confirms check_f14b4dd1680f_17.conduct = .yes ∧ e.refutes check_f14b4dd1680f_17.conduct = .yes) :=
  outcomes check_f14b4dd1680f_17 e
example : tests check_f14b4dd1680f_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第二条（节选）　常务委员会依法实施的监督具有法律效力，被监督的国家机关及其工作人员应当严格依法行使职权、履行职责、开展工作，自觉接受监督。
应为事项正反记录核对
-/
def check_4c700194e7f5_2 : Rule :=
  ⟨"常务委员会依法实施的监督具有法律效力，被监督的国家机关及其工作人员", .duty, "严格依法行使职权、履行职责、开展工作，自觉接受监督"⟩
theorem rule_4c700194e7f5_2 (e : Evidence) :
    (review check_4c700194e7f5_2 e = present check_4c700194e7f5_2.mode ↔ eligible check_4c700194e7f5_2 e ∧
      e.confirms check_4c700194e7f5_2.conduct = .yes ∧ e.refutes check_4c700194e7f5_2.conduct = .no) ∧
    (review check_4c700194e7f5_2 e = absent check_4c700194e7f5_2.mode ↔ eligible check_4c700194e7f5_2 e ∧
      e.confirms check_4c700194e7f5_2.conduct = .no ∧ e.refutes check_4c700194e7f5_2.conduct = .yes) ∧
    (review check_4c700194e7f5_2 e = .conflict ↔ eligible check_4c700194e7f5_2 e ∧
      e.confirms check_4c700194e7f5_2.conduct = .yes ∧ e.refutes check_4c700194e7f5_2.conduct = .yes) :=
  outcomes check_4c700194e7f5_2 e
example : tests check_4c700194e7f5_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第十九条（节选）　常务委员会认为必要时，可以对执行决议情况、审议意见研究处理情况组织开展跟踪监督。
可选事项正反记录核对
-/
def check_4c700194e7f5_19 : Rule :=
  ⟨"常务委员会认为必要时，", .choice, "对执行决议情况、审议意见研究处理情况组织开展跟踪监督"⟩
theorem rule_4c700194e7f5_19 (e : Evidence) :
    (review check_4c700194e7f5_19 e = present check_4c700194e7f5_19.mode ↔ eligible check_4c700194e7f5_19 e ∧
      e.confirms check_4c700194e7f5_19.conduct = .yes ∧ e.refutes check_4c700194e7f5_19.conduct = .no) ∧
    (review check_4c700194e7f5_19 e = absent check_4c700194e7f5_19.mode ↔ eligible check_4c700194e7f5_19 e ∧
      e.confirms check_4c700194e7f5_19.conduct = .no ∧ e.refutes check_4c700194e7f5_19.conduct = .yes) ∧
    (review check_4c700194e7f5_19 e = .conflict ↔ eligible check_4c700194e7f5_19 e ∧
      e.confirms check_4c700194e7f5_19.conduct = .yes ∧ e.refutes check_4c700194e7f5_19.conduct = .yes) :=
  outcomes check_4c700194e7f5_19 e
example : tests check_4c700194e7f5_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第四十九条（节选）　调查委员会调查工作涉及到的国家机关、社会团体和企业事业组织，应当为调查工作提供方便，保证调查活动的顺利进行。
应为事项正反记录核对
-/
def check_4c700194e7f5_49 : Rule :=
  ⟨"调查委员会调查工作涉及到的国家机关、社会团体和企业事业组织，", .duty, "为调查工作提供方便，保证调查活动的顺利进行"⟩
theorem rule_4c700194e7f5_49 (e : Evidence) :
    (review check_4c700194e7f5_49 e = present check_4c700194e7f5_49.mode ↔ eligible check_4c700194e7f5_49 e ∧
      e.confirms check_4c700194e7f5_49.conduct = .yes ∧ e.refutes check_4c700194e7f5_49.conduct = .no) ∧
    (review check_4c700194e7f5_49 e = absent check_4c700194e7f5_49.mode ↔ eligible check_4c700194e7f5_49 e ∧
      e.confirms check_4c700194e7f5_49.conduct = .no ∧ e.refutes check_4c700194e7f5_49.conduct = .yes) ∧
    (review check_4c700194e7f5_49 e = .conflict ↔ eligible check_4c700194e7f5_49 e ∧
      e.confirms check_4c700194e7f5_49.conduct = .yes ∧ e.refutes check_4c700194e7f5_49.conduct = .yes) :=
  outcomes check_4c700194e7f5_49 e
example : tests check_4c700194e7f5_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第十六条（节选）　各级人民代表大会常务委员会及其备案审查工作机构应当畅通提出审查要求、审查建议的渠道，完善接收、登记、审查、处理、反馈等工作机制，提高办理成效。
应为事项正反记录核对
-/
def check_b59bc37483d7_16 : Rule :=
  ⟨"各级人民代表大会常务委员会及其备案审查工作机构", .duty, "畅通提出审查要求、审查建议的渠道，完善接收、登记、审查、处理、反馈等工作机制，提高办理成效"⟩
theorem rule_b59bc37483d7_16 (e : Evidence) :
    (review check_b59bc37483d7_16 e = present check_b59bc37483d7_16.mode ↔ eligible check_b59bc37483d7_16 e ∧
      e.confirms check_b59bc37483d7_16.conduct = .yes ∧ e.refutes check_b59bc37483d7_16.conduct = .no) ∧
    (review check_b59bc37483d7_16 e = absent check_b59bc37483d7_16.mode ↔ eligible check_b59bc37483d7_16 e ∧
      e.confirms check_b59bc37483d7_16.conduct = .no ∧ e.refutes check_b59bc37483d7_16.conduct = .yes) ∧
    (review check_b59bc37483d7_16 e = .conflict ↔ eligible check_b59bc37483d7_16 e ∧
      e.confirms check_b59bc37483d7_16.conduct = .yes ∧ e.refutes check_b59bc37483d7_16.conduct = .yes) :=
  outcomes check_b59bc37483d7_16 e
example : tests check_b59bc37483d7_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第四十三条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
应为事项正反记录核对
-/
def check_8238333422ae_43 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_8238333422ae_43 (e : Evidence) :
    (review check_8238333422ae_43 e = present check_8238333422ae_43.mode ↔ eligible check_8238333422ae_43 e ∧
      e.confirms check_8238333422ae_43.conduct = .yes ∧ e.refutes check_8238333422ae_43.conduct = .no) ∧
    (review check_8238333422ae_43 e = absent check_8238333422ae_43.mode ↔ eligible check_8238333422ae_43 e ∧
      e.confirms check_8238333422ae_43.conduct = .no ∧ e.refutes check_8238333422ae_43.conduct = .yes) ∧
    (review check_8238333422ae_43 e = .conflict ↔ eligible check_8238333422ae_43 e ∧
      e.confirms check_8238333422ae_43.conduct = .yes ∧ e.refutes check_8238333422ae_43.conduct = .yes) :=
  outcomes check_8238333422ae_43 e
example : tests check_8238333422ae_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第三条（节选）　居民委员会成员和社区党组织领导班子成员可以交叉任职。
可选事项正反记录核对
-/
def check_3dc27f4d1066_3 : Rule :=
  ⟨"居民委员会成员和社区党组织领导班子成员", .choice, "交叉任职"⟩
theorem rule_3dc27f4d1066_3 (e : Evidence) :
    (review check_3dc27f4d1066_3 e = present check_3dc27f4d1066_3.mode ↔ eligible check_3dc27f4d1066_3 e ∧
      e.confirms check_3dc27f4d1066_3.conduct = .yes ∧ e.refutes check_3dc27f4d1066_3.conduct = .no) ∧
    (review check_3dc27f4d1066_3 e = absent check_3dc27f4d1066_3.mode ↔ eligible check_3dc27f4d1066_3 e ∧
      e.confirms check_3dc27f4d1066_3.conduct = .no ∧ e.refutes check_3dc27f4d1066_3.conduct = .yes) ∧
    (review check_3dc27f4d1066_3 e = .conflict ↔ eligible check_3dc27f4d1066_3 e ∧
      e.confirms check_3dc27f4d1066_3.conduct = .yes ∧ e.refutes check_3dc27f4d1066_3.conduct = .yes) :=
  outcomes check_3dc27f4d1066_3 e
example : tests check_3dc27f4d1066_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第四十条（节选）　市、县负责房地产交易的管理部门应当建立健全固定的房地产交易场所。
应为事项正反记录核对
-/
def check_3134aba95732_40 : Rule :=
  ⟨"市、县负责房地产交易的管理部门", .duty, "建立健全固定的房地产交易场所"⟩
theorem rule_3134aba95732_40 (e : Evidence) :
    (review check_3134aba95732_40 e = present check_3134aba95732_40.mode ↔ eligible check_3134aba95732_40 e ∧
      e.confirms check_3134aba95732_40.conduct = .yes ∧ e.refutes check_3134aba95732_40.conduct = .no) ∧
    (review check_3134aba95732_40 e = absent check_3134aba95732_40.mode ↔ eligible check_3134aba95732_40 e ∧
      e.confirms check_3134aba95732_40.conduct = .no ∧ e.refutes check_3134aba95732_40.conduct = .yes) ∧
    (review check_3134aba95732_40 e = .conflict ↔ eligible check_3134aba95732_40 e ∧
      e.confirms check_3134aba95732_40.conduct = .yes ∧ e.refutes check_3134aba95732_40.conduct = .yes) :=
  outcomes check_3134aba95732_40 e
example : tests check_3134aba95732_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第四十三条（节选）　人民法院应当依托诉讼服务中心，建立诉调对接综合服务平台，完善诉调对接机制。
应为事项正反记录核对
-/
def check_45e59abc919f_43 : Rule :=
  ⟨"人民法院", .duty, "依托诉讼服务中心，建立诉调对接综合服务平台，完善诉调对接机制"⟩
theorem rule_45e59abc919f_43 (e : Evidence) :
    (review check_45e59abc919f_43 e = present check_45e59abc919f_43.mode ↔ eligible check_45e59abc919f_43 e ∧
      e.confirms check_45e59abc919f_43.conduct = .yes ∧ e.refutes check_45e59abc919f_43.conduct = .no) ∧
    (review check_45e59abc919f_43 e = absent check_45e59abc919f_43.mode ↔ eligible check_45e59abc919f_43 e ∧
      e.confirms check_45e59abc919f_43.conduct = .no ∧ e.refutes check_45e59abc919f_43.conduct = .yes) ∧
    (review check_45e59abc919f_43 e = .conflict ↔ eligible check_45e59abc919f_43 e ∧
      e.confirms check_45e59abc919f_43.conduct = .yes ∧ e.refutes check_45e59abc919f_43.conduct = .yes) :=
  outcomes check_45e59abc919f_43 e
example : tests check_45e59abc919f_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第三十五条（节选）　对长期在农村基层和贫困地区工作的公办幼儿园教师，县级人民政府应当在工资、专业技术职务评聘等方面适当倾斜，完善和提高津贴补贴标准。
应为事项正反记录核对
-/
def check_4a2203e96636_35 : Rule :=
  ⟨"对长期在农村基层和贫困地区工作的公办幼儿园教师，县级人民政府", .duty, "在工资、专业技术职务评聘等方面适当倾斜，完善和提高津贴补贴标准"⟩
theorem rule_4a2203e96636_35 (e : Evidence) :
    (review check_4a2203e96636_35 e = present check_4a2203e96636_35.mode ↔ eligible check_4a2203e96636_35 e ∧
      e.confirms check_4a2203e96636_35.conduct = .yes ∧ e.refutes check_4a2203e96636_35.conduct = .no) ∧
    (review check_4a2203e96636_35 e = absent check_4a2203e96636_35.mode ↔ eligible check_4a2203e96636_35 e ∧
      e.confirms check_4a2203e96636_35.conduct = .no ∧ e.refutes check_4a2203e96636_35.conduct = .yes) ∧
    (review check_4a2203e96636_35 e = .conflict ↔ eligible check_4a2203e96636_35 e ∧
      e.confirms check_4a2203e96636_35.conduct = .yes ∧ e.refutes check_4a2203e96636_35.conduct = .yes) :=
  outcomes check_4a2203e96636_35 e
example : tests check_4a2203e96636_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第二十一条（节选）　宗教活动场所应当成立管理组织，实行民主管理。
应为事项正反记录核对
-/
def check_761811f510b9_21 : Rule :=
  ⟨"宗教活动场所", .duty, "成立管理组织，实行民主管理"⟩
theorem rule_761811f510b9_21 (e : Evidence) :
    (review check_761811f510b9_21 e = present check_761811f510b9_21.mode ↔ eligible check_761811f510b9_21 e ∧
      e.confirms check_761811f510b9_21.conduct = .yes ∧ e.refutes check_761811f510b9_21.conduct = .no) ∧
    (review check_761811f510b9_21 e = absent check_761811f510b9_21.mode ↔ eligible check_761811f510b9_21 e ∧
      e.confirms check_761811f510b9_21.conduct = .no ∧ e.refutes check_761811f510b9_21.conduct = .yes) ∧
    (review check_761811f510b9_21 e = .conflict ↔ eligible check_761811f510b9_21 e ∧
      e.confirms check_761811f510b9_21.conduct = .yes ∧ e.refutes check_761811f510b9_21.conduct = .yes) :=
  outcomes check_761811f510b9_21 e
example : tests check_761811f510b9_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第三十二条（节选）　宗教团体或者宗教活动场所选任、聘用、调整、辞退、清退宗教教职人员，应当报相应的宗教事务主管部门备案。
应为事项正反记录核对
-/
def check_761811f510b9_32 : Rule :=
  ⟨"宗教团体或者宗教活动场所选任、聘用、调整、辞退、清退宗教教职人员，", .duty, "报相应的宗教事务主管部门备案"⟩
theorem rule_761811f510b9_32 (e : Evidence) :
    (review check_761811f510b9_32 e = present check_761811f510b9_32.mode ↔ eligible check_761811f510b9_32 e ∧
      e.confirms check_761811f510b9_32.conduct = .yes ∧ e.refutes check_761811f510b9_32.conduct = .no) ∧
    (review check_761811f510b9_32 e = absent check_761811f510b9_32.mode ↔ eligible check_761811f510b9_32 e ∧
      e.confirms check_761811f510b9_32.conduct = .no ∧ e.refutes check_761811f510b9_32.conduct = .yes) ∧
    (review check_761811f510b9_32 e = .conflict ↔ eligible check_761811f510b9_32 e ∧
      e.confirms check_761811f510b9_32.conduct = .yes ∧ e.refutes check_761811f510b9_32.conduct = .yes) :=
  outcomes check_761811f510b9_32 e
example : tests check_761811f510b9_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第二十八条（节选）　代表在本级人民代表大会闭会期间，参加由本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团安排的代表活动，代表所在单位必须给予时间保障。
应为事项正反记录核对
-/
def check_18ed021294cb_28 : Rule :=
  ⟨"代表在本级人民代表大会闭会期间，参加由本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团安排的代表活动，代表所在单位", .duty, "给予时间保障"⟩
theorem rule_18ed021294cb_28 (e : Evidence) :
    (review check_18ed021294cb_28 e = present check_18ed021294cb_28.mode ↔ eligible check_18ed021294cb_28 e ∧
      e.confirms check_18ed021294cb_28.conduct = .yes ∧ e.refutes check_18ed021294cb_28.conduct = .no) ∧
    (review check_18ed021294cb_28 e = absent check_18ed021294cb_28.mode ↔ eligible check_18ed021294cb_28 e ∧
      e.confirms check_18ed021294cb_28.conduct = .no ∧ e.refutes check_18ed021294cb_28.conduct = .yes) ∧
    (review check_18ed021294cb_28 e = .conflict ↔ eligible check_18ed021294cb_28 e ∧
      e.confirms check_18ed021294cb_28.conduct = .yes ∧ e.refutes check_18ed021294cb_28.conduct = .yes) :=
  outcomes check_18ed021294cb_28 e
example : tests check_18ed021294cb_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第三十三条（节选）　为了便于代表执行代表职务，县级以上的地方各级人民代表大会常务委员会，乡、民族乡、镇人民代表大会主席团应当为本级人民代表大会代表制发代表证。
应为事项正反记录核对
-/
def check_18ed021294cb_33 : Rule :=
  ⟨"为了便于代表执行代表职务，县级以上的地方各级人民代表大会常务委员会，乡、民族乡、镇人民代表大会主席团", .duty, "为本级人民代表大会代表制发代表证"⟩
theorem rule_18ed021294cb_33 (e : Evidence) :
    (review check_18ed021294cb_33 e = present check_18ed021294cb_33.mode ↔ eligible check_18ed021294cb_33 e ∧
      e.confirms check_18ed021294cb_33.conduct = .yes ∧ e.refutes check_18ed021294cb_33.conduct = .no) ∧
    (review check_18ed021294cb_33 e = absent check_18ed021294cb_33.mode ↔ eligible check_18ed021294cb_33 e ∧
      e.confirms check_18ed021294cb_33.conduct = .no ∧ e.refutes check_18ed021294cb_33.conduct = .yes) ∧
    (review check_18ed021294cb_33 e = .conflict ↔ eligible check_18ed021294cb_33 e ∧
      e.confirms check_18ed021294cb_33.conduct = .yes ∧ e.refutes check_18ed021294cb_33.conduct = .yes) :=
  outcomes check_18ed021294cb_33 e
example : tests check_18ed021294cb_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第十一条（节选）　各级国家农业技术推广机构的人员编制应当根据所服务区域的农业特色、种养规模、服务范围和工作任务等合理确定，按核定编制足额配备人员，保证公益性职责的履行。
应为事项正反记录核对
-/
def check_071f394fdd6b_11 : Rule :=
  ⟨"各级国家农业技术推广机构的人员编制", .duty, "根据所服务区域的农业特色、种养规模、服务范围和工作任务等合理确定，按核定编制足额配备人员，保证公益性职责的履行"⟩
theorem rule_071f394fdd6b_11 (e : Evidence) :
    (review check_071f394fdd6b_11 e = present check_071f394fdd6b_11.mode ↔ eligible check_071f394fdd6b_11 e ∧
      e.confirms check_071f394fdd6b_11.conduct = .yes ∧ e.refutes check_071f394fdd6b_11.conduct = .no) ∧
    (review check_071f394fdd6b_11 e = absent check_071f394fdd6b_11.mode ↔ eligible check_071f394fdd6b_11 e ∧
      e.confirms check_071f394fdd6b_11.conduct = .no ∧ e.refutes check_071f394fdd6b_11.conduct = .yes) ∧
    (review check_071f394fdd6b_11 e = .conflict ↔ eligible check_071f394fdd6b_11 e ∧
      e.confirms check_071f394fdd6b_11.conduct = .yes ∧ e.refutes check_071f394fdd6b_11.conduct = .yes) :=
  outcomes check_071f394fdd6b_11 e
example : tests check_071f394fdd6b_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d1ca08ab
原文节选
第十八条（节选）　县级以上人民政府及其语言文字工作部门对在国家通用语言文字推广、研究和管理工作中做出显著成绩的组织和个人，应当予以表彰和奖励。
应为事项正反记录核对
-/
def check_b5b9dd7015e2_18 : Rule :=
  ⟨"县级以上人民政府及其语言文字工作部门对在国家通用语言文字推广、研究和管理工作中做出显著成绩的组织和个人，", .duty, "予以表彰和奖励"⟩
theorem rule_b5b9dd7015e2_18 (e : Evidence) :
    (review check_b5b9dd7015e2_18 e = present check_b5b9dd7015e2_18.mode ↔ eligible check_b5b9dd7015e2_18 e ∧
      e.confirms check_b5b9dd7015e2_18.conduct = .yes ∧ e.refutes check_b5b9dd7015e2_18.conduct = .no) ∧
    (review check_b5b9dd7015e2_18 e = absent check_b5b9dd7015e2_18.mode ↔ eligible check_b5b9dd7015e2_18 e ∧
      e.confirms check_b5b9dd7015e2_18.conduct = .no ∧ e.refutes check_b5b9dd7015e2_18.conduct = .yes) ∧
    (review check_b5b9dd7015e2_18 e = .conflict ↔ eligible check_b5b9dd7015e2_18 e ∧
      e.confirms check_b5b9dd7015e2_18.conduct = .yes ∧ e.refutes check_b5b9dd7015e2_18.conduct = .yes) :=
  outcomes check_b5b9dd7015e2_18 e
example : tests check_b5b9dd7015e2_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第三十七条（节选）　职业院校、职业技能培训机构应当以促进就业为导向，根据经济社会发展和人力资源市场的需要，加强职业能力开发，突出教育培训的针对性和实用性，注重培养技能人才和熟练劳动者。
应为事项正反记录核对
-/
def check_f70dffa541a2_37 : Rule :=
  ⟨"职业院校、职业技能培训机构", .duty, "以促进就业为导向，根据经济社会发展和人力资源市场的需要，加强职业能力开发，突出教育培训的针对性和实用性，注重培养技能人才和熟练劳动者"⟩
theorem rule_f70dffa541a2_37 (e : Evidence) :
    (review check_f70dffa541a2_37 e = present check_f70dffa541a2_37.mode ↔ eligible check_f70dffa541a2_37 e ∧
      e.confirms check_f70dffa541a2_37.conduct = .yes ∧ e.refutes check_f70dffa541a2_37.conduct = .no) ∧
    (review check_f70dffa541a2_37 e = absent check_f70dffa541a2_37.mode ↔ eligible check_f70dffa541a2_37 e ∧
      e.confirms check_f70dffa541a2_37.conduct = .no ∧ e.refutes check_f70dffa541a2_37.conduct = .yes) ∧
    (review check_f70dffa541a2_37 e = .conflict ↔ eligible check_f70dffa541a2_37 e ∧
      e.confirms check_f70dffa541a2_37.conduct = .yes ∧ e.refutes check_f70dffa541a2_37.conduct = .yes) :=
  outcomes check_f70dffa541a2_37 e
example : tests check_f70dffa541a2_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第四条（节选）　工会必须密切联系职工，听取和反映职工的意见和要求，关心职工的生活，帮助职工解决困难，全心全意为职工服务。
应为事项正反记录核对
-/
def check_62a0a78be093_4 : Rule :=
  ⟨"工会", .duty, "密切联系职工，听取和反映职工的意见和要求，关心职工的生活，帮助职工解决困难，全心全意为职工服务"⟩
theorem rule_62a0a78be093_4 (e : Evidence) :
    (review check_62a0a78be093_4 e = present check_62a0a78be093_4.mode ↔ eligible check_62a0a78be093_4 e ∧
      e.confirms check_62a0a78be093_4.conduct = .yes ∧ e.refutes check_62a0a78be093_4.conduct = .no) ∧
    (review check_62a0a78be093_4 e = absent check_62a0a78be093_4.mode ↔ eligible check_62a0a78be093_4 e ∧
      e.confirms check_62a0a78be093_4.conduct = .no ∧ e.refutes check_62a0a78be093_4.conduct = .yes) ∧
    (review check_62a0a78be093_4 e = .conflict ↔ eligible check_62a0a78be093_4 e ∧
      e.confirms check_62a0a78be093_4.conduct = .yes ∧ e.refutes check_62a0a78be093_4.conduct = .yes) :=
  outcomes check_62a0a78be093_4 e
example : tests check_62a0a78be093_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第十条（节选）　各级工会设女职工委员会，女职工不足二十五人的基层工会可以设女职工委员。
可选事项正反记录核对
-/
def check_62a0a78be093_10 : Rule :=
  ⟨"各级工会设女职工委员会，女职工不足二十五人的基层工会", .choice, "设女职工委员"⟩
theorem rule_62a0a78be093_10 (e : Evidence) :
    (review check_62a0a78be093_10 e = present check_62a0a78be093_10.mode ↔ eligible check_62a0a78be093_10 e ∧
      e.confirms check_62a0a78be093_10.conduct = .yes ∧ e.refutes check_62a0a78be093_10.conduct = .no) ∧
    (review check_62a0a78be093_10 e = absent check_62a0a78be093_10.mode ↔ eligible check_62a0a78be093_10 e ∧
      e.confirms check_62a0a78be093_10.conduct = .no ∧ e.refutes check_62a0a78be093_10.conduct = .yes) ∧
    (review check_62a0a78be093_10 e = .conflict ↔ eligible check_62a0a78be093_10 e ∧
      e.confirms check_62a0a78be093_10.conduct = .yes ∧ e.refutes check_62a0a78be093_10.conduct = .yes) :=
  outcomes check_62a0a78be093_10 e
example : tests check_62a0a78be093_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第二十一条（节选）　职工认为企业侵犯其劳动权益而申请劳动争议仲裁或者向人民法院提起诉讼的，工会应当给予支持和帮助。
应为事项正反记录核对
-/
def check_62a0a78be093_21 : Rule :=
  ⟨"职工认为企业侵犯其劳动权益而申请劳动争议仲裁或者向人民法院提起诉讼的，工会", .duty, "给予支持和帮助"⟩
theorem rule_62a0a78be093_21 (e : Evidence) :
    (review check_62a0a78be093_21 e = present check_62a0a78be093_21.mode ↔ eligible check_62a0a78be093_21 e ∧
      e.confirms check_62a0a78be093_21.conduct = .yes ∧ e.refutes check_62a0a78be093_21.conduct = .no) ∧
    (review check_62a0a78be093_21 e = absent check_62a0a78be093_21.mode ↔ eligible check_62a0a78be093_21 e ∧
      e.confirms check_62a0a78be093_21.conduct = .no ∧ e.refutes check_62a0a78be093_21.conduct = .yes) ∧
    (review check_62a0a78be093_21 e = .conflict ↔ eligible check_62a0a78be093_21 e ∧
      e.confirms check_62a0a78be093_21.conduct = .yes ∧ e.refutes check_62a0a78be093_21.conduct = .yes) :=
  outcomes check_62a0a78be093_21 e
example : tests check_62a0a78be093_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第二十九条（节选）　对工会提出的意见，有关部门应当及时研究，给予答复。
应为事项正反记录核对
-/
def check_62a0a78be093_29 : Rule :=
  ⟨"对工会提出的意见，有关部门", .duty, "及时研究，给予答复"⟩
theorem rule_62a0a78be093_29 (e : Evidence) :
    (review check_62a0a78be093_29 e = present check_62a0a78be093_29.mode ↔ eligible check_62a0a78be093_29 e ∧
      e.confirms check_62a0a78be093_29.conduct = .yes ∧ e.refutes check_62a0a78be093_29.conduct = .no) ∧
    (review check_62a0a78be093_29 e = absent check_62a0a78be093_29.mode ↔ eligible check_62a0a78be093_29 e ∧
      e.confirms check_62a0a78be093_29.conduct = .no ∧ e.refutes check_62a0a78be093_29.conduct = .yes) ∧
    (review check_62a0a78be093_29 e = .conflict ↔ eligible check_62a0a78be093_29 e ∧
      e.confirms check_62a0a78be093_29.conduct = .yes ∧ e.refutes check_62a0a78be093_29.conduct = .yes) :=
  outcomes check_62a0a78be093_29 e
example : tests check_62a0a78be093_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第十七条（节选）　对生活确有困难的归侨、侨眷户，各级人民政府、所在单位应当给予扶助。
应为事项正反记录核对
-/
def check_e5efa481b26e_17 : Rule :=
  ⟨"对生活确有困难的归侨、侨眷户，各级人民政府、所在单位", .duty, "给予扶助"⟩
theorem rule_e5efa481b26e_17 (e : Evidence) :
    (review check_e5efa481b26e_17 e = present check_e5efa481b26e_17.mode ↔ eligible check_e5efa481b26e_17 e ∧
      e.confirms check_e5efa481b26e_17.conduct = .yes ∧ e.refutes check_e5efa481b26e_17.conduct = .no) ∧
    (review check_e5efa481b26e_17 e = absent check_e5efa481b26e_17.mode ↔ eligible check_e5efa481b26e_17 e ∧
      e.confirms check_e5efa481b26e_17.conduct = .no ∧ e.refutes check_e5efa481b26e_17.conduct = .yes) ∧
    (review check_e5efa481b26e_17 e = .conflict ↔ eligible check_e5efa481b26e_17 e ∧
      e.confirms check_e5efa481b26e_17.conduct = .yes ∧ e.refutes check_e5efa481b26e_17.conduct = .yes) :=
  outcomes check_e5efa481b26e_17 e
example : tests check_e5efa481b26e_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第二十条（节选）　招标人应当自确定中标人之日起７日内，向中标人发出中标通知书，并同时将中标结果通知所有未中标的投标人。
应为事项正反记录核对
-/
def check_a387c888d0f2_20 : Rule :=
  ⟨"招标人", .duty, "自确定中标人之日起７日内，向中标人发出中标通知书，并同时将中标结果通知所有未中标的投标人"⟩
theorem rule_a387c888d0f2_20 (e : Evidence) :
    (review check_a387c888d0f2_20 e = present check_a387c888d0f2_20.mode ↔ eligible check_a387c888d0f2_20 e ∧
      e.confirms check_a387c888d0f2_20.conduct = .yes ∧ e.refutes check_a387c888d0f2_20.conduct = .no) ∧
    (review check_a387c888d0f2_20 e = absent check_a387c888d0f2_20.mode ↔ eligible check_a387c888d0f2_20 e ∧
      e.confirms check_a387c888d0f2_20.conduct = .no ∧ e.refutes check_a387c888d0f2_20.conduct = .yes) ∧
    (review check_a387c888d0f2_20 e = .conflict ↔ eligible check_a387c888d0f2_20 e ∧
      e.confirms check_a387c888d0f2_20.conduct = .yes ∧ e.refutes check_a387c888d0f2_20.conduct = .yes) :=
  outcomes check_a387c888d0f2_20 e
example : tests check_a387c888d0f2_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第二十五条（节选）　各级人民政府及有关部门和学校对在教育教学等方面取得优异成绩或作出突出贡献的教师，应当予以表彰、奖励。
应为事项正反记录核对
-/
def check_1c27c6e89571_25 : Rule :=
  ⟨"各级人民政府及有关部门和学校对在教育教学等方面取得优异成绩或作出突出贡献的教师，", .duty, "予以表彰、奖励"⟩
theorem rule_1c27c6e89571_25 (e : Evidence) :
    (review check_1c27c6e89571_25 e = present check_1c27c6e89571_25.mode ↔ eligible check_1c27c6e89571_25 e ∧
      e.confirms check_1c27c6e89571_25.conduct = .yes ∧ e.refutes check_1c27c6e89571_25.conduct = .no) ∧
    (review check_1c27c6e89571_25 e = absent check_1c27c6e89571_25.mode ↔ eligible check_1c27c6e89571_25 e ∧
      e.confirms check_1c27c6e89571_25.conduct = .no ∧ e.refutes check_1c27c6e89571_25.conduct = .yes) ∧
    (review check_1c27c6e89571_25 e = .conflict ↔ eligible check_1c27c6e89571_25 e ∧
      e.confirms check_1c27c6e89571_25.conduct = .yes ∧ e.refutes check_1c27c6e89571_25.conduct = .yes) :=
  outcomes check_1c27c6e89571_25 e
example : tests check_1c27c6e89571_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第二十二条（节选）　在江河、湖泊上建设水工程，未取得有管辖权的水行政主管部门按照管理权限签署的符合流域综合规划要求的规划同意书的，建设单位不得开工建设。
禁止事项正反记录核对
-/
def check_d947b7882b46_22 : Rule :=
  ⟨"在江河、湖泊上建设水工程，未取得有管辖权的水行政主管部门按照管理权限签署的符合流域综合规划要求的规划同意书的，建设单位", .ban, "开工建设"⟩
theorem rule_d947b7882b46_22 (e : Evidence) :
    (review check_d947b7882b46_22 e = present check_d947b7882b46_22.mode ↔ eligible check_d947b7882b46_22 e ∧
      e.confirms check_d947b7882b46_22.conduct = .yes ∧ e.refutes check_d947b7882b46_22.conduct = .no) ∧
    (review check_d947b7882b46_22 e = absent check_d947b7882b46_22.mode ↔ eligible check_d947b7882b46_22 e ∧
      e.confirms check_d947b7882b46_22.conduct = .no ∧ e.refutes check_d947b7882b46_22.conduct = .yes) ∧
    (review check_d947b7882b46_22 e = .conflict ↔ eligible check_d947b7882b46_22 e ∧
      e.confirms check_d947b7882b46_22.conduct = .yes ∧ e.refutes check_d947b7882b46_22.conduct = .yes) :=
  outcomes check_d947b7882b46_22 e
example : tests check_d947b7882b46_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第三十七条（节选）　县级以上人民政府水行政主管部门对取得取水许可证的单位和个人的取水情况进行检查，有关单位和个人应当予以配合，并如实提供取水数据等有关资料。
应为事项正反记录核对
-/
def check_d947b7882b46_37 : Rule :=
  ⟨"县级以上人民政府水行政主管部门对取得取水许可证的单位和个人的取水情况进行检查，有关单位和个人", .duty, "予以配合，并如实提供取水数据等有关资料"⟩
theorem rule_d947b7882b46_37 (e : Evidence) :
    (review check_d947b7882b46_37 e = present check_d947b7882b46_37.mode ↔ eligible check_d947b7882b46_37 e ∧
      e.confirms check_d947b7882b46_37.conduct = .yes ∧ e.refutes check_d947b7882b46_37.conduct = .no) ∧
    (review check_d947b7882b46_37 e = absent check_d947b7882b46_37.mode ↔ eligible check_d947b7882b46_37 e ∧
      e.confirms check_d947b7882b46_37.conduct = .no ∧ e.refutes check_d947b7882b46_37.conduct = .yes) ∧
    (review check_d947b7882b46_37 e = .conflict ↔ eligible check_d947b7882b46_37 e ∧
      e.confirms check_d947b7882b46_37.conduct = .yes ∧ e.refutes check_d947b7882b46_37.conduct = .yes) :=
  outcomes check_d947b7882b46_37 e
example : tests check_d947b7882b46_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第十七条（节选）　依法取得烟草专卖零售许可证的企业和个人，应当在发证机关所在地烟草专卖批发企业进货。
应为事项正反记录核对
-/
def check_88171c16cdfe_17 : Rule :=
  ⟨"依法取得烟草专卖零售许可证的企业和个人，", .duty, "在发证机关所在地烟草专卖批发企业进货"⟩
theorem rule_88171c16cdfe_17 (e : Evidence) :
    (review check_88171c16cdfe_17 e = present check_88171c16cdfe_17.mode ↔ eligible check_88171c16cdfe_17 e ∧
      e.confirms check_88171c16cdfe_17.conduct = .yes ∧ e.refutes check_88171c16cdfe_17.conduct = .no) ∧
    (review check_88171c16cdfe_17 e = absent check_88171c16cdfe_17.mode ↔ eligible check_88171c16cdfe_17 e ∧
      e.confirms check_88171c16cdfe_17.conduct = .no ∧ e.refutes check_88171c16cdfe_17.conduct = .yes) ∧
    (review check_88171c16cdfe_17 e = .conflict ↔ eligible check_88171c16cdfe_17 e ∧
      e.confirms check_88171c16cdfe_17.conduct = .yes ∧ e.refutes check_88171c16cdfe_17.conduct = .yes) :=
  outcomes check_88171c16cdfe_17 e
example : tests check_88171c16cdfe_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第二十六条（节选）　在河道内划定采砂区域涉及航道的，应当征求相关交通运输主管部门的意见。
应为事项正反记录核对
-/
def check_b3248b2e4633_26 : Rule :=
  ⟨"在河道内划定采砂区域涉及航道的，", .duty, "征求相关交通运输主管部门的意见"⟩
theorem rule_b3248b2e4633_26 (e : Evidence) :
    (review check_b3248b2e4633_26 e = present check_b3248b2e4633_26.mode ↔ eligible check_b3248b2e4633_26 e ∧
      e.confirms check_b3248b2e4633_26.conduct = .yes ∧ e.refutes check_b3248b2e4633_26.conduct = .no) ∧
    (review check_b3248b2e4633_26 e = absent check_b3248b2e4633_26.mode ↔ eligible check_b3248b2e4633_26 e ∧
      e.confirms check_b3248b2e4633_26.conduct = .no ∧ e.refutes check_b3248b2e4633_26.conduct = .yes) ∧
    (review check_b3248b2e4633_26 e = .conflict ↔ eligible check_b3248b2e4633_26 e ∧
      e.confirms check_b3248b2e4633_26.conduct = .yes ∧ e.refutes check_b3248b2e4633_26.conduct = .yes) :=
  outcomes check_b3248b2e4633_26 e
example : tests check_b3248b2e4633_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第三十条（节选）　公路、城市道路的交叉路口，未设置交通信号灯的，应当规范设置让行交通标志或者交通标线。
应为事项正反记录核对
-/
def check_aef7a980b8d3_30 : Rule :=
  ⟨"公路、城市道路的交叉路口，未设置交通信号灯的，", .duty, "规范设置让行交通标志或者交通标线"⟩
theorem rule_aef7a980b8d3_30 (e : Evidence) :
    (review check_aef7a980b8d3_30 e = present check_aef7a980b8d3_30.mode ↔ eligible check_aef7a980b8d3_30 e ∧
      e.confirms check_aef7a980b8d3_30.conduct = .yes ∧ e.refutes check_aef7a980b8d3_30.conduct = .no) ∧
    (review check_aef7a980b8d3_30 e = absent check_aef7a980b8d3_30.mode ↔ eligible check_aef7a980b8d3_30 e ∧
      e.confirms check_aef7a980b8d3_30.conduct = .no ∧ e.refutes check_aef7a980b8d3_30.conduct = .yes) ∧
    (review check_aef7a980b8d3_30 e = .conflict ↔ eligible check_aef7a980b8d3_30 e ∧
      e.confirms check_aef7a980b8d3_30.conduct = .yes ∧ e.refutes check_aef7a980b8d3_30.conduct = .yes) :=
  outcomes check_aef7a980b8d3_30 e
example : tests check_aef7a980b8d3_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第二十一条（节选）　家庭成员应当共同培育积极向上的家庭文化，传承优良家风家教，为未成年人健康成长营造良好的家庭环境。
应为事项正反记录核对
-/
def check_129b2d25c469_21 : Rule :=
  ⟨"家庭成员", .duty, "共同培育积极向上的家庭文化，传承优良家风家教，为未成年人健康成长营造良好的家庭环境"⟩
theorem rule_129b2d25c469_21 (e : Evidence) :
    (review check_129b2d25c469_21 e = present check_129b2d25c469_21.mode ↔ eligible check_129b2d25c469_21 e ∧
      e.confirms check_129b2d25c469_21.conduct = .yes ∧ e.refutes check_129b2d25c469_21.conduct = .no) ∧
    (review check_129b2d25c469_21 e = absent check_129b2d25c469_21.mode ↔ eligible check_129b2d25c469_21 e ∧
      e.confirms check_129b2d25c469_21.conduct = .no ∧ e.refutes check_129b2d25c469_21.conduct = .yes) ∧
    (review check_129b2d25c469_21 e = .conflict ↔ eligible check_129b2d25c469_21 e ∧
      e.confirms check_129b2d25c469_21.conduct = .yes ∧ e.refutes check_129b2d25c469_21.conduct = .yes) :=
  outcomes check_129b2d25c469_21 e
example : tests check_129b2d25c469_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第三十五条（节选）　幼儿园、中小学等学校应当关注留守、流动、贫困、重病、残疾等未成年人，指导未成年人的父母或者其他监护人实施家庭教育。
应为事项正反记录核对
-/
def check_129b2d25c469_35 : Rule :=
  ⟨"幼儿园、中小学等学校", .duty, "关注留守、流动、贫困、重病、残疾等未成年人，指导未成年人的父母或者其他监护人实施家庭教育"⟩
theorem rule_129b2d25c469_35 (e : Evidence) :
    (review check_129b2d25c469_35 e = present check_129b2d25c469_35.mode ↔ eligible check_129b2d25c469_35 e ∧
      e.confirms check_129b2d25c469_35.conduct = .yes ∧ e.refutes check_129b2d25c469_35.conduct = .no) ∧
    (review check_129b2d25c469_35 e = absent check_129b2d25c469_35.mode ↔ eligible check_129b2d25c469_35 e ∧
      e.confirms check_129b2d25c469_35.conduct = .no ∧ e.refutes check_129b2d25c469_35.conduct = .yes) ∧
    (review check_129b2d25c469_35 e = .conflict ↔ eligible check_129b2d25c469_35 e ∧
      e.confirms check_129b2d25c469_35.conduct = .yes ∧ e.refutes check_129b2d25c469_35.conduct = .yes) :=
  outcomes check_129b2d25c469_35 e
example : tests check_129b2d25c469_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第二十七条（节选）　供水协议应当包括年度供水量、计量方式、供水水质、交水断面、交水方式、水价、水费支付时间和方式、违约责任等。
应为事项正反记录核对
-/
def check_69948308459d_27 : Rule :=
  ⟨"供水协议", .duty, "包括年度供水量、计量方式、供水水质、交水断面、交水方式、水价、水费支付时间和方式、违约责任等"⟩
theorem rule_69948308459d_27 (e : Evidence) :
    (review check_69948308459d_27 e = present check_69948308459d_27.mode ↔ eligible check_69948308459d_27 e ∧
      e.confirms check_69948308459d_27.conduct = .yes ∧ e.refutes check_69948308459d_27.conduct = .no) ∧
    (review check_69948308459d_27 e = absent check_69948308459d_27.mode ↔ eligible check_69948308459d_27 e ∧
      e.confirms check_69948308459d_27.conduct = .no ∧ e.refutes check_69948308459d_27.conduct = .yes) ∧
    (review check_69948308459d_27 e = .conflict ↔ eligible check_69948308459d_27 e ∧
      e.confirms check_69948308459d_27.conduct = .yes ∧ e.refutes check_69948308459d_27.conduct = .yes) :=
  outcomes check_69948308459d_27 e
example : tests check_69948308459d_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第十九条（节选）　县级以上人民政府抗旱指挥机构按照水工程管理权限，对水量、水质拥有调度权，有关人民政府和水工程管理单位应当服从上级抗旱指挥机构的统一调度。
应为事项正反记录核对
-/
def check_38276d6bed22_19 : Rule :=
  ⟨"县级以上人民政府抗旱指挥机构按照水工程管理权限，对水量、水质拥有调度权，有关人民政府和水工程管理单位", .duty, "服从上级抗旱指挥机构的统一调度"⟩
theorem rule_38276d6bed22_19 (e : Evidence) :
    (review check_38276d6bed22_19 e = present check_38276d6bed22_19.mode ↔ eligible check_38276d6bed22_19 e ∧
      e.confirms check_38276d6bed22_19.conduct = .yes ∧ e.refutes check_38276d6bed22_19.conduct = .no) ∧
    (review check_38276d6bed22_19 e = absent check_38276d6bed22_19.mode ↔ eligible check_38276d6bed22_19 e ∧
      e.confirms check_38276d6bed22_19.conduct = .no ∧ e.refutes check_38276d6bed22_19.conduct = .yes) ∧
    (review check_38276d6bed22_19 e = .conflict ↔ eligible check_38276d6bed22_19 e ∧
      e.confirms check_38276d6bed22_19.conduct = .yes ∧ e.refutes check_38276d6bed22_19.conduct = .yes) :=
  outcomes check_38276d6bed22_19 e
example : tests check_38276d6bed22_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第二十三条（节选）　水工程设施采取承包、租赁、股份制、股份合作制等方式经营的，经营者应当服从县级以上人民政府水行政主管部门的用水调度。
应为事项正反记录核对
-/
def check_38276d6bed22_23 : Rule :=
  ⟨"水工程设施采取承包、租赁、股份制、股份合作制等方式经营的，经营者", .duty, "服从县级以上人民政府水行政主管部门的用水调度"⟩
theorem rule_38276d6bed22_23 (e : Evidence) :
    (review check_38276d6bed22_23 e = present check_38276d6bed22_23.mode ↔ eligible check_38276d6bed22_23 e ∧
      e.confirms check_38276d6bed22_23.conduct = .yes ∧ e.refutes check_38276d6bed22_23.conduct = .no) ∧
    (review check_38276d6bed22_23 e = absent check_38276d6bed22_23.mode ↔ eligible check_38276d6bed22_23 e ∧
      e.confirms check_38276d6bed22_23.conduct = .no ∧ e.refutes check_38276d6bed22_23.conduct = .yes) ∧
    (review check_38276d6bed22_23 e = .conflict ↔ eligible check_38276d6bed22_23 e ∧
      e.confirms check_38276d6bed22_23.conduct = .yes ∧ e.refutes check_38276d6bed22_23.conduct = .yes) :=
  outcomes check_38276d6bed22_23 e
example : tests check_38276d6bed22_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第四十一条（节选）　对在其他单位工作或者无工作单位的随调配偶，安置地人民政府应当提供就业指导，协助实现就业。
应为事项正反记录核对
-/
def check_95cb8e645411_41 : Rule :=
  ⟨"对在其他单位工作或者无工作单位的随调配偶，安置地人民政府", .duty, "提供就业指导，协助实现就业"⟩
theorem rule_95cb8e645411_41 (e : Evidence) :
    (review check_95cb8e645411_41 e = present check_95cb8e645411_41.mode ↔ eligible check_95cb8e645411_41 e ∧
      e.confirms check_95cb8e645411_41.conduct = .yes ∧ e.refutes check_95cb8e645411_41.conduct = .no) ∧
    (review check_95cb8e645411_41 e = absent check_95cb8e645411_41.mode ↔ eligible check_95cb8e645411_41 e ∧
      e.confirms check_95cb8e645411_41.conduct = .no ∧ e.refutes check_95cb8e645411_41.conduct = .yes) ∧
    (review check_95cb8e645411_41 e = .conflict ↔ eligible check_95cb8e645411_41 e ∧
      e.confirms check_95cb8e645411_41.conduct = .yes ∧ e.refutes check_95cb8e645411_41.conduct = .yes) :=
  outcomes check_95cb8e645411_41 e
example : tests check_95cb8e645411_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第三条（节选）　文化经营活动应当坚持为人民服务、为社会主义服务的方向，弘扬民族优秀文化，丰富人民群众的精神文化生活。
应为事项正反记录核对
-/
def check_fe34fe33036a_3 : Rule :=
  ⟨"文化经营活动", .duty, "坚持为人民服务、为社会主义服务的方向，弘扬民族优秀文化，丰富人民群众的精神文化生活"⟩
theorem rule_fe34fe33036a_3 (e : Evidence) :
    (review check_fe34fe33036a_3 e = present check_fe34fe33036a_3.mode ↔ eligible check_fe34fe33036a_3 e ∧
      e.confirms check_fe34fe33036a_3.conduct = .yes ∧ e.refutes check_fe34fe33036a_3.conduct = .no) ∧
    (review check_fe34fe33036a_3 e = absent check_fe34fe33036a_3.mode ↔ eligible check_fe34fe33036a_3 e ∧
      e.confirms check_fe34fe33036a_3.conduct = .no ∧ e.refutes check_fe34fe33036a_3.conduct = .yes) ∧
    (review check_fe34fe33036a_3 e = .conflict ↔ eligible check_fe34fe33036a_3 e ∧
      e.confirms check_fe34fe33036a_3.conduct = .yes ∧ e.refutes check_fe34fe33036a_3.conduct = .yes) :=
  outcomes check_fe34fe33036a_3 e
example : tests check_fe34fe33036a_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第十条（节选）　设立营业性娱乐场所经营单位、演出经纪机构、文艺表演团体、互联网上网服务营业场所经营单位，应当依法向文化行政部门申领文化经营许可证。
应为事项正反记录核对
-/
def check_fe34fe33036a_10 : Rule :=
  ⟨"设立营业性娱乐场所经营单位、演出经纪机构、文艺表演团体、互联网上网服务营业场所经营单位，", .duty, "依法向文化行政部门申领文化经营许可证"⟩
theorem rule_fe34fe33036a_10 (e : Evidence) :
    (review check_fe34fe33036a_10 e = present check_fe34fe33036a_10.mode ↔ eligible check_fe34fe33036a_10 e ∧
      e.confirms check_fe34fe33036a_10.conduct = .yes ∧ e.refutes check_fe34fe33036a_10.conduct = .no) ∧
    (review check_fe34fe33036a_10 e = absent check_fe34fe33036a_10.mode ↔ eligible check_fe34fe33036a_10 e ∧
      e.confirms check_fe34fe33036a_10.conduct = .no ∧ e.refutes check_fe34fe33036a_10.conduct = .yes) ∧
    (review check_fe34fe33036a_10 e = .conflict ↔ eligible check_fe34fe33036a_10 e ∧
      e.confirms check_fe34fe33036a_10.conduct = .yes ∧ e.refutes check_fe34fe33036a_10.conduct = .yes) :=
  outcomes check_fe34fe33036a_10 e
example : tests check_fe34fe33036a_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第十六条（节选）　开展文化经营活动应当坚持社会效益和经济效益的统一。
应为事项正反记录核对
-/
def check_fe34fe33036a_16 : Rule :=
  ⟨"开展文化经营活动", .duty, "坚持社会效益和经济效益的统一"⟩
theorem rule_fe34fe33036a_16 (e : Evidence) :
    (review check_fe34fe33036a_16 e = present check_fe34fe33036a_16.mode ↔ eligible check_fe34fe33036a_16 e ∧
      e.confirms check_fe34fe33036a_16.conduct = .yes ∧ e.refutes check_fe34fe33036a_16.conduct = .no) ∧
    (review check_fe34fe33036a_16 e = absent check_fe34fe33036a_16.mode ↔ eligible check_fe34fe33036a_16 e ∧
      e.confirms check_fe34fe33036a_16.conduct = .no ∧ e.refutes check_fe34fe33036a_16.conduct = .yes) ∧
    (review check_fe34fe33036a_16 e = .conflict ↔ eligible check_fe34fe33036a_16 e ∧
      e.confirms check_fe34fe33036a_16.conduct = .yes ∧ e.refutes check_fe34fe33036a_16.conduct = .yes) :=
  outcomes check_fe34fe33036a_16 e
example : tests check_fe34fe33036a_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第十二条（节选）　订立三方书面协议，不改变平台企业、平台用工合作企业应当承担的用工主体责任。
应为事项正反记录核对
-/
def check_e09639a590d7_12 : Rule :=
  ⟨"订立三方书面协议，不改变平台企业、平台用工合作企业", .duty, "承担的用工主体责任"⟩
theorem rule_e09639a590d7_12 (e : Evidence) :
    (review check_e09639a590d7_12 e = present check_e09639a590d7_12.mode ↔ eligible check_e09639a590d7_12 e ∧
      e.confirms check_e09639a590d7_12.conduct = .yes ∧ e.refutes check_e09639a590d7_12.conduct = .no) ∧
    (review check_e09639a590d7_12 e = absent check_e09639a590d7_12.mode ↔ eligible check_e09639a590d7_12 e ∧
      e.confirms check_e09639a590d7_12.conduct = .no ∧ e.refutes check_e09639a590d7_12.conduct = .yes) ∧
    (review check_e09639a590d7_12 e = .conflict ↔ eligible check_e09639a590d7_12 e ∧
      e.confirms check_e09639a590d7_12.conduct = .yes ∧ e.refutes check_e09639a590d7_12.conduct = .yes) :=
  outcomes check_e09639a590d7_12 e
example : tests check_e09639a590d7_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第三十七条（节选）　县级以上人民政府应当优先将道路基础设施智能化建设纳入相关城市道路规划，结合需要配套建设、完善智能网联汽车通用的通信设施、感知设施、计算设施等车路协同基础设施，促进智能城市基础设施与智能网联汽车协同发展。
应为事项正反记录核对
-/
def check_935fed87757d_37 : Rule :=
  ⟨"县级以上人民政府", .duty, "优先将道路基础设施智能化建设纳入相关城市道路规划，结合需要配套建设、完善智能网联汽车通用的通信设施、感知设施、计算设施等车路协同基础设施，促进智能城市基础设施与智能网联汽车协同发展"⟩
theorem rule_935fed87757d_37 (e : Evidence) :
    (review check_935fed87757d_37 e = present check_935fed87757d_37.mode ↔ eligible check_935fed87757d_37 e ∧
      e.confirms check_935fed87757d_37.conduct = .yes ∧ e.refutes check_935fed87757d_37.conduct = .no) ∧
    (review check_935fed87757d_37 e = absent check_935fed87757d_37.mode ↔ eligible check_935fed87757d_37 e ∧
      e.confirms check_935fed87757d_37.conduct = .no ∧ e.refutes check_935fed87757d_37.conduct = .yes) ∧
    (review check_935fed87757d_37 e = .conflict ↔ eligible check_935fed87757d_37 e ∧
      e.confirms check_935fed87757d_37.conduct = .yes ∧ e.refutes check_935fed87757d_37.conduct = .yes) :=
  outcomes check_935fed87757d_37 e
example : tests check_935fed87757d_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第十二条（节选）　使用组网运行的无线电通信系统的单位或者个人，应当按照无线电频率使用许可证的要求，每年3月底前向作出许可决定的无线电管理机构报送上一年度无线电频率使用情况，并对报送材料的真实性负责。
应为事项正反记录核对
-/
def check_679c8df46a00_12 : Rule :=
  ⟨"使用组网运行的无线电通信系统的单位或者个人，", .duty, "按照无线电频率使用许可证的要求，每年3月底前向作出许可决定的无线电管理机构报送上一年度无线电频率使用情况，并对报送材料的真实性负责"⟩
theorem rule_679c8df46a00_12 (e : Evidence) :
    (review check_679c8df46a00_12 e = present check_679c8df46a00_12.mode ↔ eligible check_679c8df46a00_12 e ∧
      e.confirms check_679c8df46a00_12.conduct = .yes ∧ e.refutes check_679c8df46a00_12.conduct = .no) ∧
    (review check_679c8df46a00_12 e = absent check_679c8df46a00_12.mode ↔ eligible check_679c8df46a00_12 e ∧
      e.confirms check_679c8df46a00_12.conduct = .no ∧ e.refutes check_679c8df46a00_12.conduct = .yes) ∧
    (review check_679c8df46a00_12 e = .conflict ↔ eligible check_679c8df46a00_12 e ∧
      e.confirms check_679c8df46a00_12.conduct = .yes ∧ e.refutes check_679c8df46a00_12.conduct = .yes) :=
  outcomes check_679c8df46a00_12 e
example : tests check_679c8df46a00_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第三条（节选）　村民委员会成员和村党组织领导班子成员可以交叉任职。
可选事项正反记录核对
-/
def check_c9e3feb27a86_3 : Rule :=
  ⟨"村民委员会成员和村党组织领导班子成员", .choice, "交叉任职"⟩
theorem rule_c9e3feb27a86_3 (e : Evidence) :
    (review check_c9e3feb27a86_3 e = present check_c9e3feb27a86_3.mode ↔ eligible check_c9e3feb27a86_3 e ∧
      e.confirms check_c9e3feb27a86_3.conduct = .yes ∧ e.refutes check_c9e3feb27a86_3.conduct = .no) ∧
    (review check_c9e3feb27a86_3 e = absent check_c9e3feb27a86_3.mode ↔ eligible check_c9e3feb27a86_3 e ∧
      e.confirms check_c9e3feb27a86_3.conduct = .no ∧ e.refutes check_c9e3feb27a86_3.conduct = .yes) ∧
    (review check_c9e3feb27a86_3 e = .conflict ↔ eligible check_c9e3feb27a86_3 e ∧
      e.confirms check_c9e3feb27a86_3.conduct = .yes ∧ e.refutes check_c9e3feb27a86_3.conduct = .yes) :=
  outcomes check_c9e3feb27a86_3 e
example : tests check_c9e3feb27a86_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第十九条（节选）　在森林公园内进行建设活动，建设单位应当在施工中采取措施，保护施工现场周围的景观植被、山体和水体。
应为事项正反记录核对
-/
def check_e7ee7db05ead_19 : Rule :=
  ⟨"在森林公园内进行建设活动，建设单位", .duty, "在施工中采取措施，保护施工现场周围的景观植被、山体和水体"⟩
theorem rule_e7ee7db05ead_19 (e : Evidence) :
    (review check_e7ee7db05ead_19 e = present check_e7ee7db05ead_19.mode ↔ eligible check_e7ee7db05ead_19 e ∧
      e.confirms check_e7ee7db05ead_19.conduct = .yes ∧ e.refutes check_e7ee7db05ead_19.conduct = .no) ∧
    (review check_e7ee7db05ead_19 e = absent check_e7ee7db05ead_19.mode ↔ eligible check_e7ee7db05ead_19 e ∧
      e.confirms check_e7ee7db05ead_19.conduct = .no ∧ e.refutes check_e7ee7db05ead_19.conduct = .yes) ∧
    (review check_e7ee7db05ead_19 e = .conflict ↔ eligible check_e7ee7db05ead_19 e ∧
      e.confirms check_e7ee7db05ead_19.conduct = .yes ∧ e.refutes check_e7ee7db05ead_19.conduct = .yes) :=
  outcomes check_e7ee7db05ead_19 e
example : tests check_e7ee7db05ead_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第三十二条（节选）　残疾人所在单位应当给予支持。
应为事项正反记录核对
-/
def check_37b92f9c4313_32 : Rule :=
  ⟨"残疾人所在单位", .duty, "给予支持"⟩
theorem rule_37b92f9c4313_32 (e : Evidence) :
    (review check_37b92f9c4313_32 e = present check_37b92f9c4313_32.mode ↔ eligible check_37b92f9c4313_32 e ∧
      e.confirms check_37b92f9c4313_32.conduct = .yes ∧ e.refutes check_37b92f9c4313_32.conduct = .no) ∧
    (review check_37b92f9c4313_32 e = absent check_37b92f9c4313_32.mode ↔ eligible check_37b92f9c4313_32 e ∧
      e.confirms check_37b92f9c4313_32.conduct = .no ∧ e.refutes check_37b92f9c4313_32.conduct = .yes) ∧
    (review check_37b92f9c4313_32 e = .conflict ↔ eligible check_37b92f9c4313_32 e ∧
      e.confirms check_37b92f9c4313_32.conduct = .yes ∧ e.refutes check_37b92f9c4313_32.conduct = .yes) :=
  outcomes check_37b92f9c4313_32 e
example : tests check_37b92f9c4313_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文节选
第二十六条（节选）　各类规划和建设项目应当充分考虑气候资源状况和可利用程度，避免或者减轻对气候和生态环境造成不良影响。
应为事项正反记录核对
-/
def check_5c471251fbd6_26 : Rule :=
  ⟨"各类规划和建设项目", .duty, "充分考虑气候资源状况和可利用程度，避免或者减轻对气候和生态环境造成不良影响"⟩
theorem rule_5c471251fbd6_26 (e : Evidence) :
    (review check_5c471251fbd6_26 e = present check_5c471251fbd6_26.mode ↔ eligible check_5c471251fbd6_26 e ∧
      e.confirms check_5c471251fbd6_26.conduct = .yes ∧ e.refutes check_5c471251fbd6_26.conduct = .no) ∧
    (review check_5c471251fbd6_26 e = absent check_5c471251fbd6_26.mode ↔ eligible check_5c471251fbd6_26 e ∧
      e.confirms check_5c471251fbd6_26.conduct = .no ∧ e.refutes check_5c471251fbd6_26.conduct = .yes) ∧
    (review check_5c471251fbd6_26 e = .conflict ↔ eligible check_5c471251fbd6_26 e ∧
      e.confirms check_5c471251fbd6_26.conduct = .yes ∧ e.refutes check_5c471251fbd6_26.conduct = .yes) :=
  outcomes check_5c471251fbd6_26 e
example : tests check_5c471251fbd6_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文节选
第三十一条（节选）　列入气候可行性论证目录内的建设项目，项目建设单位在报送可行性研究报告时，应当附有气候可行性论证报告或者篇章。
应为事项正反记录核对
-/
def check_5c471251fbd6_31 : Rule :=
  ⟨"列入气候可行性论证目录内的建设项目，项目建设单位在报送可行性研究报告时，", .duty, "附有气候可行性论证报告或者篇章"⟩
theorem rule_5c471251fbd6_31 (e : Evidence) :
    (review check_5c471251fbd6_31 e = present check_5c471251fbd6_31.mode ↔ eligible check_5c471251fbd6_31 e ∧
      e.confirms check_5c471251fbd6_31.conduct = .yes ∧ e.refutes check_5c471251fbd6_31.conduct = .no) ∧
    (review check_5c471251fbd6_31 e = absent check_5c471251fbd6_31.mode ↔ eligible check_5c471251fbd6_31 e ∧
      e.confirms check_5c471251fbd6_31.conduct = .no ∧ e.refutes check_5c471251fbd6_31.conduct = .yes) ∧
    (review check_5c471251fbd6_31 e = .conflict ↔ eligible check_5c471251fbd6_31 e ∧
      e.confirms check_5c471251fbd6_31.conduct = .yes ∧ e.refutes check_5c471251fbd6_31.conduct = .yes) :=
  outcomes check_5c471251fbd6_31 e
example : tests check_5c471251fbd6_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第十条（节选）　建设与航道有关的工程，建设单位应当依法就建设工程对通航条件的影响作出评价，并报送有审核权的航道管理部门审核。
应为事项正反记录核对
-/
def check_ecdabc431c35_10 : Rule :=
  ⟨"建设与航道有关的工程，建设单位", .duty, "依法就建设工程对通航条件的影响作出评价，并报送有审核权的航道管理部门审核"⟩
theorem rule_ecdabc431c35_10 (e : Evidence) :
    (review check_ecdabc431c35_10 e = present check_ecdabc431c35_10.mode ↔ eligible check_ecdabc431c35_10 e ∧
      e.confirms check_ecdabc431c35_10.conduct = .yes ∧ e.refutes check_ecdabc431c35_10.conduct = .no) ∧
    (review check_ecdabc431c35_10 e = absent check_ecdabc431c35_10.mode ↔ eligible check_ecdabc431c35_10 e ∧
      e.confirms check_ecdabc431c35_10.conduct = .no ∧ e.refutes check_ecdabc431c35_10.conduct = .yes) ∧
    (review check_ecdabc431c35_10 e = .conflict ↔ eligible check_ecdabc431c35_10 e ∧
      e.confirms check_ecdabc431c35_10.conduct = .yes ∧ e.refutes check_ecdabc431c35_10.conduct = .yes) :=
  outcomes check_ecdabc431c35_10 e
example : tests check_ecdabc431c35_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第十一条（节选）　遇有堵闸或者可能发生堵闸等影响船舶通行情况，船闸等通航建筑物经营管理者应当服从所在地负责航道管理的部门的统一调度。
应为事项正反记录核对
-/
def check_ecdabc431c35_11 : Rule :=
  ⟨"遇有堵闸或者可能发生堵闸等影响船舶通行情况，船闸等通航建筑物经营管理者", .duty, "服从所在地负责航道管理的部门的统一调度"⟩
theorem rule_ecdabc431c35_11 (e : Evidence) :
    (review check_ecdabc431c35_11 e = present check_ecdabc431c35_11.mode ↔ eligible check_ecdabc431c35_11 e ∧
      e.confirms check_ecdabc431c35_11.conduct = .yes ∧ e.refutes check_ecdabc431c35_11.conduct = .no) ∧
    (review check_ecdabc431c35_11 e = absent check_ecdabc431c35_11.mode ↔ eligible check_ecdabc431c35_11 e ∧
      e.confirms check_ecdabc431c35_11.conduct = .no ∧ e.refutes check_ecdabc431c35_11.conduct = .yes) ∧
    (review check_ecdabc431c35_11 e = .conflict ↔ eligible check_ecdabc431c35_11 e ∧
      e.confirms check_ecdabc431c35_11.conduct = .yes ∧ e.refutes check_ecdabc431c35_11.conduct = .yes) :=
  outcomes check_ecdabc431c35_11 e
example : tests check_ecdabc431c35_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第二十七条（节选）　水路运输经营者、国内船舶管理业务经营者应当保持法定的经营许可条件，按照批准的经营范围从事经营活动。
应为事项正反记录核对
-/
def check_ecdabc431c35_27 : Rule :=
  ⟨"水路运输经营者、国内船舶管理业务经营者", .duty, "保持法定的经营许可条件，按照批准的经营范围从事经营活动"⟩
theorem rule_ecdabc431c35_27 (e : Evidence) :
    (review check_ecdabc431c35_27 e = present check_ecdabc431c35_27.mode ↔ eligible check_ecdabc431c35_27 e ∧
      e.confirms check_ecdabc431c35_27.conduct = .yes ∧ e.refutes check_ecdabc431c35_27.conduct = .no) ∧
    (review check_ecdabc431c35_27 e = absent check_ecdabc431c35_27.mode ↔ eligible check_ecdabc431c35_27 e ∧
      e.confirms check_ecdabc431c35_27.conduct = .no ∧ e.refutes check_ecdabc431c35_27.conduct = .yes) ∧
    (review check_ecdabc431c35_27 e = .conflict ↔ eligible check_ecdabc431c35_27 e ∧
      e.confirms check_ecdabc431c35_27.conduct = .yes ∧ e.refutes check_ecdabc431c35_27.conduct = .yes) :=
  outcomes check_ecdabc431c35_27 e
example : tests check_ecdabc431c35_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第二十三条（节选）　国家机关和承担公共管理、公共服务职能的组织，应当通过网站、微信、微博等媒体向社会提供与其职能相关的法治宣传教育服务。
应为事项正反记录核对
-/
def check_2c3c4f340eb3_23 : Rule :=
  ⟨"国家机关和承担公共管理、公共服务职能的组织，", .duty, "通过网站、微信、微博等媒体向社会提供与其职能相关的法治宣传教育服务"⟩
theorem rule_2c3c4f340eb3_23 (e : Evidence) :
    (review check_2c3c4f340eb3_23 e = present check_2c3c4f340eb3_23.mode ↔ eligible check_2c3c4f340eb3_23 e ∧
      e.confirms check_2c3c4f340eb3_23.conduct = .yes ∧ e.refutes check_2c3c4f340eb3_23.conduct = .no) ∧
    (review check_2c3c4f340eb3_23 e = absent check_2c3c4f340eb3_23.mode ↔ eligible check_2c3c4f340eb3_23 e ∧
      e.confirms check_2c3c4f340eb3_23.conduct = .no ∧ e.refutes check_2c3c4f340eb3_23.conduct = .yes) ∧
    (review check_2c3c4f340eb3_23 e = .conflict ↔ eligible check_2c3c4f340eb3_23 e ∧
      e.confirms check_2c3c4f340eb3_23.conduct = .yes ∧ e.refutes check_2c3c4f340eb3_23.conduct = .yes) :=
  outcomes check_2c3c4f340eb3_23 e
example : tests check_2c3c4f340eb3_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第二十五条（节选）　任何自然人、法人和非法人组织不得擅自公布本省行政区域内重要地理信息数据。
禁止事项正反记录核对
-/
def check_90df118e1e40_25 : Rule :=
  ⟨"任何自然人、法人和非法人组织", .ban, "擅自公布本省行政区域内重要地理信息数据"⟩
theorem rule_90df118e1e40_25 (e : Evidence) :
    (review check_90df118e1e40_25 e = present check_90df118e1e40_25.mode ↔ eligible check_90df118e1e40_25 e ∧
      e.confirms check_90df118e1e40_25.conduct = .yes ∧ e.refutes check_90df118e1e40_25.conduct = .no) ∧
    (review check_90df118e1e40_25 e = absent check_90df118e1e40_25.mode ↔ eligible check_90df118e1e40_25 e ∧
      e.confirms check_90df118e1e40_25.conduct = .no ∧ e.refutes check_90df118e1e40_25.conduct = .yes) ∧
    (review check_90df118e1e40_25 e = .conflict ↔ eligible check_90df118e1e40_25 e ∧
      e.confirms check_90df118e1e40_25.conduct = .yes ∧ e.refutes check_90df118e1e40_25.conduct = .yes) :=
  outcomes check_90df118e1e40_25 e
example : tests check_90df118e1e40_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第二十八条（节选）　地理信息生产、保管、利用单位应当对属于国家秘密的地理信息的获取、持有、提供、利用、销毁情况进行登记并长期保存，实行可追溯管理。
应为事项正反记录核对
-/
def check_90df118e1e40_28 : Rule :=
  ⟨"地理信息生产、保管、利用单位", .duty, "对属于国家秘密的地理信息的获取、持有、提供、利用、销毁情况进行登记并长期保存，实行可追溯管理"⟩
theorem rule_90df118e1e40_28 (e : Evidence) :
    (review check_90df118e1e40_28 e = present check_90df118e1e40_28.mode ↔ eligible check_90df118e1e40_28 e ∧
      e.confirms check_90df118e1e40_28.conduct = .yes ∧ e.refutes check_90df118e1e40_28.conduct = .no) ∧
    (review check_90df118e1e40_28 e = absent check_90df118e1e40_28.mode ↔ eligible check_90df118e1e40_28 e ∧
      e.confirms check_90df118e1e40_28.conduct = .no ∧ e.refutes check_90df118e1e40_28.conduct = .yes) ∧
    (review check_90df118e1e40_28 e = .conflict ↔ eligible check_90df118e1e40_28 e ∧
      e.confirms check_90df118e1e40_28.conduct = .yes ∧ e.refutes check_90df118e1e40_28.conduct = .yes) :=
  outcomes check_90df118e1e40_28 e
example : tests check_90df118e1e40_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第三十五条（节选）　提供证券、保险、银行等金融服务的经营者，应当向消费者提供经营地址、联系方式、商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任等信息。
应为事项正反记录核对
-/
def check_eb3019d1c5c5_35 : Rule :=
  ⟨"提供证券、保险、银行等金融服务的经营者，", .duty, "向消费者提供经营地址、联系方式、商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任等信息"⟩
theorem rule_eb3019d1c5c5_35 (e : Evidence) :
    (review check_eb3019d1c5c5_35 e = present check_eb3019d1c5c5_35.mode ↔ eligible check_eb3019d1c5c5_35 e ∧
      e.confirms check_eb3019d1c5c5_35.conduct = .yes ∧ e.refutes check_eb3019d1c5c5_35.conduct = .no) ∧
    (review check_eb3019d1c5c5_35 e = absent check_eb3019d1c5c5_35.mode ↔ eligible check_eb3019d1c5c5_35 e ∧
      e.confirms check_eb3019d1c5c5_35.conduct = .no ∧ e.refutes check_eb3019d1c5c5_35.conduct = .yes) ∧
    (review check_eb3019d1c5c5_35 e = .conflict ↔ eligible check_eb3019d1c5c5_35 e ∧
      e.confirms check_eb3019d1c5c5_35.conduct = .yes ∧ e.refutes check_eb3019d1c5c5_35.conduct = .yes) :=
  outcomes check_eb3019d1c5c5_35 e
example : tests check_eb3019d1c5c5_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第三十八条（节选）　加工、修理服务经营者，应当事先告知消费者加工、修理所需要的材料、价格和完成加工、修理的期限，向消费者出具加工、修理项目和费用清单。
应为事项正反记录核对
-/
def check_eb3019d1c5c5_38 : Rule :=
  ⟨"加工、修理服务经营者，", .duty, "事先告知消费者加工、修理所需要的材料、价格和完成加工、修理的期限，向消费者出具加工、修理项目和费用清单"⟩
theorem rule_eb3019d1c5c5_38 (e : Evidence) :
    (review check_eb3019d1c5c5_38 e = present check_eb3019d1c5c5_38.mode ↔ eligible check_eb3019d1c5c5_38 e ∧
      e.confirms check_eb3019d1c5c5_38.conduct = .yes ∧ e.refutes check_eb3019d1c5c5_38.conduct = .no) ∧
    (review check_eb3019d1c5c5_38 e = absent check_eb3019d1c5c5_38.mode ↔ eligible check_eb3019d1c5c5_38 e ∧
      e.confirms check_eb3019d1c5c5_38.conduct = .no ∧ e.refutes check_eb3019d1c5c5_38.conduct = .yes) ∧
    (review check_eb3019d1c5c5_38 e = .conflict ↔ eligible check_eb3019d1c5c5_38 e ∧
      e.confirms check_eb3019d1c5c5_38.conduct = .yes ∧ e.refutes check_eb3019d1c5c5_38.conduct = .yes) :=
  outcomes check_eb3019d1c5c5_38 e
example : tests check_eb3019d1c5c5_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第十八条（节选）　阜阳闸、颍上闸和蚌埠闸等淮河流域水闸的管理单位应当在保证防汛、抗旱的前提下，兼顾上游下游水质，执行防污调控方案，避免闸控河道蓄积的污水集中下泄。
应为事项正反记录核对
-/
def check_4cf22a455649_18 : Rule :=
  ⟨"阜阳闸、颍上闸和蚌埠闸等淮河流域水闸的管理单位", .duty, "在保证防汛、抗旱的前提下，兼顾上游下游水质，执行防污调控方案，避免闸控河道蓄积的污水集中下泄"⟩
theorem rule_4cf22a455649_18 (e : Evidence) :
    (review check_4cf22a455649_18 e = present check_4cf22a455649_18.mode ↔ eligible check_4cf22a455649_18 e ∧
      e.confirms check_4cf22a455649_18.conduct = .yes ∧ e.refutes check_4cf22a455649_18.conduct = .no) ∧
    (review check_4cf22a455649_18 e = absent check_4cf22a455649_18.mode ↔ eligible check_4cf22a455649_18 e ∧
      e.confirms check_4cf22a455649_18.conduct = .no ∧ e.refutes check_4cf22a455649_18.conduct = .yes) ∧
    (review check_4cf22a455649_18 e = .conflict ↔ eligible check_4cf22a455649_18 e ∧
      e.confirms check_4cf22a455649_18.conduct = .yes ∧ e.refutes check_4cf22a455649_18.conduct = .yes) :=
  outcomes check_4cf22a455649_18 e
example : tests check_4cf22a455649_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第四十五条（节选）　建设单位与物业买受人签订物业买卖合同时，应当向物业买受人明示前期物业服务合同及物业服务企业名称、服务内容、服务标准、收费标准、计费方式、起始时间和业主共有资金管理等内容。
应为事项正反记录核对
-/
def check_4e5abe519af4_45 : Rule :=
  ⟨"建设单位与物业买受人签订物业买卖合同时，", .duty, "向物业买受人明示前期物业服务合同及物业服务企业名称、服务内容、服务标准、收费标准、计费方式、起始时间和业主共有资金管理等内容"⟩
theorem rule_4e5abe519af4_45 (e : Evidence) :
    (review check_4e5abe519af4_45 e = present check_4e5abe519af4_45.mode ↔ eligible check_4e5abe519af4_45 e ∧
      e.confirms check_4e5abe519af4_45.conduct = .yes ∧ e.refutes check_4e5abe519af4_45.conduct = .no) ∧
    (review check_4e5abe519af4_45 e = absent check_4e5abe519af4_45.mode ↔ eligible check_4e5abe519af4_45 e ∧
      e.confirms check_4e5abe519af4_45.conduct = .no ∧ e.refutes check_4e5abe519af4_45.conduct = .yes) ∧
    (review check_4e5abe519af4_45 e = .conflict ↔ eligible check_4e5abe519af4_45 e ∧
      e.confirms check_4e5abe519af4_45.conduct = .yes ∧ e.refutes check_4e5abe519af4_45.conduct = .yes) :=
  outcomes check_4e5abe519af4_45 e
example : tests check_4e5abe519af4_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第十四条（节选）　科普工作应当因地制宜，根据不同区域、不同产业的发展要求，有针对性地组织开展。
应为事项正反记录核对
-/
def check_253f3f6f4997_14 : Rule :=
  ⟨"科普工作", .duty, "因地制宜，根据不同区域、不同产业的发展要求，有针对性地组织开展"⟩
theorem rule_253f3f6f4997_14 (e : Evidence) :
    (review check_253f3f6f4997_14 e = present check_253f3f6f4997_14.mode ↔ eligible check_253f3f6f4997_14 e ∧
      e.confirms check_253f3f6f4997_14.conduct = .yes ∧ e.refutes check_253f3f6f4997_14.conduct = .no) ∧
    (review check_253f3f6f4997_14 e = absent check_253f3f6f4997_14.mode ↔ eligible check_253f3f6f4997_14 e ∧
      e.confirms check_253f3f6f4997_14.conduct = .no ∧ e.refutes check_253f3f6f4997_14.conduct = .yes) ∧
    (review check_253f3f6f4997_14 e = .conflict ↔ eligible check_253f3f6f4997_14 e ∧
      e.confirms check_253f3f6f4997_14.conduct = .yes ∧ e.refutes check_253f3f6f4997_14.conduct = .yes) :=
  outcomes check_253f3f6f4997_14 e
example : tests check_253f3f6f4997_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省粮食作物生长期保护规定》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bda3db96d02
原文节选
第六条（节选）　工程建设单位应当牢固树立粮食安全意识，做好工程开工建设与粮食生产茬口衔接，最大限度保障耕地种粮效益。
应为事项正反记录核对
-/
def check_93a8f2147b5d_6 : Rule :=
  ⟨"工程建设单位", .duty, "牢固树立粮食安全意识，做好工程开工建设与粮食生产茬口衔接，最大限度保障耕地种粮效益"⟩
theorem rule_93a8f2147b5d_6 (e : Evidence) :
    (review check_93a8f2147b5d_6 e = present check_93a8f2147b5d_6.mode ↔ eligible check_93a8f2147b5d_6 e ∧
      e.confirms check_93a8f2147b5d_6.conduct = .yes ∧ e.refutes check_93a8f2147b5d_6.conduct = .no) ∧
    (review check_93a8f2147b5d_6 e = absent check_93a8f2147b5d_6.mode ↔ eligible check_93a8f2147b5d_6 e ∧
      e.confirms check_93a8f2147b5d_6.conduct = .no ∧ e.refutes check_93a8f2147b5d_6.conduct = .yes) ∧
    (review check_93a8f2147b5d_6 e = .conflict ↔ eligible check_93a8f2147b5d_6 e ∧
      e.confirms check_93a8f2147b5d_6.conduct = .yes ∧ e.refutes check_93a8f2147b5d_6.conduct = .yes) :=
  outcomes check_93a8f2147b5d_6 e
example : tests check_93a8f2147b5d_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第十九条（节选）　县级以上人民政府有关部门、乡镇人民政府或者街道办事处应当将自建房屋安全管理档案、排查记录、鉴定报告、处置结果等信息录入房屋综合管理信息平台。
应为事项正反记录核对
-/
def check_79468768a60d_19 : Rule :=
  ⟨"县级以上人民政府有关部门、乡镇人民政府或者街道办事处", .duty, "将自建房屋安全管理档案、排查记录、鉴定报告、处置结果等信息录入房屋综合管理信息平台"⟩
theorem rule_79468768a60d_19 (e : Evidence) :
    (review check_79468768a60d_19 e = present check_79468768a60d_19.mode ↔ eligible check_79468768a60d_19 e ∧
      e.confirms check_79468768a60d_19.conduct = .yes ∧ e.refutes check_79468768a60d_19.conduct = .no) ∧
    (review check_79468768a60d_19 e = absent check_79468768a60d_19.mode ↔ eligible check_79468768a60d_19 e ∧
      e.confirms check_79468768a60d_19.conduct = .no ∧ e.refutes check_79468768a60d_19.conduct = .yes) ∧
    (review check_79468768a60d_19 e = .conflict ↔ eligible check_79468768a60d_19 e ∧
      e.confirms check_79468768a60d_19.conduct = .yes ∧ e.refutes check_79468768a60d_19.conduct = .yes) :=
  outcomes check_79468768a60d_19 e
example : tests check_79468768a60d_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第四十七条（节选）　对纳入节能产品政府采购品目清单的产品，采购人及其委托的采购代理机构应当依据国家确定的认证机构出具的、处于有效期之内的节能产品认证证书，对获得证书的产品实施政府优先采购或者强制采购。
应为事项正反记录核对
-/
def check_2b082d3eb167_47 : Rule :=
  ⟨"对纳入节能产品政府采购品目清单的产品，采购人及其委托的采购代理机构", .duty, "依据国家确定的认证机构出具的、处于有效期之内的节能产品认证证书，对获得证书的产品实施政府优先采购或者强制采购"⟩
theorem rule_2b082d3eb167_47 (e : Evidence) :
    (review check_2b082d3eb167_47 e = present check_2b082d3eb167_47.mode ↔ eligible check_2b082d3eb167_47 e ∧
      e.confirms check_2b082d3eb167_47.conduct = .yes ∧ e.refutes check_2b082d3eb167_47.conduct = .no) ∧
    (review check_2b082d3eb167_47 e = absent check_2b082d3eb167_47.mode ↔ eligible check_2b082d3eb167_47 e ∧
      e.confirms check_2b082d3eb167_47.conduct = .no ∧ e.refutes check_2b082d3eb167_47.conduct = .yes) ∧
    (review check_2b082d3eb167_47 e = .conflict ↔ eligible check_2b082d3eb167_47 e ∧
      e.confirms check_2b082d3eb167_47.conduct = .yes ∧ e.refutes check_2b082d3eb167_47.conduct = .yes) :=
  outcomes check_2b082d3eb167_47 e
example : tests check_2b082d3eb167_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第七条（节选）　计量行政部门的计量执法人员应当保守被检查者的技术秘密和商业秘密。
应为事项正反记录核对
-/
def check_e8ba5ef856ed_7 : Rule :=
  ⟨"计量行政部门的计量执法人员", .duty, "保守被检查者的技术秘密和商业秘密"⟩
theorem rule_e8ba5ef856ed_7 (e : Evidence) :
    (review check_e8ba5ef856ed_7 e = present check_e8ba5ef856ed_7.mode ↔ eligible check_e8ba5ef856ed_7 e ∧
      e.confirms check_e8ba5ef856ed_7.conduct = .yes ∧ e.refutes check_e8ba5ef856ed_7.conduct = .no) ∧
    (review check_e8ba5ef856ed_7 e = absent check_e8ba5ef856ed_7.mode ↔ eligible check_e8ba5ef856ed_7 e ∧
      e.confirms check_e8ba5ef856ed_7.conduct = .no ∧ e.refutes check_e8ba5ef856ed_7.conduct = .yes) ∧
    (review check_e8ba5ef856ed_7 e = .conflict ↔ eligible check_e8ba5ef856ed_7 e ∧
      e.confirms check_e8ba5ef856ed_7.conduct = .yes ∧ e.refutes check_e8ba5ef856ed_7.conduct = .yes) :=
  outcomes check_e8ba5ef856ed_7 e
example : tests check_e8ba5ef856ed_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第十七条（节选）　本条例第十四条规定以外的其他非强制检定的计量标准器具和工作计量器具，使用单位和个人应当在保证量值准确、满足使用需要的条件下，自行定期检定或者送计量检定机构定期检定。
应为事项正反记录核对
-/
def check_e8ba5ef856ed_17 : Rule :=
  ⟨"本条例第十四条规定以外的其他非强制检定的计量标准器具和工作计量器具，使用单位和个人", .duty, "在保证量值准确、满足使用需要的条件下，自行定期检定或者送计量检定机构定期检定"⟩
theorem rule_e8ba5ef856ed_17 (e : Evidence) :
    (review check_e8ba5ef856ed_17 e = present check_e8ba5ef856ed_17.mode ↔ eligible check_e8ba5ef856ed_17 e ∧
      e.confirms check_e8ba5ef856ed_17.conduct = .yes ∧ e.refutes check_e8ba5ef856ed_17.conduct = .no) ∧
    (review check_e8ba5ef856ed_17 e = absent check_e8ba5ef856ed_17.mode ↔ eligible check_e8ba5ef856ed_17 e ∧
      e.confirms check_e8ba5ef856ed_17.conduct = .no ∧ e.refutes check_e8ba5ef856ed_17.conduct = .yes) ∧
    (review check_e8ba5ef856ed_17 e = .conflict ↔ eligible check_e8ba5ef856ed_17 e ∧
      e.confirms check_e8ba5ef856ed_17.conduct = .yes ∧ e.refutes check_e8ba5ef856ed_17.conduct = .yes) :=
  outcomes check_e8ba5ef856ed_17 e
example : tests check_e8ba5ef856ed_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第二十四条（节选）　从事制造或者修理计量器具的单位和个人，应当向所在地县级以上计量行政部门递交申请书和有关资料。
应为事项正反记录核对
-/
def check_e8ba5ef856ed_24 : Rule :=
  ⟨"从事制造或者修理计量器具的单位和个人，", .duty, "向所在地县级以上计量行政部门递交申请书和有关资料"⟩
theorem rule_e8ba5ef856ed_24 (e : Evidence) :
    (review check_e8ba5ef856ed_24 e = present check_e8ba5ef856ed_24.mode ↔ eligible check_e8ba5ef856ed_24 e ∧
      e.confirms check_e8ba5ef856ed_24.conduct = .yes ∧ e.refutes check_e8ba5ef856ed_24.conduct = .no) ∧
    (review check_e8ba5ef856ed_24 e = absent check_e8ba5ef856ed_24.mode ↔ eligible check_e8ba5ef856ed_24 e ∧
      e.confirms check_e8ba5ef856ed_24.conduct = .no ∧ e.refutes check_e8ba5ef856ed_24.conduct = .yes) ∧
    (review check_e8ba5ef856ed_24 e = .conflict ↔ eligible check_e8ba5ef856ed_24 e ∧
      e.confirms check_e8ba5ef856ed_24.conduct = .yes ∧ e.refutes check_e8ba5ef856ed_24.conduct = .yes) :=
  outcomes check_e8ba5ef856ed_24 e
example : tests check_e8ba5ef856ed_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第三十七条（节选）　商品销售活动中，商品量短缺的，经营者应当给予补足缺量或者补偿损失。
应为事项正反记录核对
-/
def check_e8ba5ef856ed_37 : Rule :=
  ⟨"商品销售活动中，商品量短缺的，经营者", .duty, "给予补足缺量或者补偿损失"⟩
theorem rule_e8ba5ef856ed_37 (e : Evidence) :
    (review check_e8ba5ef856ed_37 e = present check_e8ba5ef856ed_37.mode ↔ eligible check_e8ba5ef856ed_37 e ∧
      e.confirms check_e8ba5ef856ed_37.conduct = .yes ∧ e.refutes check_e8ba5ef856ed_37.conduct = .no) ∧
    (review check_e8ba5ef856ed_37 e = absent check_e8ba5ef856ed_37.mode ↔ eligible check_e8ba5ef856ed_37 e ∧
      e.confirms check_e8ba5ef856ed_37.conduct = .no ∧ e.refutes check_e8ba5ef856ed_37.conduct = .yes) ∧
    (review check_e8ba5ef856ed_37 e = .conflict ↔ eligible check_e8ba5ef856ed_37 e ∧
      e.confirms check_e8ba5ef856ed_37.conduct = .yes ∧ e.refutes check_e8ba5ef856ed_37.conduct = .yes) :=
  outcomes check_e8ba5ef856ed_37 e
example : tests check_e8ba5ef856ed_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第三十七条（节选）　船舶拟装载的货物与卸载的货物相容的，应当取得拟装载货物运输合同中载明的所有人对船舶免洗舱的书面同意。
应为事项正反记录核对
-/
def check_a0207cd7bf41_37 : Rule :=
  ⟨"船舶拟装载的货物与卸载的货物相容的，", .duty, "取得拟装载货物运输合同中载明的所有人对船舶免洗舱的书面同意"⟩
theorem rule_a0207cd7bf41_37 (e : Evidence) :
    (review check_a0207cd7bf41_37 e = present check_a0207cd7bf41_37.mode ↔ eligible check_a0207cd7bf41_37 e ∧
      e.confirms check_a0207cd7bf41_37.conduct = .yes ∧ e.refutes check_a0207cd7bf41_37.conduct = .no) ∧
    (review check_a0207cd7bf41_37 e = absent check_a0207cd7bf41_37.mode ↔ eligible check_a0207cd7bf41_37 e ∧
      e.confirms check_a0207cd7bf41_37.conduct = .no ∧ e.refutes check_a0207cd7bf41_37.conduct = .yes) ∧
    (review check_a0207cd7bf41_37 e = .conflict ↔ eligible check_a0207cd7bf41_37 e ∧
      e.confirms check_a0207cd7bf41_37.conduct = .yes ∧ e.refutes check_a0207cd7bf41_37.conduct = .yes) :=
  outcomes check_a0207cd7bf41_37 e
example : tests check_a0207cd7bf41_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第十一条（节选）　因景区景点的开发或者工程建设需要砍伐少量竹子的，国有林场、集体或者个体所有的竹子需要间伐的，应当经管委会审查批准，报黄山市人民政府备案。
应为事项正反记录核对
-/
def check_f60178427837_11 : Rule :=
  ⟨"因景区景点的开发或者工程建设需要砍伐少量竹子的，国有林场、集体或者个体所有的竹子需要间伐的，", .duty, "经管委会审查批准，报黄山市人民政府备案"⟩
theorem rule_f60178427837_11 (e : Evidence) :
    (review check_f60178427837_11 e = present check_f60178427837_11.mode ↔ eligible check_f60178427837_11 e ∧
      e.confirms check_f60178427837_11.conduct = .yes ∧ e.refutes check_f60178427837_11.conduct = .no) ∧
    (review check_f60178427837_11 e = absent check_f60178427837_11.mode ↔ eligible check_f60178427837_11 e ∧
      e.confirms check_f60178427837_11.conduct = .no ∧ e.refutes check_f60178427837_11.conduct = .yes) ∧
    (review check_f60178427837_11 e = .conflict ↔ eligible check_f60178427837_11 e ∧
      e.confirms check_f60178427837_11.conduct = .yes ∧ e.refutes check_f60178427837_11.conduct = .yes) :=
  outcomes check_f60178427837_11 e
example : tests check_f60178427837_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
