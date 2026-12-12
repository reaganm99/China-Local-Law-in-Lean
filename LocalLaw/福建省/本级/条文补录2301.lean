import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第五十一条（节选）　实验区应当加强对重点生态功能区和生态环境敏感区域、生态脆弱区域等特殊区域的有效保护，划定生态保护红线，并向社会公布。
并列公开核对
-/
def check_f566009be44a_51 : Rule := ⟨"实验区", "加强对重点生态功能区和生态环境敏感区域、生态脆弱区域等特殊区域的有效保护，划定生态保护红线", .audience "向社会", "公布"⟩
theorem rule_f566009be44a_51 (e : Evidence) :
    review check_f566009be44a_51 e = .met ↔ fulfilled check_f566009be44a_51 e :=
  met_iff check_f566009be44a_51 e
example : tests check_f566009be44a_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第五十三条（节选）　实验区应当构建完善的沿海防护林体系，并对沿海基干林带实行永久性保护，
并列行为核对
-/
def check_f566009be44a_53 : Rule := ⟨"实验区", "构建完善的沿海防护林体系", .none, "对沿海基干林带实行永久性保护"⟩
theorem rule_f566009be44a_53 (e : Evidence) :
    review check_f566009be44a_53 e = .met ↔ fulfilled check_f566009be44a_53 e :=
  met_iff check_f566009be44a_53 e
example : tests check_f566009be44a_53 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第十八条（节选）　乡（镇）敬老院应当保证特困人员的养老服务，并逐步向周边开放，
并列行为核对
-/
def check_d74f3835b931_18 : Rule := ⟨"乡（镇）敬老院", "保证特困人员的养老服务", .none, "逐步向周边开放"⟩
theorem rule_d74f3835b931_18 (e : Evidence) :
    review check_d74f3835b931_18 e = .met ↔ fulfilled check_d74f3835b931_18 e :=
  met_iff check_d74f3835b931_18 e
example : tests check_d74f3835b931_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当推进长期护理保险制度实施并逐步扩大覆盖面，
并列行为核对
-/
def check_d74f3835b931_27 : Rule := ⟨"市、县（市、区）人民政府", "推进长期护理保险制度实施", .none, "逐步扩大覆盖面"⟩
theorem rule_d74f3835b931_27 (e : Evidence) :
    review check_d74f3835b931_27 e = .met ↔ fulfilled check_d74f3835b931_27 e :=
  met_iff check_d74f3835b931_27 e
example : tests check_d74f3835b931_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第六十四条（节选）　省、设区的市人民政府有关部门推进乡村振兴工作情况应当纳入年度绩效考核，并强化年度督察。
并列行为核对
-/
def check_08a28d5b3716_64 : Rule := ⟨"省、设区的市人民政府有关部门推进乡村振兴工作情况", "纳入年度绩效考核", .none, "强化年度督察"⟩
theorem rule_08a28d5b3716_64 (e : Evidence) :
    review check_08a28d5b3716_64 e = .met ↔ fulfilled check_08a28d5b3716_64 e :=
  met_iff check_08a28d5b3716_64 e
example : tests check_08a28d5b3716_64 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第五条（节选）　其他从事交通建设工程咨询、招标代理、安全评估等业务的单位，应当依照有关法律、法规规定和合同约定提供服务，并对服务质量负责。
并列行为核对
-/
def check_88fe87251209_5 : Rule := ⟨"其他从事交通建设工程咨询、招标代理、安全评估等业务的单位，", "依照有关法律、法规规定和合同约定提供服务", .none, "对服务质量负责"⟩
theorem rule_88fe87251209_5 (e : Evidence) :
    review check_88fe87251209_5 e = .met ↔ fulfilled check_88fe87251209_5 e :=
  met_iff check_88fe87251209_5 e
example : tests check_88fe87251209_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第十五条（节选）　利用高射炮和火箭发射装置实施人工影响天气作业，应当根据国家标准绘制作业安全射界图，并在安全射界范围内实施作业。
并列行为核对
-/
def check_a6343aa00a7a_15 : Rule := ⟨"利用高射炮和火箭发射装置实施人工影响天气作业，", "根据国家标准绘制作业安全射界图", .none, "在安全射界范围内实施作业"⟩
theorem rule_a6343aa00a7a_15 (e : Evidence) :
    review check_a6343aa00a7a_15 e = .met ↔ fulfilled check_a6343aa00a7a_15 e :=
  met_iff check_a6343aa00a7a_15 e
example : tests check_a6343aa00a7a_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第十九条（节选）　省人大常委会代表工作机构、省人民政府办公厅应当分别将确定的代表建议、批评和意见的具体承办单位及时告知代表，并抄送省人大有关专门委员会、常委会工作机构。
并列行为核对
-/
def check_99fcf72dac5d_19 : Rule := ⟨"省人大常委会代表工作机构、省人民政府办公厅", "分别将确定的代表建议、批评和意见的具体承办单位及时告知代表", .none, "抄送省人大有关专门委员会、常委会工作机构"⟩
theorem rule_99fcf72dac5d_19 (e : Evidence) :
    review check_99fcf72dac5d_19 e = .met ↔ fulfilled check_99fcf72dac5d_19 e :=
  met_iff check_99fcf72dac5d_19 e
example : tests check_99fcf72dac5d_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第二十九条（节选）　承办单位应当在一个月内重新办理完毕并答复代表，
并列行为核对
-/
def check_99fcf72dac5d_29 : Rule := ⟨"承办单位", "在一个月内重新办理完毕", .none, "答复代表"⟩
theorem rule_99fcf72dac5d_29 (e : Evidence) :
    review check_99fcf72dac5d_29 e = .met ↔ fulfilled check_99fcf72dac5d_29 e :=
  met_iff check_99fcf72dac5d_29 e
example : tests check_99fcf72dac5d_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第五十四条（节选）　提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_a8dc95d80edd_54 : Rule := ⟨"提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_a8dc95d80edd_54 (e : Evidence) :
    review check_a8dc95d80edd_54 e = .met ↔ fulfilled check_a8dc95d80edd_54 e :=
  met_iff check_a8dc95d80edd_54 e
example : tests check_a8dc95d80edd_54 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第十一条（节选）　提请省人大常委会任免国家机关工作人员，提名人应当书面向省人大常委会提出任免案，并报送材料。
并列行为核对
-/
def check_810702b3ed5d_11 : Rule := ⟨"提请省人大常委会任免国家机关工作人员，提名人", "书面向省人大常委会提出任免案", .none, "报送材料"⟩
theorem rule_810702b3ed5d_11 (e : Evidence) :
    review check_810702b3ed5d_11 e = .met ↔ fulfilled check_810702b3ed5d_11 e :=
  met_iff check_810702b3ed5d_11 e
example : tests check_810702b3ed5d_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第二十八条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明，并提供有关资料。
并列行为核对
-/
def check_5c39907991c8_28 : Rule := ⟨"列入会议议程的议案，提案人", "向会议提出关于议案的说明", .none, "提供有关资料"⟩
theorem rule_5c39907991c8_28 (e : Evidence) :
    review check_5c39907991c8_28 e = .met ↔ fulfilled check_5c39907991c8_28 e :=
  met_iff check_5c39907991c8_28 e
example : tests check_5c39907991c8_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第十五条（节选）　实施行政事业性收费应当告知收费依据，并出具法定部门统一制发的单据；
并列行为核对
-/
def check_88be323fca16_15 : Rule := ⟨"实施行政事业性收费", "告知收费依据", .none, "出具法定部门统一制发的单据"⟩
theorem rule_88be323fca16_15 (e : Evidence) :
    review check_88be323fca16_15 e = .met ↔ fulfilled check_88be323fca16_15 e :=
  met_iff check_88be323fca16_15 e
example : tests check_88be323fca16_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第十五条（节选）　集体协商双方应当充分听取和收集企业和职工的意见，并向对方如实提供协商所需的情况和资料。
并列行为核对
-/
def check_4f4d54f4ee91_15 : Rule := ⟨"集体协商双方", "充分听取和收集企业和职工的意见", .none, "向对方如实提供协商所需的情况和资料"⟩
theorem rule_4f4d54f4ee91_15 (e : Evidence) :
    review check_4f4d54f4ee91_15 e = .met ↔ fulfilled check_4f4d54f4ee91_15 e :=
  met_iff check_4f4d54f4ee91_15 e
example : tests check_4f4d54f4ee91_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第十条（节选）　设区的市、县（市、区）人民政府传统风貌建筑主管部门应当会同文化和旅游主管部门，开展传统风貌建筑普查，建立普查档案和相关数据库，并向社会公开。
并列公开核对
-/
def check_541ff0189d65_10 : Rule := ⟨"设区的市、县（市、区）人民政府传统风貌建筑主管部门", "会同文化和旅游主管部门，开展传统风貌建筑普查，建立普查档案和相关数据库", .audience "向社会", "公开"⟩
theorem rule_541ff0189d65_10 (e : Evidence) :
    review check_541ff0189d65_10 e = .met ↔ fulfilled check_541ff0189d65_10 e :=
  met_iff check_541ff0189d65_10 e
example : tests check_541ff0189d65_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第三十二条（节选）　设区的市、县（市、区）人民政府住房和城乡建设主管部门应当会同消防救援机构和其他有关部门，制定与保护传统风貌建筑相匹配的防火安全保障方案，并告知保护责任人。
并列行为核对
-/
def check_541ff0189d65_32 : Rule := ⟨"设区的市、县（市、区）人民政府住房和城乡建设主管部门", "会同消防救援机构和其他有关部门，制定与保护传统风貌建筑相匹配的防火安全保障方案", .none, "告知保护责任人"⟩
theorem rule_541ff0189d65_32 (e : Evidence) :
    review check_541ff0189d65_32 e = .met ↔ fulfilled check_541ff0189d65_32 e :=
  met_iff check_541ff0189d65_32 e
example : tests check_541ff0189d65_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第三十四条（节选）　设区的市、县（市、区）人民政府传统风貌建筑主管部门应当明确传统风貌建筑的保护要求，并将相关数据报送同级自然资源主管部门纳入国土空间基础信息平台，
并列行为核对
-/
def check_541ff0189d65_34 : Rule := ⟨"设区的市、县（市、区）人民政府传统风貌建筑主管部门", "明确传统风貌建筑的保护要求", .none, "将相关数据报送同级自然资源主管部门纳入国土空间基础信息平台"⟩
theorem rule_541ff0189d65_34 (e : Evidence) :
    review check_541ff0189d65_34 e = .met ↔ fulfilled check_541ff0189d65_34 e :=
  met_iff check_541ff0189d65_34 e
example : tests check_541ff0189d65_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第三十九条（节选）　被调查单位应当按照建议落实改正措施，并按照省人民政府市场监督管理部门的要求，
并列行为核对
-/
def check_189e56389d61_39 : Rule := ⟨"被调查单位", "按照建议落实改正措施", .none, "按照省人民政府市场监督管理部门的要求"⟩
theorem rule_189e56389d61_39 (e : Evidence) :
    review check_189e56389d61_39 e = .met ↔ fulfilled check_189e56389d61_39 e :=
  met_iff check_189e56389d61_39 e
example : tests check_189e56389d61_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第十七条（节选）　在公路两侧建筑控制区内设置广告牌，必须征得县级以上人民政府交通主管部门同意，并向有关部门办理法定手续。
并列行为核对
-/
def check_aafcd7199ffd_17 : Rule := ⟨"在公路两侧建筑控制区内设置广告牌，", "征得县级以上人民政府交通主管部门同意", .none, "向有关部门办理法定手续"⟩
theorem rule_aafcd7199ffd_17 (e : Evidence) :
    review check_aafcd7199ffd_17 e = .met ↔ fulfilled check_aafcd7199ffd_17 e :=
  met_iff check_aafcd7199ffd_17 e
example : tests check_aafcd7199ffd_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第二十六条（节选）　补偿的款物应当用于相关的公益事业，并告知捐赠人。
并列行为核对
-/
def check_6549541c9c36_26 : Rule := ⟨"补偿的款物", "用于相关的公益事业", .none, "告知捐赠人"⟩
theorem rule_6549541c9c36_26 (e : Evidence) :
    review check_6549541c9c36_26 e = .met ↔ fulfilled check_6549541c9c36_26 e :=
  met_iff check_6549541c9c36_26 e
example : tests check_6549541c9c36_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第四十条（节选）　城市、县人民政府应当对公布的历史建筑设置保护标志，建立历史建筑档案，并报省人民政府住房和城乡建设主管部门与文化（文物）主管部门备案。
并列行为核对
-/
def check_87beb5c038b7_40 : Rule := ⟨"城市、县人民政府", "对公布的历史建筑设置保护标志，建立历史建筑档案", .none, "报省人民政府住房和城乡建设主管部门与文化（文物）主管部门备案"⟩
theorem rule_87beb5c038b7_40 (e : Evidence) :
    review check_87beb5c038b7_40 e = .met ↔ fulfilled check_87beb5c038b7_40 e :=
  met_iff check_87beb5c038b7_40 e
example : tests check_87beb5c038b7_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第四十八条（节选）　城市、县人民政府应当对本行政区域内历史文化名城、街区、名镇、名村，传统村落和历史建筑的保护情况进行动态监测，定期向省人民政府住房和城乡建设主管部门与文化（文物）主管部门提交监测报告，并将监测结果向社会公布。
并列行为核对
-/
def check_87beb5c038b7_48 : Rule := ⟨"城市、县人民政府", "对本行政区域内历史文化名城、街区、名镇、名村，传统村落和历史建筑的保护情况进行动态监测，定期向省人民政府住房和城乡建设主管部门与文化（文物）主管部门提交监测报告", .none, "将监测结果向社会公布"⟩
theorem rule_87beb5c038b7_48 (e : Evidence) :
    review check_87beb5c038b7_48 e = .met ↔ fulfilled check_87beb5c038b7_48 e :=
  met_iff check_87beb5c038b7_48 e
example : tests check_87beb5c038b7_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第二十三条（节选）　邮政管理部门审查快递业务经营许可的申请，应当考虑国家安全因素，并征求国家安全机关意见。
并列行为核对
-/
def check_d97fede34703_23 : Rule := ⟨"邮政管理部门审查快递业务经营许可的申请，", "考虑国家安全因素", .none, "征求国家安全机关意见"⟩
theorem rule_d97fede34703_23 (e : Evidence) :
    review check_d97fede34703_23 e = .met ↔ fulfilled check_d97fede34703_23 e :=
  met_iff check_d97fede34703_23 e
example : tests check_d97fede34703_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第十六条（节选）　国防教育应当积极运用音像制品、电子读物、互联网、移动通信等形式，并充分发挥国防教育基地等场所的实地教学作用。
并列行为核对
-/
def check_05f9d2d1a38a_16 : Rule := ⟨"国防教育", "积极运用音像制品、电子读物、互联网、移动通信等形式", .none, "充分发挥国防教育基地等场所的实地教学作用"⟩
theorem rule_05f9d2d1a38a_16 (e : Evidence) :
    review check_05f9d2d1a38a_16 e = .met ↔ fulfilled check_05f9d2d1a38a_16 e :=
  met_iff check_05f9d2d1a38a_16 e
example : tests check_05f9d2d1a38a_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第十八条（节选）　设区的市人民政府应当将省人民政府确定的耕地和永久基本农田保护任务分解下达，县（市、区）人民政府负责将任务落实到具体地块并对成果真实性负责。
并列行为核对
-/
def check_a6764ba02342_18 : Rule := ⟨"设区的市人民政府", "将省人民政府确定的耕地和永久基本农田保护任务分解下达，县（市、区）人民政府负责将任务落实到具体地块", .none, "对成果真实性负责"⟩
theorem rule_a6764ba02342_18 (e : Evidence) :
    review check_a6764ba02342_18 e = .met ↔ fulfilled check_a6764ba02342_18 e :=
  met_iff check_a6764ba02342_18 e
example : tests check_a6764ba02342_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第三十五条（节选）　从事土壤污染状况调查和风险评估、风险管控、修复、风险管控效果评估、修复效果评估、后期管理和土壤环境监测等活动的专业机构和人员，应当具备国家和本省规定的专业能力，遵守有关法律、法规、标准和技术规范，并对作出的相关结果、结论负责。
并列行为核对
-/
def check_6460a94dc013_35 : Rule := ⟨"从事土壤污染状况调查和风险评估、风险管控、修复、风险管控效果评估、修复效果评估、后期管理和土壤环境监测等活动的专业机构和人员，", "具备国家和本省规定的专业能力，遵守有关法律、法规、标准和技术规范", .none, "对作出的相关结果、结论负责"⟩
theorem rule_6460a94dc013_35 (e : Evidence) :
    review check_6460a94dc013_35 e = .met ↔ fulfilled check_6460a94dc013_35 e :=
  met_iff check_6460a94dc013_35 e
example : tests check_6460a94dc013_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第五十一条（节选）　媒体报道学校安全事故，应当真实、客观、公正，并依法保护个人信息。
并列依据核对
-/
def check_b5496b09eb24_51 : Rule := ⟨"媒体报道学校安全事故，", "真实、客观、公正", .legalBasis "依法", "保护个人信息"⟩
theorem rule_b5496b09eb24_51 (e : Evidence) :
    review check_b5496b09eb24_51 e = .met ↔ fulfilled check_b5496b09eb24_51 e :=
  met_iff check_b5496b09eb24_51 e
example : tests check_b5496b09eb24_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第二十六条（节选）　代表视察过程中约见国家机关负责人时提出建议、意见的，被约见人所在单位应当在三个月内将研究处理情况书面答复代表，并报送本级人民代表大会常务委员会代表工作机构，
并列行为核对
-/
def check_79188b42c64e_26 : Rule := ⟨"代表视察过程中约见国家机关负责人时提出建议、意见的，被约见人所在单位", "在三个月内将研究处理情况书面答复代表", .none, "报送本级人民代表大会常务委员会代表工作机构"⟩
theorem rule_79188b42c64e_26 (e : Evidence) :
    review check_79188b42c64e_26 e = .met ↔ fulfilled check_79188b42c64e_26 e :=
  met_iff check_79188b42c64e_26 e
example : tests check_79188b42c64e_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第四十七条（节选）　规划编制单位、设计单位应当依据国家和本省有关技术标准和规范，计算用地面积、建筑面积、建筑高度、容积率、建筑密度、绿地率、停车泊位等规划技术经济指标，并对指标的真实性、准确性负责。
并列行为核对
-/
def check_8bb9819fece5_47 : Rule := ⟨"规划编制单位、设计单位", "依据国家和本省有关技术标准和规范，计算用地面积、建筑面积、建筑高度、容积率、建筑密度、绿地率、停车泊位等规划技术经济指标", .none, "对指标的真实性、准确性负责"⟩
theorem rule_8bb9819fece5_47 (e : Evidence) :
    review check_8bb9819fece5_47 e = .met ↔ fulfilled check_8bb9819fece5_47 e :=
  met_iff check_8bb9819fece5_47 e
example : tests check_8bb9819fece5_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第三十八条（节选）　工会应当依法督促用人单位执行国家规定的婚假、产假、照顾假、育儿假等制度并落实休假期间的相关待遇，
并列行为核对
-/
def check_e6a3cf3b0c02_38 : Rule := ⟨"工会", "依法督促用人单位执行国家规定的婚假、产假、照顾假、育儿假等制度", .none, "落实休假期间的相关待遇"⟩
theorem rule_e6a3cf3b0c02_38 (e : Evidence) :
    review check_e6a3cf3b0c02_38 e = .met ↔ fulfilled check_e6a3cf3b0c02_38 e :=
  met_iff check_e6a3cf3b0c02_38 e
example : tests check_e6a3cf3b0c02_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第四十四条（节选）　由财政拨款的机关、事业单位的工会经费，应当列入本级政府年度预算，并在下达预算指标中单列。
并列行为核对
-/
def check_e6a3cf3b0c02_44 : Rule := ⟨"由财政拨款的机关、事业单位的工会经费，", "列入本级政府年度预算", .none, "在下达预算指标中单列"⟩
theorem rule_e6a3cf3b0c02_44 (e : Evidence) :
    review check_e6a3cf3b0c02_44 e = .met ↔ fulfilled check_e6a3cf3b0c02_44 e :=
  met_iff check_e6a3cf3b0c02_44 e
example : tests check_e6a3cf3b0c02_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第四十条（节选）　新建、改建、扩建的建设项目应当按照规定进行无障碍设计和建设，并设立无障碍标志。
并列行为核对
-/
def check_1b7ae0a399a8_40 : Rule := ⟨"新建、改建、扩建的建设项目", "按照规定进行无障碍设计和建设", .none, "设立无障碍标志"⟩
theorem rule_1b7ae0a399a8_40 (e : Evidence) :
    review check_1b7ae0a399a8_40 e = .met ↔ fulfilled check_1b7ae0a399a8_40 e :=
  met_iff check_1b7ae0a399a8_40 e
example : tests check_1b7ae0a399a8_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第四十四条（节选）　县级以上地方各级人民政府对消费者权益保护委员会依法履行职责应当予以指导、支持和帮助，并给予必要的经费保障。
并列行为核对
-/
def check_daa5c4dc28a9_44 : Rule := ⟨"县级以上地方各级人民政府对消费者权益保护委员会依法履行职责", "予以指导、支持和帮助", .none, "给予必要的经费保障"⟩
theorem rule_daa5c4dc28a9_44 (e : Evidence) :
    review check_daa5c4dc28a9_44 e = .met ↔ fulfilled check_daa5c4dc28a9_44 e :=
  met_iff check_daa5c4dc28a9_44 e
example : tests check_daa5c4dc28a9_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第十九条（节选）　对居住在偏僻山区、海岛，生产生活条件恶劣的少数民族居民，应当在自愿的基础上有计划地搬迁，并在资金和物资上给予重点扶持。
并列行为核对
-/
def check_1c6b2fd5b196_19 : Rule := ⟨"对居住在偏僻山区、海岛，生产生活条件恶劣的少数民族居民，", "在自愿的基础上有计划地搬迁", .none, "在资金和物资上给予重点扶持"⟩
theorem rule_1c6b2fd5b196_19 (e : Evidence) :
    review check_1c6b2fd5b196_19 e = .met ↔ fulfilled check_1c6b2fd5b196_19 e :=
  met_iff check_1c6b2fd5b196_19 e
example : tests check_1c6b2fd5b196_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第二十四条（节选）　建设工程竣工后，施工单位应当向建设单位提出竣工报告，提交完整的质量保证资料、工程技术经济资料，并向建设单位出具工程质量保修书。
并列行为核对
-/
def check_e9cdd2da3691_24 : Rule := ⟨"建设工程竣工后，施工单位", "向建设单位提出竣工报告，提交完整的质量保证资料、工程技术经济资料", .none, "向建设单位出具工程质量保修书"⟩
theorem rule_e9cdd2da3691_24 (e : Evidence) :
    review check_e9cdd2da3691_24 e = .met ↔ fulfilled check_e9cdd2da3691_24 e :=
  met_iff check_e9cdd2da3691_24 e
example : tests check_e9cdd2da3691_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第二十九条（节选）　建设工程质量检测单位出具的检测数据和检测结论必须真实、准确，并对检测数据和检测结论负责。
并列行为核对
-/
def check_e9cdd2da3691_29 : Rule := ⟨"建设工程质量检测单位出具的检测数据和检测结论", "真实、准确", .none, "对检测数据和检测结论负责"⟩
theorem rule_e9cdd2da3691_29 (e : Evidence) :
    review check_e9cdd2da3691_29 e = .met ↔ fulfilled check_e9cdd2da3691_29 e :=
  met_iff check_e9cdd2da3691_29 e
example : tests check_e9cdd2da3691_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第五十三条（节选）　县（市、区）人民政府应当健全完善农村自建房建设技术导则，组织编制农村自建房标准设计图集，免费供村民选用并提供技术咨询服务，
并列行为核对
-/
def check_acc8978a5a84_53 : Rule := ⟨"县（市、区）人民政府", "健全完善农村自建房建设技术导则，组织编制农村自建房标准设计图集，免费供村民选用", .none, "提供技术咨询服务"⟩
theorem rule_acc8978a5a84_53 (e : Evidence) :
    review check_acc8978a5a84_53 e = .met ↔ fulfilled check_acc8978a5a84_53 e :=
  met_iff check_acc8978a5a84_53 e
example : tests check_acc8978a5a84_53 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省扫除文盲工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d16e446f
原文节选
第十四条（节选）　乡（镇）人民政府或街道办事处及村民委员会、居民委员会根据扫除文盲对象的情况规定脱盲期限，对在规定期限内具备学习条件而不参加扫除文盲学习的适龄文盲、半文盲公民，应当进行批评教育，并采取切实有效的措施组织入学，
并列行为核对
-/
def check_7db38cd1d778_14 : Rule := ⟨"乡（镇）人民政府或街道办事处及村民委员会、居民委员会根据扫除文盲对象的情况规定脱盲期限，对在规定期限内具备学习条件而不参加扫除文盲学习的适龄文盲、半文盲公民，", "进行批评教育", .none, "采取切实有效的措施组织入学"⟩
theorem rule_7db38cd1d778_14 (e : Evidence) :
    review check_7db38cd1d778_14 e = .met ↔ fulfilled check_7db38cd1d778_14 e :=
  met_iff check_7db38cd1d778_14 e
example : tests check_7db38cd1d778_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第三十四条（节选）　以联合体形式投标的，联合体各方应当签订共同投标协议，连同投标文件一并提交招标人。
并列行为核对
-/
def check_e6718b0a6d5c_34 : Rule := ⟨"以联合体形式投标的，联合体各方", "签订共同投标协议，连同投标文件一", .none, "提交招标人"⟩
theorem rule_e6718b0a6d5c_34 (e : Evidence) :
    review check_e6718b0a6d5c_34 e = .met ↔ fulfilled check_e6718b0a6d5c_34 e :=
  met_iff check_e6718b0a6d5c_34 e
example : tests check_e6718b0a6d5c_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第十四条（节选）　使用国家无线电管理机构委托国务院有关部门指配频率的单位或其主管部门，应当作出使用频率的具体规划，并报省无线电管理机构备案。
并列行为核对
-/
def check_e46d7b36361b_14 : Rule := ⟨"使用国家无线电管理机构委托国务院有关部门指配频率的单位或其主管部门，", "作出使用频率的具体规划", .none, "报省无线电管理机构备案"⟩
theorem rule_e46d7b36361b_14 (e : Evidence) :
    review check_e46d7b36361b_14 e = .met ↔ fulfilled check_e46d7b36361b_14 e :=
  met_iff check_e46d7b36361b_14 e
example : tests check_e46d7b36361b_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第二十一条（节选）　在村镇从事工程承包的施工企业必须持有《资质等级证书》或《资质审查证书》，并在其规定的营业范围内承担施工任务。
并列行为核对
-/
def check_75a7ddc08d4e_21 : Rule := ⟨"在村镇从事工程承包的施工企业", "持有《资质等级证书》或《资质审查证书》", .none, "在其规定的营业范围内承担施工任务"⟩
theorem rule_75a7ddc08d4e_21 (e : Evidence) :
    review check_75a7ddc08d4e_21 e = .met ↔ fulfilled check_75a7ddc08d4e_21 e :=
  met_iff check_75a7ddc08d4e_21 e
example : tests check_75a7ddc08d4e_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第十三条（节选）　乡（镇）人民政府应当组织生态公益林护林员进行培训并定期考核。
并列时效核对
-/
def check_7241dc953955_13 : Rule := ⟨"乡（镇）人民政府", "组织生态公益林护林员进行培训", .timing "定期", "考核"⟩
theorem rule_7241dc953955_13 (e : Evidence) :
    review check_7241dc953955_13 e = .met ↔ fulfilled check_7241dc953955_13 e :=
  met_iff check_7241dc953955_13 e
example : tests check_7241dc953955_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第二十一条（节选）　对各类文物进行保护维修，应当依法履行报批手续并严格按照保护规划进行。
并列行为核对
-/
def check_0bc4ca759e9e_21 : Rule := ⟨"对各类文物进行保护维修，", "依法履行报批手续", .none, "严格按照保护规划进行"⟩
theorem rule_0bc4ca759e9e_21 (e : Evidence) :
    review check_0bc4ca759e9e_21 e = .met ↔ fulfilled check_0bc4ca759e9e_21 e :=
  met_iff check_0bc4ca759e9e_21 e
example : tests check_0bc4ca759e9e_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第三十六条（节选）　武夷山世界遗产遭受灾害，造成重大损坏时，武夷山世界遗产管理机构应当采取必要的补救措施，及时向省人民政府有关行政管理部门报告，并按照有关程序向联合国世界遗产委员会通报，
并列行为核对
-/
def check_0bc4ca759e9e_36 : Rule := ⟨"武夷山世界遗产遭受灾害，造成重大损坏时，武夷山世界遗产管理机构", "采取必要的补救措施，及时向省人民政府有关行政管理部门报告", .none, "按照有关程序向联合国世界遗产委员会通报"⟩
theorem rule_0bc4ca759e9e_36 (e : Evidence) :
    review check_0bc4ca759e9e_36 e = .met ↔ fulfilled check_0bc4ca759e9e_36 e :=
  met_iff check_0bc4ca759e9e_36 e
example : tests check_0bc4ca759e9e_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第三十五条（节选）　依法报批水土保持方案报告表的生产建设项目，在项目建设过程中，生产建设单位应当自行对生产建设活动造成的水土流失进行监测，并将监测情况每年两次报送当地县级人民政府水行政主管部门。
并列行为核对
-/
def check_2b2492101078_35 : Rule := ⟨"依法报批水土保持方案报告表的生产建设项目，在项目建设过程中，生产建设单位", "自行对生产建设活动造成的水土流失进行监测", .none, "将监测情况每年两次报送当地县级人民政府水行政主管部门"⟩
theorem rule_2b2492101078_35 (e : Evidence) :
    review check_2b2492101078_35 e = .met ↔ fulfilled check_2b2492101078_35 e :=
  met_iff check_2b2492101078_35 e
example : tests check_2b2492101078_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第四十九条（节选）　设区的市、县（市、区）人民政府应当组织有关部门开展本行政区域突发水环境事件风险评估，重点加强水源地周边基础状况调查和风险评估，建立并定期更新水源地风险源名录。
并列时效核对
-/
def check_b68f96ee18c7_49 : Rule := ⟨"设区的市、县（市、区）人民政府", "组织有关部门开展本行政区域突发水环境事件风险评估，重点加强水源地周边基础状况调查和风险评估，建立", .timing "定期", "更新水源地风险源名录"⟩
theorem rule_b68f96ee18c7_49 (e : Evidence) :
    review check_b68f96ee18c7_49 e = .met ↔ fulfilled check_b68f96ee18c7_49 e :=
  met_iff check_b68f96ee18c7_49 e
example : tests check_b68f96ee18c7_49 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第十八条（节选）　省、设区的市人民政府生态环境主管部门及其派出机构、县级以上地方人民政府水行政和自然资源主管部门应当按照各自职责加强对水资源的监测，并将监测网点逐步覆盖到干流以外的支流。
并列行为核对
-/
def check_2cd644869775_18 : Rule := ⟨"省、设区的市人民政府生态环境主管部门及其派出机构、县级以上地方人民政府水行政和自然资源主管部门", "按照各自职责加强对水资源的监测", .none, "将监测网点逐步覆盖到干流以外的支流"⟩
theorem rule_2cd644869775_18 (e : Evidence) :
    review check_2cd644869775_18 e = .met ↔ fulfilled check_2cd644869775_18 e :=
  met_iff check_2cd644869775_18 e
example : tests check_2cd644869775_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第十三条（节选）　受风沙危害的农田应当建设农田林网并纳入防护林规划，
并列行为核对
-/
def check_dadd7591e1dd_13 : Rule := ⟨"受风沙危害的农田", "建设农田林网", .none, "纳入防护林规划"⟩
theorem rule_dadd7591e1dd_13 (e : Evidence) :
    review check_dadd7591e1dd_13 e = .met ↔ fulfilled check_dadd7591e1dd_13 e :=
  met_iff check_dadd7591e1dd_13 e
example : tests check_dadd7591e1dd_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5f866f78
原文节选
第七条（节选）　行政执法机关、司法机关以及法律法规授予行政执法职权的组织，应当履行谁执法谁普法的普法责任制，负责制定法治宣传教育计划和工作责任清单，明确工作机构和专（兼）职人员，并提供工作经费保障。
并列行为核对
-/
def check_a256317e1ab8_7 : Rule := ⟨"行政执法机关、司法机关以及法律法规授予行政执法职权的组织，", "履行谁执法谁普法的普法责任制，负责制定法治宣传教育计划和工作责任清单，明确工作机构和专（兼）职人员", .none, "提供工作经费保障"⟩
theorem rule_a256317e1ab8_7 (e : Evidence) :
    review check_a256317e1ab8_7 e = .met ↔ fulfilled check_a256317e1ab8_7 e :=
  met_iff check_a256317e1ab8_7 e
example : tests check_a256317e1ab8_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第三十六条（节选）　海上搜救中心成员单位、专业海上搜救队伍应当将所属具有搜寻救助能力的船舶、设施、设备、航空器的基本情况、变动情况向海上搜救中心备案，并定期进行维护保养。
并列时效核对
-/
def check_f310a655a25c_36 : Rule := ⟨"海上搜救中心成员单位、专业海上搜救队伍", "将所属具有搜寻救助能力的船舶、设施、设备、航空器的基本情况、变动情况向海上搜救中心备案", .timing "定期", "进行维护保养"⟩
theorem rule_f310a655a25c_36 (e : Evidence) :
    review check_f310a655a25c_36 e = .met ↔ fulfilled check_f310a655a25c_36 e :=
  met_iff check_f310a655a25c_36 e
example : tests check_f310a655a25c_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第三十七条（节选）　省人民政府及沿海设区的市、县（市、区）人民政府应当组织有关部门制定本辖区海岸带监督管理年度计划，并按照计划组织开展工作，
并列行为核对
-/
def check_f2574a4b8563_37 : Rule := ⟨"省人民政府及沿海设区的市、县（市、区）人民政府", "组织有关部门制定本辖区海岸带监督管理年度计划", .none, "按照计划组织开展工作"⟩
theorem rule_f2574a4b8563_37 (e : Evidence) :
    review check_f2574a4b8563_37 e = .met ↔ fulfilled check_f2574a4b8563_37 e :=
  met_iff check_f2574a4b8563_37 e
example : tests check_f2574a4b8563_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第三十八条（节选）　沿海乡镇人民政府、街道办事处应当加强海岸带基层管理队伍建设，做好海岸带保护与利用管理相关工作，并指导村（居）民委员会配合做好海岸带管理工作。
并列行为核对
-/
def check_f2574a4b8563_38 : Rule := ⟨"沿海乡镇人民政府、街道办事处", "加强海岸带基层管理队伍建设，做好海岸带保护与利用管理相关工作", .none, "指导村（居）民委员会配合做好海岸带管理工作"⟩
theorem rule_f2574a4b8563_38 (e : Evidence) :
    review check_f2574a4b8563_38 e = .met ↔ fulfilled check_f2574a4b8563_38 e :=
  met_iff check_f2574a4b8563_38 e
example : tests check_f2574a4b8563_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第四十七条（节选）　应急管理、住房和城乡建设、自然资源、生态环境、交通运输、气象等部门和供水、供电、供气、通信、医疗救护等单位，应当按照职责做好灭火救援有关工作，并依法与消防救援机构建立信息共享机制，
并列依据核对
-/
def check_ef8e53219b83_47 : Rule := ⟨"应急管理、住房和城乡建设、自然资源、生态环境、交通运输、气象等部门和供水、供电、供气、通信、医疗救护等单位，", "按照职责做好灭火救援有关工作", .legalBasis "依法", "与消防救援机构建立信息共享机制"⟩
theorem rule_ef8e53219b83_47 (e : Evidence) :
    review check_ef8e53219b83_47 e = .met ↔ fulfilled check_ef8e53219b83_47 e :=
  met_iff check_ef8e53219b83_47 e
example : tests check_ef8e53219b83_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第十五条（节选）　渔港经营者应当提供公平、良好的服务，依法收费，并在其经营场所公布经营服务收费项目和收费标准，
并列行为核对
-/
def check_e15f6fdb746a_15 : Rule := ⟨"渔港经营者", "提供公平、良好的服务，依法收费", .none, "在其经营场所公布经营服务收费项目和收费标准"⟩
theorem rule_e15f6fdb746a_15 (e : Evidence) :
    review check_e15f6fdb746a_15 e = .met ↔ fulfilled check_e15f6fdb746a_15 e :=
  met_iff check_e15f6fdb746a_15 e
example : tests check_e15f6fdb746a_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第十八条（节选）　港口建设应当遵循国家基本建设程序，符合国家有关标准和技术规范，并依法办理相关审批手续。
并列依据核对
-/
def check_5ab1fd097ab2_18 : Rule := ⟨"港口建设", "遵循国家基本建设程序，符合国家有关标准和技术规范", .legalBasis "依法", "办理相关审批手续"⟩
theorem rule_5ab1fd097ab2_18 (e : Evidence) :
    review check_5ab1fd097ab2_18 e = .met ↔ fulfilled check_5ab1fd097ab2_18 e :=
  met_iff check_5ab1fd097ab2_18 e
example : tests check_5ab1fd097ab2_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第四十七条（节选）　燃气经营者应当定期对建筑区划内业主专有部分以外的燃气设施进行检查，并建立完整的检查档案，
并列行为核对
-/
def check_1289ae3a3fe4_47 : Rule := ⟨"燃气经营者", "定期对建筑区划内业主专有部分以外的燃气设施进行检查", .none, "建立完整的检查档案"⟩
theorem rule_1289ae3a3fe4_47 (e : Evidence) :
    review check_1289ae3a3fe4_47 e = .met ↔ fulfilled check_1289ae3a3fe4_47 e :=
  met_iff check_1289ae3a3fe4_47 e
example : tests check_1289ae3a3fe4_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第五条（节选）　生态文明建设是全社会的共同责任，应当充分发挥社会组织、公众和市场的作用，建立生态文明建设公众参与制度，鼓励和引导公民、法人和其他组织积极参与生态文明建设，并保障其享有知情权、参与权和监督权。
并列行为核对
-/
def check_a6d04900bfbf_5 : Rule := ⟨"生态文明建设是全社会的共同责任，", "充分发挥社会组织、公众和市场的作用，建立生态文明建设公众参与制度，鼓励和引导公民、法人和其他组织积极参与生态文明建设", .none, "保障其享有知情权、参与权和监督权"⟩
theorem rule_a6d04900bfbf_5 (e : Evidence) :
    review check_a6d04900bfbf_5 e = .met ↔ fulfilled check_a6d04900bfbf_5 e :=
  met_iff check_a6d04900bfbf_5 e
example : tests check_a6d04900bfbf_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第四十七条（节选）　施工单位在施工工地应当实行封闭管理，采用硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘措施。
并列行为核对
-/
def check_476cf185ee3b_47 : Rule := ⟨"施工单位在施工工地", "实行封闭管理，采用硬质围挡", .none, "采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘措施"⟩
theorem rule_476cf185ee3b_47 (e : Evidence) :
    review check_476cf185ee3b_47 e = .met ↔ fulfilled check_476cf185ee3b_47 e :=
  met_iff check_476cf185ee3b_47 e
example : tests check_476cf185ee3b_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第三十八条（节选）　用户对供电可靠性有特殊要求的，供电企业应当根据用户需要和电网可能性，提供相应电力，并在供电合同中约定。
并列行为核对
-/
def check_e3195043a382_38 : Rule := ⟨"用户对供电可靠性有特殊要求的，供电企业", "根据用户需要和电网可能性，提供相应电力", .none, "在供电合同中约定"⟩
theorem rule_e3195043a382_38 (e : Evidence) :
    review check_e3195043a382_38 e = .met ↔ fulfilled check_e3195043a382_38 e :=
  met_iff check_e3195043a382_38 e
example : tests check_e3195043a382_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第十一条（节选）　电梯安装、改造、修理单位应当在施工前，编制安全施工方案，落实安全防护措施等现场安全生产要求，并检查电梯机房、井道、底坑、通道等建设工程是否符合电梯安装使用要求。
并列行为核对
-/
def check_28cf3d04b0e9_11 : Rule := ⟨"电梯安装、改造、修理单位", "在施工前，编制安全施工方案，落实安全防护措施等现场安全生产要求", .none, "检查电梯机房、井道、底坑、通道等建设工程是否符合电梯安装使用要求"⟩
theorem rule_28cf3d04b0e9_11 (e : Evidence) :
    review check_28cf3d04b0e9_11 e = .met ↔ fulfilled check_28cf3d04b0e9_11 e :=
  met_iff check_28cf3d04b0e9_11 e
example : tests check_28cf3d04b0e9_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第三十八条（节选）　县级以上地方人民政府特种设备安全监督管理部门应当对电梯的产品质量、运行状况、维护保养质量、定期检验、检测情况和远程监测系统运行情况进行监督抽查，并将抽查情况向社会公布；
并列行为核对
-/
def check_28cf3d04b0e9_38 : Rule := ⟨"县级以上地方人民政府特种设备安全监督管理部门", "对电梯的产品质量、运行状况、维护保养质量、定期检验、检测情况和远程监测系统运行情况进行监督抽查", .none, "将抽查情况向社会公布"⟩
theorem rule_28cf3d04b0e9_38 (e : Evidence) :
    review check_28cf3d04b0e9_38 e = .met ↔ fulfilled check_28cf3d04b0e9_38 e :=
  met_iff check_28cf3d04b0e9_38 e
example : tests check_28cf3d04b0e9_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第三十七条（节选）　项目承担单位应当对参与项目的科学技术人员建立学术诚信档案，作为对科学技术人员评定专业技术职务任职资格和聘任专业技术职务、申请科学技术研究开发项目等的参考依据，并报项目计划管理部门备案。
并列行为核对
-/
def check_4463078aba46_37 : Rule := ⟨"项目承担单位", "对参与项目的科学技术人员建立学术诚信档案，作为对科学技术人员评定专业技术职务任职资格和聘任专业技术职务、申请科学技术研究开发项目等的参考依据", .none, "报项目计划管理部门备案"⟩
theorem rule_4463078aba46_37 (e : Evidence) :
    review check_4463078aba46_37 e = .met ↔ fulfilled check_4463078aba46_37 e :=
  met_iff check_4463078aba46_37 e
example : tests check_4463078aba46_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第五十三条（节选）　县级以上地方人民政府发展改革、农业农村、粮食和储备、自然资源、水利、生态环境、市场监督管理、工业和信息化等有关部门应当依照职责对粮食生产、储备、流通、加工等实施监督检查，并建立粮食安全监管协调机制和信息共享机制，
并列行为核对
-/
def check_3eec6a90b5bc_53 : Rule := ⟨"县级以上地方人民政府发展改革、农业农村、粮食和储备、自然资源、水利、生态环境、市场监督管理、工业和信息化等有关部门", "依照职责对粮食生产、储备、流通、加工等实施监督检查", .none, "建立粮食安全监管协调机制和信息共享机制"⟩
theorem rule_3eec6a90b5bc_53 (e : Evidence) :
    review check_3eec6a90b5bc_53 e = .met ↔ fulfilled check_3eec6a90b5bc_53 e :=
  met_iff check_3eec6a90b5bc_53 e
example : tests check_3eec6a90b5bc_53 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第五条（节选）　国家机关、企业事业单位和其他组织以及个体工商户和个人等统计调查对象，应当依法为开展统计活动提供必要的配合和支持，真实、准确、完整、及时地提供统计资料，并接受统计机构在统计业务上的指导和检查。
并列行为核对
-/
def check_94ec5413429e_5 : Rule := ⟨"国家机关、企业事业单位和其他组织以及个体工商户和个人等统计调查对象，", "依法为开展统计活动提供必要的配合和支持，真实、准确、完整、及时地提供统计资料", .none, "接受统计机构在统计业务上的指导和检查"⟩
theorem rule_94ec5413429e_5 (e : Evidence) :
    review check_94ec5413429e_5 e = .met ↔ fulfilled check_94ec5413429e_5 e :=
  met_iff check_94ec5413429e_5 e
example : tests check_94ec5413429e_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第十条（节选）　广播、电视、报刊、网络等应当开展闽江、九龙江流域生态保护的宣传报道，并依法对违法行为进行舆论监督。
并列依据核对
-/
def check_c69bb6a47609_10 : Rule := ⟨"广播、电视、报刊、网络等", "开展闽江、九龙江流域生态保护的宣传报道", .legalBasis "依法", "对违法行为进行舆论监督"⟩
theorem rule_c69bb6a47609_10 (e : Evidence) :
    review check_c69bb6a47609_10 e = .met ↔ fulfilled check_c69bb6a47609_10 e :=
  met_iff check_c69bb6a47609_10 e
example : tests check_c69bb6a47609_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第三十四条（节选）　水库、水电站、闸坝和其他水工程管理单位，应当根据工程设计、防御洪水方案、防御台风方案和工程实际情况制定汛期调度运用计划，经其行业主管部门审批后，报有调度指挥权的地方人民政府防汛指挥机构备案，并接受其监督；
并列行为核对
-/
def check_f0948cd3f72e_34 : Rule := ⟨"水库、水电站、闸坝和其他水工程管理单位，", "根据工程设计、防御洪水方案、防御台风方案和工程实际情况制定汛期调度运用计划，经其行业主管部门审批后，报有调度指挥权的地方人民政府防汛指挥机构备案", .none, "接受其监督"⟩
theorem rule_f0948cd3f72e_34 (e : Evidence) :
    review check_f0948cd3f72e_34 e = .met ↔ fulfilled check_f0948cd3f72e_34 e :=
  met_iff check_f0948cd3f72e_34 e
example : tests check_f0948cd3f72e_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第二十六条（节选）　地方各级人民政府设立的研究、保护和传播等机构，应当对本行政区域内具有重要历史、文学、艺术、科学价值的非物质文化遗产原始文献、典籍、资料进行整理，并开展研究和学术交流，
并列行为核对
-/
def check_a7b32e078eb1_26 : Rule := ⟨"地方各级人民政府设立的研究、保护和传播等机构，", "对本行政区域内具有重要历史、文学、艺术、科学价值的非物质文化遗产原始文献、典籍、资料进行整理", .none, "开展研究和学术交流"⟩
theorem rule_a7b32e078eb1_26 (e : Evidence) :
    review check_a7b32e078eb1_26 e = .met ↔ fulfilled check_a7b32e078eb1_26 e :=
  met_iff check_a7b32e078eb1_26 e
example : tests check_a7b32e078eb1_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第四十条（节选）　县级以上地方人民政府对已经转化为文化产品和文化服务的代表性项目，应当在场所提供、宣传推介等方面予以支持，并按照国家有关规定保障其在税收、信贷、行政事业性收费等方面所享受的优惠政策和待遇。
并列行为核对
-/
def check_a7b32e078eb1_40 : Rule := ⟨"县级以上地方人民政府对已经转化为文化产品和文化服务的代表性项目，", "在场所提供、宣传推介等方面予以支持", .none, "按照国家有关规定保障其在税收、信贷、行政事业性收费等方面所享受的优惠政策和待遇"⟩
theorem rule_a7b32e078eb1_40 (e : Evidence) :
    review check_a7b32e078eb1_40 e = .met ↔ fulfilled check_a7b32e078eb1_40 e :=
  met_iff check_a7b32e078eb1_40 e
example : tests check_a7b32e078eb1_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
