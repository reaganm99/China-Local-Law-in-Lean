import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第十五条（节选）　从事专利研发活动实际发生的专利申请费、代理费、研发成果的检索和评议费用以及与专利研发活动相关的其他直接费用，按照国家有关规定享受研发费用税前加计扣除优惠。
单类引用要求核对
-/
def check_7c9c807c1a6a_15 : Rule :=
  ⟨"从事专利研发活动实际发生的专利申请费、代理费、研发成果的检索和评议费用以及与专利研发活动相关的其他直接费用，", "按照国家有关规定", .national, none, "享受研发费用税前加计扣除优惠"⟩
theorem rule_7c9c807c1a6a_15 (e : Evidence) :
    review check_7c9c807c1a6a_15 e = .conforms ↔ aligned check_7c9c807c1a6a_15 e :=
  aligned_iff check_7c9c807c1a6a_15 e
example : tests check_7c9c807c1a6a_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第二条（节选）　景区中河南太行山猕猴国家级自然保护区依照相关法律、行政法规的规定进行保护。
两类引用要求核对
-/
def check_9d14d090eaf7_2 : Rule :=
  ⟨"景区中河南太行山猕猴国家级自然保护区", "依照相关法律、行政法规的规定", .laws, (some .administrative), "进行保护"⟩
theorem rule_9d14d090eaf7_2 (e : Evidence) :
    review check_9d14d090eaf7_2 e = .conforms ↔ aligned check_9d14d090eaf7_2 e :=
  aligned_iff check_9d14d090eaf7_2 e
example : tests check_9d14d090eaf7_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第十条（节选）　产品质量定期监督检查、跟踪监督检查中所需检验费用，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_b58a1ca4ad30_10 : Rule :=
  ⟨"产品质量定期监督检查、跟踪监督检查中所需检验费用，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_b58a1ca4ad30_10 (e : Evidence) :
    review check_b58a1ca4ad30_10 e = .conforms ↔ aligned check_b58a1ca4ad30_10 e :=
  aligned_iff check_b58a1ca4ad30_10 e
example : tests check_b58a1ca4ad30_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第二十二条（节选）　具体办法由省产品质量监督部门根据国家和省有关规定制定。
两类引用要求核对
-/
def check_b58a1ca4ad30_22 : Rule :=
  ⟨"具体办法由省产品质量监督部门", "根据国家和省有关规定", .national, (some .provincial), "制定"⟩
theorem rule_b58a1ca4ad30_22 (e : Evidence) :
    review check_b58a1ca4ad30_22 e = .conforms ↔ aligned check_b58a1ca4ad30_22 e :=
  aligned_iff check_b58a1ca4ad30_22 e
example : tests check_b58a1ca4ad30_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第四十九条（节选）　超过规定的差额数、差额比例的，由主席团提交代表酝酿、讨论后，依照有关法律规定进行预选，确定正式候选人名单，进行选举。
单类引用要求核对
-/
def check_f58f26040028_49 : Rule :=
  ⟨"超过规定的差额数、差额比例的，由主席团提交代表酝酿、讨论后，", "依照有关法律规定", .laws, none, "进行预选，确定正式候选人名单，进行选举"⟩
theorem rule_f58f26040028_49 (e : Evidence) :
    review check_f58f26040028_49 e = .conforms ↔ aligned check_f58f26040028_49 e :=
  aligned_iff check_f58f26040028_49 e
example : tests check_f58f26040028_49 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第二十二条（节选）　单位和个人缴存的住房公积金和支付的住房公积金贷款利息，依照国家有关规定不计入职工个人所得税应纳税所得额。
单类引用要求核对
-/
def check_df76a975640b_22 : Rule :=
  ⟨"单位和个人缴存的住房公积金和支付的住房公积金贷款利息，", "依照国家有关规定", .national, none, "不计入职工个人所得税应纳税所得额"⟩
theorem rule_df76a975640b_22 (e : Evidence) :
    review check_df76a975640b_22 e = .conforms ↔ aligned check_df76a975640b_22 e :=
  aligned_iff check_df76a975640b_22 e
example : tests check_df76a975640b_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第三十一条（节选）　企业研究开发新产品、新技术、新工艺等所发生的各项费用，按照国家规定计入成本；
单类引用要求核对
-/
def check_42ea0b1b1720_31 : Rule :=
  ⟨"企业研究开发新产品、新技术、新工艺等所发生的各项费用，", "按照国家规定", .national, none, "计入成本"⟩
theorem rule_42ea0b1b1720_31 (e : Evidence) :
    review check_42ea0b1b1720_31 e = .conforms ↔ aligned check_42ea0b1b1720_31 e :=
  aligned_iff check_42ea0b1b1720_31 e
example : tests check_42ea0b1b1720_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第十六条（节选）　对单位和个人从事高新技术转让、开发业务和与之相关的咨询、服务取得的收入，按照国家有关规定免征相关税收。
单类引用要求核对
-/
def check_5e5278600723_16 : Rule :=
  ⟨"对单位和个人从事高新技术转让、开发业务和与之相关的咨询、服务取得的收入，", "按照国家有关规定", .national, none, "免征相关税收"⟩
theorem rule_5e5278600723_16 (e : Evidence) :
    review check_5e5278600723_16 e = .conforms ↔ aligned check_5e5278600723_16 e :=
  aligned_iff check_5e5278600723_16 e
example : tests check_5e5278600723_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第十八条（节选）　对高新技术研究开发和产业化项目，在投资总额内进口的自用设备，按照国家有关规定免征关税。
单类引用要求核对
-/
def check_5e5278600723_18 : Rule :=
  ⟨"对高新技术研究开发和产业化项目，在投资总额内进口的自用设备，", "按照国家有关规定", .national, none, "免征关税"⟩
theorem rule_5e5278600723_18 (e : Evidence) :
    review check_5e5278600723_18 e = .conforms ↔ aligned check_5e5278600723_18 e :=
  aligned_iff check_5e5278600723_18 e
example : tests check_5e5278600723_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第二十九条（节选）　鼓励和扶持种子期、初创期科技型企业发展，创业投资企业、天使投资个人等投资初创科技型企业，按照国家规定享受企业所得税或者个人所得税优惠政策。
单类引用要求核对
-/
def check_79443357d75e_29 : Rule :=
  ⟨"鼓励和扶持种子期、初创期科技型企业发展，创业投资企业、天使投资个人等投资初创科技型企业，", "按照国家规定", .national, none, "享受企业所得税或者个人所得税优惠政策"⟩
theorem rule_79443357d75e_29 (e : Evidence) :
    review check_79443357d75e_29 e = .conforms ↔ aligned check_79443357d75e_29 e :=
  aligned_iff check_79443357d75e_29 e
example : tests check_79443357d75e_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第十三条（节选）　信息化工程项目竣工后，应当按照国家和省有关规定进行验收，验收合格的方可交付使用。
两类引用要求核对
-/
def check_87e005b3f4a7_13 : Rule :=
  ⟨"信息化工程项目竣工后，应当", "按照国家和省有关规定", .national, (some .provincial), "进行验收，验收合格的方可交付使用"⟩
theorem rule_87e005b3f4a7_13 (e : Evidence) :
    review check_87e005b3f4a7_13 e = .conforms ↔ aligned check_87e005b3f4a7_13 e :=
  aligned_iff check_87e005b3f4a7_13 e
example : tests check_87e005b3f4a7_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第五十三条（节选）　交通运输主管部门所属的港航机构负责船舶和按照国家有关规定应当进行检验的船用产品的检验工作，依法出具检验证书。
单类引用要求核对
-/
def check_35f68b6191dd_53 : Rule :=
  ⟨"交通运输主管部门所属的港航机构负责船舶和", "按照国家有关规定", .national, none, "应当进行检验的船用产品的检验工作，依法出具检验证书"⟩
theorem rule_35f68b6191dd_53 (e : Evidence) :
    review check_35f68b6191dd_53 e = .conforms ↔ aligned check_35f68b6191dd_53 e :=
  aligned_iff check_35f68b6191dd_53 e
example : tests check_35f68b6191dd_53 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第二十三条（节选）　从事农业机械生产作业服务的收入，按照国家规定给予税收优惠。
单类引用要求核对
-/
def check_479d8f8e07ee_23 : Rule :=
  ⟨"从事农业机械生产作业服务的收入，", "按照国家规定", .national, none, "给予税收优惠"⟩
theorem rule_479d8f8e07ee_23 (e : Evidence) :
    review check_479d8f8e07ee_23 e = .conforms ↔ aligned check_479d8f8e07ee_23 e :=
  aligned_iff check_479d8f8e07ee_23 e
example : tests check_479d8f8e07ee_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第十四条（节选）　县道和乡道建设项目应当由具有相应资质的设计单位按照国家和省有关规定进行设计。
两类引用要求核对
-/
def check_9104310cc12f_14 : Rule :=
  ⟨"县道和乡道建设项目应当由具有相应资质的设计单位", "按照国家和省有关规定", .national, (some .provincial), "进行设计"⟩
theorem rule_9104310cc12f_14 (e : Evidence) :
    review check_9104310cc12f_14 e = .conforms ↔ aligned check_9104310cc12f_14 e :=
  aligned_iff check_9104310cc12f_14 e
example : tests check_9104310cc12f_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第四十四条（节选）　农民专业合作社按照国家规定享受税收优惠。
单类引用要求核对
-/
def check_7d6005b5c16f_44 : Rule :=
  ⟨"农民专业合作社", "按照国家规定", .national, none, "享受税收优惠"⟩
theorem rule_7d6005b5c16f_44 (e : Evidence) :
    review check_7d6005b5c16f_44 e = .conforms ↔ aligned check_7d6005b5c16f_44 e :=
  aligned_iff check_7d6005b5c16f_44 e
example : tests check_7d6005b5c16f_44 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第四十七条（节选）　农民专业合作社整车运输鲜活农产品的，按照国家和本省有关规定，享受车辆通行费减免。
两类引用要求核对
-/
def check_7d6005b5c16f_47 : Rule :=
  ⟨"农民专业合作社整车运输鲜活农产品的，", "按照国家和本省有关规定", .national, (some .provincial), "享受车辆通行费减免"⟩
theorem rule_7d6005b5c16f_47 (e : Evidence) :
    review check_7d6005b5c16f_47 e = .conforms ↔ aligned check_7d6005b5c16f_47 e :=
  aligned_iff check_7d6005b5c16f_47 e
example : tests check_7d6005b5c16f_47 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第十七条（节选）　民营科技企业可以依照国家规定从境外引进资金、技术、人才和设备，或者与外商合资经营、合作经营。
单类引用要求核对
-/
def check_dbcb42a5546b_17 : Rule :=
  ⟨"民营科技企业可以", "依照国家规定", .national, none, "从境外引进资金、技术、人才和设备，或者与外商合资经营、合作经营"⟩
theorem rule_dbcb42a5546b_17 (e : Evidence) :
    review check_dbcb42a5546b_17 e = .conforms ↔ aligned check_dbcb42a5546b_17 e :=
  aligned_iff check_dbcb42a5546b_17 e
example : tests check_dbcb42a5546b_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第十八条（节选）　司法机关内设鉴定机构中的司法鉴定人的资格，由司法机关按照国家和省有关规定确认。
两类引用要求核对
-/
def check_d3a4547c00b5_18 : Rule :=
  ⟨"司法机关内设鉴定机构中的司法鉴定人的资格，由司法机关", "按照国家和省有关规定", .national, (some .provincial), "确认"⟩
theorem rule_d3a4547c00b5_18 (e : Evidence) :
    review check_d3a4547c00b5_18 e = .conforms ↔ aligned check_d3a4547c00b5_18 e :=
  aligned_iff check_d3a4547c00b5_18 e
example : tests check_d3a4547c00b5_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第二十一条（节选）　地方铁路与国家铁路、公路、内河航运企业相互间的货物联运和换装运输，依照国家和省有关规定办理。
两类引用要求核对
-/
def check_0a94fb1f6351_21 : Rule :=
  ⟨"地方铁路与国家铁路、公路、内河航运企业相互间的货物联运和换装运输，", "依照国家和省有关规定", .national, (some .provincial), "办理"⟩
theorem rule_0a94fb1f6351_21 (e : Evidence) :
    review check_0a94fb1f6351_21 e = .conforms ↔ aligned check_0a94fb1f6351_21 e :=
  aligned_iff check_0a94fb1f6351_21 e
example : tests check_0a94fb1f6351_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第七条（节选）　具体核定标准以及管理办法按照国家有关规定执行。
单类引用要求核对
-/
def check_05959a896a9e_7 : Rule :=
  ⟨"具体核定标准以及管理办法", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_05959a896a9e_7 (e : Evidence) :
    review check_05959a896a9e_7 e = .conforms ↔ aligned check_05959a896a9e_7 e :=
  aligned_iff check_05959a896a9e_7 e
example : tests check_05959a896a9e_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第三十三条（节选）　新建的商品住宅按照国家有关规定推行商品住宅性能认定制度。
单类引用要求核对
-/
def check_05959a896a9e_33 : Rule :=
  ⟨"新建的商品住宅", "按照国家有关规定", .national, none, "推行商品住宅性能认定制度"⟩
theorem rule_05959a896a9e_33 (e : Evidence) :
    review check_05959a896a9e_33 e = .conforms ↔ aligned check_05959a896a9e_33 e :=
  aligned_iff check_05959a896a9e_33 e
example : tests check_05959a896a9e_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第五十一条（节选）　在越权、非法批准的出让土地上新建建筑物和其他附着物予以拆除或没收，由此给土地使用者造成的经济损失，依照国家和省有关规定赔偿。
两类引用要求核对
-/
def check_169e13b00238_51 : Rule :=
  ⟨"在越权、非法批准的出让土地上新建建筑物和其他附着物予以拆除或没收，由此给土地使用者造成的经济损失，", "依照国家和省有关规定", .national, (some .provincial), "赔偿"⟩
theorem rule_169e13b00238_51 (e : Evidence) :
    review check_169e13b00238_51 e = .conforms ↔ aligned check_169e13b00238_51 e :=
  aligned_iff check_169e13b00238_51 e
example : tests check_169e13b00238_51 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第七条（节选）　省人民政府根据国家规定，结合全省失业人员数量、失业保险基金数额等情况，合理调整失业保险费的费率。
单类引用要求核对
-/
def check_7cb307de9bd4_7 : Rule :=
  ⟨"省人民政府", "根据国家规定", .national, none, "结合全省失业人员数量、失业保险基金数额等情况，合理调整失业保险费的费率"⟩
theorem rule_7cb307de9bd4_7 (e : Evidence) :
    review check_7cb307de9bd4_7 e = .conforms ↔ aligned check_7cb307de9bd4_7 e :=
  aligned_iff check_7cb307de9bd4_7 e
example : tests check_7cb307de9bd4_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第八条（节选）　失业保险基金按照国家和本省规定实行省级统收统支，纳入省级财政专户，收支两条线管理。
两类引用要求核对
-/
def check_7cb307de9bd4_8 : Rule :=
  ⟨"失业保险基金", "按照国家和本省规定", .national, (some .provincial), "实行省级统收统支，纳入省级财政专户，收支两条线管理"⟩
theorem rule_7cb307de9bd4_8 (e : Evidence) :
    review check_7cb307de9bd4_8 e = .conforms ↔ aligned check_7cb307de9bd4_8 e :=
  aligned_iff check_7cb307de9bd4_8 e
example : tests check_7cb307de9bd4_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第十二条（节选）　失业保险基金的财务制度和会计制度按照国家有关规定执行。
单类引用要求核对
-/
def check_7cb307de9bd4_12 : Rule :=
  ⟨"失业保险基金的财务制度和会计制度", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_7cb307de9bd4_12 (e : Evidence) :
    review check_7cb307de9bd4_12 e = .conforms ↔ aligned check_7cb307de9bd4_12 e :=
  aligned_iff check_7cb307de9bd4_12 e
example : tests check_7cb307de9bd4_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第二十六条（节选）　跨省转移失业保险关系或者享受失业保险待遇的，按照国家有关规定执行。
单类引用要求核对
-/
def check_7cb307de9bd4_26 : Rule :=
  ⟨"跨省转移失业保险关系或者享受失业保险待遇的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_7cb307de9bd4_26 (e : Evidence) :
    review check_7cb307de9bd4_26 e = .conforms ↔ aligned check_7cb307de9bd4_26 e :=
  aligned_iff check_7cb307de9bd4_26 e
example : tests check_7cb307de9bd4_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第二十一条（节选）　安阳殷墟博物馆是安阳殷墟出土文物的收藏单位和其价值内涵的展示场所，应当按照国家规定收藏、展示安阳殷墟出土文物。
单类引用要求核对
-/
def check_76fb7f13717f_21 : Rule :=
  ⟨"安阳殷墟博物馆是安阳殷墟出土文物的收藏单位和其价值内涵的展示场所，应当", "按照国家规定", .national, none, "收藏、展示安阳殷墟出土文物"⟩
theorem rule_76fb7f13717f_21 (e : Evidence) :
    review check_76fb7f13717f_21 e = .conforms ↔ aligned check_76fb7f13717f_21 e :=
  aligned_iff check_76fb7f13717f_21 e
example : tests check_76fb7f13717f_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第五十五条（节选）　鼓励社会组织和个人向义务教育捐赠，鼓励按照国家规定设立义务教育基金，帮助农村地区、城市薄弱学校和特殊教育学校改善办学条件。
单类引用要求核对
-/
def check_4f5560a58513_55 : Rule :=
  ⟨"鼓励社会组织和个人向义务教育捐赠，鼓励", "按照国家规定", .national, none, "设立义务教育基金，帮助农村地区、城市薄弱学校和特殊教育学校改善办学条件"⟩
theorem rule_4f5560a58513_55 (e : Evidence) :
    review check_4f5560a58513_55 e = .conforms ↔ aligned check_4f5560a58513_55 e :=
  aligned_iff check_4f5560a58513_55 e
example : tests check_4f5560a58513_55 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第二条（节选）　本省地方各级人民代表大会代表依照法律规定选举产生，是本省地方各级国家权力机关组成人员。
单类引用要求核对
-/
def check_f1c7849e8b92_2 : Rule :=
  ⟨"本省地方各级人民代表大会代表", "依照法律规定", .laws, none, "选举产生，是本省地方各级国家权力机关组成人员"⟩
theorem rule_f1c7849e8b92_2 (e : Evidence) :
    review check_f1c7849e8b92_2 e = .conforms ↔ aligned check_f1c7849e8b92_2 e :=
  aligned_iff check_f1c7849e8b92_2 e
example : tests check_f1c7849e8b92_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第九条（节选）　对免疫接种的动物按照国家有关规定实行免疫标识制度。
单类引用要求核对
-/
def check_7cfaf9c5b680_9 : Rule :=
  ⟨"对免疫接种的动物", "按照国家有关规定", .national, none, "实行免疫标识制度"⟩
theorem rule_7cfaf9c5b680_9 (e : Evidence) :
    review check_7cfaf9c5b680_9 e = .conforms ↔ aligned check_7cfaf9c5b680_9 e :=
  aligned_iff check_7cfaf9c5b680_9 e
example : tests check_7cfaf9c5b680_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第七十一条（节选）　涉及有关土地使用权变更的，由土地管理部门依照有关法律、法规规定处理。
两类引用要求核对
-/
def check_dfa23be1148e_71 : Rule :=
  ⟨"涉及有关土地使用权变更的，由土地管理部门", "依照有关法律、法规规定", .laws, (some .regulations), "处理"⟩
theorem rule_dfa23be1148e_71 (e : Evidence) :
    review check_dfa23be1148e_71 e = .conforms ↔ aligned check_dfa23be1148e_71 e :=
  aligned_iff check_dfa23be1148e_71 e
example : tests check_dfa23be1148e_71 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第七条（节选）　对在居民自治工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_d2dd28b37cc8_7 : Rule :=
  ⟨"对在居民自治工作中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_d2dd28b37cc8_7 (e : Evidence) :
    review check_d2dd28b37cc8_7 e = .conforms ↔ aligned check_d2dd28b37cc8_7 e :=
  aligned_iff check_d2dd28b37cc8_7 e
example : tests check_d2dd28b37cc8_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第十三条（节选）　归侨、侨眷投资开发荒山、荒地、滩涂或者从事农业、林业、畜牧业、渔业生产的，当地人民政府应当给予支持和鼓励，有关部门应当按照国家和本省的有关规定在税收、收费等方面给予照顾，其依法取得的土地使用权及其他合法权益受法律保护。
两类引用要求核对
-/
def check_89606e9ec8ea_13 : Rule :=
  ⟨"归侨、侨眷投资开发荒山、荒地、滩涂或者从事农业、林业、畜牧业、渔业生产的，当地人民政府应当给予支持和鼓励，有关部门应当", "按照国家和本省的有关规定", .national, (some .provincial), "在税收、收费等方面给予照顾，其依法取得的土地使用权及其他合法权益受法律保护"⟩
theorem rule_89606e9ec8ea_13 (e : Evidence) :
    review check_89606e9ec8ea_13 e = .conforms ↔ aligned check_89606e9ec8ea_13 e :=
  aligned_iff check_89606e9ec8ea_13 e
example : tests check_89606e9ec8ea_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第五条（节选）　学校和其他教育机构依照国家规定，自主进行教师管理工作。
单类引用要求核对
-/
def check_4b1068a9293d_5 : Rule :=
  ⟨"学校和其他教育机构", "依照国家规定", .national, none, "自主进行教师管理工作"⟩
theorem rule_4b1068a9293d_5 (e : Evidence) :
    review check_4b1068a9293d_5 e = .conforms ↔ aligned check_4b1068a9293d_5 e :=
  aligned_iff check_4b1068a9293d_5 e
example : tests check_4b1068a9293d_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第十六条（节选）　各级师范学校和非师范学校师资班的学生按照国家有关规定享受专业奖学金、贷学金、助学金等。
单类引用要求核对
-/
def check_4b1068a9293d_16 : Rule :=
  ⟨"各级师范学校和非师范学校师资班的学生", "按照国家有关规定", .national, none, "享受专业奖学金、贷学金、助学金等"⟩
theorem rule_4b1068a9293d_16 (e : Evidence) :
    review check_4b1068a9293d_16 e = .conforms ↔ aligned check_4b1068a9293d_16 e :=
  aligned_iff check_4b1068a9293d_16 e
example : tests check_4b1068a9293d_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第二十五条（节选）　国家补助、集体支付工资的教师退休后，依照国家有关规定给予生活补助。
单类引用要求核对
-/
def check_4b1068a9293d_25 : Rule :=
  ⟨"国家补助、集体支付工资的教师退休后，", "依照国家有关规定", .national, none, "给予生活补助"⟩
theorem rule_4b1068a9293d_25 (e : Evidence) :
    review check_4b1068a9293d_25 e = .conforms ↔ aligned check_4b1068a9293d_25 e :=
  aligned_iff check_4b1068a9293d_25 e
example : tests check_4b1068a9293d_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第二十六条（节选）　对已经取得《中小学教师任职资格证书》和《中小学教师职务聘任证书》的国家补助、集体支付工资的教师，依照国家和省有关规定，通过招生、转正等，逐步转为国家支付工资的教师。
两类引用要求核对
-/
def check_4b1068a9293d_26 : Rule :=
  ⟨"对已经取得《中小学教师任职资格证书》和《中小学教师职务聘任证书》的国家补助、集体支付工资的教师，", "依照国家和省有关规定", .national, (some .provincial), "通过招生、转正等，逐步转为国家支付工资的教师"⟩
theorem rule_4b1068a9293d_26 (e : Evidence) :
    review check_4b1068a9293d_26 e = .conforms ↔ aligned check_4b1068a9293d_26 e :=
  aligned_iff check_4b1068a9293d_26 e
example : tests check_4b1068a9293d_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第七条（节选）　对在村民自治工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_d0c5150030bb_7 : Rule :=
  ⟨"对在村民自治工作中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_d0c5150030bb_7 (e : Evidence) :
    review check_d0c5150030bb_7 e = .conforms ↔ aligned check_d0c5150030bb_7 e :=
  aligned_iff check_d0c5150030bb_7 e
example : tests check_d0c5150030bb_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第三十八条（节选）　矿山企业发生的轻伤事故、重伤事故、死亡事故、重大死亡事故、特大死亡事故和特别重大事故按照国家和省有关规定进行调查和处理。
两类引用要求核对
-/
def check_6ecc53321c72_38 : Rule :=
  ⟨"矿山企业发生的轻伤事故、重伤事故、死亡事故、重大死亡事故、特大死亡事故和特别重大事故", "按照国家和省有关规定", .national, (some .provincial), "进行调查和处理"⟩
theorem rule_6ecc53321c72_38 (e : Evidence) :
    review check_6ecc53321c72_38 e = .conforms ↔ aligned check_6ecc53321c72_38 e :=
  aligned_iff check_6ecc53321c72_38 e
example : tests check_6ecc53321c72_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第十九条（节选）　建立对外国人开放的狩猎场，按照国家有关规定办理。
单类引用要求核对
-/
def check_e509b97f3bfb_19 : Rule :=
  ⟨"建立对外国人开放的狩猎场，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_e509b97f3bfb_19 (e : Evidence) :
    review check_e509b97f3bfb_19 e = .conforms ↔ aligned check_e509b97f3bfb_19 e :=
  aligned_iff check_e509b97f3bfb_19 e
example : tests check_e509b97f3bfb_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第二十四条（节选）　并按照国家有关规定办理出口手续。
单类引用要求核对
-/
def check_e509b97f3bfb_24 : Rule :=
  ⟨"并", "按照国家有关规定", .national, none, "办理出口手续"⟩
theorem rule_e509b97f3bfb_24 (e : Evidence) :
    review check_e509b97f3bfb_24 e = .conforms ↔ aligned check_e509b97f3bfb_24 e :=
  aligned_iff check_e509b97f3bfb_24 e
example : tests check_e509b97f3bfb_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第五十条（节选）　黄河干流、伊洛河、沁河以及三门峡、小浪底、故县、陆浑、河口村水库的洪水调度方案按照国家规定编制并组织实施。
单类引用要求核对
-/
def check_4cc19201a494_50 : Rule :=
  ⟨"黄河干流、伊洛河、沁河以及三门峡、小浪底、故县、陆浑、河口村水库的洪水调度方案", "按照国家规定", .national, none, "编制并组织实施"⟩
theorem rule_4cc19201a494_50 (e : Evidence) :
    review check_4cc19201a494_50 e = .conforms ↔ aligned check_4cc19201a494_50 e :=
  aligned_iff check_4cc19201a494_50 e
example : tests check_4cc19201a494_50 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第八条（节选）　鼓励国内外投资者依照国家规定在本省行政区域内依法投资勘查、开采矿产资源，保障投资者的合法权益不受侵犯。
单类引用要求核对
-/
def check_82a48a07c49f_8 : Rule :=
  ⟨"鼓励国内外投资者", "依照国家规定", .national, none, "在本省行政区域内依法投资勘查、开采矿产资源，保障投资者的合法权益不受侵犯"⟩
theorem rule_82a48a07c49f_8 (e : Evidence) :
    review check_82a48a07c49f_8 e = .conforms ↔ aligned check_82a48a07c49f_8 e :=
  aligned_iff check_82a48a07c49f_8 e
example : tests check_82a48a07c49f_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第十八条（节选）　探矿权人应按照国家有关规定向国家和省地质资料管理机构汇交其地质勘查成果档案资料。
单类引用要求核对
-/
def check_82a48a07c49f_18 : Rule :=
  ⟨"探矿权人应", "按照国家有关规定", .national, none, "向国家和省地质资料管理机构汇交其地质勘查成果档案资料"⟩
theorem rule_82a48a07c49f_18 (e : Evidence) :
    review check_82a48a07c49f_18 e = .conforms ↔ aligned check_82a48a07c49f_18 e :=
  aligned_iff check_82a48a07c49f_18 e
example : tests check_82a48a07c49f_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第四十五条（节选）　给他人的生产、生活造成损失的，按照有关法律、法规规定负责整治、给予相应的赔偿。
两类引用要求核对
-/
def check_82a48a07c49f_45 : Rule :=
  ⟨"给他人的生产、生活造成损失的，", "按照有关法律、法规规定", .laws, (some .regulations), "负责整治、给予相应的赔偿"⟩
theorem rule_82a48a07c49f_45 (e : Evidence) :
    review check_82a48a07c49f_45 e = .conforms ↔ aligned check_82a48a07c49f_45 e :=
  aligned_iff check_82a48a07c49f_45 e
example : tests check_82a48a07c49f_45 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第四十二条（节选）　当地人民政府在少数民族主要传统节日期间，对有关少数民族职工应当按照国家规定放假并照发工资；
单类引用要求核对
-/
def check_07f843d22685_42 : Rule :=
  ⟨"当地人民政府在少数民族主要传统节日期间，对有关少数民族职工应当", "按照国家规定", .national, none, "放假并照发工资"⟩
theorem rule_07f843d22685_42 (e : Evidence) :
    review check_07f843d22685_42 e = .conforms ↔ aligned check_07f843d22685_42 e :=
  aligned_iff check_07f843d22685_42 e
example : tests check_07f843d22685_42 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第四十四条（节选）　在有清真饮食习惯的少数民族人员较多的单位，应当设置清真食堂或清真灶，没有条件设置清真灶的单位，应当按照国家有关规定发给少数民族人员清真伙食补助费。
单类引用要求核对
-/
def check_07f843d22685_44 : Rule :=
  ⟨"在有清真饮食习惯的少数民族人员较多的单位，应当设置清真食堂或清真灶，没有条件设置清真灶的单位，应当", "按照国家有关规定", .national, none, "发给少数民族人员清真伙食补助费"⟩
theorem rule_07f843d22685_44 (e : Evidence) :
    review check_07f843d22685_44 e = .conforms ↔ aligned check_07f843d22685_44 e :=
  aligned_iff check_07f843d22685_44 e
example : tests check_07f843d22685_44 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第五条（节选）　工会依照法律规定通过职工大会、职工代表大会或者其他形式，组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督。
单类引用要求核对
-/
def check_7ed7c9915be5_5 : Rule :=
  ⟨"工会", "依照法律规定", .laws, none, "通过职工大会、职工代表大会或者其他形式，组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督"⟩
theorem rule_7ed7c9915be5_5 (e : Evidence) :
    review check_7ed7c9915be5_5 e = .conforms ↔ aligned check_7ed7c9915be5_5 e :=
  aligned_iff check_7ed7c9915be5_5 e
example : tests check_7ed7c9915be5_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第九条（节选）　工伤预防费用于工伤预防普法宣传、职工安全与职业病防治培训、省级及片区工伤预防宣教基地实操训练等支出，其提取比例、使用和管理，按照国家和本省有关规定执行。
两类引用要求核对
-/
def check_8c347c7af640_9 : Rule :=
  ⟨"工伤预防费用于工伤预防普法宣传、职工安全与职业病防治培训、省级及片区工伤预防宣教基地实操训练等支出，其提取比例、使用和管理，", "按照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_8c347c7af640_9 (e : Evidence) :
    review check_8c347c7af640_9 e = .conforms ↔ aligned check_8c347c7af640_9 e :=
  aligned_iff check_8c347c7af640_9 e
example : tests check_8c347c7af640_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第十一条（节选）　行业基准费率和浮动费率按照国家和本省有关规定执行。
两类引用要求核对
-/
def check_8c347c7af640_11 : Rule :=
  ⟨"行业基准费率和浮动费率", "按照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_8c347c7af640_11 (e : Evidence) :
    review check_8c347c7af640_11 e = .conforms ↔ aligned check_8c347c7af640_11 e :=
  aligned_iff check_8c347c7af640_11 e
example : tests check_8c347c7af640_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第三十五条（节选）　广播电台、电视台播放境外广播电视节目须按照国家规定报批。
单类引用要求核对
-/
def check_ea0cb3dc4372_35 : Rule :=
  ⟨"广播电台、电视台播放境外广播电视节目须", "按照国家规定", .national, none, "报批"⟩
theorem rule_ea0cb3dc4372_35 (e : Evidence) :
    review check_ea0cb3dc4372_35 e = .conforms ↔ aligned check_ea0cb3dc4372_35 e :=
  aligned_iff check_ea0cb3dc4372_35 e
example : tests check_ea0cb3dc4372_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第五十八条（节选）　广播电视网的建设涉及公用通信网的，由省广播电视行政部门与省邮电管理部门按照有关法律、行政法规的规定协商解决。
两类引用要求核对
-/
def check_ea0cb3dc4372_58 : Rule :=
  ⟨"广播电视网的建设涉及公用通信网的，由省广播电视行政部门与省邮电管理部门", "按照有关法律、行政法规的规定", .laws, (some .administrative), "协商解决"⟩
theorem rule_ea0cb3dc4372_58 (e : Evidence) :
    review check_ea0cb3dc4372_58 e = .conforms ↔ aligned check_ea0cb3dc4372_58 e :=
  aligned_iff check_ea0cb3dc4372_58 e
example : tests check_ea0cb3dc4372_58 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第六条（节选）　行业主管部门依照法律、法规的规定，根据各自的职责，负责本行业的专业建设工程质量的监督管理。
两类引用要求核对
-/
def check_904001405ac8_6 : Rule :=
  ⟨"行业主管部门", "依照法律、法规的规定", .laws, (some .regulations), "根据各自的职责，负责本行业的专业建设工程质量的监督管理"⟩
theorem rule_904001405ac8_6 (e : Evidence) :
    review check_904001405ac8_6 e = .conforms ↔ aligned check_904001405ac8_6 e :=
  aligned_iff check_904001405ac8_6 e
example : tests check_904001405ac8_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第七条（节选）　从事房屋建筑工程和市政基础设施工程质量监督的机构，必须按照国家有关规定经国务院建设行政主管部门或者省建设行政主管部门考核；
单类引用要求核对
-/
def check_904001405ac8_7 : Rule :=
  ⟨"从事房屋建筑工程和市政基础设施工程质量监督的机构，必须", "按照国家有关规定", .national, none, "经国务院建设行政主管部门或者省建设行政主管部门考核"⟩
theorem rule_904001405ac8_7 (e : Evidence) :
    review check_904001405ac8_7 e = .conforms ↔ aligned check_904001405ac8_7 e :=
  aligned_iff check_904001405ac8_7 e
example : tests check_904001405ac8_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第十九条（节选）　发生技术合同纠纷时，当事人可以按照有关法律、法规的规定，向约定的技术合同仲裁机构或者经济合同仲裁机构申请仲裁，也可以向人民法院起诉。
两类引用要求核对
-/
def check_d08c58887238_19 : Rule :=
  ⟨"发生技术合同纠纷时，当事人可以", "按照有关法律、法规的规定", .laws, (some .regulations), "向约定的技术合同仲裁机构或者经济合同仲裁机构申请仲裁，也可以向人民法院起诉"⟩
theorem rule_d08c58887238_19 (e : Evidence) :
    review check_d08c58887238_19 e = .conforms ↔ aligned check_d08c58887238_19 e :=
  aligned_iff check_d08c58887238_19 e
example : tests check_d08c58887238_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第七十九条（节选）　旅行社应当与其聘用的导游依法签订劳动合同，按照法律规定支付劳动报酬，缴纳社会保险费用。
单类引用要求核对
-/
def check_3a12a0ee0679_79 : Rule :=
  ⟨"旅行社应当与其聘用的导游依法签订劳动合同，", "按照法律规定", .laws, none, "支付劳动报酬，缴纳社会保险费用"⟩
theorem rule_3a12a0ee0679_79 (e : Evidence) :
    review check_3a12a0ee0679_79 e = .conforms ↔ aligned check_3a12a0ee0679_79 e :=
  aligned_iff check_3a12a0ee0679_79 e
example : tests check_3a12a0ee0679_79 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第七条（节选）　对在未成年人保护工作中作出突出贡献的组织和个人，按照国家和本省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_fdb00678f43a_7 : Rule :=
  ⟨"对在未成年人保护工作中作出突出贡献的组织和个人，", "按照国家和本省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_fdb00678f43a_7 (e : Evidence) :
    review check_fdb00678f43a_7 e = .conforms ↔ aligned check_fdb00678f43a_7 e :=
  aligned_iff check_fdb00678f43a_7 e
example : tests check_fdb00678f43a_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第二十条（节选）　重大活动和突发事件的办理或者应对部门，或者专门设立的临时机构，应当按照国家相关规定，做好档案收集、整理和保管工作，并及时移交。
单类引用要求核对
-/
def check_072672fd3846_20 : Rule :=
  ⟨"重大活动和突发事件的办理或者应对部门，或者专门设立的临时机构，应当", "按照国家相关规定", .national, none, "做好档案收集、整理和保管工作，并及时移交"⟩
theorem rule_072672fd3846_20 (e : Evidence) :
    review check_072672fd3846_20 e = .conforms ↔ aligned check_072672fd3846_20 e :=
  aligned_iff check_072672fd3846_20 e
example : tests check_072672fd3846_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文节选
第三条（节选）　预备役部队的组建按照国家有关规定执行。
单类引用要求核对
-/
def check_94404d7f15c9_3 : Rule :=
  ⟨"预备役部队的组建", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_94404d7f15c9_3 (e : Evidence) :
    review check_94404d7f15c9_3 e = .conforms ↔ aligned check_94404d7f15c9_3 e :=
  aligned_iff check_94404d7f15c9_3 e
example : tests check_94404d7f15c9_3 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文节选
第十二条（节选）　省辖市、县（市、区）、战备重点乡（镇）应当按照国家有关规定组建民兵应急分队。
单类引用要求核对
-/
def check_94404d7f15c9_12 : Rule :=
  ⟨"省辖市、县（市、区）、战备重点乡（镇）应当", "按照国家有关规定", .national, none, "组建民兵应急分队"⟩
theorem rule_94404d7f15c9_12 (e : Evidence) :
    review check_94404d7f15c9_12 e = .conforms ↔ aligned check_94404d7f15c9_12 e :=
  aligned_iff check_94404d7f15c9_12 e
example : tests check_94404d7f15c9_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第八条（节选）　在水利工程建设、管理和保护工作中做出显著成绩的单位和个人，由县级以上人民政府和省级有关部门按照国家和省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_f39e607db339_8 : Rule :=
  ⟨"在水利工程建设、管理和保护工作中做出显著成绩的单位和个人，由县级以上人民政府和省级有关部门", "按照国家和省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_f39e607db339_8 (e : Evidence) :
    review check_f39e607db339_8 e = .conforms ↔ aligned check_f39e607db339_8 e :=
  aligned_iff check_f39e607db339_8 e
example : tests check_f39e607db339_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第十三条（节选）　水利工程建设项目法人按照国家有关规定对建设项目的建设资金、建设工期、工程质量、生产安全等进行严格管理。
单类引用要求核对
-/
def check_f39e607db339_13 : Rule :=
  ⟨"水利工程建设项目法人", "按照国家有关规定", .national, none, "对建设项目的建设资金、建设工期、工程质量、生产安全等进行严格管理"⟩
theorem rule_f39e607db339_13 (e : Evidence) :
    review check_f39e607db339_13 e = .conforms ↔ aligned check_f39e607db339_13 e :=
  aligned_iff check_f39e607db339_13 e
example : tests check_f39e607db339_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第十四条（节选）　水利工程建设单位、勘察单位、设计单位、施工单位、监理单位法定代表人、项目负责人和直接责任人应当依照法律、法规的规定，在水利工程合理使用年限内对工程质量负相应责任。
两类引用要求核对
-/
def check_f39e607db339_14 : Rule :=
  ⟨"水利工程建设单位、勘察单位、设计单位、施工单位、监理单位法定代表人、项目负责人和直接责任人应当", "依照法律、法规的规定", .laws, (some .regulations), "在水利工程合理使用年限内对工程质量负相应责任"⟩
theorem rule_f39e607db339_14 (e : Evidence) :
    review check_f39e607db339_14 e = .conforms ↔ aligned check_f39e607db339_14 e :=
  aligned_iff check_f39e607db339_14 e
example : tests check_f39e607db339_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第十条（节选）　对在法律援助工作中做出突出贡献的组织和个人，按照国家和本省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_72ee10df47e5_10 : Rule :=
  ⟨"对在法律援助工作中做出突出贡献的组织和个人，", "按照国家和本省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_72ee10df47e5_10 (e : Evidence) :
    review check_72ee10df47e5_10 e = .conforms ↔ aligned check_72ee10df47e5_10 e :=
  aligned_iff check_72ee10df47e5_10 e
example : tests check_72ee10df47e5_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第十七条（节选）　国家级湿地自然保护区、国家湿地公园的建立，按照国家有关规定办理。
单类引用要求核对
-/
def check_759913f3cad4_17 : Rule :=
  ⟨"国家级湿地自然保护区、国家湿地公园的建立，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_759913f3cad4_17 (e : Evidence) :
    review check_759913f3cad4_17 e = .conforms ↔ aligned check_759913f3cad4_17 e :=
  aligned_iff check_759913f3cad4_17 e
example : tests check_759913f3cad4_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第三十二条（节选）　对涉案的烟草专卖品，烟草专卖行政主管部门可以按照国家有关规定予以收购。
单类引用要求核对
-/
def check_c80d7d012819_32 : Rule :=
  ⟨"对涉案的烟草专卖品，烟草专卖行政主管部门可以", "按照国家有关规定", .national, none, "予以收购"⟩
theorem rule_c80d7d012819_32 (e : Evidence) :
    review check_c80d7d012819_32 e = .conforms ↔ aligned check_c80d7d012819_32 e :=
  aligned_iff check_c80d7d012819_32 e
example : tests check_c80d7d012819_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第三十三条（节选）　国家机关、人民团体、企业事业单位以及其他组织应当在作出事关人民群众切身利益且对社会稳定、公共安全等方面可能造成较大影响的重大决策前，按照国家和省有关规定，充分听取各方面意见，进行社会稳定风险评估，并作为作出重大决策的重要依据。
两类引用要求核对
-/
def check_414b8e932f98_33 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位以及其他组织应当在作出事关人民群众切身利益且对社会稳定、公共安全等方面可能造成较大影响的重大决策前，", "按照国家和省有关规定", .national, (some .provincial), "充分听取各方面意见，进行社会稳定风险评估，并作为作出重大决策的重要依据"⟩
theorem rule_414b8e932f98_33 (e : Evidence) :
    review check_414b8e932f98_33 e = .conforms ↔ aligned check_414b8e932f98_33 e :=
  aligned_iff check_414b8e932f98_33 e
example : tests check_414b8e932f98_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第二十七条（节选）　研究开发机构依照国家有关规定，享有研究开发、生产经营、经费使用、机构设置、人员聘用等方面的自主权。
单类引用要求核对
-/
def check_5f8c0b41b568_27 : Rule :=
  ⟨"研究开发机构", "依照国家有关规定", .national, none, "享有研究开发、生产经营、经费使用、机构设置、人员聘用等方面的自主权"⟩
theorem rule_5f8c0b41b568_27 (e : Evidence) :
    review check_5f8c0b41b568_27 e = .conforms ↔ aligned check_5f8c0b41b568_27 e :=
  aligned_iff check_5f8c0b41b568_27 e
example : tests check_5f8c0b41b568_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第四十一条（节选）　养老机构按照国家和本省有关规定享受补贴政策。
两类引用要求核对
-/
def check_74d5716a033c_41 : Rule :=
  ⟨"养老机构", "按照国家和本省有关规定", .national, (some .provincial), "享受补贴政策"⟩
theorem rule_74d5716a033c_41 (e : Evidence) :
    review check_74d5716a033c_41 e = .conforms ↔ aligned check_74d5716a033c_41 e :=
  aligned_iff check_74d5716a033c_41 e
example : tests check_74d5716a033c_41 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第九条（节选）　县级以上人民政府及其文化主管部门对在非物质文化遗产保护、保存工作中做出突出贡献的公民、法人和其他组织，按照国家和本省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_29e69fa4323d_9 : Rule :=
  ⟨"县级以上人民政府及其文化主管部门对在非物质文化遗产保护、保存工作中做出突出贡献的公民、法人和其他组织，", "按照国家和本省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_29e69fa4323d_9 (e : Evidence) :
    review check_29e69fa4323d_9 e = .conforms ↔ aligned check_29e69fa4323d_9 e :=
  aligned_iff check_29e69fa4323d_9 e
example : tests check_29e69fa4323d_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第五十四条（节选）　小作坊、小经营店和小摊点从事网络食品销售和网络食品交易第三方平台提供者的监督管理，按照国家有关规定执行。
单类引用要求核对
-/
def check_a3d89c95c867_54 : Rule :=
  ⟨"小作坊、小经营店和小摊点从事网络食品销售和网络食品交易第三方平台提供者的监督管理，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_a3d89c95c867_54 (e : Evidence) :
    review check_a3d89c95c867_54 e = .conforms ↔ aligned check_a3d89c95c867_54 e :=
  aligned_iff check_a3d89c95c867_54 e
example : tests check_a3d89c95c867_54 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第二十三条（节选）　市场准入负面清单按照国家有关规定执行。
单类引用要求核对
-/
def check_06a9b1e47c9b_23 : Rule :=
  ⟨"市场准入负面清单", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_06a9b1e47c9b_23 (e : Evidence) :
    review check_06a9b1e47c9b_23 e = .conforms ↔ aligned check_06a9b1e47c9b_23 e :=
  aligned_iff check_06a9b1e47c9b_23 e
example : tests check_06a9b1e47c9b_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第四十条（节选）　实验区按照国家有关规定，实施促进开放合作、投资与贸易便利、产业发展和金融创新的财税政策。
单类引用要求核对
-/
def check_06a9b1e47c9b_40 : Rule :=
  ⟨"实验区", "按照国家有关规定", .national, none, "实施促进开放合作、投资与贸易便利、产业发展和金融创新的财税政策"⟩
theorem rule_06a9b1e47c9b_40 (e : Evidence) :
    review check_06a9b1e47c9b_40 e = .conforms ↔ aligned check_06a9b1e47c9b_40 e :=
  aligned_iff check_06a9b1e47c9b_40 e
example : tests check_06a9b1e47c9b_40 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第四十一条（节选）　国家税收优惠政策有调整的，按照国家有关规定执行。
单类引用要求核对
-/
def check_06a9b1e47c9b_41 : Rule :=
  ⟨"国家税收优惠政策有调整的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_06a9b1e47c9b_41 (e : Evidence) :
    review check_06a9b1e47c9b_41 e = .conforms ↔ aligned check_06a9b1e47c9b_41 e :=
  aligned_iff check_06a9b1e47c9b_41 e
example : tests check_06a9b1e47c9b_41 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
