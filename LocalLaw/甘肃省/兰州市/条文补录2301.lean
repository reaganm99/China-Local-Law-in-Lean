import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第二十一条（节选）　从事学生保险工作的保险人、保险代理人应当积极参与教育行业风险管理服务体系建设，定期为学校提供风险诊断、风险排查、风险化解等风险管理服务，及时提供安全风险隐患排查结果并协助学校消除安全隐患，
并列行为核对
-/
def check_96a78d067c72_21 : Rule := ⟨"从事学生保险工作的保险人、保险代理人", "积极参与教育行业风险管理服务体系建设，定期为学校提供风险诊断、风险排查、风险化解等风险管理服务，及时提供安全风险隐患排查结果", .none, "协助学校消除安全隐患"⟩
theorem rule_96a78d067c72_21 (e : Evidence) :
    review check_96a78d067c72_21 e = .met ↔ fulfilled check_96a78d067c72_21 e :=
  met_iff check_96a78d067c72_21 e
example : tests check_96a78d067c72_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第十二条（节选）　市、县（区）供水行政主管部门应当根据供水专项规划，结合供水设施评估情况，制定年度供水设施建设计划并组织实施。
并列行为核对
-/
def check_e6bc8387b3b0_12 : Rule := ⟨"市、县（区）供水行政主管部门", "根据供水专项规划，结合供水设施评估情况，制定年度供水设施建设计划", .none, "组织实施"⟩
theorem rule_e6bc8387b3b0_12 (e : Evidence) :
    review check_e6bc8387b3b0_12 e = .met ↔ fulfilled check_e6bc8387b3b0_12 e :=
  met_iff check_e6bc8387b3b0_12 e
example : tests check_e6bc8387b3b0_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第五条（节选）　居（村）民委员会、社区、小区业主委员会、物业服务企业和犬业协会等组织，应当协助有关行政管理部门做好养犬管理工作，并在各自的公约中对养犬规范作出约定，
并列行为核对
-/
def check_f2baaa8d7e87_5 : Rule := ⟨"居（村）民委员会、社区、小区业主委员会、物业服务企业和犬业协会等组织，", "协助有关行政管理部门做好养犬管理工作", .none, "在各自的公约中对养犬规范作出约定"⟩
theorem rule_f2baaa8d7e87_5 (e : Evidence) :
    review check_f2baaa8d7e87_5 e = .met ↔ fulfilled check_f2baaa8d7e87_5 e :=
  met_iff check_f2baaa8d7e87_5 e
example : tests check_f2baaa8d7e87_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第六十四条（节选）　新制定、修改的地方性法规实施满两年，实施部门应当组织法规实施情况的评估工作，并向市人民代表大会常务委员会书面报告法规实施情况。
并列行为核对
-/
def check_e40e3e9871ba_64 : Rule := ⟨"新制定、修改的地方性法规实施满两年，实施部门", "组织法规实施情况的评估工作", .none, "向市人民代表大会常务委员会书面报告法规实施情况"⟩
theorem rule_e40e3e9871ba_64 (e : Evidence) :
    review check_e40e3e9871ba_64 e = .met ↔ fulfilled check_e40e3e9871ba_64 e :=
  met_iff check_e40e3e9871ba_64 e
example : tests check_e40e3e9871ba_64 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第二十七条（节选）　修改城乡规划，应当符合《中华人民共和国城乡规划法》《甘肃省城乡规划条例》和国家关于城乡规划政策等有关规定，并按照规定的审批程序报批。
并列行为核对
-/
def check_63e4f5ba690c_27 : Rule := ⟨"修改城乡规划，", "符合《中华人民共和国城乡规划法》《甘肃省城乡规划条例》和国家关于城乡规划政策等有关规定", .none, "按照规定的审批程序报批"⟩
theorem rule_63e4f5ba690c_27 (e : Evidence) :
    review check_63e4f5ba690c_27 e = .met ↔ fulfilled check_63e4f5ba690c_27 e :=
  met_iff check_63e4f5ba690c_27 e
example : tests check_63e4f5ba690c_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第六十条（节选）　县级以上人民政府组织编制历史文化名城、名镇、名村和历史文化街区保护规划，保护规划应当划定历史城区、历史文化街区和特色街区、风景名胜区(公园)、文物保护单位、优秀历史建筑等保护范围，并明确保护要求和保护措施。
并列行为核对
-/
def check_63e4f5ba690c_60 : Rule := ⟨"县级以上人民政府组织编制历史文化名城、名镇、名村和历史文化街区保护规划，保护规划", "划定历史城区、历史文化街区和特色街区、风景名胜区(公园)、文物保护单位、优秀历史建筑等保护范围", .none, "明确保护要求和保护措施"⟩
theorem rule_63e4f5ba690c_60 (e : Evidence) :
    review check_63e4f5ba690c_60 e = .met ↔ fulfilled check_63e4f5ba690c_60 e :=
  met_iff check_63e4f5ba690c_60 e
example : tests check_63e4f5ba690c_60 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第十七条（节选）　公共汽车客运站点命名情况应当向市民公布并向道路运输管理机构备案。
并列行为核对
-/
def check_22902c37acd9_17 : Rule := ⟨"公共汽车客运站点命名情况", "向市民公布", .none, "向道路运输管理机构备案"⟩
theorem rule_22902c37acd9_17 (e : Evidence) :
    review check_22902c37acd9_17 e = .met ↔ fulfilled check_22902c37acd9_17 e :=
  met_iff check_22902c37acd9_17 e
example : tests check_22902c37acd9_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第十一条（节选）　单位附属绿地的绿化规划和建设，由该单位自行负责，城市园林绿化行政主管部门应当监督检查，并给予技术指导。
并列行为核对
-/
def check_ea376b4fdee0_11 : Rule := ⟨"单位附属绿地的绿化规划和建设，由该单位自行负责，城市园林绿化行政主管部门", "监督检查", .none, "给予技术指导"⟩
theorem rule_ea376b4fdee0_11 (e : Evidence) :
    review check_ea376b4fdee0_11 e = .met ↔ fulfilled check_ea376b4fdee0_11 e :=
  met_iff check_ea376b4fdee0_11 e
example : tests check_ea376b4fdee0_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第十六条（节选）　如遇特殊情况确需迁移时，必须经市城市园林绿化行政主管部门审查同意，并报市人民政府批准。
并列行为核对
-/
def check_ea376b4fdee0_16 : Rule := ⟨"如遇特殊情况确需迁移时，", "经市城市园林绿化行政主管部门审查同意", .none, "报市人民政府批准"⟩
theorem rule_ea376b4fdee0_16 (e : Evidence) :
    review check_ea376b4fdee0_16 e = .met ↔ fulfilled check_ea376b4fdee0_16 e :=
  met_iff check_ea376b4fdee0_16 e
example : tests check_ea376b4fdee0_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第十六条（节选）　对可能影响公共安全的建设项目，项目单位应当依据法律法规和国家规定，委托专业服务机构出具与安全相关的评估报告，并组织相关部门联合开展安全评估论证，
并列行为核对
-/
def check_8329ec8dcfcf_16 : Rule := ⟨"对可能影响公共安全的建设项目，项目单位", "依据法律法规和国家规定，委托专业服务机构出具与安全相关的评估报告", .none, "组织相关部门联合开展安全评估论证"⟩
theorem rule_8329ec8dcfcf_16 (e : Evidence) :
    review check_8329ec8dcfcf_16 e = .met ↔ fulfilled check_8329ec8dcfcf_16 e :=
  met_iff check_8329ec8dcfcf_16 e
example : tests check_8329ec8dcfcf_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第十一条（节选）　城市照明设施应当保持设施整洁完好，并定期保养维护，
并列时效核对
-/
def check_1fa8fa7fea79_11 : Rule := ⟨"城市照明设施", "保持设施整洁完好", .timing "定期", "保养维护"⟩
theorem rule_1fa8fa7fea79_11 (e : Evidence) :
    review check_1fa8fa7fea79_11 e = .met ↔ fulfilled check_1fa8fa7fea79_11 e :=
  met_iff check_1fa8fa7fea79_11 e
example : tests check_1fa8fa7fea79_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第九条（节选）　考核结果应当作为政府和各有关部门绩效考核的重要内容，并向社会公布，
并列公开核对
-/
def check_50618bb65177_9 : Rule := ⟨"考核结果", "作为政府和各有关部门绩效考核的重要内容", .audience "向社会", "公布"⟩
theorem rule_50618bb65177_9 (e : Evidence) :
    review check_50618bb65177_9 e = .met ↔ fulfilled check_50618bb65177_9 e :=
  met_iff check_50618bb65177_9 e
example : tests check_50618bb65177_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第十九条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当配置大气污染物处理设施，并保持正常使用。
并列行为核对
-/
def check_50618bb65177_19 : Rule := ⟨"向大气排放污染物的企业事业单位和其他生产经营者，", "配置大气污染物处理设施", .none, "保持正常使用"⟩
theorem rule_50618bb65177_19 (e : Evidence) :
    review check_50618bb65177_19 e = .met ↔ fulfilled check_50618bb65177_19 e :=
  met_iff check_50618bb65177_19 e
example : tests check_50618bb65177_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第四十条（节选）　桥下空间使用涉及开挖基坑、结构加载等可能危及桥梁安全的项目，应当由使用者组织专家评审，并报市政设施行政主管部门同意后实施。
并列行为核对
-/
def check_2d08586e9de8_40 : Rule := ⟨"桥下空间使用涉及开挖基坑、结构加载等可能危及桥梁安全的项目，", "由使用者组织专家评审", .none, "报市政设施行政主管部门同意后实施"⟩
theorem rule_2d08586e9de8_40 (e : Evidence) :
    review check_2d08586e9de8_40 e = .met ↔ fulfilled check_2d08586e9de8_40 e :=
  met_iff check_2d08586e9de8_40 e
example : tests check_2d08586e9de8_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第三十条（节选）　建筑工地的施工单位应当加强防风安全管理，加固临时设施，并对工地采取洒水、覆盖等措施防止扬尘污染。
并列行为核对
-/
def check_dd3e8bf2a08b_30 : Rule := ⟨"建筑工地的施工单位", "加强防风安全管理，加固临时设施", .none, "对工地采取洒水、覆盖等措施防止扬尘污染"⟩
theorem rule_dd3e8bf2a08b_30 (e : Evidence) :
    review check_dd3e8bf2a08b_30 e = .met ↔ fulfilled check_dd3e8bf2a08b_30 e :=
  met_iff check_dd3e8bf2a08b_30 e
example : tests check_dd3e8bf2a08b_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第十三条（节选）　从事燃气工程勘察、设计、施工、监理活动的单位应当具有相应的资质，并在其资质等级范围内依法从事作业活动。
并列行为核对
-/
def check_5e104a6dae02_13 : Rule := ⟨"从事燃气工程勘察、设计、施工、监理活动的单位", "具有相应的资质", .none, "在其资质等级范围内依法从事作业活动"⟩
theorem rule_5e104a6dae02_13 (e : Evidence) :
    review check_5e104a6dae02_13 e = .met ↔ fulfilled check_5e104a6dae02_13 e :=
  met_iff check_5e104a6dae02_13 e
example : tests check_5e104a6dae02_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第二十六条（节选）　市人民政府价格主管部门确定和调整管道燃气销售价格，应当依法听证，征求管道燃气用户、管道燃气经营者和有关方面的意见，并向社会公示经营成本。
并列公开核对
-/
def check_5e104a6dae02_26 : Rule := ⟨"市人民政府价格主管部门确定和调整管道燃气销售价格，", "依法听证，征求管道燃气用户、管道燃气经营者和有关方面的意见", .audience "向社会", "公示经营成本"⟩
theorem rule_5e104a6dae02_26 (e : Evidence) :
    review check_5e104a6dae02_26 e = .met ↔ fulfilled check_5e104a6dae02_26 e :=
  met_iff check_5e104a6dae02_26 e
example : tests check_5e104a6dae02_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第七十二条（节选）　物业管理区域内共用部位、共用设施设备存在安全隐患时，物业服务人应当设置相应的警示标志，采取具体防范措施，并立即向业主委员会和有关行政管理部门报告。
并列时效核对
-/
def check_1688784fbd3c_72 : Rule := ⟨"物业管理区域内共用部位、共用设施设备存在安全隐患时，物业服务人", "设置相应的警示标志，采取具体防范措施", .timing "立即", "向业主委员会和有关行政管理部门报告"⟩
theorem rule_1688784fbd3c_72 (e : Evidence) :
    review check_1688784fbd3c_72 e = .met ↔ fulfilled check_1688784fbd3c_72 e :=
  met_iff check_1688784fbd3c_72 e
example : tests check_1688784fbd3c_72 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第二十二条（节选）　市、县（区）人民政府应当引导、鼓励和组织符合条件的企业申报高新技术企业，给予必要的扶持，并保障相关优惠政策的落实。
并列行为核对
-/
def check_7e245bdd920b_22 : Rule := ⟨"市、县（区）人民政府", "引导、鼓励和组织符合条件的企业申报高新技术企业，给予必要的扶持", .none, "保障相关优惠政策的落实"⟩
theorem rule_7e245bdd920b_22 (e : Evidence) :
    review check_7e245bdd920b_22 e = .met ↔ fulfilled check_7e245bdd920b_22 e :=
  met_iff check_7e245bdd920b_22 e
example : tests check_7e245bdd920b_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第十一条（节选）　航道工程建设用地应当符合国土空间规划并依法办理用地手续。
并列依据核对
-/
def check_4f5ac9f18c67_11 : Rule := ⟨"航道工程建设用地", "符合国土空间规划", .legalBasis "依法", "办理用地手续"⟩
theorem rule_4f5ac9f18c67_11 (e : Evidence) :
    review check_4f5ac9f18c67_11 e = .met ↔ fulfilled check_4f5ac9f18c67_11 e :=
  met_iff check_4f5ac9f18c67_11 e
example : tests check_4f5ac9f18c67_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第二十三条（节选）　因工程建设、生产经营，临时移动、拆除航道设施的，应当征得市交通运输主管部门同意，并承担重新设置费用。
并列行为核对
-/
def check_4f5ac9f18c67_23 : Rule := ⟨"因工程建设、生产经营，临时移动、拆除航道设施的，", "征得市交通运输主管部门同意", .none, "承担重新设置费用"⟩
theorem rule_4f5ac9f18c67_23 (e : Evidence) :
    review check_4f5ac9f18c67_23 e = .met ↔ fulfilled check_4f5ac9f18c67_23 e :=
  met_iff check_4f5ac9f18c67_23 e
example : tests check_4f5ac9f18c67_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第四十五条（节选）　市、县（区）人民政府有关部门编制的相关规划中涉及黄河文化保护用地布局与空间管控的内容，应当纳入国土空间详细规划，并依法向社会公布。
并列依据核对
-/
def check_e5b7f3e671d2_45 : Rule := ⟨"市、县（区）人民政府有关部门编制的相关规划中涉及黄河文化保护用地布局与空间管控的内容，", "纳入国土空间详细规划", .legalBasis "依法", "向社会公布"⟩
theorem rule_e5b7f3e671d2_45 (e : Evidence) :
    review check_e5b7f3e671d2_45 e = .met ↔ fulfilled check_e5b7f3e671d2_45 e :=
  met_iff check_e5b7f3e671d2_45 e
example : tests check_e5b7f3e671d2_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第十三条（节选）　大景区内的标志性建筑方案应当符合重点区域城市设计要求，体现黄河文化特色和兰州文化元素，并向社会公开征求意见。
并列公开核对
-/
def check_02bf2fd9aeaf_13 : Rule := ⟨"大景区内的标志性建筑方案", "符合重点区域城市设计要求，体现黄河文化特色和兰州文化元素", .audience "向社会", "公开征求意见"⟩
theorem rule_02bf2fd9aeaf_13 (e : Evidence) :
    review check_02bf2fd9aeaf_13 e = .met ↔ fulfilled check_02bf2fd9aeaf_13 e :=
  met_iff check_02bf2fd9aeaf_13 e
example : tests check_02bf2fd9aeaf_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
