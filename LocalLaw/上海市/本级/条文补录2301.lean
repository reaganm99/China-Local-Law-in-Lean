import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第二十六条（节选）　因围填海造地等导致海域灭失的，申请人应当在围填海造地等工程竣工后，依法申请国有土地使用权首次登记，并办理海域使用权注销登记。
并列行为核对
-/
def check_bf55877ae53a_26 : Rule := ⟨"因围填海造地等导致海域灭失的，申请人", "在围填海造地等工程竣工后，依法申请国有土地使用权首次登记", .none, "办理海域使用权注销登记"⟩
theorem rule_bf55877ae53a_26 (e : Evidence) :
    review check_bf55877ae53a_26 e = .met ↔ fulfilled check_bf55877ae53a_26 e :=
  met_iff check_bf55877ae53a_26 e
example : tests check_bf55877ae53a_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第三十条（节选）　依法进行监督抽查和质量监测的产品质量不合格的，生产者、销售者应当对库存产品、在售产品进行全面清理，依法处理不合格产品，并向有关部门书面报告情况。
并列行为核对
-/
def check_2515c7d45b79_30 : Rule := ⟨"依法进行监督抽查和质量监测的产品质量不合格的，生产者、销售者", "对库存产品、在售产品进行全面清理，依法处理不合格产品", .none, "向有关部门书面报告情况"⟩
theorem rule_2515c7d45b79_30 (e : Evidence) :
    review check_2515c7d45b79_30 e = .met ↔ fulfilled check_2515c7d45b79_30 e :=
  met_iff check_2515c7d45b79_30 e
example : tests check_2515c7d45b79_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第十一条（节选）　有特殊情况的，至迟应当在十日以前向市人大常委会提出书面任免案，并向市人大常委会主任会议说明情况。
并列行为核对
-/
def check_01c31fa0278a_11 : Rule := ⟨"有特殊情况的，至迟", "在十日以前向市人大常委会提出书面任免案", .none, "向市人大常委会主任会议说明情况"⟩
theorem rule_01c31fa0278a_11 (e : Evidence) :
    review check_01c31fa0278a_11 e = .met ↔ fulfilled check_01c31fa0278a_11 e :=
  met_iff check_01c31fa0278a_11 e
example : tests check_01c31fa0278a_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第十五条（节选）　市、区人民政府应当在财政扶持、费用减免、金融支持、公共服务等方面制定专项政策，并在本级预算中安排中小企业发展专项资金，
并列行为核对
-/
def check_9f983cac7d49_15 : Rule := ⟨"市、区人民政府", "在财政扶持、费用减免、金融支持、公共服务等方面制定专项政策", .none, "在本级预算中安排中小企业发展专项资金"⟩
theorem rule_9f983cac7d49_15 (e : Evidence) :
    review check_9f983cac7d49_15 e = .met ↔ fulfilled check_9f983cac7d49_15 e :=
  met_iff check_9f983cac7d49_15 e
example : tests check_9f983cac7d49_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第六十六条（节选）　业主委员会和受委托的物业服务企业应当至少每半年公布一次专项维修资金的收支情况，每季度公布一次公共收益的收支情况，并接受业主的监督。
并列行为核对
-/
def check_8951bc663b8b_66 : Rule := ⟨"业主委员会和受委托的物业服务企业", "至少每半年公布一次专项维修资金的收支情况，每季度公布一次公共收益的收支情况", .none, "接受业主的监督"⟩
theorem rule_8951bc663b8b_66 (e : Evidence) :
    review check_8951bc663b8b_66 e = .met ↔ fulfilled check_8951bc663b8b_66 e :=
  met_iff check_8951bc663b8b_66 e
example : tests check_8951bc663b8b_66 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第三十条（节选）　住房租赁企业承租个人住房从事转租业务的，应当按照规定，在商业银行开立住房租赁交易资金监管专用账户，并通过住房租赁平台向社会公示。
并列行为核对
-/
def check_c9246deba8e8_30 : Rule := ⟨"住房租赁企业承租个人住房从事转租业务的，", "按照规定，在商业银行开立住房租赁交易资金监管专用账户", .none, "通过住房租赁平台向社会公示"⟩
theorem rule_c9246deba8e8_30 (e : Evidence) :
    review check_c9246deba8e8_30 e = .met ↔ fulfilled check_c9246deba8e8_30 e :=
  met_iff check_c9246deba8e8_30 e
example : tests check_c9246deba8e8_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第五十四条（节选）　商务区管委会应当统筹指导海绵城市和绿色生态城区建设，按照绿色低碳要求指导能源系统建设和应用，建立低碳能效运行管理平台，并拓展其覆盖面。
并列行为核对
-/
def check_303415c401bf_54 : Rule := ⟨"商务区管委会", "统筹指导海绵城市和绿色生态城区建设，按照绿色低碳要求指导能源系统建设和应用，建立低碳能效运行管理平台", .none, "拓展其覆盖面"⟩
theorem rule_303415c401bf_54 (e : Evidence) :
    review check_303415c401bf_54 e = .met ↔ fulfilled check_303415c401bf_54 e :=
  met_iff check_303415c401bf_54 e
example : tests check_303415c401bf_54 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第十七条（节选）　青浦区人民政府组织编制国民经济和社会发展规划纲要，应当体现示范区一体化高质量发展要求，并征求执委会的意见。
并列行为核对
-/
def check_5179785fa92b_17 : Rule := ⟨"青浦区人民政府组织编制国民经济和社会发展规划纲要，", "体现示范区一体化高质量发展要求", .none, "征求执委会的意见"⟩
theorem rule_5179785fa92b_17 (e : Evidence) :
    review check_5179785fa92b_17 e = .met ↔ fulfilled check_5179785fa92b_17 e :=
  met_iff check_5179785fa92b_17 e
example : tests check_5179785fa92b_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第三十七条（节选）　公共汽车和电车站牌应当标明线路名称、首末班车时间、所在站点和沿途停靠站点的名称、开往方向、营运收费标准等内容，并保持清晰、完好；
并列行为核对
-/
def check_af824487afce_37 : Rule := ⟨"公共汽车和电车站牌", "标明线路名称、首末班车时间、所在站点和沿途停靠站点的名称、开往方向、营运收费标准等内容", .none, "保持清晰、完好"⟩
theorem rule_af824487afce_37 (e : Evidence) :
    review check_af824487afce_37 e = .met ↔ fulfilled check_af824487afce_37 e :=
  met_iff check_af824487afce_37 e
example : tests check_af824487afce_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第十四条（节选）　经济合作社应当制定章程，并向区农业农村部门备案。
并列行为核对
-/
def check_9bb66f7a66d1_14 : Rule := ⟨"经济合作社", "制定章程", .none, "向区农业农村部门备案"⟩
theorem rule_9bb66f7a66d1_14 (e : Evidence) :
    review check_9bb66f7a66d1_14 e = .met ↔ fulfilled check_9bb66f7a66d1_14 e :=
  met_iff check_9bb66f7a66d1_14 e
example : tests check_9bb66f7a66d1_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第四十三条（节选）　常务委员会会议表决地方性法规草案表决稿的一天前，应当将表决稿印发常务委员会组成人员，并在全体会议上听取法制委员会关于法规草案修改稿修改情况的报告。
并列行为核对
-/
def check_46784262d050_43 : Rule := ⟨"常务委员会会议表决地方性法规草案表决稿的一天前，", "将表决稿印发常务委员会组成人员", .none, "在全体会议上听取法制委员会关于法规草案修改稿修改情况的报告"⟩
theorem rule_46784262d050_43 (e : Evidence) :
    review check_46784262d050_43 e = .met ↔ fulfilled check_46784262d050_43 e :=
  met_iff check_46784262d050_43 e
example : tests check_46784262d050_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第十七条（节选）　采用商业银行存管方式的，经营者应当在商业银行开设预收资金专用存款账户，并按照市行业主管部门的规定将预收资金存入专用存款账户。
并列行为核对
-/
def check_99fe222c87bb_17 : Rule := ⟨"采用商业银行存管方式的，经营者", "在商业银行开设预收资金专用存款账户", .none, "按照市行业主管部门的规定将预收资金存入专用存款账户"⟩
theorem rule_99fe222c87bb_17 (e : Evidence) :
    review check_99fe222c87bb_17 e = .met ↔ fulfilled check_99fe222c87bb_17 e :=
  met_iff check_99fe222c87bb_17 e
example : tests check_99fe222c87bb_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第三十七条（节选）　对涉及历史文化名镇保护的重大事项，有关部门应当重点征求当地居民、商户的意见，并采取多种方式广泛听取公众意见。
并列行为核对
-/
def check_7bb476508a3b_37 : Rule := ⟨"对涉及历史文化名镇保护的重大事项，有关部门", "重点征求当地居民、商户的意见", .none, "采取多种方式广泛听取公众意见"⟩
theorem rule_7bb476508a3b_37 (e : Evidence) :
    review check_7bb476508a3b_37 e = .met ↔ fulfilled check_7bb476508a3b_37 e :=
  met_iff check_7bb476508a3b_37 e
example : tests check_7bb476508a3b_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第十五条（节选）　市规划资源管理部门应当根据城市总体规划组织编制历史文化风貌区、风貌保护街坊、风貌保护道路和风貌保护河道的保护规划（以下统称历史风貌区保护规划），并征求市房屋管理部门、市文物管理部门、所在区人民政府和相关管理部门的意见，
并列行为核对
-/
def check_2fb566997ab1_15 : Rule := ⟨"市规划资源管理部门", "根据城市总体规划组织编制历史文化风貌区、风貌保护街坊、风貌保护道路和风貌保护河道的保护规划（以下统称历史风貌区保护规划）", .none, "征求市房屋管理部门、市文物管理部门、所在区人民政府和相关管理部门的意见"⟩
theorem rule_2fb566997ab1_15 (e : Evidence) :
    review check_2fb566997ab1_15 e = .met ↔ fulfilled check_2fb566997ab1_15 e :=
  met_iff check_2fb566997ab1_15 e
example : tests check_2fb566997ab1_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第四十二条（节选）　市司法行政部门、相关行政管理部门应当按照《上海市社会信用条例》规定，将鉴定机构、鉴定人的信用信息归集到本市公共信用信息平台，并依法采取激励和惩戒措施。
并列依据核对
-/
def check_48d2c42b3aa9_42 : Rule := ⟨"市司法行政部门、相关行政管理部门", "按照《上海市社会信用条例》规定，将鉴定机构、鉴定人的信用信息归集到本市公共信用信息平台", .legalBasis "依法", "采取激励和惩戒措施"⟩
theorem rule_48d2c42b3aa9_42 (e : Evidence) :
    review check_48d2c42b3aa9_42 e = .met ↔ fulfilled check_48d2c42b3aa9_42 e :=
  met_iff check_48d2c42b3aa9_42 e
example : tests check_48d2c42b3aa9_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第二十八条（节选）　市、区人民政府应当在法律、法规规定的期限内，将上一年度的本级决算草案提请本级人民代表大会常务委员会审查和批准，并向本级人民代表大会常务委员会报告本年度上一阶段计划、预算的执行情况。
并列行为核对
-/
def check_c63def2813fc_28 : Rule := ⟨"市、区人民政府", "在法律、法规规定的期限内，将上一年度的本级决算草案提请本级人民代表大会常务委员会审查和批准", .none, "向本级人民代表大会常务委员会报告本年度上一阶段计划、预算的执行情况"⟩
theorem rule_c63def2813fc_28 (e : Evidence) :
    review check_c63def2813fc_28 e = .met ↔ fulfilled check_c63def2813fc_28 e :=
  met_iff check_c63def2813fc_28 e
example : tests check_c63def2813fc_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第十三条（节选）　地方土壤污染风险管控标准应当依法报国务院生态环境主管部门备案并予以公布。
并列行为核对
-/
def check_8b94bdea824c_13 : Rule := ⟨"地方土壤污染风险管控标准", "依法报国务院生态环境主管部门备案", .none, "予以公布"⟩
theorem rule_8b94bdea824c_13 (e : Evidence) :
    review check_8b94bdea824c_13 e = .met ↔ fulfilled check_8b94bdea824c_13 e :=
  met_iff check_8b94bdea824c_13 e
example : tests check_8b94bdea824c_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第三十二条（节选）　从事土壤污染状况调查和土壤污染风险评估、风险管控、修复、风险管控效果评估、修复效果评估、后期管理等活动的单位，应当具备与其承担业务相适应的工作场所、专业技术人员和设备等专业能力，建立质量管理体系，并按照有关技术规范开展活动。
并列行为核对
-/
def check_8b94bdea824c_32 : Rule := ⟨"从事土壤污染状况调查和土壤污染风险评估、风险管控、修复、风险管控效果评估、修复效果评估、后期管理等活动的单位，", "具备与其承担业务相适应的工作场所、专业技术人员和设备等专业能力，建立质量管理体系", .none, "按照有关技术规范开展活动"⟩
theorem rule_8b94bdea824c_32 (e : Evidence) :
    review check_8b94bdea824c_32 e = .met ↔ fulfilled check_8b94bdea824c_32 e :=
  met_iff check_8b94bdea824c_32 e
example : tests check_8b94bdea824c_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第十七条（节选）　建设项目的结建地下工程应当随其地上部分一并取得建设用地使用权。
并列行为核对
-/
def check_4e0a855a74b7_17 : Rule := ⟨"建设项目的结建地下工程", "随其地上部分一", .none, "取得建设用地使用权"⟩
theorem rule_4e0a855a74b7_17 (e : Evidence) :
    review check_4e0a855a74b7_17 e = .met ↔ fulfilled check_4e0a855a74b7_17 e :=
  met_iff check_4e0a855a74b7_17 e
example : tests check_4e0a855a74b7_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第二十四条（节选）　深基坑工程的设计方案与施工方案应当经专家评审通过，并按照规定进行施工图设计文件审查。
并列行为核对
-/
def check_655bb45f217c_24 : Rule := ⟨"深基坑工程的设计方案与施工方案", "经专家评审通过", .none, "按照规定进行施工图设计文件审查"⟩
theorem rule_655bb45f217c_24 (e : Evidence) :
    review check_655bb45f217c_24 e = .met ↔ fulfilled check_655bb45f217c_24 e :=
  met_iff check_655bb45f217c_24 e
example : tests check_655bb45f217c_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第十八条（节选）　城市道路养护、维修作业应当避让交通高峰时间，并在规定的期限内修复完工。
并列行为核对
-/
def check_228b198d9dc6_18 : Rule := ⟨"城市道路养护、维修作业", "避让交通高峰时间", .none, "在规定的期限内修复完工"⟩
theorem rule_228b198d9dc6_18 (e : Evidence) :
    review check_228b198d9dc6_18 e = .met ↔ fulfilled check_228b198d9dc6_18 e :=
  met_iff check_228b198d9dc6_18 e
example : tests check_228b198d9dc6_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第二十九条（节选）　本市各级人民法院对于外国投资者、外商投资企业涉及知识产权的证据保全、行为保全申请，应当快速受理和审查，依法裁定并立即执行。
并列时效核对
-/
def check_c9d2e14e3855_29 : Rule := ⟨"本市各级人民法院对于外国投资者、外商投资企业涉及知识产权的证据保全、行为保全申请，", "快速受理和审查，依法裁定", .timing "立即", "执行"⟩
theorem rule_c9d2e14e3855_29 (e : Evidence) :
    review check_c9d2e14e3855_29 e = .met ↔ fulfilled check_c9d2e14e3855_29 e :=
  met_iff check_c9d2e14e3855_29 e
example : tests check_c9d2e14e3855_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第七条（节选）　考核结果应当作为政府和各有关部门绩效考核的重要内容，并向社会公布。
并列公开核对
-/
def check_8cf39f0bccc5_7 : Rule := ⟨"考核结果", "作为政府和各有关部门绩效考核的重要内容", .audience "向社会", "公布"⟩
theorem rule_8cf39f0bccc5_7 (e : Evidence) :
    review check_8cf39f0bccc5_7 e = .met ↔ fulfilled check_8cf39f0bccc5_7 e :=
  met_iff check_8cf39f0bccc5_7 e
example : tests check_8cf39f0bccc5_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第二十四条（节选）　大气污染物处理设施因维修、故障等原因不能正常使用的，排污单位应当采取限产停产等措施，确保其大气污染物排放达到规定的标准，并立即向区生态环境部门报告。
并列时效核对
-/
def check_8cf39f0bccc5_24 : Rule := ⟨"大气污染物处理设施因维修、故障等原因不能正常使用的，排污单位", "采取限产停产等措施，确保其大气污染物排放达到规定的标准", .timing "立即", "向区生态环境部门报告"⟩
theorem rule_8cf39f0bccc5_24 (e : Evidence) :
    review check_8cf39f0bccc5_24 e = .met ↔ fulfilled check_8cf39f0bccc5_24 e :=
  met_iff check_8cf39f0bccc5_24 e
example : tests check_8cf39f0bccc5_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第十五条（节选）　本市各级人民代表大会的代表中，应当保证有适当数量的妇女代表，并按照国家规定，
并列行为核对
-/
def check_60170d42a2fb_15 : Rule := ⟨"本市各级人民代表大会的代表中，", "保证有适当数量的妇女代表", .none, "按照国家规定"⟩
theorem rule_60170d42a2fb_15 (e : Evidence) :
    review check_60170d42a2fb_15 e = .met ↔ fulfilled check_60170d42a2fb_15 e :=
  met_iff check_60170d42a2fb_15 e
example : tests check_60170d42a2fb_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第十三条（节选）　宗教院校应当制定招生简章明确招生条件，并报经市宗教团体同意。
并列行为核对
-/
def check_d24e8c610dab_13 : Rule := ⟨"宗教院校", "制定招生简章明确招生条件", .none, "报经市宗教团体同意"⟩
theorem rule_d24e8c610dab_13 (e : Evidence) :
    review check_d24e8c610dab_13 e = .met ↔ fulfilled check_d24e8c610dab_13 e :=
  met_iff check_d24e8c610dab_13 e
example : tests check_d24e8c610dab_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第十三条（节选）　本市各农场、林场、牧场、渔场应当认真做好本场农业技术推广工作，并加强与农业技术推广机构的协作，
并列行为核对
-/
def check_ddc7d9b8d56c_13 : Rule := ⟨"本市各农场、林场、牧场、渔场", "认真做好本场农业技术推广工作", .none, "加强与农业技术推广机构的协作"⟩
theorem rule_ddc7d9b8d56c_13 (e : Evidence) :
    review check_ddc7d9b8d56c_13 e = .met ↔ fulfilled check_ddc7d9b8d56c_13 e :=
  met_iff check_ddc7d9b8d56c_13 e
example : tests check_ddc7d9b8d56c_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第十五条（节选）　农民专业合作社自然人成员死亡后，其成员资格终止，农民专业合作社应当按照章程规定的方式和期限，退还记载在该成员账户内的出资额和公积金份额，并依法返还资格终止前的可分配盈余、分摊资格终止前的亏损及债务。
并列依据核对
-/
def check_e04cbaf9dbe2_15 : Rule := ⟨"农民专业合作社自然人成员死亡后，其成员资格终止，农民专业合作社", "按照章程规定的方式和期限，退还记载在该成员账户内的出资额和公积金份额", .legalBasis "依法", "返还资格终止前的可分配盈余、分摊资格终止前的亏损及债务"⟩
theorem rule_e04cbaf9dbe2_15 (e : Evidence) :
    review check_e04cbaf9dbe2_15 e = .met ↔ fulfilled check_e04cbaf9dbe2_15 e :=
  met_iff check_e04cbaf9dbe2_15 e
example : tests check_e04cbaf9dbe2_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第八条（节选）　市、区人民政府应当将上一级人民政府下达的耕地保有量和永久基本农田保护任务逐级分解下达，落实到具体地块，并对下一级人民政府耕地保护责任目标落实情况进行考核。
并列行为核对
-/
def check_0a5e96b40015_8 : Rule := ⟨"市、区人民政府", "将上一级人民政府下达的耕地保有量和永久基本农田保护任务逐级分解下达，落实到具体地块", .none, "对下一级人民政府耕地保护责任目标落实情况进行考核"⟩
theorem rule_0a5e96b40015_8 (e : Evidence) :
    review check_0a5e96b40015_8 e = .met ↔ fulfilled check_0a5e96b40015_8 e :=
  met_iff check_0a5e96b40015_8 e
example : tests check_0a5e96b40015_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第三十二条（节选）　残疾人就业保障金应当按照有关规定合理有效安排使用，并接受财政、审计等部门的监督管理。
并列行为核对
-/
def check_017a46b6a220_32 : Rule := ⟨"残疾人就业保障金", "按照有关规定合理有效安排使用", .none, "接受财政、审计等部门的监督管理"⟩
theorem rule_017a46b6a220_32 (e : Evidence) :
    review check_017a46b6a220_32 e = .met ↔ fulfilled check_017a46b6a220_32 e :=
  met_iff check_017a46b6a220_32 e
example : tests check_017a46b6a220_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第十一条（节选）　市地震工作管理部门应当对强震动监测设施的运行情况定期进行检查，给予技术指导和服务，并确定相关数据管理和使用办法。
并列行为核对
-/
def check_5883591698f6_11 : Rule := ⟨"市地震工作管理部门", "对强震动监测设施的运行情况定期进行检查，给予技术指导和服务", .none, "确定相关数据管理和使用办法"⟩
theorem rule_5883591698f6_11 (e : Evidence) :
    review check_5883591698f6_11 e = .met ↔ fulfilled check_5883591698f6_11 e :=
  met_iff check_5883591698f6_11 e
example : tests check_5883591698f6_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第二十三条（节选）　地震应急避难场所及其周围应当设置明显的指示标识，并向社会公布。
并列公开核对
-/
def check_5883591698f6_23 : Rule := ⟨"地震应急避难场所及其周围", "设置明显的指示标识", .audience "向社会", "公布"⟩
theorem rule_5883591698f6_23 (e : Evidence) :
    review check_5883591698f6_23 e = .met ↔ fulfilled check_5883591698f6_23 e :=
  met_iff check_5883591698f6_23 e
example : tests check_5883591698f6_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第三十七条（节选）　被聘请人员参加审计业务，应当执行国家审计准则，遵守审计工作纪律，并接受审计机关的指导和监督。
并列行为核对
-/
def check_6bc15019d46f_37 : Rule := ⟨"被聘请人员参加审计业务，", "执行国家审计准则，遵守审计工作纪律", .none, "接受审计机关的指导和监督"⟩
theorem rule_6bc15019d46f_37 (e : Evidence) :
    review check_6bc15019d46f_37 e = .met ↔ fulfilled check_6bc15019d46f_37 e :=
  met_iff check_6bc15019d46f_37 e
example : tests check_6bc15019d46f_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第八条（节选）　家政服务机构应当依法设立，并在其经营场所公示相关证照，
并列行为核对
-/
def check_473182527b7b_8 : Rule := ⟨"家政服务机构", "依法设立", .none, "在其经营场所公示相关证照"⟩
theorem rule_473182527b7b_8 (e : Evidence) :
    review check_473182527b7b_8 e = .met ↔ fulfilled check_473182527b7b_8 e :=
  met_iff check_473182527b7b_8 e
example : tests check_473182527b7b_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第十一条（节选）　召集居民会议，应当提前通知居民，并公布会议议题和议程。
并列行为核对
-/
def check_142b5a1330fc_11 : Rule := ⟨"召集居民会议，", "提前通知居民", .none, "公布会议议题和议程"⟩
theorem rule_142b5a1330fc_11 (e : Evidence) :
    review check_142b5a1330fc_11 e = .met ↔ fulfilled check_142b5a1330fc_11 e :=
  met_iff check_142b5a1330fc_11 e
example : tests check_142b5a1330fc_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第三十三条（节选）　职工合法权益受到侵害的，工会应当支持职工依法提出申诉、申请仲裁、提起诉讼，并提供法律服务。
并列行为核对
-/
def check_104aa92e6ec7_33 : Rule := ⟨"职工合法权益受到侵害的，工会", "支持职工依法提出申诉、申请仲裁、提起诉讼", .none, "提供法律服务"⟩
theorem rule_104aa92e6ec7_33 (e : Evidence) :
    review check_104aa92e6ec7_33 e = .met ↔ fulfilled check_104aa92e6ec7_33 e :=
  met_iff check_104aa92e6ec7_33 e
example : tests check_104aa92e6ec7_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第十二条（节选）　按照国家和本市有关规定配备的施工员、质量员、安全员、标准员、材料员、机械员、劳务员、资料员等施工现场专业人员，应当经过聘用单位组织的岗位培训并通过职业能力评价。
并列行为核对
-/
def check_0520e5e1d2ae_12 : Rule := ⟨"按照国家和本市有关规定配备的施工员、质量员、安全员、标准员、材料员、机械员、劳务员、资料员等施工现场专业人员，", "经过聘用单位组织的岗位培训", .none, "通过职业能力评价"⟩
theorem rule_0520e5e1d2ae_12 (e : Evidence) :
    review check_0520e5e1d2ae_12 e = .met ↔ fulfilled check_0520e5e1d2ae_12 e :=
  met_iff check_0520e5e1d2ae_12 e
example : tests check_0520e5e1d2ae_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第十一条（节选）　建设单位应当保证与建设需求相匹配的建设资金，并按照合同约定的价款和时间支付费用，
并列行为核对
-/
def check_d7062fcb715b_11 : Rule := ⟨"建设单位", "保证与建设需求相匹配的建设资金", .none, "按照合同约定的价款和时间支付费用"⟩
theorem rule_d7062fcb715b_11 (e : Evidence) :
    review check_d7062fcb715b_11 e = .met ↔ fulfilled check_d7062fcb715b_11 e :=
  met_iff check_d7062fcb715b_11 e
example : tests check_d7062fcb715b_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第三十七条（节选）　施工现场的安全防护用具、机械设备、施工机具及配件应当由专人管理，并定期进行检查、维修和保养。
并列时效核对
-/
def check_d7062fcb715b_37 : Rule := ⟨"施工现场的安全防护用具、机械设备、施工机具及配件", "由专人管理", .timing "定期", "进行检查、维修和保养"⟩
theorem rule_d7062fcb715b_37 (e : Evidence) :
    review check_d7062fcb715b_37 e = .met ↔ fulfilled check_d7062fcb715b_37 e :=
  met_iff check_d7062fcb715b_37 e
example : tests check_d7062fcb715b_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第二十条（节选）　国家机关、社会团体、企业、事业单位应当根据市人民政府和上海警备区下达的征兵任务，组织应征公民参加体格检查，并且按照要求做好对应征公民的政治审查。
并列行为核对
-/
def check_881baf7c18cf_20 : Rule := ⟨"国家机关、社会团体、企业、事业单位", "根据市人民政府和上海警备区下达的征兵任务，组织应征公民参加体格检查", .none, "按照要求做好对应征公民的政治审查"⟩
theorem rule_881baf7c18cf_20 (e : Evidence) :
    review check_881baf7c18cf_20 e = .met ↔ fulfilled check_881baf7c18cf_20 e :=
  met_iff check_881baf7c18cf_20 e
example : tests check_881baf7c18cf_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第二十九条（节选）　区、县人民政府征兵办公室应当在新兵输送一天前，在其所在地与接兵部队办理新兵及其档案材料的交接手续，并协助接兵部队将本地区的新兵安全、按时送达指定的车站、码头。
并列行为核对
-/
def check_881baf7c18cf_29 : Rule := ⟨"区、县人民政府征兵办公室", "在新兵输送一天前，在其所在地与接兵部队办理新兵及其档案材料的交接手续", .none, "协助接兵部队将本地区的新兵安全、按时送达指定的车站、码头"⟩
theorem rule_881baf7c18cf_29 (e : Evidence) :
    review check_881baf7c18cf_29 e = .met ↔ fulfilled check_881baf7c18cf_29 e :=
  met_iff check_881baf7c18cf_29 e
example : tests check_881baf7c18cf_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第二十七条（节选）　志愿服务活动经费的来源及使用情况应当向社会公开，并接受政府有关部门、捐赠者、资助者、志愿者的监督。
并列行为核对
-/
def check_bfa4b7a34e12_27 : Rule := ⟨"志愿服务活动经费的来源及使用情况", "向社会公开", .none, "接受政府有关部门、捐赠者、资助者、志愿者的监督"⟩
theorem rule_bfa4b7a34e12_27 (e : Evidence) :
    review check_bfa4b7a34e12_27 e = .met ↔ fulfilled check_bfa4b7a34e12_27 e :=
  met_iff check_bfa4b7a34e12_27 e
example : tests check_bfa4b7a34e12_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第五十二条（节选）　市商务部门应当对于重点国别、重点市场的产业贸易政策定期开展影响分析，进行评估并公布评估结果；
并列行为核对
-/
def check_3fad0a1087d9_52 : Rule := ⟨"市商务部门", "对于重点国别、重点市场的产业贸易政策定期开展影响分析，进行评估", .none, "公布评估结果"⟩
theorem rule_3fad0a1087d9_52 (e : Evidence) :
    review check_3fad0a1087d9_52 e = .met ↔ fulfilled check_3fad0a1087d9_52 e :=
  met_iff check_3fad0a1087d9_52 e
example : tests check_3fad0a1087d9_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第三十四条（节选）　市大数据中心应当统筹规划并组织实施自然人、法人、自然资源和空间地理等基础数据库建设。
并列行为核对
-/
def check_73ae098bb7c2_34 : Rule := ⟨"市大数据中心", "统筹规划", .none, "组织实施自然人、法人、自然资源和空间地理等基础数据库建设"⟩
theorem rule_73ae098bb7c2_34 (e : Evidence) :
    review check_73ae098bb7c2_34 e = .met ↔ fulfilled check_73ae098bb7c2_34 e :=
  met_iff check_73ae098bb7c2_34 e
example : tests check_73ae098bb7c2_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第八十一条（节选）　重要数据处理者应当明确数据安全责任人和管理机构，按照规定定期对其数据处理活动开展风险评估，并依法向有关主管部门报送风险评估报告。
并列依据核对
-/
def check_73ae098bb7c2_81 : Rule := ⟨"重要数据处理者", "明确数据安全责任人和管理机构，按照规定定期对其数据处理活动开展风险评估", .legalBasis "依法", "向有关主管部门报送风险评估报告"⟩
theorem rule_73ae098bb7c2_81 (e : Evidence) :
    review check_73ae098bb7c2_81 e = .met ↔ fulfilled check_73ae098bb7c2_81 e :=
  met_iff check_73ae098bb7c2_81 e
example : tests check_73ae098bb7c2_81 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第二十四条（节选）　营业性文化娱乐场所必须执行国家和本市有关物价管理的法律、法规，并实行明码标价。
并列行为核对
-/
def check_108575d75441_24 : Rule := ⟨"营业性文化娱乐场所", "执行国家和本市有关物价管理的法律、法规", .none, "实行明码标价"⟩
theorem rule_108575d75441_24 (e : Evidence) :
    review check_108575d75441_24 e = .met ↔ fulfilled check_108575d75441_24 e :=
  met_iff check_108575d75441_24 e
example : tests check_108575d75441_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第十六条（节选）　文物保护单位和文物保护点核定、升级、降级、撤销前和定期评估时，市和区、县文物行政管理部门应当组织专家委员会论证，征询同级规划土地、房屋等相关行政管理部门的意见，并公示征求社会意见。
并列行为核对
-/
def check_016c7267f7f9_16 : Rule := ⟨"文物保护单位和文物保护点核定、升级、降级、撤销前和定期评估时，市和区、县文物行政管理部门", "组织专家委员会论证，征询同级规划土地、房屋等相关行政管理部门的意见", .none, "公示征求社会意见"⟩
theorem rule_016c7267f7f9_16 (e : Evidence) :
    review check_016c7267f7f9_16 e = .met ↔ fulfilled check_016c7267f7f9_16 e :=
  met_iff check_016c7267f7f9_16 e
example : tests check_016c7267f7f9_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第三十二条（节选）　区旅游行政管理部门编制的专项规划，应当体现区域特色和功能特征，并报市旅游行政管理部门综合平衡。
并列行为核对
-/
def check_e522a675232f_32 : Rule := ⟨"区旅游行政管理部门编制的专项规划，", "体现区域特色和功能特征", .none, "报市旅游行政管理部门综合平衡"⟩
theorem rule_e522a675232f_32 (e : Evidence) :
    review check_e522a675232f_32 e = .met ↔ fulfilled check_e522a675232f_32 e :=
  met_iff check_e522a675232f_32 e
example : tests check_e522a675232f_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第三十四条（节选）　相关行政管理部门审批景区（点）、旅馆等旅游建设项目，应当征求旅游行政管理部门的意见，并依法进行环境影响评价。
并列依据核对
-/
def check_e522a675232f_34 : Rule := ⟨"相关行政管理部门审批景区（点）、旅馆等旅游建设项目，", "征求旅游行政管理部门的意见", .legalBasis "依法", "进行环境影响评价"⟩
theorem rule_e522a675232f_34 (e : Evidence) :
    review check_e522a675232f_34 e = .met ↔ fulfilled check_e522a675232f_34 e :=
  met_iff check_e522a675232f_34 e
example : tests check_e522a675232f_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第三十七条（节选）　建筑垃圾资源化再利用产品应当符合标准，并按照规定的范围、比例和质量等要求使用。
并列行为核对
-/
def check_041a6a6c507b_37 : Rule := ⟨"建筑垃圾资源化再利用产品", "符合标准", .none, "按照规定的范围、比例和质量等要求使用"⟩
theorem rule_041a6a6c507b_37 (e : Evidence) :
    review check_041a6a6c507b_37 e = .met ↔ fulfilled check_041a6a6c507b_37 e :=
  met_iff check_041a6a6c507b_37 e
example : tests check_041a6a6c507b_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第四十四条（节选）　在制定涉及无废城市建设的法规、规章、规划、政策、标准时，制定机关应当征求利益相关主体、行业协会和专家的意见，并采取多种方式，
并列行为核对
-/
def check_041a6a6c507b_44 : Rule := ⟨"在制定涉及无废城市建设的法规、规章、规划、政策、标准时，制定机关", "征求利益相关主体、行业协会和专家的意见", .none, "采取多种方式"⟩
theorem rule_041a6a6c507b_44 (e : Evidence) :
    review check_041a6a6c507b_44 e = .met ↔ fulfilled check_041a6a6c507b_44 e :=
  met_iff check_041a6a6c507b_44 e
example : tests check_041a6a6c507b_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第三十五条（节选）　市、区人民政府应当将无障碍信息交流作为数字政府建设的重要内容，拓展应用场景，纳入城市数字化转型专项规划，并组织实施。
并列行为核对
-/
def check_8ffd735b1987_35 : Rule := ⟨"市、区人民政府", "将无障碍信息交流作为数字政府建设的重要内容，拓展应用场景，纳入城市数字化转型专项规划", .none, "组织实施"⟩
theorem rule_8ffd735b1987_35 (e : Evidence) :
    review check_8ffd735b1987_35 e = .met ↔ fulfilled check_8ffd735b1987_35 e :=
  met_iff check_8ffd735b1987_35 e
example : tests check_8ffd735b1987_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第二十二条（节选）　市卫生健康部门应当组织相关区卫生健康部门在进口博览会举办期间安排定点医院，并在进口博览会场馆内设置临时医疗点，
并列行为核对
-/
def check_ef47906d77e0_22 : Rule := ⟨"市卫生健康部门", "组织相关区卫生健康部门在进口博览会举办期间安排定点医院", .none, "在进口博览会场馆内设置临时医疗点"⟩
theorem rule_ef47906d77e0_22 (e : Evidence) :
    review check_ef47906d77e0_22 e = .met ↔ fulfilled check_ef47906d77e0_22 e :=
  met_iff check_ef47906d77e0_22 e
example : tests check_ef47906d77e0_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第四十四条（节选）　机关、团体、企业事业单位和其他组织应当推进与办公自动化系统、业务系统等相互衔接的电子档案管理系统建设，确保电子档案来源可靠、程序规范、要素合规，并符合长期有效的保存要求。
并列行为核对
-/
def check_d5645e67f5b6_44 : Rule := ⟨"机关、团体、企业事业单位和其他组织", "推进与办公自动化系统、业务系统等相互衔接的电子档案管理系统建设，确保电子档案来源可靠、程序规范、要素合规", .none, "符合长期有效的保存要求"⟩
theorem rule_d5645e67f5b6_44 (e : Evidence) :
    review check_d5645e67f5b6_44 e = .met ↔ fulfilled check_d5645e67f5b6_44 e :=
  met_iff check_d5645e67f5b6_44 e
example : tests check_d5645e67f5b6_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第四十九条（节选）　档案馆应当加强档案数字资源的收集和管理，推动档案数字资源开放共享，并确保档案数字资源利用安全。
并列行为核对
-/
def check_d5645e67f5b6_49 : Rule := ⟨"档案馆", "加强档案数字资源的收集和管理，推动档案数字资源开放共享", .none, "确保档案数字资源利用安全"⟩
theorem rule_d5645e67f5b6_49 (e : Evidence) :
    review check_d5645e67f5b6_49 e = .met ↔ fulfilled check_d5645e67f5b6_49 e :=
  met_iff check_d5645e67f5b6_49 e
example : tests check_d5645e67f5b6_49 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第八条（节选）　市、区人民政府应当将殡仪馆（含火葬场，下同）、公墓、骨灰堂、殡仪服务站等殡葬设施建设纳入国土空间规划，并优先保障公益性殡葬设施建设。
并列行为核对
-/
def check_39929d89fc2b_8 : Rule := ⟨"市、区人民政府", "将殡仪馆（含火葬场，下同）、公墓、骨灰堂、殡仪服务站等殡葬设施建设纳入国土空间规划", .none, "优先保障公益性殡葬设施建设"⟩
theorem rule_39929d89fc2b_8 (e : Evidence) :
    review check_39929d89fc2b_8 e = .met ↔ fulfilled check_39929d89fc2b_8 e :=
  met_iff check_39929d89fc2b_8 e
example : tests check_39929d89fc2b_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第二十七条（节选）　市和区民防办应当会同有关部门收集本行政区域内发生的灾害、灾害性事故及其应急救援处置情况，并定期进行分析、研究，
并列时效核对
-/
def check_aca421d320bd_27 : Rule := ⟨"市和区民防办", "会同有关部门收集本行政区域内发生的灾害、灾害性事故及其应急救援处置情况", .timing "定期", "进行分析、研究"⟩
theorem rule_aca421d320bd_27 (e : Evidence) :
    review check_aca421d320bd_27 e = .met ↔ fulfilled check_aca421d320bd_27 e :=
  met_iff check_aca421d320bd_27 e
example : tests check_aca421d320bd_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第三十三条（节选）　船舶、设施、航空器应当按照规定配备报警等设备，并确保设备处于良好状态。
并列行为核对
-/
def check_c2f81e80b2e6_33 : Rule := ⟨"船舶、设施、航空器", "按照规定配备报警等设备", .none, "确保设备处于良好状态"⟩
theorem rule_c2f81e80b2e6_33 (e : Evidence) :
    review check_c2f81e80b2e6_33 e = .met ↔ fulfilled check_c2f81e80b2e6_33 e :=
  met_iff check_c2f81e80b2e6_33 e
example : tests check_c2f81e80b2e6_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第七条（节选）　从事营业性水路运输活动，应当按照法律、法规和国家水路运输行政管理部门发布的水路运输规定，取得合法的水路运输经营资格，并在批准的经营范围内经营。
并列行为核对
-/
def check_8e8be50d9280_7 : Rule := ⟨"从事营业性水路运输活动，", "按照法律、法规和国家水路运输行政管理部门发布的水路运输规定，取得合法的水路运输经营资格", .none, "在批准的经营范围内经营"⟩
theorem rule_8e8be50d9280_7 (e : Evidence) :
    review check_8e8be50d9280_7 e = .met ↔ fulfilled check_8e8be50d9280_7 e :=
  met_iff check_8e8be50d9280_7 e
example : tests check_8e8be50d9280_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第十条（节选）　外商投资设立水路运输企业，应当经市水路运输行政管理部门审核，并按照有关法律、法规办理审批手续。
并列行为核对
-/
def check_8e8be50d9280_10 : Rule := ⟨"外商投资设立水路运输企业，", "经市水路运输行政管理部门审核", .none, "按照有关法律、法规办理审批手续"⟩
theorem rule_8e8be50d9280_10 (e : Evidence) :
    review check_8e8be50d9280_10 e = .met ↔ fulfilled check_8e8be50d9280_10 e :=
  met_iff check_8e8be50d9280_10 e
example : tests check_8e8be50d9280_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第十二条（节选）　编制详细规划涉及河道的，应当事先征求河道行政主管部门意见，并按照规划管理权限，
并列行为核对
-/
def check_b15b03ef2e8b_12 : Rule := ⟨"编制详细规划涉及河道的，", "事先征求河道行政主管部门意见", .none, "按照规划管理权限"⟩
theorem rule_b15b03ef2e8b_12 (e : Evidence) :
    review check_b15b03ef2e8b_12 e = .met ↔ fulfilled check_b15b03ef2e8b_12 e :=
  met_iff check_b15b03ef2e8b_12 e
example : tests check_b15b03ef2e8b_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第二十条（节选）　从事具有一定风险的文体、娱乐等项目的经营者，应当具备保障消费者人身安全的技术条件、服务设备和必要的救护设施等，并制定应急预案。
并列行为核对
-/
def check_f4f5dee5a30b_20 : Rule := ⟨"从事具有一定风险的文体、娱乐等项目的经营者，", "具备保障消费者人身安全的技术条件、服务设备和必要的救护设施等", .none, "制定应急预案"⟩
theorem rule_f4f5dee5a30b_20 (e : Evidence) :
    review check_f4f5dee5a30b_20 e = .met ↔ fulfilled check_f4f5dee5a30b_20 e :=
  met_iff check_f4f5dee5a30b_20 e
example : tests check_f4f5dee5a30b_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第二十七条（节选）　商品交易市场的经营管理者和柜台、场地的出租者，应当核验场内经营者、承租者的营业执照、许可证件等资料，保存复印件，并向查询场内经营者、承租者情况的消费者提供上述真实信息。
并列行为核对
-/
def check_f4f5dee5a30b_27 : Rule := ⟨"商品交易市场的经营管理者和柜台、场地的出租者，", "核验场内经营者、承租者的营业执照、许可证件等资料，保存复印件", .none, "向查询场内经营者、承租者情况的消费者提供上述真实信息"⟩
theorem rule_f4f5dee5a30b_27 (e : Evidence) :
    review check_f4f5dee5a30b_27 e = .met ↔ fulfilled check_f4f5dee5a30b_27 e :=
  met_iff check_f4f5dee5a30b_27 e
example : tests check_f4f5dee5a30b_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第五十二条（节选）　本市各级人民法院应当依法受理消费争议案件，并通过典型案例的审理示范，
并列行为核对
-/
def check_f4f5dee5a30b_52 : Rule := ⟨"本市各级人民法院", "依法受理消费争议案件", .none, "通过典型案例的审理示范"⟩
theorem rule_f4f5dee5a30b_52 (e : Evidence) :
    review check_f4f5dee5a30b_52 e = .met ↔ fulfilled check_f4f5dee5a30b_52 e :=
  met_iff check_f4f5dee5a30b_52 e
example : tests check_f4f5dee5a30b_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第五十五条（节选）　国家综合性消防救援队、专职消防队应当制定、实施业务训练计划，维护、保养装备器材，并严格执行执勤制度。
并列行为核对
-/
def check_7fa2c991aff9_55 : Rule := ⟨"国家综合性消防救援队、专职消防队", "制定、实施业务训练计划，维护、保养装备器材", .none, "严格执行执勤制度"⟩
theorem rule_7fa2c991aff9_55 (e : Evidence) :
    review check_7fa2c991aff9_55 e = .met ↔ fulfilled check_7fa2c991aff9_55 e :=
  met_iff check_7fa2c991aff9_55 e
example : tests check_7fa2c991aff9_55 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第五十七条（节选）　国家综合性消防救援队和专职消防队的消防车、消防艇，应当设置专用标志、安装示警设备，并纳入特种车辆、船艇管理，
并列行为核对
-/
def check_7fa2c991aff9_57 : Rule := ⟨"国家综合性消防救援队和专职消防队的消防车、消防艇，", "设置专用标志、安装示警设备", .none, "纳入特种车辆、船艇管理"⟩
theorem rule_7fa2c991aff9_57 (e : Evidence) :
    review check_7fa2c991aff9_57 e = .met ↔ fulfilled check_7fa2c991aff9_57 e :=
  met_iff check_7fa2c991aff9_57 e
example : tests check_7fa2c991aff9_57 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第五十二条（节选）　发生燃气安全事故的，燃气企业应当根据本企业的燃气安全事故应急预案，立即采取相应处置措施，并向住房城乡建设管理、应急、消防救援等有关部门和机构报告。
并列行为核对
-/
def check_177d5a71248a_52 : Rule := ⟨"发生燃气安全事故的，燃气企业", "根据本企业的燃气安全事故应急预案，立即采取相应处置措施", .none, "向住房城乡建设管理、应急、消防救援等有关部门和机构报告"⟩
theorem rule_177d5a71248a_52 (e : Evidence) :
    review check_177d5a71248a_52 e = .met ↔ fulfilled check_177d5a71248a_52 e :=
  met_iff check_177d5a71248a_52 e
example : tests check_177d5a71248a_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第三十一条（节选）　社区卫生服务中心应当为社区居民提供筛查评估、健康教育、随访管理等健康服务，并逐步向养老服务机构、学校、园区、商务楼宇等区域人群延伸，
并列行为核对
-/
def check_998b11a0c8b4_31 : Rule := ⟨"社区卫生服务中心", "为社区居民提供筛查评估、健康教育、随访管理等健康服务", .none, "逐步向养老服务机构、学校、园区、商务楼宇等区域人群延伸"⟩
theorem rule_998b11a0c8b4_31 (e : Evidence) :
    review check_998b11a0c8b4_31 e = .met ↔ fulfilled check_998b11a0c8b4_31 e :=
  met_iff check_998b11a0c8b4_31 e
example : tests check_998b11a0c8b4_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第四十六条（节选）　社会救助管理部门及其他相关部门应当通过全市统一的数据共享交换平台，进行社会救助信息共享交换，并做好社会救助信息的综合分析和运用；
并列行为核对
-/
def check_f63336d1b683_46 : Rule := ⟨"社会救助管理部门及其他相关部门", "通过全市统一的数据共享交换平台，进行社会救助信息共享交换", .none, "做好社会救助信息的综合分析和运用"⟩
theorem rule_f63336d1b683_46 (e : Evidence) :
    review check_f63336d1b683_46 e = .met ↔ fulfilled check_f63336d1b683_46 e :=
  met_iff check_f63336d1b683_46 e
example : tests check_f63336d1b683_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第十二条（节选）　报刊、广播、电视、网络等大众传媒应当制定和实施禁毒公益宣传教育方案，安排宣传版面和时段，定期刊登、播放禁毒宣传广告和内容，并将相关情况报行业主管部门。
并列行为核对
-/
def check_65323869b786_12 : Rule := ⟨"报刊、广播、电视、网络等大众传媒", "制定和实施禁毒公益宣传教育方案，安排宣传版面和时段，定期刊登、播放禁毒宣传广告和内容", .none, "将相关情况报行业主管部门"⟩
theorem rule_65323869b786_12 (e : Evidence) :
    review check_65323869b786_12 e = .met ↔ fulfilled check_65323869b786_12 e :=
  met_iff check_65323869b786_12 e
example : tests check_65323869b786_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第十四条（节选）　娱乐场所和旅馆、酒吧、互联网上网服务营业场所、洗浴、会所等场所负责本场所的禁毒宣传教育，应当在场所显著位置设置禁毒警示标识，并对从业人员进行禁毒教育。
并列行为核对
-/
def check_65323869b786_14 : Rule := ⟨"娱乐场所和旅馆、酒吧、互联网上网服务营业场所、洗浴、会所等场所负责本场所的禁毒宣传教育，", "在场所显著位置设置禁毒警示标识", .none, "对从业人员进行禁毒教育"⟩
theorem rule_65323869b786_14 (e : Evidence) :
    review check_65323869b786_14 e = .met ↔ fulfilled check_65323869b786_14 e :=
  met_iff check_65323869b786_14 e
example : tests check_65323869b786_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第五十六条（节选）　发展改革、农业农村、粮食物资储备、规划资源、水务、生态环境、市场监管、经济信息化、商务等部门应当按照职责对粮食生产、储备、流通、加工、节约等实施监督检查，并建立粮食安全监管协调机制和信息共享机制，
并列行为核对
-/
def check_184b7bdb6999_56 : Rule := ⟨"发展改革、农业农村、粮食物资储备、规划资源、水务、生态环境、市场监管、经济信息化、商务等部门", "按照职责对粮食生产、储备、流通、加工、节约等实施监督检查", .none, "建立粮食安全监管协调机制和信息共享机制"⟩
theorem rule_184b7bdb6999_56 (e : Evidence) :
    review check_184b7bdb6999_56 e = .met ↔ fulfilled check_184b7bdb6999_56 e :=
  met_iff check_184b7bdb6999_56 e
example : tests check_184b7bdb6999_56 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第十七条（节选）　市文化旅游、档案、退役军人事务、规划资源、房屋管理、教育等部门和党史研究、地方志机构应当对列入名录的红色资源进行记录、整理、建档，并运用现代信息技术对相关资料进行数字化保护，
并列行为核对
-/
def check_37432314a98e_17 : Rule := ⟨"市文化旅游、档案、退役军人事务、规划资源、房屋管理、教育等部门和党史研究、地方志机构", "对列入名录的红色资源进行记录、整理、建档", .none, "运用现代信息技术对相关资料进行数字化保护"⟩
theorem rule_37432314a98e_17 (e : Evidence) :
    review check_37432314a98e_17 e = .met ↔ fulfilled check_37432314a98e_17 e :=
  met_iff check_37432314a98e_17 e
example : tests check_37432314a98e_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第二十二条（节选）　广播、电视、报刊、网站等媒体应当坚持正确舆论导向，通过新闻报道、开设专栏、发布公益广告等方式，弘扬红色文化，并创新传播方式，
并列行为核对
-/
def check_37432314a98e_22 : Rule := ⟨"广播、电视、报刊、网站等媒体", "坚持正确舆论导向，通过新闻报道、开设专栏、发布公益广告等方式，弘扬红色文化", .none, "创新传播方式"⟩
theorem rule_37432314a98e_22 (e : Evidence) :
    review check_37432314a98e_22 e = .met ↔ fulfilled check_37432314a98e_22 e :=
  met_iff check_37432314a98e_22 e
example : tests check_37432314a98e_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第二十五条（节选）　终身教育协调机构应当组织有关部门依法开展终身教育统计工作，做好统计资料的管理，并定期发布相关信息。
并列时效核对
-/
def check_8d9c19d30985_25 : Rule := ⟨"终身教育协调机构", "组织有关部门依法开展终身教育统计工作，做好统计资料的管理", .timing "定期", "发布相关信息"⟩
theorem rule_8d9c19d30985_25 (e : Evidence) :
    review check_8d9c19d30985_25 e = .met ↔ fulfilled check_8d9c19d30985_25 e :=
  met_iff check_8d9c19d30985_25 e
example : tests check_8d9c19d30985_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第三十九条（节选）　市和区人民政府统计机构在统计工作巡查中发现问题的，应当要求被巡查单位及时纠正，并在巡查完成后一个月内，
并列行为核对
-/
def check_09241ef1afe9_39 : Rule := ⟨"市和区人民政府统计机构在统计工作巡查中发现问题的，", "要求被巡查单位及时纠正", .none, "在巡查完成后一个月内"⟩
theorem rule_09241ef1afe9_39 (e : Evidence) :
    review check_09241ef1afe9_39 e = .met ↔ fulfilled check_09241ef1afe9_39 e :=
  met_iff check_09241ef1afe9_39 e
example : tests check_09241ef1afe9_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第二十一条（节选）　船舶以及船舶水污染物接收、转运、处置单位应当使用规定的监督管理信息系统，并按照联单填报要求，
并列行为核对
-/
def check_9a97b3fe4cc8_21 : Rule := ⟨"船舶以及船舶水污染物接收、转运、处置单位", "使用规定的监督管理信息系统", .none, "按照联单填报要求"⟩
theorem rule_9a97b3fe4cc8_21 (e : Evidence) :
    review check_9a97b3fe4cc8_21 e = .met ↔ fulfilled check_9a97b3fe4cc8_21 e :=
  met_iff check_9a97b3fe4cc8_21 e
example : tests check_9a97b3fe4cc8_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第十二条（节选）　申请成立行业协会商会，发起人应当依照有关法律、法规的规定，向登记管理机关提交材料，并对其合法性、真实性、准确性、有效性、完整性负责。
并列行为核对
-/
def check_3795c534d58a_12 : Rule := ⟨"申请成立行业协会商会，发起人", "依照有关法律、法规的规定，向登记管理机关提交材料", .none, "对其合法性、真实性、准确性、有效性、完整性负责"⟩
theorem rule_3795c534d58a_12 (e : Evidence) :
    review check_3795c534d58a_12 e = .met ↔ fulfilled check_3795c534d58a_12 e :=
  met_iff check_3795c534d58a_12 e
example : tests check_3795c534d58a_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第十三条（节选）　成立行业协会商会应当依法制定章程，并按照国家有关要求将本行业协会商会党的建设工作内容纳入。
并列行为核对
-/
def check_3795c534d58a_13 : Rule := ⟨"成立行业协会商会", "依法制定章程", .none, "按照国家有关要求将本行业协会商会党的建设工作内容纳入"⟩
theorem rule_3795c534d58a_13 (e : Evidence) :
    review check_3795c534d58a_13 e = .met ↔ fulfilled check_3795c534d58a_13 e :=
  met_iff check_3795c534d58a_13 e
example : tests check_3795c534d58a_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第十七条（节选）　计量器具强制检定应当按照国家计量检定系统表进行，并执行计量检定规程。
并列行为核对
-/
def check_65e3201e740e_17 : Rule := ⟨"计量器具强制检定", "按照国家计量检定系统表进行", .none, "执行计量检定规程"⟩
theorem rule_65e3201e740e_17 (e : Evidence) :
    review check_65e3201e740e_17 e = .met ↔ fulfilled check_65e3201e740e_17 e :=
  met_iff check_65e3201e740e_17 e
example : tests check_65e3201e740e_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第十八条（节选）　计量器具的校准应当按照计量器具校准规范和委托合同的要求进行，并向委托人出具校准报告。
并列行为核对
-/
def check_65e3201e740e_18 : Rule := ⟨"计量器具的校准", "按照计量器具校准规范和委托合同的要求进行", .none, "向委托人出具校准报告"⟩
theorem rule_65e3201e740e_18 (e : Evidence) :
    review check_65e3201e740e_18 e = .met ↔ fulfilled check_65e3201e740e_18 e :=
  met_iff check_65e3201e740e_18 e
example : tests check_65e3201e740e_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第二十七条（节选）　票价的确定和调整应当依法召开听证会，广泛听取社会各方面意见，经市物价管理部门审核并报市人民政府批准。
并列行为核对
-/
def check_a0188ff8101d_27 : Rule := ⟨"票价的确定和调整", "依法召开听证会，广泛听取社会各方面意见，经市物价管理部门审核", .none, "报市人民政府批准"⟩
theorem rule_a0188ff8101d_27 (e : Evidence) :
    review check_a0188ff8101d_27 e = .met ↔ fulfilled check_a0188ff8101d_27 e :=
  met_iff check_a0188ff8101d_27 e
example : tests check_a0188ff8101d_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第三十五条（节选）　人力资源社会保障部门协调处理时，应当听取协商双方陈述各自意见，根据协商双方提供的证据材料对协商意见进行分析，并按照有关规定提出协调处理意见。
并列行为核对
-/
def check_1a6e6038a7bd_35 : Rule := ⟨"人力资源社会保障部门协调处理时，", "听取协商双方陈述各自意见，根据协商双方提供的证据材料对协商意见进行分析", .none, "按照有关规定提出协调处理意见"⟩
theorem rule_1a6e6038a7bd_35 (e : Evidence) :
    review check_1a6e6038a7bd_35 e = .met ↔ fulfilled check_1a6e6038a7bd_35 e :=
  met_iff check_1a6e6038a7bd_35 e
example : tests check_1a6e6038a7bd_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第十一条（节选）　文化行政管理部门和其他有关部门进行非物质文化遗产调查，应当收集属于非物质文化遗产组成部分的代表性实物，整理调查工作中取得的资料，并妥善保存，
并列行为核对
-/
def check_866ab8169fa6_11 : Rule := ⟨"文化行政管理部门和其他有关部门进行非物质文化遗产调查，", "收集属于非物质文化遗产组成部分的代表性实物，整理调查工作中取得的资料", .none, "妥善保存"⟩
theorem rule_866ab8169fa6_11 (e : Evidence) :
    review check_866ab8169fa6_11 e = .met ↔ fulfilled check_866ab8169fa6_11 e :=
  met_iff check_866ab8169fa6_11 e
example : tests check_866ab8169fa6_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第三十八条（节选）　生产保健食品、特殊医学用途配方食品、婴幼儿配方食品等特殊食品和其他专供特定人群的主辅食品的企业，应当按照良好生产规范的要求建立与所生产食品相适应的生产质量管理体系，定期对该体系的运行情况进行自查，保证其有效运行，并向所在地的区市场监督管理部门提交自查报告。
并列行为核对
-/
def check_aabc3adf7d85_38 : Rule := ⟨"生产保健食品、特殊医学用途配方食品、婴幼儿配方食品等特殊食品和其他专供特定人群的主辅食品的企业，", "按照良好生产规范的要求建立与所生产食品相适应的生产质量管理体系，定期对该体系的运行情况进行自查，保证其有效运行", .none, "向所在地的区市场监督管理部门提交自查报告"⟩
theorem rule_aabc3adf7d85_38 (e : Evidence) :
    review check_aabc3adf7d85_38 e = .met ↔ fulfilled check_aabc3adf7d85_38 e :=
  met_iff check_aabc3adf7d85_38 e
example : tests check_aabc3adf7d85_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第二十六条（节选）　高等学校应当根据办学定位和特色，建立并完善教师准入、培训、考核和流动制度；
并列行为核对
-/
def check_5afeaa5b644d_26 : Rule := ⟨"高等学校", "根据办学定位和特色，建立", .none, "完善教师准入、培训、考核和流动制度"⟩
theorem rule_5afeaa5b644d_26 (e : Evidence) :
    review check_5afeaa5b644d_26 e = .met ↔ fulfilled check_5afeaa5b644d_26 e :=
  met_iff check_5afeaa5b644d_26 e
example : tests check_5afeaa5b644d_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第十三条（节选）　对涉及滨水公共空间规划、建设、开放和管理的重大事项，有关部门应当征求沿岸企事业单位、住宅小区的意见，并采取多种方式，
并列行为核对
-/
def check_4eb9d9312d05_13 : Rule := ⟨"对涉及滨水公共空间规划、建设、开放和管理的重大事项，有关部门", "征求沿岸企事业单位、住宅小区的意见", .none, "采取多种方式"⟩
theorem rule_4eb9d9312d05_13 (e : Evidence) :
    review check_4eb9d9312d05_13 e = .met ↔ fulfilled check_4eb9d9312d05_13 e :=
  met_iff check_4eb9d9312d05_13 e
example : tests check_4eb9d9312d05_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第二十三条（节选）　创新服务中心应当根据市经济行政管理部门批准的吸收与创新项目和款额，与项目单位订立合同，并通过有关金融机构将款额及时足额地拨付给项目单位；
并列行为核对
-/
def check_c7d5c65f8696_23 : Rule := ⟨"创新服务中心", "根据市经济行政管理部门批准的吸收与创新项目和款额，与项目单位订立合同", .none, "通过有关金融机构将款额及时足额地拨付给项目单位"⟩
theorem rule_c7d5c65f8696_23 (e : Evidence) :
    review check_c7d5c65f8696_23 e = .met ↔ fulfilled check_c7d5c65f8696_23 e :=
  met_iff check_c7d5c65f8696_23 e
example : tests check_c7d5c65f8696_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
