import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第四十五条（节选）　县（市、区）人民政府教育行政部门应当均衡配置学校师资力量，建立教师交流制度，组织校长、教师在城乡、学校之间合理流动，并在教师培训、岗位设置、职务评审、骨干教师配备、学科带头人培养等方面对农村地区学校和城市薄弱学校给予倾斜。
并列行为核对
-/
def check_98ff8c4e68c3_45 : Rule := ⟨"县（市、区）人民政府教育行政部门", "均衡配置学校师资力量，建立教师交流制度，组织校长、教师在城乡、学校之间合理流动", .none, "在教师培训、岗位设置、职务评审、骨干教师配备、学科带头人培养等方面对农村地区学校和城市薄弱学校给予倾斜"⟩
theorem rule_98ff8c4e68c3_45 (e : Evidence) :
    review check_98ff8c4e68c3_45 e = .met ↔ fulfilled check_98ff8c4e68c3_45 e :=
  met_iff check_98ff8c4e68c3_45 e
example : tests check_98ff8c4e68c3_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第三十五条（节选）　省和设区的市人民政府应当提高艰苦岗位和基层人才保障水平，鼓励、支持人才向基层和欠发达地区流动，并在职称评审、人才招录、柔性引进和工资福利等方面给予扶持、补助。
并列行为核对
-/
def check_1322f8e03c76_35 : Rule := ⟨"省和设区的市人民政府", "提高艰苦岗位和基层人才保障水平，鼓励、支持人才向基层和欠发达地区流动", .none, "在职称评审、人才招录、柔性引进和工资福利等方面给予扶持、补助"⟩
theorem rule_1322f8e03c76_35 (e : Evidence) :
    review check_1322f8e03c76_35 e = .met ↔ fulfilled check_1322f8e03c76_35 e :=
  met_iff check_1322f8e03c76_35 e
example : tests check_1322f8e03c76_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第四十五条（节选）　主要利用财政性资金开展的科研项目，应当合理确定间接费用，并加大科研人员绩效激励力度；
并列行为核对
-/
def check_1322f8e03c76_45 : Rule := ⟨"主要利用财政性资金开展的科研项目，", "合理确定间接费用", .none, "加大科研人员绩效激励力度"⟩
theorem rule_1322f8e03c76_45 (e : Evidence) :
    review check_1322f8e03c76_45 e = .met ↔ fulfilled check_1322f8e03c76_45 e :=
  met_iff check_1322f8e03c76_45 e
example : tests check_1322f8e03c76_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第八条（节选）　常务委员会举行会议，常务委员会办公厅应当在举行会议十日前将开会日期、地点、建议会议讨论的主要事项通知常务委员会组成人员和列席会议人员，并在举行会议七日前将列入议程草案的地方性法规草案发给常务委员会组成人员。
并列行为核对
-/
def check_0328901fc30f_8 : Rule := ⟨"常务委员会举行会议，常务委员会办公厅", "在举行会议十日前将开会日期、地点、建议会议讨论的主要事项通知常务委员会组成人员和列席会议人员", .none, "在举行会议七日前将列入议程草案的地方性法规草案发给常务委员会组成人员"⟩
theorem rule_0328901fc30f_8 (e : Evidence) :
    review check_0328901fc30f_8 e = .met ↔ fulfilled check_0328901fc30f_8 e :=
  met_iff check_0328901fc30f_8 e
example : tests check_0328901fc30f_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第十二条（节选）　法定代表人应当按照法律、法规和企业章程的规定行使职权，并承担责任。
并列行为核对
-/
def check_d4ffc7ba2a70_12 : Rule := ⟨"法定代表人", "按照法律、法规和企业章程的规定行使职权", .none, "承担责任"⟩
theorem rule_d4ffc7ba2a70_12 (e : Evidence) :
    review check_d4ffc7ba2a70_12 e = .met ↔ fulfilled check_d4ffc7ba2a70_12 e :=
  met_iff check_d4ffc7ba2a70_12 e
example : tests check_d4ffc7ba2a70_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第二十条（节选）　企业实施技术改造应当依法有序推进，按照土地利用、环境保护、能源和资源节约、安全生产、城乡规划等法律、法规办理有关手续，并依法执行项目资本金、招标投标、工程监理、合同管理等规定。
并列依据核对
-/
def check_c5d6378a7c8d_20 : Rule := ⟨"企业实施技术改造", "依法有序推进，按照土地利用、环境保护、能源和资源节约、安全生产、城乡规划等法律、法规办理有关手续", .legalBasis "依法", "执行项目资本金、招标投标、工程监理、合同管理等规定"⟩
theorem rule_c5d6378a7c8d_20 (e : Evidence) :
    review check_c5d6378a7c8d_20 e = .met ↔ fulfilled check_c5d6378a7c8d_20 e :=
  met_iff check_c5d6378a7c8d_20 e
example : tests check_c5d6378a7c8d_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第十七条（节选）　社会组织开展涉及企业的各类评比、达标、升级、排序、表彰和其他相关活动，应当坚持企业自愿的原则，并向县级以上人民政府经济和信息化主管部门登记备案。
并列行为核对
-/
def check_369c706ad985_17 : Rule := ⟨"社会组织开展涉及企业的各类评比、达标、升级、排序、表彰和其他相关活动，", "坚持企业自愿的原则", .none, "向县级以上人民政府经济和信息化主管部门登记备案"⟩
theorem rule_369c706ad985_17 (e : Evidence) :
    review check_369c706ad985_17 e = .met ↔ fulfilled check_369c706ad985_17 e :=
  met_iff check_369c706ad985_17 e
example : tests check_369c706ad985_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第十条（节选）　新建、改建、扩建工程需要接入供热管网的，供热主管部门应当参与规划设计方案联合审查，并对建设单位编制的规划设计方案提出意见，
并列行为核对
-/
def check_a01acc47c94e_10 : Rule := ⟨"新建、改建、扩建工程需要接入供热管网的，供热主管部门", "参与规划设计方案联合审查", .none, "对建设单位编制的规划设计方案提出意见"⟩
theorem rule_a01acc47c94e_10 (e : Evidence) :
    review check_a01acc47c94e_10 e = .met ↔ fulfilled check_a01acc47c94e_10 e :=
  met_iff check_a01acc47c94e_10 e
example : tests check_a01acc47c94e_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第十二条（节选）　供热工程的勘察、设计、施工、监理，应当由具有相应资质的单位承担，并执行国家和省有关技术标准和规范。
并列行为核对
-/
def check_a01acc47c94e_12 : Rule := ⟨"供热工程的勘察、设计、施工、监理，", "由具有相应资质的单位承担", .none, "执行国家和省有关技术标准和规范"⟩
theorem rule_a01acc47c94e_12 (e : Evidence) :
    review check_a01acc47c94e_12 e = .met ↔ fulfilled check_a01acc47c94e_12 e :=
  met_iff check_a01acc47c94e_12 e
example : tests check_a01acc47c94e_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第二十二条（节选）　居民采暖热价的制定和调整应当遵循合理补偿成本、促进节约用热、坚持公平负担的原则，并采取听证会的形式征求用户、供热企业和供热主管部门等方面的意见。
并列行为核对
-/
def check_a01acc47c94e_22 : Rule := ⟨"居民采暖热价的制定和调整", "遵循合理补偿成本、促进节约用热、坚持公平负担的原则", .none, "采取听证会的形式征求用户、供热企业和供热主管部门等方面的意见"⟩
theorem rule_a01acc47c94e_22 (e : Evidence) :
    review check_a01acc47c94e_22 e = .met ↔ fulfilled check_a01acc47c94e_22 e :=
  met_iff check_a01acc47c94e_22 e
example : tests check_a01acc47c94e_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第十七条（节选）　从事信息工程设计、开发、施工和监理的单位应当按照国家规定取得相应的资质证书，并在其资质等级许可的范围内承揽信息工程。
并列行为核对
-/
def check_e32593167a61_17 : Rule := ⟨"从事信息工程设计、开发、施工和监理的单位", "按照国家规定取得相应的资质证书", .none, "在其资质等级许可的范围内承揽信息工程"⟩
theorem rule_e32593167a61_17 (e : Evidence) :
    review check_e32593167a61_17 e = .met ↔ fulfilled check_e32593167a61_17 e :=
  met_iff check_e32593167a61_17 e
example : tests check_e32593167a61_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第二十二条（节选）　基层工会应当依照工会章程组织职工开展健身活动，并按照规定予以资助。
并列行为核对
-/
def check_e295a5e49ce0_22 : Rule := ⟨"基层工会", "依照工会章程组织职工开展健身活动", .none, "按照规定予以资助"⟩
theorem rule_e295a5e49ce0_22 (e : Evidence) :
    review check_e295a5e49ce0_22 e = .met ↔ fulfilled check_e295a5e49ce0_22 e :=
  met_iff check_e295a5e49ce0_22 e
example : tests check_e295a5e49ce0_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第二十四条（节选）　在公路建筑控制区内埋设管线、电缆等设施，建设单位应当向交通运输主管部门申请许可，并提交施工图设计、施工方案和相应的技术评价报告。
并列行为核对
-/
def check_2dc39b38b2df_24 : Rule := ⟨"在公路建筑控制区内埋设管线、电缆等设施，建设单位", "向交通运输主管部门申请许可", .none, "提交施工图设计、施工方案和相应的技术评价报告"⟩
theorem rule_2dc39b38b2df_24 (e : Evidence) :
    review check_2dc39b38b2df_24 e = .met ↔ fulfilled check_2dc39b38b2df_24 e :=
  met_iff check_2dc39b38b2df_24 e
example : tests check_2dc39b38b2df_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第三十条（节选）　农业机械维修者必须依照有关农业机械维修技术标准进行维修服务，并对维修质量负责。
并列行为核对
-/
def check_cac238dd912a_30 : Rule := ⟨"农业机械维修者", "依照有关农业机械维修技术标准进行维修服务", .none, "对维修质量负责"⟩
theorem rule_cac238dd912a_30 (e : Evidence) :
    review check_cac238dd912a_30 e = .met ↔ fulfilled check_cac238dd912a_30 e :=
  met_iff check_cac238dd912a_30 e
example : tests check_cac238dd912a_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第五十八条（节选）　从事农产品质量安全检测的机构，应当具备相应的检测条件和能力，并依法经资质认定和考核合格。
并列依据核对
-/
def check_f1aa2e44d4e4_58 : Rule := ⟨"从事农产品质量安全检测的机构，", "具备相应的检测条件和能力", .legalBasis "依法", "经资质认定和考核合格"⟩
theorem rule_f1aa2e44d4e4_58 (e : Evidence) :
    review check_f1aa2e44d4e4_58 e = .met ↔ fulfilled check_f1aa2e44d4e4_58 e :=
  met_iff check_f1aa2e44d4e4_58 e
example : tests check_f1aa2e44d4e4_58 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第十二条（节选）　被审计单位应当配合审计工作并提供必要的工作条件。
并列行为核对
-/
def check_7333a7e5c99c_12 : Rule := ⟨"被审计单位", "配合审计工作", .none, "提供必要的工作条件"⟩
theorem rule_7333a7e5c99c_12 (e : Evidence) :
    review check_7333a7e5c99c_12 e = .met ↔ fulfilled check_7333a7e5c99c_12 e :=
  met_iff check_7333a7e5c99c_12 e
example : tests check_7333a7e5c99c_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第十条（节选）　农民专业合作社应当依法制定章程，健全内部管理制度，并遵守章程的规定。
并列行为核对
-/
def check_902dd3cdc014_10 : Rule := ⟨"农民专业合作社", "依法制定章程，健全内部管理制度", .none, "遵守章程的规定"⟩
theorem rule_902dd3cdc014_10 (e : Evidence) :
    review check_902dd3cdc014_10 e = .met ↔ fulfilled check_902dd3cdc014_10 e :=
  met_iff check_902dd3cdc014_10 e
example : tests check_902dd3cdc014_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第十二条（节选）　为了公共利益需要征收华侨的私有房屋，应当告知被征收人并依法给予补偿。
并列依据核对
-/
def check_bd37acf5fbc1_12 : Rule := ⟨"为了公共利益需要征收华侨的私有房屋，", "告知被征收人", .legalBasis "依法", "给予补偿"⟩
theorem rule_bd37acf5fbc1_12 (e : Evidence) :
    review check_bd37acf5fbc1_12 e = .met ↔ fulfilled check_bd37acf5fbc1_12 e :=
  met_iff check_bd37acf5fbc1_12 e
example : tests check_bd37acf5fbc1_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第三十一条（节选）　受水区设区的市人民政府应当按照供用水合同，在水量调度年度开始前向省财政部门缴纳基本水费，并按照年度实际供水量缴纳计量水费。
并列行为核对
-/
def check_fc34e37477a7_31 : Rule := ⟨"受水区设区的市人民政府", "按照供用水合同，在水量调度年度开始前向省财政部门缴纳基本水费", .none, "按照年度实际供水量缴纳计量水费"⟩
theorem rule_fc34e37477a7_31 (e : Evidence) :
    review check_fc34e37477a7_31 e = .met ↔ fulfilled check_fc34e37477a7_31 e :=
  met_iff check_fc34e37477a7_31 e
example : tests check_fc34e37477a7_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff80818182b5a6d30182c348da06118b
原文节选
第十二条（节选）　餐饮外卖配送应当使用符合标准的餐盒、餐袋等配送容器并按照外卖需要的保存条件进行配送，
并列行为核对
-/
def check_8eb69f845e54_12 : Rule := ⟨"餐饮外卖配送", "使用符合标准的餐盒、餐袋等配送容器", .none, "按照外卖需要的保存条件进行配送"⟩
theorem rule_8eb69f845e54_12 (e : Evidence) :
    review check_8eb69f845e54_12 e = .met ↔ fulfilled check_8eb69f845e54_12 e :=
  met_iff check_8eb69f845e54_12 e
example : tests check_8eb69f845e54_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第二十条（节选）　处置台儿庄古城国有资产应当按照有关规定，经台儿庄区人民政府批准，并报枣庄市人民政府备案。
并列行为核对
-/
def check_8da92f8a6530_20 : Rule := ⟨"处置台儿庄古城国有资产", "按照有关规定，经台儿庄区人民政府批准", .none, "报枣庄市人民政府备案"⟩
theorem rule_8da92f8a6530_20 (e : Evidence) :
    review check_8da92f8a6530_20 e = .met ↔ fulfilled check_8da92f8a6530_20 e :=
  met_iff check_8da92f8a6530_20 e
example : tests check_8da92f8a6530_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第四十三条（节选）　省人民政府司法行政部门应当按照年度编制司法鉴定机构和司法鉴定人名册，并予以公告；
并列行为核对
-/
def check_980f8451f170_43 : Rule := ⟨"省人民政府司法行政部门", "按照年度编制司法鉴定机构和司法鉴定人名册", .none, "予以公告"⟩
theorem rule_980f8451f170_43 (e : Evidence) :
    review check_980f8451f170_43 e = .met ↔ fulfilled check_980f8451f170_43 e :=
  met_iff check_980f8451f170_43 e
example : tests check_980f8451f170_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第五十六条（节选）　受到停止执业处罚的司法鉴定机构和司法鉴定人，应当按照司法行政部门的要求进行整改，并在处罚期届满十五日前将整改情况书面报告司法行政部门。
并列行为核对
-/
def check_980f8451f170_56 : Rule := ⟨"受到停止执业处罚的司法鉴定机构和司法鉴定人，", "按照司法行政部门的要求进行整改", .none, "在处罚期届满十五日前将整改情况书面报告司法行政部门"⟩
theorem rule_980f8451f170_56 (e : Evidence) :
    review check_980f8451f170_56 e = .met ↔ fulfilled check_980f8451f170_56 e :=
  met_iff check_980f8451f170_56 e
example : tests check_980f8451f170_56 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128345c0f746e
原文节选
第十三条（节选）　国防教育的师资应当从地方、部队有教学特长的人员中选聘，并加强对他们的培训。
并列行为核对
-/
def check_259f87002f4f_13 : Rule := ⟨"国防教育的师资", "从地方、部队有教学特长的人员中选聘", .none, "加强对他们的培训"⟩
theorem rule_259f87002f4f_13 (e : Evidence) :
    review check_259f87002f4f_13 e = .met ↔ fulfilled check_259f87002f4f_13 e :=
  met_iff check_259f87002f4f_13 e
example : tests check_259f87002f4f_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第十六条（节选）　项目承担单位应当根据土地整治规划和年度计划，编制土地整治项目可行性研究报告，并报国土资源主管部门审核。
并列行为核对
-/
def check_e93f5c3223c4_16 : Rule := ⟨"项目承担单位", "根据土地整治规划和年度计划，编制土地整治项目可行性研究报告", .none, "报国土资源主管部门审核"⟩
theorem rule_e93f5c3223c4_16 (e : Evidence) :
    review check_e93f5c3223c4_16 e = .met ↔ fulfilled check_e93f5c3223c4_16 e :=
  met_iff check_e93f5c3223c4_16 e
example : tests check_e93f5c3223c4_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第三十一条（节选）　土地整治形成的新增耕地应当用于农业生产，并依法确定承包经营主体；
并列依据核对
-/
def check_e93f5c3223c4_31 : Rule := ⟨"土地整治形成的新增耕地", "用于农业生产", .legalBasis "依法", "确定承包经营主体"⟩
theorem rule_e93f5c3223c4_31 (e : Evidence) :
    review check_e93f5c3223c4_31 e = .met ↔ fulfilled check_e93f5c3223c4_31 e :=
  met_iff check_e93f5c3223c4_31 e
example : tests check_e93f5c3223c4_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第三十五条（节选）　从事土壤污染状况调查和土壤污染风险评估、风险管控、修复、风险管控效果评估、修复效果评估、后期管理等活动的单位，应当具备相应专业能力，并对相关报告的真实性、准确性、完整性负责。
并列行为核对
-/
def check_3bab600ae07f_35 : Rule := ⟨"从事土壤污染状况调查和土壤污染风险评估、风险管控、修复、风险管控效果评估、修复效果评估、后期管理等活动的单位，", "具备相应专业能力", .none, "对相关报告的真实性、准确性、完整性负责"⟩
theorem rule_3bab600ae07f_35 (e : Evidence) :
    review check_3bab600ae07f_35 e = .met ↔ fulfilled check_3bab600ae07f_35 e :=
  met_iff check_3bab600ae07f_35 e
example : tests check_3bab600ae07f_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第五十六条（节选）　对建设用地土壤污染风险管控和修复名录中需要实施修复的地块，土壤污染责任人应当结合国土空间规划编制修复方案，报设区的市人民政府生态环境主管部门备案并组织实施。
并列行为核对
-/
def check_3bab600ae07f_56 : Rule := ⟨"对建设用地土壤污染风险管控和修复名录中需要实施修复的地块，土壤污染责任人", "结合国土空间规划编制修复方案，报设区的市人民政府生态环境主管部门备案", .none, "组织实施"⟩
theorem rule_3bab600ae07f_56 (e : Evidence) :
    review check_3bab600ae07f_56 e = .met ↔ fulfilled check_3bab600ae07f_56 e :=
  met_iff check_3bab600ae07f_56 e
example : tests check_3bab600ae07f_56 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第七十九条（节选）　向省人民代表大会及其常务委员会提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_0a3ad8d73c99_79 : Rule := ⟨"向省人民代表大会及其常务委员会提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_0a3ad8d73c99_79 (e : Evidence) :
    review check_0a3ad8d73c99_79 e = .met ↔ fulfilled check_0a3ad8d73c99_79 e :=
  met_iff check_0a3ad8d73c99_79 e
example : tests check_0a3ad8d73c99_79 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第二十二条（节选）　开发企业预售商品房所得价款，必须专款用于开发项目建设，并按照规定接受商品房预售资金监管。
并列行为核对
-/
def check_3bf4cc48da8f_22 : Rule := ⟨"开发企业预售商品房所得价款，", "专款用于开发项目建设", .none, "按照规定接受商品房预售资金监管"⟩
theorem rule_3bf4cc48da8f_22 (e : Evidence) :
    review check_3bf4cc48da8f_22 e = .met ↔ fulfilled check_3bf4cc48da8f_22 e :=
  met_iff check_3bf4cc48da8f_22 e
example : tests check_3bf4cc48da8f_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第十一条（节选）　地方各级人民代表大会的代表中，应当保证有适当数量的妇女代表，并按照国家和本省规定保障妇女代表的比例。
并列行为核对
-/
def check_4a21d4f72ac0_11 : Rule := ⟨"地方各级人民代表大会的代表中，", "保证有适当数量的妇女代表", .none, "按照国家和本省规定保障妇女代表的比例"⟩
theorem rule_4a21d4f72ac0_11 (e : Evidence) :
    review check_4a21d4f72ac0_11 e = .met ↔ fulfilled check_4a21d4f72ac0_11 e :=
  met_iff check_4a21d4f72ac0_11 e
example : tests check_4a21d4f72ac0_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第四十二条（节选）　学校组织学生参加文化娱乐、体育竞赛、社会实践等集体活动前，应当进行安全风险评估，制定安全风险防控方案，对学生进行安全教育，并安排专门人员进行安全管理。
并列行为核对
-/
def check_a9a199b748f7_42 : Rule := ⟨"学校组织学生参加文化娱乐、体育竞赛、社会实践等集体活动前，", "进行安全风险评估，制定安全风险防控方案，对学生进行安全教育", .none, "安排专门人员进行安全管理"⟩
theorem rule_a9a199b748f7_42 (e : Evidence) :
    review check_a9a199b748f7_42 e = .met ↔ fulfilled check_a9a199b748f7_42 e :=
  met_iff check_a9a199b748f7_42 e
example : tests check_a9a199b748f7_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第五十条（节选）　县级以上人民政府土地行政主管部门履行监督检查职责时，发现非法占用土地进行建设的，必须责令其停止施工，并依法予以处理。
并列依据核对
-/
def check_feb9c044a4c4_50 : Rule := ⟨"县级以上人民政府土地行政主管部门履行监督检查职责时，发现非法占用土地进行建设的，", "责令其停止施工", .legalBasis "依法", "予以处理"⟩
theorem rule_feb9c044a4c4_50 (e : Evidence) :
    review check_feb9c044a4c4_50 e = .met ↔ fulfilled check_feb9c044a4c4_50 e :=
  met_iff check_feb9c044a4c4_50 e
example : tests check_feb9c044a4c4_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第十一条（节选）　居民委员会及其成员应当遵守宪法、法律、法规，遵守党和国家的政策，遵守并组织实施居民自治章程、居民公约，
并列行为核对
-/
def check_4af06e34dada_11 : Rule := ⟨"居民委员会及其成员", "遵守宪法、法律、法规，遵守党和国家的政策，遵守", .none, "组织实施居民自治章程、居民公约"⟩
theorem rule_4af06e34dada_11 (e : Evidence) :
    review check_4af06e34dada_11 e = .met ↔ fulfilled check_4af06e34dada_11 e :=
  met_iff check_4af06e34dada_11 e
example : tests check_4af06e34dada_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第三十条（节选）　县级以上总工会应当依法为所属工会和职工提供法律咨询、法律培训、法律援助等服务，并支持乡镇、街道基层工会的联合会为职工提供法律服务。
并列行为核对
-/
def check_b99f33e7e036_30 : Rule := ⟨"县级以上总工会", "依法为所属工会和职工提供法律咨询、法律培训、法律援助等服务", .none, "支持乡镇、街道基层工会的联合会为职工提供法律服务"⟩
theorem rule_b99f33e7e036_30 (e : Evidence) :
    review check_b99f33e7e036_30 e = .met ↔ fulfilled check_b99f33e7e036_30 e :=
  met_iff check_b99f33e7e036_30 e
example : tests check_b99f33e7e036_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第十二条（节选）　村民委员会及其成员应当遵守宪法、法律、法规，遵守党和国家的政策，遵守并组织实施村民自治章程、村规民约，
并列行为核对
-/
def check_6b19ac689f38_12 : Rule := ⟨"村民委员会及其成员", "遵守宪法、法律、法规，遵守党和国家的政策，遵守", .none, "组织实施村民自治章程、村规民约"⟩
theorem rule_6b19ac689f38_12 (e : Evidence) :
    review check_6b19ac689f38_12 e = .met ↔ fulfilled check_6b19ac689f38_12 e :=
  met_iff check_6b19ac689f38_12 e
example : tests check_6b19ac689f38_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第二十七条（节选）　矿长必须具备矿山安全知识、实践经验和领导矿山安全生产、处理矿山事故的能力，并按照国家规定由有关主管部门培训、考核、发给资格证书。
并列行为核对
-/
def check_79f283f17670_27 : Rule := ⟨"矿长", "具备矿山安全知识、实践经验和领导矿山安全生产、处理矿山事故的能力", .none, "按照国家规定由有关主管部门培训、考核、发给资格证书"⟩
theorem rule_79f283f17670_27 (e : Evidence) :
    review check_79f283f17670_27 e = .met ↔ fulfilled check_79f283f17670_27 e :=
  met_iff check_79f283f17670_27 e
example : tests check_79f283f17670_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第二十八条（节选）　审计机关实行联网审计的，被审计单位应当根据审计机关的要求，在保证网络和数据安全的情况下与审计机关实现信息数据共享，并提供与审计机关网络连接的条件。
并列行为核对
-/
def check_a35c85e95ada_28 : Rule := ⟨"审计机关实行联网审计的，被审计单位", "根据审计机关的要求，在保证网络和数据安全的情况下与审计机关实现信息数据共享", .none, "提供与审计机关网络连接的条件"⟩
theorem rule_a35c85e95ada_28 (e : Evidence) :
    review check_a35c85e95ada_28 e = .met ↔ fulfilled check_a35c85e95ada_28 e :=
  met_iff check_a35c85e95ada_28 e
example : tests check_a35c85e95ada_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第八条（节选）　从事建设工程勘察、设计的单位，应当依法办理企业注册登记手续，并向住房城乡建设主管部门申领建设工程勘察、设计资质证书。
并列行为核对
-/
def check_a1f0a083c243_8 : Rule := ⟨"从事建设工程勘察、设计的单位，", "依法办理企业注册登记手续", .none, "向住房城乡建设主管部门申领建设工程勘察、设计资质证书"⟩
theorem rule_a1f0a083c243_8 (e : Evidence) :
    review check_a1f0a083c243_8 e = .met ↔ fulfilled check_a1f0a083c243_8 e :=
  met_iff check_a1f0a083c243_8 e
example : tests check_a1f0a083c243_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第十四条（节选）　归侨、侨眷境外亲友向境内捐赠的财产用于公益事业的，县级以上人民政府负责侨务工作的机构应当协助办理有关入境手续，为捐赠人实施捐赠项目提供帮助，并依法对捐赠财产的管理和使用进行监督。
并列依据核对
-/
def check_91da483a32ec_14 : Rule := ⟨"归侨、侨眷境外亲友向境内捐赠的财产用于公益事业的，县级以上人民政府负责侨务工作的机构", "协助办理有关入境手续，为捐赠人实施捐赠项目提供帮助", .legalBasis "依法", "对捐赠财产的管理和使用进行监督"⟩
theorem rule_91da483a32ec_14 (e : Evidence) :
    review check_91da483a32ec_14 e = .met ↔ fulfilled check_91da483a32ec_14 e :=
  met_iff check_91da483a32ec_14 e
example : tests check_91da483a32ec_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第二十五条（节选）　发生重大自然灾害、事故灾难和公共卫生事件等突发事件，需要迅速开展救助的，有关突发事件应急指挥机构应当加强志愿服务统筹协调，提供需求信息，引导志愿服务组织和志愿者及时、安全、有序开展志愿服务活动，并提供必要的条件和保障。
并列行为核对
-/
def check_bc1e5508ad48_25 : Rule := ⟨"发生重大自然灾害、事故灾难和公共卫生事件等突发事件，需要迅速开展救助的，有关突发事件应急指挥机构", "加强志愿服务统筹协调，提供需求信息，引导志愿服务组织和志愿者及时、安全、有序开展志愿服务活动", .none, "提供必要的条件和保障"⟩
theorem rule_bc1e5508ad48_25 (e : Evidence) :
    review check_bc1e5508ad48_25 e = .met ↔ fulfilled check_bc1e5508ad48_25 e :=
  met_iff check_bc1e5508ad48_25 e
example : tests check_bc1e5508ad48_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第十八条（节选）　快递经营企业应当依法取得快递业务经营许可，并在经营许可范围内从事快递经营活动，
并列行为核对
-/
def check_95a1acd2776b_18 : Rule := ⟨"快递经营企业", "依法取得快递业务经营许可", .none, "在经营许可范围内从事快递经营活动"⟩
theorem rule_95a1acd2776b_18 (e : Evidence) :
    review check_95a1acd2776b_18 e = .met ↔ fulfilled check_95a1acd2776b_18 e :=
  met_iff check_95a1acd2776b_18 e
example : tests check_95a1acd2776b_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第八条（节选）　慈善组织获取非营利性组织免税资格和公益性捐赠税前扣除资格，应当符合国家规定的条件，经有关部门确认并予以公告。
并列行为核对
-/
def check_5f75e283cdf8_8 : Rule := ⟨"慈善组织获取非营利性组织免税资格和公益性捐赠税前扣除资格，", "符合国家规定的条件，经有关部门确认", .none, "予以公告"⟩
theorem rule_5f75e283cdf8_8 (e : Evidence) :
    review check_5f75e283cdf8_8 e = .met ↔ fulfilled check_5f75e283cdf8_8 e :=
  met_iff check_5f75e283cdf8_8 e
example : tests check_5f75e283cdf8_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第十一条（节选）　县（市、区）人民政府文物行政部门应当按照规定确定未定级不可移动文物范围，并作出标志说明，
并列行为核对
-/
def check_bf4fbe9dcf81_11 : Rule := ⟨"县（市、区）人民政府文物行政部门", "按照规定确定未定级不可移动文物范围", .none, "作出标志说明"⟩
theorem rule_bf4fbe9dcf81_11 (e : Evidence) :
    review check_bf4fbe9dcf81_11 e = .met ↔ fulfilled check_bf4fbe9dcf81_11 e :=
  met_iff check_bf4fbe9dcf81_11 e
example : tests check_bf4fbe9dcf81_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第二十五条（节选）　在旧城区改建、土地成片开发中，县级以上人民政府应当事先组织文物行政等部门对相关区域内的不可移动文物进行调查，及时开展登记、核定、公布工作，并依法采取保护措施。
并列依据核对
-/
def check_bf4fbe9dcf81_25 : Rule := ⟨"在旧城区改建、土地成片开发中，县级以上人民政府", "事先组织文物行政等部门对相关区域内的不可移动文物进行调查，及时开展登记、核定、公布工作", .legalBasis "依法", "采取保护措施"⟩
theorem rule_bf4fbe9dcf81_25 (e : Evidence) :
    review check_bf4fbe9dcf81_25 e = .met ↔ fulfilled check_bf4fbe9dcf81_25 e :=
  met_iff check_bf4fbe9dcf81_25 e
example : tests check_bf4fbe9dcf81_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第五十一条（节选）　景区客流量可能达到最大承载量时，景区应当采取引导旅游者、调整路线、暂停开放等措施，并向所在地人民政府报告。
并列行为核对
-/
def check_09bd5585ebde_51 : Rule := ⟨"景区客流量可能达到最大承载量时，景区", "采取引导旅游者、调整路线、暂停开放等措施", .none, "向所在地人民政府报告"⟩
theorem rule_09bd5585ebde_51 (e : Evidence) :
    review check_09bd5585ebde_51 e = .met ↔ fulfilled check_09bd5585ebde_51 e :=
  met_iff check_09bd5585ebde_51 e
example : tests check_09bd5585ebde_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第五十二条（节选）　旅游客运车辆、船舶等应当投保法定强制保险，配备具有相应资格的驾驶人员和安全设施、设备，规范设置和使用导游专座，并在车辆和船舶显著位置明示旅游客运专用标识、经营者和驾驶人信息、服务监督电话等事项。
并列行为核对
-/
def check_09bd5585ebde_52 : Rule := ⟨"旅游客运车辆、船舶等", "投保法定强制保险，配备具有相应资格的驾驶人员和安全设施、设备，规范设置和使用导游专座", .none, "在车辆和船舶显著位置明示旅游客运专用标识、经营者和驾驶人信息、服务监督电话等事项"⟩
theorem rule_09bd5585ebde_52 (e : Evidence) :
    review check_09bd5585ebde_52 e = .met ↔ fulfilled check_09bd5585ebde_52 e :=
  met_iff check_09bd5585ebde_52 e
example : tests check_09bd5585ebde_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第十八条（节选）　设置、使用无线电台（站）应当依法向无线电管理机构申请许可并取得无线电台执照，
并列行为核对
-/
def check_64bbfdf49564_18 : Rule := ⟨"设置、使用无线电台（站）", "依法向无线电管理机构申请许可", .none, "取得无线电台执照"⟩
theorem rule_64bbfdf49564_18 (e : Evidence) :
    review check_64bbfdf49564_18 e = .met ↔ fulfilled check_64bbfdf49564_18 e :=
  met_iff check_64bbfdf49564_18 e
example : tests check_64bbfdf49564_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第三十四条（节选）　对需要电磁环境特殊保护的项目，项目建设单位应当在工程选址前，对其选址进行电磁兼容分析和论证，并征求所在地无线电管理机构的意见；
并列行为核对
-/
def check_64bbfdf49564_34 : Rule := ⟨"对需要电磁环境特殊保护的项目，项目建设单位", "在工程选址前，对其选址进行电磁兼容分析和论证", .none, "征求所在地无线电管理机构的意见"⟩
theorem rule_64bbfdf49564_34 (e : Evidence) :
    review check_64bbfdf49564_34 e = .met ↔ fulfilled check_64bbfdf49564_34 e :=
  met_iff check_64bbfdf49564_34 e
example : tests check_64bbfdf49564_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第六条（节选）　乡（镇）人民政府和城市街道办事处应当配备专（兼）职档案工作人员负责管理本机关的档案，并对所属单位和村民委员会、居民委员会的档案工作实行监督指导。
并列行为核对
-/
def check_053f8eff7652_6 : Rule := ⟨"乡（镇）人民政府和城市街道办事处", "配备专（兼）职档案工作人员负责管理本机关的档案", .none, "对所属单位和村民委员会、居民委员会的档案工作实行监督指导"⟩
theorem rule_053f8eff7652_6 (e : Evidence) :
    review check_053f8eff7652_6 e = .met ↔ fulfilled check_053f8eff7652_6 e :=
  met_iff check_053f8eff7652_6 e
example : tests check_053f8eff7652_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第二十三条（节选）　房地产开发企业销售商品房，应当向购买人明示所售商品房的能耗指标、节能措施、保温工程保修期等信息，并在商品房买卖合同和住宅质量保证书、住宅使用说明书中载明。
并列行为核对
-/
def check_0962f592862f_23 : Rule := ⟨"房地产开发企业销售商品房，", "向购买人明示所售商品房的能耗指标、节能措施、保温工程保修期等信息", .none, "在商品房买卖合同和住宅质量保证书、住宅使用说明书中载明"⟩
theorem rule_0962f592862f_23 (e : Evidence) :
    review check_0962f592862f_23 e = .met ↔ fulfilled check_0962f592862f_23 e :=
  met_iff check_0962f592862f_23 e
example : tests check_0962f592862f_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第三十六条（节选）　具备太阳能利用条件的新建建筑，应当采用太阳能热水系统与建筑一体化技术设计，并按照相关规定和技术标准配置太阳能热水系统。
并列行为核对
-/
def check_0962f592862f_36 : Rule := ⟨"具备太阳能利用条件的新建建筑，", "采用太阳能热水系统与建筑一体化技术设计", .none, "按照相关规定和技术标准配置太阳能热水系统"⟩
theorem rule_0962f592862f_36 (e : Evidence) :
    review check_0962f592862f_36 e = .met ↔ fulfilled check_0962f592862f_36 e :=
  met_iff check_0962f592862f_36 e
example : tests check_0962f592862f_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第二十五条（节选）　生产建设项目竣工验收，应当验收水土保持设施并向县级以上人民政府水行政主管部门报备；
并列行为核对
-/
def check_30cb59a90895_25 : Rule := ⟨"生产建设项目竣工验收，", "验收水土保持设施", .none, "向县级以上人民政府水行政主管部门报备"⟩
theorem rule_30cb59a90895_25 (e : Evidence) :
    review check_30cb59a90895_25 e = .met ↔ fulfilled check_30cb59a90895_25 e :=
  met_iff check_30cb59a90895_25 e
example : tests check_30cb59a90895_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第四十六条（节选）　监理单位应当审查被监理单位提出的水土保持安全技术措施、专项施工方案和环境保护措施，并监督实施，
并列行为核对
-/
def check_30cb59a90895_46 : Rule := ⟨"监理单位", "审查被监理单位提出的水土保持安全技术措施、专项施工方案和环境保护措施", .none, "监督实施"⟩
theorem rule_30cb59a90895_46 (e : Evidence) :
    review check_30cb59a90895_46 e = .met ↔ fulfilled check_30cb59a90895_46 e :=
  met_iff check_30cb59a90895_46 e
example : tests check_30cb59a90895_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第十九条（节选）　按照国家规定实行排污许可管理的企业事业单位和其他生产经营者，应当依法取得排污许可证，并按照排污许可证规定的污染物种类、浓度、排放去向和许可排放量等要求排放水污染物，
并列行为核对
-/
def check_8979e7549857_19 : Rule := ⟨"按照国家规定实行排污许可管理的企业事业单位和其他生产经营者，", "依法取得排污许可证", .none, "按照排污许可证规定的污染物种类、浓度、排放去向和许可排放量等要求排放水污染物"⟩
theorem rule_8979e7549857_19 (e : Evidence) :
    review check_8979e7549857_19 e = .met ↔ fulfilled check_8979e7549857_19 e :=
  met_iff check_8979e7549857_19 e
example : tests check_8979e7549857_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第五条（节选）　省、设区的市、县（市、区）人民政府司法行政部门应当依法确定法律援助机构并向社会公布。
并列公开核对
-/
def check_5df19917c446_5 : Rule := ⟨"省、设区的市、县（市、区）人民政府司法行政部门", "依法确定法律援助机构", .audience "向社会", "公布"⟩
theorem rule_5df19917c446_5 (e : Evidence) :
    review check_5df19917c446_5 e = .met ↔ fulfilled check_5df19917c446_5 e :=
  met_iff check_5df19917c446_5 e
example : tests check_5df19917c446_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第二十一条（节选）　受援人应当向法律援助机构、法律援助人员如实陈述案件事实，并协助法律援助人员调查取证。
并列行为核对
-/
def check_5df19917c446_21 : Rule := ⟨"受援人", "向法律援助机构、法律援助人员如实陈述案件事实", .none, "协助法律援助人员调查取证"⟩
theorem rule_5df19917c446_21 (e : Evidence) :
    review check_5df19917c446_21 e = .met ↔ fulfilled check_5df19917c446_21 e :=
  met_iff check_5df19917c446_21 e
example : tests check_5df19917c446_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第三十八条（节选）　测绘成果保管单位应当采取措施，保障测绘成果的完整和安全，并对基础测绘成果资料实行异地备份存放制度。
并列行为核对
-/
def check_c01ec17fe3ce_38 : Rule := ⟨"测绘成果保管单位", "采取措施，保障测绘成果的完整和安全", .none, "对基础测绘成果资料实行异地备份存放制度"⟩
theorem rule_c01ec17fe3ce_38 (e : Evidence) :
    review check_c01ec17fe3ce_38 e = .met ↔ fulfilled check_c01ec17fe3ce_38 e :=
  met_iff check_c01ec17fe3ce_38 e
example : tests check_c01ec17fe3ce_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第二十三条（节选）　海上搜救中心应当根据核实的海上险情信息确定突发事件等级，并按照规定程序报告本级人民政府和上级海上搜救中心。
并列行为核对
-/
def check_b778c354ebb3_23 : Rule := ⟨"海上搜救中心", "根据核实的海上险情信息确定突发事件等级", .none, "按照规定程序报告本级人民政府和上级海上搜救中心"⟩
theorem rule_b778c354ebb3_23 (e : Evidence) :
    review check_b778c354ebb3_23 e = .met ↔ fulfilled check_b778c354ebb3_23 e :=
  met_iff check_b778c354ebb3_23 e
example : tests check_b778c354ebb3_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第四十六条（节选）　从事专业搜寻救助和被确定为搜寻救助力量的单位，应当对船舶、设施、航空器和其他搜寻救助设备进行定期维护保养，保持其良好的技术状态，并加强对有关人员海上搜寻救助知识和技能的培训。
并列行为核对
-/
def check_b778c354ebb3_46 : Rule := ⟨"从事专业搜寻救助和被确定为搜寻救助力量的单位，", "对船舶、设施、航空器和其他搜寻救助设备进行定期维护保养，保持其良好的技术状态", .none, "加强对有关人员海上搜寻救助知识和技能的培训"⟩
theorem rule_b778c354ebb3_46 (e : Evidence) :
    review check_b778c354ebb3_46 e = .met ↔ fulfilled check_b778c354ebb3_46 e :=
  met_iff check_b778c354ebb3_46 e
example : tests check_b778c354ebb3_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第二十一条（节选）　经营者提供服务，应当向消费者明示服务的内容、规格、标准、费用、计费方式、场所、期限、服务记录等，并向消费者提示安全注意事项。
并列行为核对
-/
def check_4ff885f9e29d_21 : Rule := ⟨"经营者提供服务，", "向消费者明示服务的内容、规格、标准、费用、计费方式、场所、期限、服务记录等", .none, "向消费者提示安全注意事项"⟩
theorem rule_4ff885f9e29d_21 (e : Evidence) :
    review check_4ff885f9e29d_21 e = .met ↔ fulfilled check_4ff885f9e29d_21 e :=
  met_iff check_4ff885f9e29d_21 e
example : tests check_4ff885f9e29d_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第四十八条（节选）　建立专职消防队应当报当地消防救援机构验收，并纳入当地消防救援机构的指挥调度体系。
并列行为核对
-/
def check_ca9dd422bfcd_48 : Rule := ⟨"建立专职消防队", "报当地消防救援机构验收", .none, "纳入当地消防救援机构的指挥调度体系"⟩
theorem rule_ca9dd422bfcd_48 (e : Evidence) :
    review check_ca9dd422bfcd_48 e = .met ↔ fulfilled check_ca9dd422bfcd_48 e :=
  met_iff check_ca9dd422bfcd_48 e
example : tests check_ca9dd422bfcd_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第二十四条（节选）　建立湿地保护小区，应当由县级人民政府林业主管部门会同有关部门、乡镇人民政府、街道办事处编制建设方案，征求当地居民和利益相关方的意见，组织评估论证，并报县级人民政府批准后公布。
并列行为核对
-/
def check_e416b85a7b66_24 : Rule := ⟨"建立湿地保护小区，", "由县级人民政府林业主管部门会同有关部门、乡镇人民政府、街道办事处编制建设方案，征求当地居民和利益相关方的意见，组织评估论证", .none, "报县级人民政府批准后公布"⟩
theorem rule_e416b85a7b66_24 (e : Evidence) :
    review check_e416b85a7b66_24 e = .met ↔ fulfilled check_e416b85a7b66_24 e :=
  met_iff check_e416b85a7b66_24 e
example : tests check_e416b85a7b66_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第六十条（节选）　实行政府指导价的，价格主管部门应当会同物业主管部门，根据住宅物业种类、服务内容、服务等级和服务成本等，制定相应的基准价和浮动幅度，并向社会公布。
并列公开核对
-/
def check_4a45af942e52_60 : Rule := ⟨"实行政府指导价的，价格主管部门", "会同物业主管部门，根据住宅物业种类、服务内容、服务等级和服务成本等，制定相应的基准价和浮动幅度", .audience "向社会", "公布"⟩
theorem rule_4a45af942e52_60 (e : Evidence) :
    review check_4a45af942e52_60 e = .met ↔ fulfilled check_4a45af942e52_60 e :=
  met_iff check_4a45af942e52_60 e
example : tests check_4a45af942e52_60 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第二十五条（节选）　卫生健康部门和残疾人联合会应当安排医疗康复机构通过上门服务、远程医疗、家庭医生签约、远程康复指导等方式提供服务，并加强指导监督。
并列行为核对
-/
def check_8055cd1bac91_25 : Rule := ⟨"卫生健康部门和残疾人联合会", "安排医疗康复机构通过上门服务、远程医疗、家庭医生签约、远程康复指导等方式提供服务", .none, "加强指导监督"⟩
theorem rule_8055cd1bac91_25 (e : Evidence) :
    review check_8055cd1bac91_25 e = .met ↔ fulfilled check_8055cd1bac91_25 e :=
  met_iff check_8055cd1bac91_25 e
example : tests check_8055cd1bac91_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第三十四条（节选）　从事特殊教育的教师应当符合国家规定的条件，并依法取得相应的教师资格。
并列依据核对
-/
def check_8055cd1bac91_34 : Rule := ⟨"从事特殊教育的教师", "符合国家规定的条件", .legalBasis "依法", "取得相应的教师资格"⟩
theorem rule_8055cd1bac91_34 (e : Evidence) :
    review check_8055cd1bac91_34 e = .met ↔ fulfilled check_8055cd1bac91_34 e :=
  met_iff check_8055cd1bac91_34 e
example : tests check_8055cd1bac91_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第四十八条（节选）　对符合条件的特殊需要学生，学校应当按照规定减免学费、杂费、住宿费、书本费等费用，并按照国家资助政策优先给予补助。
并列行为核对
-/
def check_8055cd1bac91_48 : Rule := ⟨"对符合条件的特殊需要学生，学校", "按照规定减免学费、杂费、住宿费、书本费等费用", .none, "按照国家资助政策优先给予补助"⟩
theorem rule_8055cd1bac91_48 (e : Evidence) :
    review check_8055cd1bac91_48 e = .met ↔ fulfilled check_8055cd1bac91_48 e :=
  met_iff check_8055cd1bac91_48 e
example : tests check_8055cd1bac91_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第三十七条（节选）　设区的市、县（市、区）人民政府应当按照产生者付费原则，依据国家和省有关规定建立生活垃圾处理收费制度，制定生活垃圾处理收费标准，并向社会公布。
并列公开核对
-/
def check_199caf521fb5_37 : Rule := ⟨"设区的市、县（市、区）人民政府", "按照产生者付费原则，依据国家和省有关规定建立生活垃圾处理收费制度，制定生活垃圾处理收费标准", .audience "向社会", "公布"⟩
theorem rule_199caf521fb5_37 (e : Evidence) :
    review check_199caf521fb5_37 e = .met ↔ fulfilled check_199caf521fb5_37 e :=
  met_iff check_199caf521fb5_37 e
example : tests check_199caf521fb5_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第三十六条（节选）　发生管道事故的，事故发生地县级以上人民政府应当按照规定启动管道事故应急预案，并采取必要的应急处置措施，
并列行为核对
-/
def check_f8adb0b432aa_36 : Rule := ⟨"发生管道事故的，事故发生地县级以上人民政府", "按照规定启动管道事故应急预案", .none, "采取必要的应急处置措施"⟩
theorem rule_f8adb0b432aa_36 (e : Evidence) :
    review check_f8adb0b432aa_36 e = .met ↔ fulfilled check_f8adb0b432aa_36 e :=
  met_iff check_f8adb0b432aa_36 e
example : tests check_f8adb0b432aa_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第十五条（节选）　种质资源保护区、保护地所在地人民政府农业农村、林业主管部门应当建设保护设施，设立保护标志，并定期进行巡查、管护。
并列时效核对
-/
def check_d9e5e12fe0d8_15 : Rule := ⟨"种质资源保护区、保护地所在地人民政府农业农村、林业主管部门", "建设保护设施，设立保护标志", .timing "定期", "进行巡查、管护"⟩
theorem rule_d9e5e12fe0d8_15 (e : Evidence) :
    review check_d9e5e12fe0d8_15 e = .met ↔ fulfilled check_d9e5e12fe0d8_15 e :=
  met_iff check_d9e5e12fe0d8_15 e
example : tests check_d9e5e12fe0d8_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第三十八条（节选）　从事粮食收购、储存、加工、销售的经营者以及饲料、工业用粮企业，应当严格遵守有关法律、法规的规定，执行有关标准和技术规范，并按照规定建立粮食经营台账，
并列行为核对
-/
def check_3d89f5a2f877_38 : Rule := ⟨"从事粮食收购、储存、加工、销售的经营者以及饲料、工业用粮企业，", "严格遵守有关法律、法规的规定，执行有关标准和技术规范", .none, "按照规定建立粮食经营台账"⟩
theorem rule_3d89f5a2f877_38 (e : Evidence) :
    review check_3d89f5a2f877_38 e = .met ↔ fulfilled check_3d89f5a2f877_38 e :=
  met_iff check_3d89f5a2f877_38 e
example : tests check_3d89f5a2f877_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第二十二条（节选）　开展公开募捐活动前，红十字会应当依法制定募捐方案，并报同级人民政府民政部门备案。
并列行为核对
-/
def check_4a2b9f1a077d_22 : Rule := ⟨"开展公开募捐活动前，红十字会", "依法制定募捐方案", .none, "报同级人民政府民政部门备案"⟩
theorem rule_4a2b9f1a077d_22 (e : Evidence) :
    review check_4a2b9f1a077d_22 e = .met ↔ fulfilled check_4a2b9f1a077d_22 e :=
  met_iff check_4a2b9f1a077d_22 e
example : tests check_4a2b9f1a077d_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第四十条（节选）　县级以上人民政府民政部门应当加强对养老机构的监督检查和综合评价，并向社会公布结果；
并列公开核对
-/
def check_e3e16226b9ab_40 : Rule := ⟨"县级以上人民政府民政部门", "加强对养老机构的监督检查和综合评价", .audience "向社会", "公布结果"⟩
theorem rule_e3e16226b9ab_40 (e : Evidence) :
    review check_e3e16226b9ab_40 e = .met ↔ fulfilled check_e3e16226b9ab_40 e :=
  met_iff check_e3e16226b9ab_40 e
example : tests check_e3e16226b9ab_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第四十七条（节选）　生均拨款水平应当结合实际逐步提高，并探索建立基于专业大类的职业教育差异化生均拨款制度。
并列行为核对
-/
def check_e10d17b81038_47 : Rule := ⟨"生均拨款水平", "结合实际逐步提高", .none, "探索建立基于专业大类的职业教育差异化生均拨款制度"⟩
theorem rule_e10d17b81038_47 (e : Evidence) :
    review check_e10d17b81038_47 e = .met ↔ fulfilled check_e10d17b81038_47 e :=
  met_iff check_e10d17b81038_47 e
example : tests check_e10d17b81038_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第十一条（节选）　易发生急性职业危害事故的作业场所，应当设置警示标志，配备有效的应急防范设备和救护用品，并设立应急救援组织。
并列行为核对
-/
def check_35c975c35eb8_11 : Rule := ⟨"易发生急性职业危害事故的作业场所，", "设置警示标志，配备有效的应急防范设备和救护用品", .none, "设立应急救援组织"⟩
theorem rule_35c975c35eb8_11 (e : Evidence) :
    review check_35c975c35eb8_11 e = .met ↔ fulfilled check_35c975c35eb8_11 e :=
  met_iff check_35c975c35eb8_11 e
example : tests check_35c975c35eb8_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第二十六条（节选）　受水地区设区的市人民政府应当按照供用水协议，在水量调度年度开始前缴纳基本水费，并按照年度实际供水量及时缴纳计量水费。
并列行为核对
-/
def check_9575b7730ced_26 : Rule := ⟨"受水地区设区的市人民政府", "按照供用水协议，在水量调度年度开始前缴纳基本水费", .none, "按照年度实际供水量及时缴纳计量水费"⟩
theorem rule_9575b7730ced_26 (e : Evidence) :
    review check_9575b7730ced_26 e = .met ↔ fulfilled check_9575b7730ced_26 e :=
  met_iff check_9575b7730ced_26 e
example : tests check_9575b7730ced_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第二十条（节选）　复制单位接受出版单位的委托，复制报纸、期刊、图书、音像制品、电子出版物、计算机软件等出版物，应当按照国家有关规定与出版单位订立复制合同，并严格按照合同约定的数量复制，
并列行为核对
-/
def check_db26ec271489_20 : Rule := ⟨"复制单位接受出版单位的委托，复制报纸、期刊、图书、音像制品、电子出版物、计算机软件等出版物，", "按照国家有关规定与出版单位订立复制合同", .none, "严格按照合同约定的数量复制"⟩
theorem rule_db26ec271489_20 (e : Evidence) :
    review check_db26ec271489_20 e = .met ↔ fulfilled check_db26ec271489_20 e :=
  met_iff check_db26ec271489_20 e
example : tests check_db26ec271489_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第二十八条（节选）　当事人申请调解著作权纠纷，应当提交书面申请书，并按照被申请人人数提交副本。
并列行为核对
-/
def check_db26ec271489_28 : Rule := ⟨"当事人申请调解著作权纠纷，", "提交书面申请书", .none, "按照被申请人人数提交副本"⟩
theorem rule_db26ec271489_28 (e : Evidence) :
    review check_db26ec271489_28 e = .met ↔ fulfilled check_db26ec271489_28 e :=
  met_iff check_db26ec271489_28 e
example : tests check_db26ec271489_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第十一条（节选）　听证主持人应当具备相应的法律知识和专业知识，并按照规定参加统一培训，
并列行为核对
-/
def check_127d0f78f220_11 : Rule := ⟨"听证主持人", "具备相应的法律知识和专业知识", .none, "按照规定参加统一培训"⟩
theorem rule_127d0f78f220_11 (e : Evidence) :
    review check_127d0f78f220_11 e = .met ↔ fulfilled check_127d0f78f220_11 e :=
  met_iff check_127d0f78f220_11 e
example : tests check_127d0f78f220_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第二十五条（节选）　商品交易市场主办者，应当在显著位置设置便于公众校验的计量器具，并保证计量器具的准确。
并列行为核对
-/
def check_aa7b921a7565_25 : Rule := ⟨"商品交易市场主办者，", "在显著位置设置便于公众校验的计量器具", .none, "保证计量器具的准确"⟩
theorem rule_aa7b921a7565_25 (e : Evidence) :
    review check_aa7b921a7565_25 e = .met ↔ fulfilled check_aa7b921a7565_25 e :=
  met_iff check_aa7b921a7565_25 e
example : tests check_aa7b921a7565_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第十九条（节选）　运输工具和人员进出保税港区，应当经由驻区的海关指定的专用通道，并接受驻区的海关检查。
并列行为核对
-/
def check_39e54b726faf_19 : Rule := ⟨"运输工具和人员进出保税港区，", "经由驻区的海关指定的专用通道", .none, "接受驻区的海关检查"⟩
theorem rule_39e54b726faf_19 (e : Evidence) :
    review check_39e54b726faf_19 e = .met ↔ fulfilled check_39e54b726faf_19 e :=
  met_iff check_39e54b726faf_19 e
example : tests check_39e54b726faf_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第十五条（节选）　风景名胜区详细规划应当根据核心景区和其他景区的不同要求编制，确定基础设施、旅游设施、文化设施等建设项目的选址、布局与规模等控制要求，并明确建设用地范围和规划设计条件。
并列行为核对
-/
def check_9e65b85b63f3_15 : Rule := ⟨"风景名胜区详细规划", "根据核心景区和其他景区的不同要求编制，确定基础设施、旅游设施、文化设施等建设项目的选址、布局与规模等控制要求", .none, "明确建设用地范围和规划设计条件"⟩
theorem rule_9e65b85b63f3_15 (e : Evidence) :
    review check_9e65b85b63f3_15 e = .met ↔ fulfilled check_9e65b85b63f3_15 e :=
  met_iff check_9e65b85b63f3_15 e
example : tests check_9e65b85b63f3_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第四条（节选）　食品生产经营者承担食品安全主体责任，应当依照法律、法规和食品安全标准从事生产经营活动，并对其生产经营食品的安全负责。
并列行为核对
-/
def check_715ec9a2c2e1_4 : Rule := ⟨"食品生产经营者承担食品安全主体责任，", "依照法律、法规和食品安全标准从事生产经营活动", .none, "对其生产经营食品的安全负责"⟩
theorem rule_715ec9a2c2e1_4 (e : Evidence) :
    review check_715ec9a2c2e1_4 e = .met ↔ fulfilled check_715ec9a2c2e1_4 e :=
  met_iff check_715ec9a2c2e1_4 e
example : tests check_715ec9a2c2e1_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第十六条（节选）　食品生产经营企业、集中用餐单位食堂以及其他食品生产经营者应当依照法律、行政法规规定的食品安全追溯体系的要求，如实记录并保存进货查验、食品销售等信息，
并列行为核对
-/
def check_715ec9a2c2e1_16 : Rule := ⟨"食品生产经营企业、集中用餐单位食堂以及其他食品生产经营者", "依照法律、行政法规规定的食品安全追溯体系的要求，如实记录", .none, "保存进货查验、食品销售等信息"⟩
theorem rule_715ec9a2c2e1_16 (e : Evidence) :
    review check_715ec9a2c2e1_16 e = .met ↔ fulfilled check_715ec9a2c2e1_16 e :=
  met_iff check_715ec9a2c2e1_16 e
example : tests check_715ec9a2c2e1_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第二十三条（节选）　食品、食品添加剂生产经营者委托生产食品、食品添加剂的，应当委托取得食品生产许可、食品添加剂生产许可的生产者生产，并对其生产行为进行监督，
并列行为核对
-/
def check_715ec9a2c2e1_23 : Rule := ⟨"食品、食品添加剂生产经营者委托生产食品、食品添加剂的，", "委托取得食品生产许可、食品添加剂生产许可的生产者生产", .none, "对其生产行为进行监督"⟩
theorem rule_715ec9a2c2e1_23 (e : Evidence) :
    review check_715ec9a2c2e1_23 e = .met ↔ fulfilled check_715ec9a2c2e1_23 e :=
  met_iff check_715ec9a2c2e1_23 e
example : tests check_715ec9a2c2e1_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第四十条（节选）　网络食品交易第三方平台提供者应当配合食品安全监督管理等部门开展食品安全监督检查、食品安全案件调查处理、食品安全事故处置等工作，并按照要求提供网络食品交易相关数据和信息。
并列行为核对
-/
def check_715ec9a2c2e1_40 : Rule := ⟨"网络食品交易第三方平台提供者", "配合食品安全监督管理等部门开展食品安全监督检查、食品安全案件调查处理、食品安全事故处置等工作", .none, "按照要求提供网络食品交易相关数据和信息"⟩
theorem rule_715ec9a2c2e1_40 (e : Evidence) :
    review check_715ec9a2c2e1_40 e = .met ↔ fulfilled check_715ec9a2c2e1_40 e :=
  met_iff check_715ec9a2c2e1_40 e
example : tests check_715ec9a2c2e1_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第二十条（节选）　高速公路养护、维修施工时，应当按照国务院交通主管部门有关规定，实行作业交通控制，并按规定设置明显标志，
并列行为核对
-/
def check_f7c97ebb36e0_20 : Rule := ⟨"高速公路养护、维修施工时，", "按照国务院交通主管部门有关规定，实行作业交通控制", .none, "按规定设置明显标志"⟩
theorem rule_f7c97ebb36e0_20 (e : Evidence) :
    review check_f7c97ebb36e0_20 e = .met ↔ fulfilled check_f7c97ebb36e0_20 e :=
  met_iff check_f7c97ebb36e0_20 e
example : tests check_f7c97ebb36e0_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第二十一条（节选）　通信主管部门应当为防汛抢险提供通信保障，并制定非常情况下的通信保障预案。
并列行为核对
-/
def check_cf0311615987_21 : Rule := ⟨"通信主管部门", "为防汛抢险提供通信保障", .none, "制定非常情况下的通信保障预案"⟩
theorem rule_cf0311615987_21 (e : Evidence) :
    review check_cf0311615987_21 e = .met ↔ fulfilled check_cf0311615987_21 e :=
  met_iff check_cf0311615987_21 e
example : tests check_cf0311615987_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第二十五条（节选）　对齐长城进行修缮，应当遵守不改变原状的原则，并依法办理审批手续，
并列依据核对
-/
def check_9b110b0239be_25 : Rule := ⟨"对齐长城进行修缮，", "遵守不改变原状的原则", .legalBasis "依法", "办理审批手续"⟩
theorem rule_9b110b0239be_25 (e : Evidence) :
    review check_9b110b0239be_25 e = .met ↔ fulfilled check_9b110b0239be_25 e :=
  met_iff check_9b110b0239be_25 e
example : tests check_9b110b0239be_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
