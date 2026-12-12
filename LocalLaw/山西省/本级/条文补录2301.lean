import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第三十条（节选）　五台县人民政府、繁峙县人民政府、五台山管委会应当在五台山文化景观保护范围内划定未开发、未开放区域，并设置标志、标识。
并列行为核对
-/
def check_92055c2e7f47_30 : Rule := ⟨"五台县人民政府、繁峙县人民政府、五台山管委会", "在五台山文化景观保护范围内划定未开发、未开放区域", .none, "设置标志、标识"⟩
theorem rule_92055c2e7f47_30 (e : Evidence) :
    review check_92055c2e7f47_30 e = .met ↔ fulfilled check_92055c2e7f47_30 e :=
  met_iff check_92055c2e7f47_30 e
example : tests check_92055c2e7f47_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文节选
第三十三条（节选）　经营性人力资源服务机构应当向县级以上人民政府人力资源社会保障行政部门提交上一年度经营情况年度报告，并对年度报告的真实性、准确性负责。
并列行为核对
-/
def check_39fb2ca919f5_33 : Rule := ⟨"经营性人力资源服务机构", "向县级以上人民政府人力资源社会保障行政部门提交上一年度经营情况年度报告", .none, "对年度报告的真实性、准确性负责"⟩
theorem rule_39fb2ca919f5_33 (e : Evidence) :
    review check_39fb2ca919f5_33 e = .met ↔ fulfilled check_39fb2ca919f5_33 e :=
  met_iff check_39fb2ca919f5_33 e
example : tests check_39fb2ca919f5_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省人民代表大会及其常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b2c0494f
原文节选
第十三条（节选）　省人民代表大会及其常务委员会作出的关于重大事项的决议、决定，有关机关应当认真执行，并向常务委员会报告执行情况。
并列行为核对
-/
def check_d67a9f2765f5_13 : Rule := ⟨"省人民代表大会及其常务委员会作出的关于重大事项的决议、决定，有关机关", "认真执行", .none, "向常务委员会报告执行情况"⟩
theorem rule_d67a9f2765f5_13 (e : Evidence) :
    review check_d67a9f2765f5_13 e = .met ↔ fulfilled check_d67a9f2765f5_13 e :=
  met_iff check_d67a9f2765f5_13 e
example : tests check_d67a9f2765f5_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第四十一条（节选）　提名人、推荐候选人的主体应当书面向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。
并列行为核对
-/
def check_0e2a86c0d302_41 : Rule := ⟨"提名人、推荐候选人的主体", "书面向会议介绍候选人的基本情况", .none, "对代表提出的问题作必要的说明"⟩
theorem rule_0e2a86c0d302_41 (e : Evidence) :
    review check_0e2a86c0d302_41 e = .met ↔ fulfilled check_0e2a86c0d302_41 e :=
  met_iff check_0e2a86c0d302_41 e
example : tests check_0e2a86c0d302_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第二十一条（节选）　协商双方应当按照对方要求，在召开协商会议的五日前，提供与协商有关的情况与资料，并保证其真实性。
并列行为核对
-/
def check_fa111cf5f5b2_21 : Rule := ⟨"协商双方", "按照对方要求，在召开协商会议的五日前，提供与协商有关的情况与资料", .none, "保证其真实性"⟩
theorem rule_fa111cf5f5b2_21 (e : Evidence) :
    review check_fa111cf5f5b2_21 e = .met ↔ fulfilled check_fa111cf5f5b2_21 e :=
  met_iff check_fa111cf5f5b2_21 e
example : tests check_fa111cf5f5b2_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第十六条（节选）　供电、供水、供气、供热、通信等公用企事业单位应当简化报装程序、压缩报装时间，最大限度降低产品、服务价格，并依法向社会公开收费项目、收费标准、服务标准和服务时限等内容，
并列依据核对
-/
def check_1d01b2bea735_16 : Rule := ⟨"供电、供水、供气、供热、通信等公用企事业单位", "简化报装程序、压缩报装时间，最大限度降低产品、服务价格", .legalBasis "依法", "向社会公开收费项目、收费标准、服务标准和服务时限等内容"⟩
theorem rule_1d01b2bea735_16 (e : Evidence) :
    review check_1d01b2bea735_16 e = .met ↔ fulfilled check_1d01b2bea735_16 e :=
  met_iff check_1d01b2bea735_16 e
example : tests check_1d01b2bea735_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第二十五条（节选）　因供热单位原因导致温度不达标的，供热单位应当承担第三方检测费用并采取有效措施，
并列行为核对
-/
def check_e238e6cd1021_25 : Rule := ⟨"因供热单位原因导致温度不达标的，供热单位", "承担第三方检测费用", .none, "采取有效措施"⟩
theorem rule_e238e6cd1021_25 (e : Evidence) :
    review check_e238e6cd1021_25 e = .met ↔ fulfilled check_e238e6cd1021_25 e :=
  met_iff check_e238e6cd1021_25 e
example : tests check_e238e6cd1021_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
原文节选
第十六条（节选）　机关、学校、科研机构和其他企业事业单位应当根据国家和本省有关规定，在确保正常工作、教学、生产秩序的前提下，确定并公布向社会开放的文化体育设施、场所和时间。
并列行为核对
-/
def check_e37694a748cb_16 : Rule := ⟨"机关、学校、科研机构和其他企业事业单位", "根据国家和本省有关规定，在确保正常工作、教学、生产秩序的前提下，确定", .none, "公布向社会开放的文化体育设施、场所和时间"⟩
theorem rule_e37694a748cb_16 (e : Evidence) :
    review check_e37694a748cb_16 e = .met ↔ fulfilled check_e37694a748cb_16 e :=
  met_iff check_e37694a748cb_16 e
example : tests check_e37694a748cb_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第十二条（节选）　农业机械产品生产者、销售者应当对其生产、销售的农业机械产品质量负责，并按照国家有关规定承担零配件供应和人员培训等售后服务责任。
并列行为核对
-/
def check_b56e1dea9421_12 : Rule := ⟨"农业机械产品生产者、销售者", "对其生产、销售的农业机械产品质量负责", .none, "按照国家有关规定承担零配件供应和人员培训等售后服务责任"⟩
theorem rule_b56e1dea9421_12 (e : Evidence) :
    review check_b56e1dea9421_12 e = .met ↔ fulfilled check_b56e1dea9421_12 e :=
  met_iff check_b56e1dea9421_12 e
example : tests check_b56e1dea9421_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会监督司法工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8
原文节选
第十三条（节选）　有关机关负责人应当到会介绍情况，并对提出的意见和建议认真研究，
并列行为核对
-/
def check_2645c4bd67ee_13 : Rule := ⟨"有关机关负责人", "到会介绍情况", .none, "对提出的意见和建议认真研究"⟩
theorem rule_2645c4bd67ee_13 (e : Evidence) :
    review check_2645c4bd67ee_13 e = .met ↔ fulfilled check_2645c4bd67ee_13 e :=
  met_iff check_2645c4bd67ee_13 e
example : tests check_2645c4bd67ee_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第十四条（节选）　编制土地整治项目设计，应当坚持耕地质量标准，兼顾原有耕地优质耕作层的剥离、保护与利用，并听取项目所在地乡（镇）人民政府、土地权利人的意见。
并列行为核对
-/
def check_eda67111f45a_14 : Rule := ⟨"编制土地整治项目设计，", "坚持耕地质量标准，兼顾原有耕地优质耕作层的剥离、保护与利用", .none, "听取项目所在地乡（镇）人民政府、土地权利人的意见"⟩
theorem rule_eda67111f45a_14 (e : Evidence) :
    review check_eda67111f45a_14 e = .met ↔ fulfilled check_eda67111f45a_14 e :=
  met_iff check_eda67111f45a_14 e
example : tests check_eda67111f45a_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c
原文节选
第十二条（节选）　机关、团体、企业、事业单位和其他组织应当按照当地人民政府的地方志工作规划，参与地方志编纂，并接受当地人民政府负责地方志工作的机构的业务指导和督促检查。
并列行为核对
-/
def check_9b2b97be4d2e_12 : Rule := ⟨"机关、团体、企业、事业单位和其他组织", "按照当地人民政府的地方志工作规划，参与地方志编纂", .none, "接受当地人民政府负责地方志工作的机构的业务指导和督促检查"⟩
theorem rule_9b2b97be4d2e_12 (e : Evidence) :
    review check_9b2b97be4d2e_12 e = .met ↔ fulfilled check_9b2b97be4d2e_12 e :=
  met_iff check_9b2b97be4d2e_12 e
example : tests check_9b2b97be4d2e_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdcaf685840ff
原文节选
第十一条（节选）　为满足碘缺乏地区特定人群的需要，县级以上人民政府确定的部门应当指导食盐批发企业供应一定比例的未加碘食盐，并向社会公布未加碘食盐销售网点相关信息。
并列公开核对
-/
def check_cc6f32264b6f_11 : Rule := ⟨"为满足碘缺乏地区特定人群的需要，县级以上人民政府确定的部门", "指导食盐批发企业供应一定比例的未加碘食盐", .audience "向社会", "公布未加碘食盐销售网点相关信息"⟩
theorem rule_cc6f32264b6f_11 (e : Evidence) :
    review check_cc6f32264b6f_11 e = .met ↔ fulfilled check_cc6f32264b6f_11 e :=
  met_iff check_cc6f32264b6f_11 e
example : tests check_cc6f32264b6f_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第三十一条（节选）　列入省人民代表大会会议议程的法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_5801dd930fe3_31 : Rule := ⟨"列入省人民代表大会会议议程的法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_5801dd930fe3_31 (e : Evidence) :
    review check_5801dd930fe3_31 e = .met ↔ fulfilled check_5801dd930fe3_31 e :=
  met_iff check_5801dd930fe3_31 e
example : tests check_5801dd930fe3_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第六十四条（节选）　报请批准的法规，设区的市的人民代表大会常务委员会应当在法规表决前，将法规草案送省人民代表大会常务委员会组成人员征求意见，并反馈采纳情况。
并列行为核对
-/
def check_5801dd930fe3_64 : Rule := ⟨"报请批准的法规，设区的市的人民代表大会常务委员会", "在法规表决前，将法规草案送省人民代表大会常务委员会组成人员征求意见", .none, "反馈采纳情况"⟩
theorem rule_5801dd930fe3_64 (e : Evidence) :
    review check_5801dd930fe3_64 e = .met ↔ fulfilled check_5801dd930fe3_64 e :=
  met_iff check_5801dd930fe3_64 e
example : tests check_5801dd930fe3_64 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第七十一条（节选）　在列入会议议程后、交付表决前要求撤回的，应当说明理由，经省人民代表大会常务委员会主任会议同意，并向常务委员会报告，
并列行为核对
-/
def check_5801dd930fe3_71 : Rule := ⟨"在列入会议议程后、交付表决前要求撤回的，", "说明理由，经省人民代表大会常务委员会主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_5801dd930fe3_71 (e : Evidence) :
    review check_5801dd930fe3_71 e = .met ↔ fulfilled check_5801dd930fe3_71 e :=
  met_iff check_5801dd930fe3_71 e
example : tests check_5801dd930fe3_71 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第九十五条（节选）　法规应当明确规定施行日期，并向社会公布；
并列公开核对
-/
def check_5801dd930fe3_95 : Rule := ⟨"法规", "明确规定施行日期", .audience "向社会", "公布"⟩
theorem rule_5801dd930fe3_95 (e : Evidence) :
    review check_5801dd930fe3_95 e = .met ↔ fulfilled check_5801dd930fe3_95 e :=
  met_iff check_5801dd930fe3_95 e
example : tests check_5801dd930fe3_95 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第十四条（节选）　在地质灾害易发区内进行工程建设，应当在可行性研究阶段进行地质灾害危险性评估，并将评估结果作为可行性研究报告的组成部分。
并列行为核对
-/
def check_97375abc40cf_14 : Rule := ⟨"在地质灾害易发区内进行工程建设，", "在可行性研究阶段进行地质灾害危险性评估", .none, "将评估结果作为可行性研究报告的组成部分"⟩
theorem rule_97375abc40cf_14 (e : Evidence) :
    review check_97375abc40cf_14 e = .met ↔ fulfilled check_97375abc40cf_14 e :=
  met_iff check_97375abc40cf_14 e
example : tests check_97375abc40cf_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第二十六条（节选）　组织村（居）民实施避让搬迁时，县级人民政府应当征求村（居）民的意见，编制搬迁安置方案，明确搬迁范围、安置地点、扶持政策、补助标准等事项，并向社会公布，
并列公开核对
-/
def check_97375abc40cf_26 : Rule := ⟨"组织村（居）民实施避让搬迁时，县级人民政府", "征求村（居）民的意见，编制搬迁安置方案，明确搬迁范围、安置地点、扶持政策、补助标准等事项", .audience "向社会", "公布"⟩
theorem rule_97375abc40cf_26 (e : Evidence) :
    review check_97375abc40cf_26 e = .met ↔ fulfilled check_97375abc40cf_26 e :=
  met_iff check_97375abc40cf_26 e
example : tests check_97375abc40cf_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第二十二条（节选）　城市更新项目实施主体应当依据城市更新专项规划和片区策划，编制项目实施方案，报项目所在地县级人民政府住房和城乡建设主管部门依照程序审查，并报县级人民政府审定；
并列行为核对
-/
def check_4f5332f62436_22 : Rule := ⟨"城市更新项目实施主体", "依据城市更新专项规划和片区策划，编制项目实施方案，报项目所在地县级人民政府住房和城乡建设主管部门依照程序审查", .none, "报县级人民政府审定"⟩
theorem rule_4f5332f62436_22 (e : Evidence) :
    review check_4f5332f62436_22 e = .met ↔ fulfilled check_4f5332f62436_22 e :=
  met_iff check_4f5332f62436_22 e
example : tests check_4f5332f62436_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第三条（节选）　生产经营单位应当依法履行安全生产主体责任，加强安全生产管理，建立健全并落实全员安全生产责任制和安全生产规章制度，
并列行为核对
-/
def check_d5ea0dcba52e_3 : Rule := ⟨"生产经营单位", "依法履行安全生产主体责任，加强安全生产管理，建立健全", .none, "落实全员安全生产责任制和安全生产规章制度"⟩
theorem rule_d5ea0dcba52e_3 (e : Evidence) :
    review check_d5ea0dcba52e_3 e = .met ↔ fulfilled check_d5ea0dcba52e_3 e :=
  met_iff check_d5ea0dcba52e_3 e
example : tests check_d5ea0dcba52e_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第三十一条（节选）　煤矿应当加强建设、生产期间的地质勘查，采用综合勘查技术查明井（矿）田范围内的瓦斯、水、火、采空区塌陷等致灾因素，并采取相应的防范措施。
并列行为核对
-/
def check_d5ea0dcba52e_31 : Rule := ⟨"煤矿", "加强建设、生产期间的地质勘查，采用综合勘查技术查明井（矿）田范围内的瓦斯、水、火、采空区塌陷等致灾因素", .none, "采取相应的防范措施"⟩
theorem rule_d5ea0dcba52e_31 (e : Evidence) :
    review check_d5ea0dcba52e_31 e = .met ↔ fulfilled check_d5ea0dcba52e_31 e :=
  met_iff check_d5ea0dcba52e_31 e
example : tests check_d5ea0dcba52e_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第二十一条（节选）　举办大型宗教活动的宗教团体、寺观教堂应当对活动进行风险评估，并在有关部门的指导下制定应急预案，
并列行为核对
-/
def check_3db002981768_21 : Rule := ⟨"举办大型宗教活动的宗教团体、寺观教堂", "对活动进行风险评估", .none, "在有关部门的指导下制定应急预案"⟩
theorem rule_3db002981768_21 (e : Evidence) :
    review check_3db002981768_21 e = .met ↔ fulfilled check_3db002981768_21 e :=
  met_iff check_3db002981768_21 e
example : tests check_3db002981768_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第四十二条（节选）　特殊教育学校（班）应当具备适应残疾儿童、少年学习、康复、生活的场所和设施，并配备相应的特殊教育教师和工作人员。
并列行为核对
-/
def check_2a9cad52974b_42 : Rule := ⟨"特殊教育学校（班）", "具备适应残疾儿童、少年学习、康复、生活的场所和设施", .none, "配备相应的特殊教育教师和工作人员"⟩
theorem rule_2a9cad52974b_42 (e : Evidence) :
    review check_2a9cad52974b_42 e = .met ↔ fulfilled check_2a9cad52974b_42 e :=
  met_iff check_2a9cad52974b_42 e
example : tests check_2a9cad52974b_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第三十一条（节选）　对个别未达成征地补偿安置协议的，设区的市、县（市、区）人民政府在征收土地公告期满后，应当依据征地补偿安置方案和补偿登记结果作出征地补偿安置决定，并依法组织实施。
并列依据核对
-/
def check_d2a70db78af1_31 : Rule := ⟨"对个别未达成征地补偿安置协议的，设区的市、县（市、区）人民政府在征收土地公告期满后，", "依据征地补偿安置方案和补偿登记结果作出征地补偿安置决定", .legalBasis "依法", "组织实施"⟩
theorem rule_d2a70db78af1_31 (e : Evidence) :
    review check_d2a70db78af1_31 e = .met ↔ fulfilled check_d2a70db78af1_31 e :=
  met_iff check_d2a70db78af1_31 e
example : tests check_d2a70db78af1_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第四十二条（节选）　工会应当开设基本账户，按照经费有关规定上解和使用经费，并接受同级和上级工会经费审查委员会的审查和监督。
并列行为核对
-/
def check_d71271ee31c6_42 : Rule := ⟨"工会", "开设基本账户，按照经费有关规定上解和使用经费", .none, "接受同级和上级工会经费审查委员会的审查和监督"⟩
theorem rule_d71271ee31c6_42 (e : Evidence) :
    review check_d71271ee31c6_42 e = .met ↔ fulfilled check_d71271ee31c6_42 e :=
  met_iff check_d71271ee31c6_42 e
example : tests check_d71271ee31c6_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第十一条（节选）　省人民政府应当根据生态建设的需要，参照国家公益林的划分标准，确定本省的生态公益林，并给予重点保护和经济补偿。
并列行为核对
-/
def check_06e6f8ea9e51_11 : Rule := ⟨"省人民政府", "根据生态建设的需要，参照国家公益林的划分标准，确定本省的生态公益林", .none, "给予重点保护和经济补偿"⟩
theorem rule_06e6f8ea9e51_11 (e : Evidence) :
    review check_06e6f8ea9e51_11 e = .met ↔ fulfilled check_06e6f8ea9e51_11 e :=
  met_iff check_06e6f8ea9e51_11 e
example : tests check_06e6f8ea9e51_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第十七条（节选）　从事渔业捕捞的单位和个人，必须按照捕捞许可证规定的作业类型、场所、时限、渔具数量和捕捞限额进行作业，并遵守国家有关保护渔业资源的规定。
并列行为核对
-/
def check_5926530a6f55_17 : Rule := ⟨"从事渔业捕捞的单位和个人，", "按照捕捞许可证规定的作业类型、场所、时限、渔具数量和捕捞限额进行作业", .none, "遵守国家有关保护渔业资源的规定"⟩
theorem rule_5926530a6f55_17 (e : Evidence) :
    review check_5926530a6f55_17 e = .met ↔ fulfilled check_5926530a6f55_17 e :=
  met_iff check_5926530a6f55_17 e
example : tests check_5926530a6f55_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第七条（节选）　从事建设工程勘察、设计、施工、监理、质量检测等活动的建筑市场主体，应当依法取得相应的资质证书，并在资质许可范围内承接业务。
并列行为核对
-/
def check_b7b396a2af4b_7 : Rule := ⟨"从事建设工程勘察、设计、施工、监理、质量检测等活动的建筑市场主体，", "依法取得相应的资质证书", .none, "在资质许可范围内承接业务"⟩
theorem rule_b7b396a2af4b_7 (e : Evidence) :
    review check_b7b396a2af4b_7 e = .met ↔ fulfilled check_b7b396a2af4b_7 e :=
  met_iff check_b7b396a2af4b_7 e
example : tests check_b7b396a2af4b_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第八条（节选）　信息化监管平台应当具备实时更新市场主体信息、共享监管数据、提供公众查询服务等功能，并确保信息的准确性和完整性。
并列行为核对
-/
def check_b7b396a2af4b_8 : Rule := ⟨"信息化监管平台", "具备实时更新市场主体信息、共享监管数据、提供公众查询服务等功能", .none, "确保信息的准确性和完整性"⟩
theorem rule_b7b396a2af4b_8 (e : Evidence) :
    review check_b7b396a2af4b_8 e = .met ↔ fulfilled check_b7b396a2af4b_8 e :=
  met_iff check_b7b396a2af4b_8 e
example : tests check_b7b396a2af4b_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第八条（节选）　从事建设工程勘察、设计活动的专业技术人员应当依照国家有关规定取得执业资格，并申请注册。
并列行为核对
-/
def check_b38087747f40_8 : Rule := ⟨"从事建设工程勘察、设计活动的专业技术人员", "依照国家有关规定取得执业资格", .none, "申请注册"⟩
theorem rule_b38087747f40_8 (e : Evidence) :
    review check_b38087747f40_8 e = .met ↔ fulfilled check_b38087747f40_8 e :=
  met_iff check_b38087747f40_8 e
example : tests check_b38087747f40_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第十三条（节选）　开发区所在地县级以上人民政府应当对授权事项实行目录管理、动态调整，向本级人民代表大会常务委员会备案，并向社会公布。
并列公开核对
-/
def check_ce976d69f611_13 : Rule := ⟨"开发区所在地县级以上人民政府", "对授权事项实行目录管理、动态调整，向本级人民代表大会常务委员会备案", .audience "向社会", "公布"⟩
theorem rule_ce976d69f611_13 (e : Evidence) :
    review check_ce976d69f611_13 e = .met ↔ fulfilled check_ce976d69f611_13 e :=
  met_iff check_ce976d69f611_13 e
example : tests check_ce976d69f611_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第十六条（节选）　对暂未剥离的社会事务管理职能，应当编制清单并向社会公布。
并列公开核对
-/
def check_ce976d69f611_16 : Rule := ⟨"对暂未剥离的社会事务管理职能，", "编制清单", .audience "向社会", "公布"⟩
theorem rule_ce976d69f611_16 (e : Evidence) :
    review check_ce976d69f611_16 e = .met ↔ fulfilled check_ce976d69f611_16 e :=
  met_iff check_ce976d69f611_16 e
example : tests check_ce976d69f611_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第十四条（节选）　预定征集的应征公民所在的机关、团体、企业事业单位应当督促其按时应征，并提供便利，
并列行为核对
-/
def check_a825328a09d5_14 : Rule := ⟨"预定征集的应征公民所在的机关、团体、企业事业单位", "督促其按时应征", .none, "提供便利"⟩
theorem rule_a825328a09d5_14 (e : Evidence) :
    review check_a825328a09d5_14 e = .met ↔ fulfilled check_a825328a09d5_14 e :=
  met_iff check_a825328a09d5_14 e
example : tests check_a825328a09d5_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第四十条（节选）　旅行社组织旅游，应当租用有营业执照和客运经营许可证，并符合保障旅游者人身和财物安全要求的车船。
并列行为核对
-/
def check_d1eefdaebe9d_40 : Rule := ⟨"旅行社组织旅游，", "租用有营业执照和客运经营许可证", .none, "符合保障旅游者人身和财物安全要求的车船"⟩
theorem rule_d1eefdaebe9d_40 (e : Evidence) :
    review check_d1eefdaebe9d_40 e = .met ↔ fulfilled check_d1eefdaebe9d_40 e :=
  met_iff check_d1eefdaebe9d_40 e
example : tests check_d1eefdaebe9d_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第二十八条（节选）　需要电磁环境特殊保护的建设单位应当对其工程选址进行电磁兼容分析和论证，并征求无线电管理机构的意见；
并列行为核对
-/
def check_86d81edf253f_28 : Rule := ⟨"需要电磁环境特殊保护的建设单位", "对其工程选址进行电磁兼容分析和论证", .none, "征求无线电管理机构的意见"⟩
theorem rule_86d81edf253f_28 (e : Evidence) :
    review check_86d81edf253f_28 e = .met ↔ fulfilled check_86d81edf253f_28 e :=
  met_iff check_86d81edf253f_28 e
example : tests check_86d81edf253f_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第二十五条（节选）　各级机关应当充分利用机关内部场所和电视电话、网络视频等方式，举办会议和活动，并按照国家和省有关规定，
并列行为核对
-/
def check_4f43aa8b1966_25 : Rule := ⟨"各级机关", "充分利用机关内部场所和电视电话、网络视频等方式，举办会议和活动", .none, "按照国家和省有关规定"⟩
theorem rule_4f43aa8b1966_25 (e : Evidence) :
    review check_4f43aa8b1966_25 e = .met ↔ fulfilled check_4f43aa8b1966_25 e :=
  met_iff check_4f43aa8b1966_25 e
example : tests check_4f43aa8b1966_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第四十条（节选）　选举结束时，村民选举委员会应当封存选票，建立包括封存的选票、选民名单和选举结果报告单等选举资料在内的选举档案，交村民委员会保存，并将选举结果报告单副本报乡（镇）人民政府和县（市、区）人民政府民政部门备案。
并列行为核对
-/
def check_f0dd1ae32a6b_40 : Rule := ⟨"选举结束时，村民选举委员会", "封存选票，建立包括封存的选票、选民名单和选举结果报告单等选举资料在内的选举档案，交村民委员会保存", .none, "将选举结果报告单副本报乡（镇）人民政府和县（市、区）人民政府民政部门备案"⟩
theorem rule_f0dd1ae32a6b_40 (e : Evidence) :
    review check_f0dd1ae32a6b_40 e = .met ↔ fulfilled check_f0dd1ae32a6b_40 e :=
  met_iff check_f0dd1ae32a6b_40 e
example : tests check_f0dd1ae32a6b_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第二十二条（节选）　档案馆应当设置专门的档案利用场所并配备相应的设施、设备，
并列行为核对
-/
def check_41982529919a_22 : Rule := ⟨"档案馆", "设置专门的档案利用场所", .none, "配备相应的设施、设备"⟩
theorem rule_41982529919a_22 (e : Evidence) :
    review check_41982529919a_22 e = .met ↔ fulfilled check_41982529919a_22 e :=
  met_iff check_41982529919a_22 e
example : tests check_41982529919a_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第十六条（节选）　经批准设立的森林公园应当组建相应的森林公园管理单位，并按照有关规定进行法人登记。
并列行为核对
-/
def check_11f5a6be7026_16 : Rule := ⟨"经批准设立的森林公园", "组建相应的森林公园管理单位", .none, "按照有关规定进行法人登记"⟩
theorem rule_11f5a6be7026_16 (e : Evidence) :
    review check_11f5a6be7026_16 e = .met ↔ fulfilled check_11f5a6be7026_16 e :=
  met_iff check_11f5a6be7026_16 e
example : tests check_11f5a6be7026_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第九条（节选）　广播、电视、报纸、网络等大众传播媒体应当加强对民用建筑节能法律、法规、标准和其他知识的宣传，并对民用建筑节能行为进行舆论监督。
并列行为核对
-/
def check_fe8bf1208709_9 : Rule := ⟨"广播、电视、报纸、网络等大众传播媒体", "加强对民用建筑节能法律、法规、标准和其他知识的宣传", .none, "对民用建筑节能行为进行舆论监督"⟩
theorem rule_fe8bf1208709_9 (e : Evidence) :
    review check_fe8bf1208709_9 e = .met ↔ fulfilled check_fe8bf1208709_9 e :=
  met_iff check_fe8bf1208709_9 e
example : tests check_fe8bf1208709_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第二十四条（节选）　房地产开发企业销售商品房，应当向购买人明示所售商品房的能耗指标、节能措施和保护要求、保温工程保修期等信息，在商品房买卖合同和住宅质量保证书、住宅使用说明书中载明，并对其真实性负责。
并列行为核对
-/
def check_fe8bf1208709_24 : Rule := ⟨"房地产开发企业销售商品房，", "向购买人明示所售商品房的能耗指标、节能措施和保护要求、保温工程保修期等信息，在商品房买卖合同和住宅质量保证书、住宅使用说明书中载明", .none, "对其真实性负责"⟩
theorem rule_fe8bf1208709_24 (e : Evidence) :
    review check_fe8bf1208709_24 e = .met ↔ fulfilled check_fe8bf1208709_24 e :=
  met_iff check_fe8bf1208709_24 e
example : tests check_fe8bf1208709_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第十一条（节选）　公开向社会播发、刊登气象预报和灾害性天气警报，必须使用当地气象主管部门所属的气象台站直接提供的适时气象信息，并标明发布台站的名称和发布时间。
并列行为核对
-/
def check_01531b6967f5_11 : Rule := ⟨"公开向社会播发、刊登气象预报和灾害性天气警报，", "使用当地气象主管部门所属的气象台站直接提供的适时气象信息", .none, "标明发布台站的名称和发布时间"⟩
theorem rule_01531b6967f5_11 (e : Evidence) :
    review check_01531b6967f5_11 e = .met ↔ fulfilled check_01531b6967f5_11 e :=
  met_iff check_01531b6967f5_11 e
example : tests check_01531b6967f5_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第二十四条（节选）　省人民政府农业行政主管部门和汾河流域市、县（市、区）人民政府农业行政主管部门，应当对农田灌溉水质定期组织监测，并公布水质状况。
并列行为核对
-/
def check_65a5093646bd_24 : Rule := ⟨"省人民政府农业行政主管部门和汾河流域市、县（市、区）人民政府农业行政主管部门，", "对农田灌溉水质定期组织监测", .none, "公布水质状况"⟩
theorem rule_65a5093646bd_24 (e : Evidence) :
    review check_65a5093646bd_24 e = .met ↔ fulfilled check_65a5093646bd_24 e :=
  met_iff check_65a5093646bd_24 e
example : tests check_65a5093646bd_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第三十六条（节选）　建设可能造成水土流失的项目，建设单位应当依法编制水土保持方案，并按照批准的水土保持方案，
并列行为核对
-/
def check_900383ee45fc_36 : Rule := ⟨"建设可能造成水土流失的项目，建设单位", "依法编制水土保持方案", .none, "按照批准的水土保持方案"⟩
theorem rule_900383ee45fc_36 (e : Evidence) :
    review check_900383ee45fc_36 e = .met ↔ fulfilled check_900383ee45fc_36 e :=
  met_iff check_900383ee45fc_36 e
example : tests check_900383ee45fc_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第十四条（节选）　审批机关受理申请后，应当对申请材料进行全面审查，组织专家充分论证并征求项目所在地县（市、区）人民政府水行政主管部门意见，
并列行为核对
-/
def check_24e5e4512db4_14 : Rule := ⟨"审批机关受理申请后，", "对申请材料进行全面审查，组织专家充分论证", .none, "征求项目所在地县（市、区）人民政府水行政主管部门意见"⟩
theorem rule_24e5e4512db4_14 (e : Evidence) :
    review check_24e5e4512db4_14 e = .met ↔ fulfilled check_24e5e4512db4_14 e :=
  met_iff check_24e5e4512db4_14 e
example : tests check_24e5e4512db4_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第十六条（节选）　商品交易市场的经营管理者和柜台、场地的出租者，应当核验场内经营者、承租者的营业执照、许可证件等资料，并向查询场内经营者、承租者情况的消费者依法提供相关信息。
并列行为核对
-/
def check_1e40c6ff9d63_16 : Rule := ⟨"商品交易市场的经营管理者和柜台、场地的出租者，", "核验场内经营者、承租者的营业执照、许可证件等资料", .none, "向查询场内经营者、承租者情况的消费者依法提供相关信息"⟩
theorem rule_1e40c6ff9d63_16 (e : Evidence) :
    review check_1e40c6ff9d63_16 e = .met ↔ fulfilled check_1e40c6ff9d63_16 e :=
  met_iff check_1e40c6ff9d63_16 e
example : tests check_1e40c6ff9d63_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第十八条（节选）　经营者应当按照规定保存进货时的原始发票、单据等能够证明进货来源的文件资料，并依法建立台账。
并列依据核对
-/
def check_1e40c6ff9d63_18 : Rule := ⟨"经营者", "按照规定保存进货时的原始发票、单据等能够证明进货来源的文件资料", .legalBasis "依法", "建立台账"⟩
theorem rule_1e40c6ff9d63_18 (e : Evidence) :
    review check_1e40c6ff9d63_18 e = .met ↔ fulfilled check_1e40c6ff9d63_18 e :=
  met_iff check_1e40c6ff9d63_18 e
example : tests check_1e40c6ff9d63_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第十二条（节选）　设区的市国家安全机关对申请人提出的不属于国家安全机关职权范围的许可申请，应当即时作出不予受理的决定，出具不予受理的书面凭证，并告知申请人向有关行政机关申请。
并列行为核对
-/
def check_7d93b769f2d4_12 : Rule := ⟨"设区的市国家安全机关对申请人提出的不属于国家安全机关职权范围的许可申请，", "即时作出不予受理的决定，出具不予受理的书面凭证", .none, "告知申请人向有关行政机关申请"⟩
theorem rule_7d93b769f2d4_12 (e : Evidence) :
    review check_7d93b769f2d4_12 e = .met ↔ fulfilled check_7d93b769f2d4_12 e :=
  met_iff check_7d93b769f2d4_12 e
example : tests check_7d93b769f2d4_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第九条（节选）　电动自行车销售者应当依法履行进货查验义务并建立相关台账，
并列行为核对
-/
def check_dadaa28b07cc_9 : Rule := ⟨"电动自行车销售者", "依法履行进货查验义务", .none, "建立相关台账"⟩
theorem rule_dadaa28b07cc_9 (e : Evidence) :
    review check_dadaa28b07cc_9 e = .met ↔ fulfilled check_dadaa28b07cc_9 e :=
  met_iff check_dadaa28b07cc_9 e
example : tests check_dadaa28b07cc_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第二十六条（节选）　县级以上红十字会应当聘请依法设立的独立第三方机构，每年对捐赠款物的收入和使用情况进行审计，并向社会公布审计结果。
并列公开核对
-/
def check_ff18f64d3188_26 : Rule := ⟨"县级以上红十字会", "聘请依法设立的独立第三方机构，每年对捐赠款物的收入和使用情况进行审计", .audience "向社会", "公布审计结果"⟩
theorem rule_ff18f64d3188_26 (e : Evidence) :
    review check_ff18f64d3188_26 e = .met ↔ fulfilled check_ff18f64d3188_26 e :=
  met_iff check_ff18f64d3188_26 e
example : tests check_ff18f64d3188_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第二十九条（节选）　见义勇为基金、见义勇为专项资金应当依法筹集，专户储存，专款专用，并接受财政、审计部门的监督。
并列行为核对
-/
def check_bc1593e02c5e_29 : Rule := ⟨"见义勇为基金、见义勇为专项资金", "依法筹集，专户储存，专款专用", .none, "接受财政、审计部门的监督"⟩
theorem rule_bc1593e02c5e_29 (e : Evidence) :
    review check_bc1593e02c5e_29 e = .met ↔ fulfilled check_bc1593e02c5e_29 e :=
  met_iff check_bc1593e02c5e_29 e
example : tests check_bc1593e02c5e_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文节选
第十条（节选）　互联网信息服务提供者应当对交互式服务栏目管理者的真实资料和信息发布者的注册信息进行登记，并按照国家规定对发布的信息进行审核。
并列行为核对
-/
def check_8412fa87a1a9_10 : Rule := ⟨"互联网信息服务提供者", "对交互式服务栏目管理者的真实资料和信息发布者的注册信息进行登记", .none, "按照国家规定对发布的信息进行审核"⟩
theorem rule_8412fa87a1a9_10 (e : Evidence) :
    review check_8412fa87a1a9_10 e = .met ↔ fulfilled check_8412fa87a1a9_10 e :=
  met_iff check_8412fa87a1a9_10 e
example : tests check_8412fa87a1a9_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第二十三条（节选）　国家机关、事业单位、国资控股企业、医院、学校、科研院所、大型场馆、旅游景区、道路、桥梁、隧道、绿地等场所以及铁路、公路、机场、城市轨道交通等公共设施，应当向通信设施建设开放并提供便利。
并列行为核对
-/
def check_c877cf91a0ca_23 : Rule := ⟨"国家机关、事业单位、国资控股企业、医院、学校、科研院所、大型场馆、旅游景区、道路、桥梁、隧道、绿地等场所以及铁路、公路、机场、城市轨道交通等公共设施，", "向通信设施建设开放", .none, "提供便利"⟩
theorem rule_c877cf91a0ca_23 (e : Evidence) :
    review check_c877cf91a0ca_23 e = .met ↔ fulfilled check_c877cf91a0ca_23 e :=
  met_iff check_c877cf91a0ca_23 e
example : tests check_c877cf91a0ca_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第二十八条（节选）　申请从事道路旅客运输和危险货物运输的驾驶人员，应当在三年内无重大以上交通责任事故，并提交相关记录。
并列行为核对
-/
def check_299b4f41a4cb_28 : Rule := ⟨"申请从事道路旅客运输和危险货物运输的驾驶人员，", "在三年内无重大以上交通责任事故", .none, "提交相关记录"⟩
theorem rule_299b4f41a4cb_28 (e : Evidence) :
    review check_299b4f41a4cb_28 e = .met ↔ fulfilled check_299b4f41a4cb_28 e :=
  met_iff check_299b4f41a4cb_28 e
example : tests check_299b4f41a4cb_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第三十九条（节选）　未成年犯管教所应当对未成年犯开展思想、法治、文化教育，根据实际情况开展职业技能教育，保证学习时间，并积极开展法律援助和心理矫治，
并列行为核对
-/
def check_e2e5ce352c7f_39 : Rule := ⟨"未成年犯管教所", "对未成年犯开展思想、法治、文化教育，根据实际情况开展职业技能教育，保证学习时间", .none, "积极开展法律援助和心理矫治"⟩
theorem rule_e2e5ce352c7f_39 (e : Evidence) :
    review check_e2e5ce352c7f_39 e = .met ↔ fulfilled check_e2e5ce352c7f_39 e :=
  met_iff check_e2e5ce352c7f_39 e
example : tests check_e2e5ce352c7f_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第十二条（节选）　黄河流域国土空间开发利用活动应当符合国土空间用途管制要求，并依法取得规划许可。
并列依据核对
-/
def check_e0ce3311300c_12 : Rule := ⟨"黄河流域国土空间开发利用活动", "符合国土空间用途管制要求", .legalBasis "依法", "取得规划许可"⟩
theorem rule_e0ce3311300c_12 (e : Evidence) :
    review check_e0ce3311300c_12 e = .met ↔ fulfilled check_e0ce3311300c_12 e :=
  met_iff check_e0ce3311300c_12 e
example : tests check_e0ce3311300c_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
