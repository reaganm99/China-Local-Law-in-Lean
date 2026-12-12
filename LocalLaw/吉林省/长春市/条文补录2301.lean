import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第十五条（节选）　净月区管委会应当根据净月潭风景区规划，在净月潭风景区内为徒步健身者设置徒步路线及相应设施，并引导徒步健身者按照徒步路线行走，
并列行为核对
-/
def check_af72032b615f_15 : Rule := ⟨"净月区管委会", "根据净月潭风景区规划，在净月潭风景区内为徒步健身者设置徒步路线及相应设施", .none, "引导徒步健身者按照徒步路线行走"⟩
theorem rule_af72032b615f_15 (e : Evidence) :
    review check_af72032b615f_15 e = .met ↔ fulfilled check_af72032b615f_15 e :=
  met_iff check_af72032b615f_15 e
example : tests check_af72032b615f_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第二十六条（节选）　净月区管委会应当确定净月潭风景区的环境容量，制定游客、徒步健身者流量控制方案，并向社会公布。
并列公开核对
-/
def check_af72032b615f_26 : Rule := ⟨"净月区管委会", "确定净月潭风景区的环境容量，制定游客、徒步健身者流量控制方案", .audience "向社会", "公布"⟩
theorem rule_af72032b615f_26 (e : Evidence) :
    review check_af72032b615f_26 e = .met ↔ fulfilled check_af72032b615f_26 e :=
  met_iff check_af72032b615f_26 e
example : tests check_af72032b615f_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第三十七条（节选）　市住房公积金管理中心应当督促受委托商业银行及时办理委托合同约定的业务，并对委托业务办理情况进行检查、考核。
并列行为核对
-/
def check_d5befb561a8b_37 : Rule := ⟨"市住房公积金管理中心", "督促受委托商业银行及时办理委托合同约定的业务", .none, "对委托业务办理情况进行检查、考核"⟩
theorem rule_d5befb561a8b_37 (e : Evidence) :
    review check_d5befb561a8b_37 e = .met ↔ fulfilled check_d5befb561a8b_37 e :=
  met_iff check_d5befb561a8b_37 e
example : tests check_d5befb561a8b_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第三十二条（节选）　市场监督管理、商务等部门应当引导和支持中小企业建立健全品牌培育管理体系，打造具有影响力、竞争力的长春品牌，并对中小企业申请注册商标、申请地理标志产品保护、申报老字号等给予指导和帮助。
并列行为核对
-/
def check_4fb0b796d6ac_32 : Rule := ⟨"市场监督管理、商务等部门", "引导和支持中小企业建立健全品牌培育管理体系，打造具有影响力、竞争力的长春品牌", .none, "对中小企业申请注册商标、申请地理标志产品保护、申报老字号等给予指导和帮助"⟩
theorem rule_4fb0b796d6ac_32 (e : Evidence) :
    review check_4fb0b796d6ac_32 e = .met ↔ fulfilled check_4fb0b796d6ac_32 e :=
  met_iff check_4fb0b796d6ac_32 e
example : tests check_4fb0b796d6ac_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第五条（节选）　市、县（市）、区人民政府应当制定全民健身规划并纳入本级国民经济和社会发展计划，
并列行为核对
-/
def check_a12901c45cbf_5 : Rule := ⟨"市、县（市）、区人民政府", "制定全民健身规划", .none, "纳入本级国民经济和社会发展计划"⟩
theorem rule_a12901c45cbf_5 (e : Evidence) :
    review check_a12901c45cbf_5 e = .met ↔ fulfilled check_a12901c45cbf_5 e :=
  met_iff check_a12901c45cbf_5 e
example : tests check_a12901c45cbf_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第二十条（节选）　国家实行强制性体育服务标准的体育设施，应当达到国家标准，并按照规定配备持有相应运动项目职业证书的专业人员指导、服务。
并列行为核对
-/
def check_a12901c45cbf_20 : Rule := ⟨"国家实行强制性体育服务标准的体育设施，", "达到国家标准", .none, "按照规定配备持有相应运动项目职业证书的专业人员指导、服务"⟩
theorem rule_a12901c45cbf_20 (e : Evidence) :
    review check_a12901c45cbf_20 e = .met ↔ fulfilled check_a12901c45cbf_20 e :=
  met_iff check_a12901c45cbf_20 e
example : tests check_a12901c45cbf_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第十一条（节选）　公园建设项目的勘察、设计、施工和监理单位，应当具备国家规定的相应资质，并按照建设工程招投标的有关规定确定。
并列行为核对
-/
def check_5dd8178d2b35_11 : Rule := ⟨"公园建设项目的勘察、设计、施工和监理单位，", "具备国家规定的相应资质", .none, "按照建设工程招投标的有关规定确定"⟩
theorem rule_5dd8178d2b35_11 (e : Evidence) :
    review check_5dd8178d2b35_11 e = .met ↔ fulfilled check_5dd8178d2b35_11 e :=
  met_iff check_5dd8178d2b35_11 e
example : tests check_5dd8178d2b35_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第十四条（节选）　公园出入口、游览道路、景点出入口及公共厕所等应当符合设计规范要求，并设置无障碍设施。
并列行为核对
-/
def check_5dd8178d2b35_14 : Rule := ⟨"公园出入口、游览道路、景点出入口及公共厕所等", "符合设计规范要求", .none, "设置无障碍设施"⟩
theorem rule_5dd8178d2b35_14 (e : Evidence) :
    review check_5dd8178d2b35_14 e = .met ↔ fulfilled check_5dd8178d2b35_14 e :=
  met_iff check_5dd8178d2b35_14 e
example : tests check_5dd8178d2b35_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第十七条（节选）　供电、供热、供气、电信、给排水及其他市政工程，确需临时占用公园施工的，应当事先征得市园林绿化主管部门的同意，并按照有关规定办理临时用地手续。
并列行为核对
-/
def check_5dd8178d2b35_17 : Rule := ⟨"供电、供热、供气、电信、给排水及其他市政工程，确需临时占用公园施工的，", "事先征得市园林绿化主管部门的同意", .none, "按照有关规定办理临时用地手续"⟩
theorem rule_5dd8178d2b35_17 (e : Evidence) :
    review check_5dd8178d2b35_17 e = .met ↔ fulfilled check_5dd8178d2b35_17 e :=
  met_iff check_5dd8178d2b35_17 e
example : tests check_5dd8178d2b35_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第七十四条（节选）　市、县（市）区人民政府应当加快推进养老服务领域社会信用体系建设，加强养老服务信用信息的记录、归集、共享和披露，并将信用信息作为享受扶持保障政策的参考依据；
并列行为核对
-/
def check_1f7058b70cb9_74 : Rule := ⟨"市、县（市）区人民政府", "加快推进养老服务领域社会信用体系建设，加强养老服务信用信息的记录、归集、共享和披露", .none, "将信用信息作为享受扶持保障政策的参考依据"⟩
theorem rule_1f7058b70cb9_74 (e : Evidence) :
    review check_1f7058b70cb9_74 e = .met ↔ fulfilled check_1f7058b70cb9_74 e :=
  met_iff check_1f7058b70cb9_74 e
example : tests check_1f7058b70cb9_74 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第十八条（节选）　维修农业机械的单位和个人，应当依照有关农业机械维修技术标准进行维修，并对维修质量负责。
并列行为核对
-/
def check_9a302beea501_18 : Rule := ⟨"维修农业机械的单位和个人，", "依照有关农业机械维修技术标准进行维修", .none, "对维修质量负责"⟩
theorem rule_9a302beea501_18 (e : Evidence) :
    review check_9a302beea501_18 e = .met ↔ fulfilled check_9a302beea501_18 e :=
  met_iff check_9a302beea501_18 e
example : tests check_9a302beea501_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第二十八条（节选）　市、县（市）区人民政府应当逐步推进农村厕所改造工作，制定年度工作计划并组织实施。
并列行为核对
-/
def check_b66879de6dcf_28 : Rule := ⟨"市、县（市）区人民政府", "逐步推进农村厕所改造工作，制定年度工作计划", .none, "组织实施"⟩
theorem rule_b66879de6dcf_28 (e : Evidence) :
    review check_b66879de6dcf_28 e = .met ↔ fulfilled check_b66879de6dcf_28 e :=
  met_iff check_b66879de6dcf_28 e
example : tests check_b66879de6dcf_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第四十八条（节选）　提出的法规案，应当附有法规草案文本及其说明，并提供立法依据与参照等相关资料。
并列行为核对
-/
def check_3808b0159140_48 : Rule := ⟨"提出的法规案，", "附有法规草案文本及其说明", .none, "提供立法依据与参照等相关资料"⟩
theorem rule_3808b0159140_48 (e : Evidence) :
    review check_3808b0159140_48 e = .met ↔ fulfilled check_3808b0159140_48 e :=
  met_iff check_3808b0159140_48 e
example : tests check_3808b0159140_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文节选
第六条（节选）　从事动物诊疗活动的机构，应当取得动物诊疗许可证，并在规定的诊疗活动范围内开展动物诊疗活动。
并列行为核对
-/
def check_05eda03d566b_6 : Rule := ⟨"从事动物诊疗活动的机构，", "取得动物诊疗许可证", .none, "在规定的诊疗活动范围内开展动物诊疗活动"⟩
theorem rule_05eda03d566b_6 (e : Evidence) :
    review check_05eda03d566b_6 e = .met ↔ fulfilled check_05eda03d566b_6 e :=
  met_iff check_05eda03d566b_6 e
example : tests check_05eda03d566b_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第三十五条（节选）　经依法批准迁移、拆除的历史建筑，规划和自然资源主管部门应当会同同级文化广播电视和旅游主管部门、保护责任主体做好测绘、鉴定、信息记录、档案资料保存等工作，并按照有关规定，
并列行为核对
-/
def check_f7ea3c4dc2b8_35 : Rule := ⟨"经依法批准迁移、拆除的历史建筑，规划和自然资源主管部门", "会同同级文化广播电视和旅游主管部门、保护责任主体做好测绘、鉴定、信息记录、档案资料保存等工作", .none, "按照有关规定"⟩
theorem rule_f7ea3c4dc2b8_35 (e : Evidence) :
    review check_f7ea3c4dc2b8_35 e = .met ↔ fulfilled check_f7ea3c4dc2b8_35 e :=
  met_iff check_f7ea3c4dc2b8_35 e
example : tests check_f7ea3c4dc2b8_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7
原文节选
第五条（节选）　法律、法规、相关技术标准规定需要进行地震安全性评价的建设工程应当进行地震安全性评价，并按照经审定的地震安全性评价报告所确定的抗震设防要求进行抗震设防。
并列行为核对
-/
def check_2a6b89065aaa_5 : Rule := ⟨"法律、法规、相关技术标准规定需要进行地震安全性评价的建设工程", "进行地震安全性评价", .none, "按照经审定的地震安全性评价报告所确定的抗震设防要求进行抗震设防"⟩
theorem rule_2a6b89065aaa_5 (e : Evidence) :
    review check_2a6b89065aaa_5 e = .met ↔ fulfilled check_2a6b89065aaa_5 e :=
  met_iff check_2a6b89065aaa_5 e
example : tests check_2a6b89065aaa_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第三十四条（节选）　价格主管部门在确定和调整热价标准时，应当开展价格、成本调查、专家论证、公平竞争审查、社会风险评估，并听取热用户、供热经营企业和城市供热主管部门等有关方面的意见，
并列行为核对
-/
def check_50454684dd2d_34 : Rule := ⟨"价格主管部门在确定和调整热价标准时，", "开展价格、成本调查、专家论证、公平竞争审查、社会风险评估", .none, "听取热用户、供热经营企业和城市供热主管部门等有关方面的意见"⟩
theorem rule_50454684dd2d_34 (e : Evidence) :
    review check_50454684dd2d_34 e = .met ↔ fulfilled check_50454684dd2d_34 e :=
  met_iff check_50454684dd2d_34 e
example : tests check_50454684dd2d_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第十一条（节选）　市、县（市）、双阳区、九台区人民政府应当按照相关标准，根据道路实际情况，科学设置公交专用车道、港湾式公交停靠站、优先通行信号系统等，并实行科学管理和动态调整，
并列行为核对
-/
def check_73c706626289_11 : Rule := ⟨"市、县（市）、双阳区、九台区人民政府", "按照相关标准，根据道路实际情况，科学设置公交专用车道、港湾式公交停靠站、优先通行信号系统等", .none, "实行科学管理和动态调整"⟩
theorem rule_73c706626289_11 (e : Evidence) :
    review check_73c706626289_11 e = .met ↔ fulfilled check_73c706626289_11 e :=
  met_iff check_73c706626289_11 e
example : tests check_73c706626289_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第四十三条（节选）　经营企业应当建立运营服务质量投诉处理机制并向社会公布，
并列公开核对
-/
def check_73c706626289_43 : Rule := ⟨"经营企业", "建立运营服务质量投诉处理机制", .audience "向社会", "公布"⟩
theorem rule_73c706626289_43 (e : Evidence) :
    review check_73c706626289_43 e = .met ↔ fulfilled check_73c706626289_43 e :=
  met_iff check_73c706626289_43 e
example : tests check_73c706626289_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第七条（节选）　申请人办理房地产交易相关手续，应当提交有关材料，并对材料的真实性负责。
并列行为核对
-/
def check_264a0976f5e9_7 : Rule := ⟨"申请人办理房地产交易相关手续，", "提交有关材料", .none, "对材料的真实性负责"⟩
theorem rule_264a0976f5e9_7 (e : Evidence) :
    review check_264a0976f5e9_7 e = .met ↔ fulfilled check_264a0976f5e9_7 e :=
  met_iff check_264a0976f5e9_7 e
example : tests check_264a0976f5e9_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第三十六条（节选）　房地产开发企业在取得商品房预售许可证后，以未预售商品房设定在建工程抵押的，应当将抵押房源明细及抵押情况一并在销售现场显著位置公示，
并列行为核对
-/
def check_264a0976f5e9_36 : Rule := ⟨"房地产开发企业在取得商品房预售许可证后，以未预售商品房设定在建工程抵押的，", "将抵押房源明细及抵押情况一", .none, "在销售现场显著位置公示"⟩
theorem rule_264a0976f5e9_36 (e : Evidence) :
    review check_264a0976f5e9_36 e = .met ↔ fulfilled check_264a0976f5e9_36 e :=
  met_iff check_264a0976f5e9_36 e
example : tests check_264a0976f5e9_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第三条（节选）　市、县（市）区人民政府应当根据中国妇女发展纲要，制定和组织实施本行政区域的妇女发展规划，将其纳入国民经济和社会发展规划，并将妇女权益保障所需经费列入本级预算。
并列行为核对
-/
def check_9f45e7c83c59_3 : Rule := ⟨"市、县（市）区人民政府", "根据中国妇女发展纲要，制定和组织实施本行政区域的妇女发展规划，将其纳入国民经济和社会发展规划", .none, "将妇女权益保障所需经费列入本级预算"⟩
theorem rule_9f45e7c83c59_3 (e : Evidence) :
    review check_9f45e7c83c59_3 e = .met ↔ fulfilled check_9f45e7c83c59_3 e :=
  met_iff check_9f45e7c83c59_3 e
example : tests check_9f45e7c83c59_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第三十一条（节选）　市、县（市）区市容和环境卫生主管部门应当统一规划、合理布局，设置公益性广告和公共信息栏，并负责管理。
并列行为核对
-/
def check_19bd959a2791_31 : Rule := ⟨"市、县（市）区市容和环境卫生主管部门", "统一规划、合理布局，设置公益性广告和公共信息栏", .none, "负责管理"⟩
theorem rule_19bd959a2791_31 (e : Evidence) :
    review check_19bd959a2791_31 e = .met ↔ fulfilled check_19bd959a2791_31 e :=
  met_iff check_19bd959a2791_31 e
example : tests check_19bd959a2791_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第六十二条（节选）　清理城市排水设施所产生的污泥和城镇污水处理厂产生的污泥，应当安全处理，保证处理后的污泥符合国家有关标准，对污泥的流向、用途、用量等进行跟踪、记录，并向市政设施主管部门、生态环境主管部门报告。
并列行为核对
-/
def check_232aed0c9b24_62 : Rule := ⟨"清理城市排水设施所产生的污泥和城镇污水处理厂产生的污泥，", "安全处理，保证处理后的污泥符合国家有关标准，对污泥的流向、用途、用量等进行跟踪、记录", .none, "向市政设施主管部门、生态环境主管部门报告"⟩
theorem rule_232aed0c9b24_62 (e : Evidence) :
    review check_232aed0c9b24_62 e = .met ↔ fulfilled check_232aed0c9b24_62 e :=
  met_iff check_232aed0c9b24_62 e
example : tests check_232aed0c9b24_62 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第五十四条（节选）　对符合规定条件的地役权设立登记，登记机构应当将有关事项分别记载于需役地和供役地房屋登记簿，并将地役权合同附于需役地和供役地房屋登记簿。
并列行为核对
-/
def check_d00e61dcbfa1_54 : Rule := ⟨"对符合规定条件的地役权设立登记，登记机构", "将有关事项分别记载于需役地和供役地房屋登记簿", .none, "将地役权合同附于需役地和供役地房屋登记簿"⟩
theorem rule_d00e61dcbfa1_54 (e : Evidence) :
    review check_d00e61dcbfa1_54 e = .met ↔ fulfilled check_d00e61dcbfa1_54 e :=
  met_iff check_d00e61dcbfa1_54 e
example : tests check_d00e61dcbfa1_54 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第十四条（节选）　市、县（市）文物主管部门应当根据文物保护的实际需要，会同规划和自然资源部门在文物保护单位周边划定建设控制地带，经本级人民政府批准后予以公布，并报上一级人民政府文物主管部门备案。
并列行为核对
-/
def check_5308d29a92f2_14 : Rule := ⟨"市、县（市）文物主管部门", "根据文物保护的实际需要，会同规划和自然资源部门在文物保护单位周边划定建设控制地带，经本级人民政府批准后予以公布", .none, "报上一级人民政府文物主管部门备案"⟩
theorem rule_5308d29a92f2_14 (e : Evidence) :
    review check_5308d29a92f2_14 e = .met ↔ fulfilled check_5308d29a92f2_14 e :=
  met_iff check_5308d29a92f2_14 e
example : tests check_5308d29a92f2_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第二十条（节选）　对实行政府定价和政府指导价的停车场，发展和改革主管部门应当综合考虑停车设施等级、服务条件、供求关系及社会承受能力等因素，区分不同区域、位置、时段、车型和占用时长等，制定差异化的收费标准，并建立动态调整机制。
并列行为核对
-/
def check_a13915b9f595_20 : Rule := ⟨"对实行政府定价和政府指导价的停车场，发展和改革主管部门", "综合考虑停车设施等级、服务条件、供求关系及社会承受能力等因素，区分不同区域、位置、时段、车型和占用时长等，制定差异化的收费标准", .none, "建立动态调整机制"⟩
theorem rule_a13915b9f595_20 (e : Evidence) :
    review check_a13915b9f595_20 e = .met ↔ fulfilled check_a13915b9f595_20 e :=
  met_iff check_a13915b9f595_20 e
example : tests check_a13915b9f595_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第二十六条（节选）　录音带、录像带应当定期检查，并且采取措施，
并列行为核对
-/
def check_9ee2f44c6a15_26 : Rule := ⟨"录音带、录像带", "定期检查", .none, "采取措施"⟩
theorem rule_9ee2f44c6a15_26 (e : Evidence) :
    review check_9ee2f44c6a15_26 e = .met ↔ fulfilled check_9ee2f44c6a15_26 e :=
  met_iff check_9ee2f44c6a15_26 e
example : tests check_9ee2f44c6a15_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第四十六条（节选）　气象灾害应急处置工作结束后，市、县（市）区、乡镇人民政府应当组织有关部门对气象灾害造成的损失进行调查，制定恢复重建计划，并报告上一级人民政府。
并列行为核对
-/
def check_496f77c7568f_46 : Rule := ⟨"气象灾害应急处置工作结束后，市、县（市）区、乡镇人民政府", "组织有关部门对气象灾害造成的损失进行调查，制定恢复重建计划", .none, "报告上一级人民政府"⟩
theorem rule_496f77c7568f_46 (e : Evidence) :
    review check_496f77c7568f_46 e = .met ↔ fulfilled check_496f77c7568f_46 e :=
  met_iff check_496f77c7568f_46 e
example : tests check_496f77c7568f_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第二十二条（节选）　取水人应当根据节约用水规划制定本年度节约用水实施计划，并采取有效措施，
并列行为核对
-/
def check_16ca5008cc00_22 : Rule := ⟨"取水人", "根据节约用水规划制定本年度节约用水实施计划", .none, "采取有效措施"⟩
theorem rule_16ca5008cc00_22 (e : Evidence) :
    review check_16ca5008cc00_22 e = .met ↔ fulfilled check_16ca5008cc00_22 e :=
  met_iff check_16ca5008cc00_22 e
example : tests check_16ca5008cc00_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第二十七条（节选）　市、县（市）区人民政府应当支持鼓励海绵城市建设相关科学技术研究，推广应用先进适用的技术、工艺、设备和材料，并在政府投资项目中优先使用。
并列行为核对
-/
def check_8538a111b5d9_27 : Rule := ⟨"市、县（市）区人民政府", "支持鼓励海绵城市建设相关科学技术研究，推广应用先进适用的技术、工艺、设备和材料", .none, "在政府投资项目中优先使用"⟩
theorem rule_8538a111b5d9_27 (e : Evidence) :
    review check_8538a111b5d9_27 e = .met ↔ fulfilled check_8538a111b5d9_27 e :=
  met_iff check_8538a111b5d9_27 e
example : tests check_8538a111b5d9_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第二十二条（节选）　公众聚集场所以及新建住宅的电梯，应当安装视频监控设施并保证正常运行；
并列行为核对
-/
def check_e17ad2032e30_22 : Rule := ⟨"公众聚集场所以及新建住宅的电梯，", "安装视频监控设施", .none, "保证正常运行"⟩
theorem rule_e17ad2032e30_22 (e : Evidence) :
    review check_e17ad2032e30_22 e = .met ↔ fulfilled check_e17ad2032e30_22 e :=
  met_iff check_e17ad2032e30_22 e
example : tests check_e17ad2032e30_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第三十一条（节选）　市、县（市）区人民政府应当支持科技成果转化所需的应用场景建设，支持新技术、新产品、新服务、新业态、新模式在本市测试、试用、应用，并依法提供其所需的数据开发、基础设施、技术验证环境、检测标准、示范应用等服务，
并列依据核对
-/
def check_61cff7ee9619_31 : Rule := ⟨"市、县（市）区人民政府", "支持科技成果转化所需的应用场景建设，支持新技术、新产品、新服务、新业态、新模式在本市测试、试用、应用", .legalBasis "依法", "提供其所需的数据开发、基础设施、技术验证环境、检测标准、示范应用等服务"⟩
theorem rule_61cff7ee9619_31 (e : Evidence) :
    review check_61cff7ee9619_31 e = .met ↔ fulfilled check_61cff7ee9619_31 e :=
  met_iff check_61cff7ee9619_31 e
example : tests check_61cff7ee9619_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第六条（节选）　市、县（市）、区人民政府应当设立节能资金，并在财政预算内安排一定的节能专项资金，
并列行为核对
-/
def check_a3affde58831_6 : Rule := ⟨"市、县（市）、区人民政府", "设立节能资金", .none, "在财政预算内安排一定的节能专项资金"⟩
theorem rule_a3affde58831_6 (e : Evidence) :
    review check_a3affde58831_6 e = .met ↔ fulfilled check_a3affde58831_6 e :=
  met_iff check_a3affde58831_6 e
example : tests check_a3affde58831_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第四条（节选）　市、县(市)区以及乡（镇）人民政府应当支持邮政企业提供邮政普遍服务，扶持农村地区邮政设施建设，并给予政策和资金支持。
并列行为核对
-/
def check_ecc38452e79c_4 : Rule := ⟨"市、县(市)区以及乡（镇）人民政府", "支持邮政企业提供邮政普遍服务，扶持农村地区邮政设施建设", .none, "给予政策和资金支持"⟩
theorem rule_ecc38452e79c_4 (e : Evidence) :
    review check_ecc38452e79c_4 e = .met ↔ fulfilled check_ecc38452e79c_4 e :=
  met_iff check_ecc38452e79c_4 e
example : tests check_ecc38452e79c_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第二十一条（节选）　汽开区内兴办企业、发展事业，应当符合汽开区分区规划和汽车产业政策，并按规定办理相关手续。
并列行为核对
-/
def check_9a4f77c01dfc_21 : Rule := ⟨"汽开区内兴办企业、发展事业，", "符合汽开区分区规划和汽车产业政策", .none, "按规定办理相关手续"⟩
theorem rule_9a4f77c01dfc_21 (e : Evidence) :
    review check_9a4f77c01dfc_21 e = .met ↔ fulfilled check_9a4f77c01dfc_21 e :=
  met_iff check_9a4f77c01dfc_21 e
example : tests check_9a4f77c01dfc_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第二十二条（节选）　汽开区内的企业、事业单位应当执行国家规定的财务、会计、统计和审计制度，依法纳税，并按照规定向汽开区管委会报送会计报表和统计报表。
并列行为核对
-/
def check_9a4f77c01dfc_22 : Rule := ⟨"汽开区内的企业、事业单位", "执行国家规定的财务、会计、统计和审计制度，依法纳税", .none, "按照规定向汽开区管委会报送会计报表和统计报表"⟩
theorem rule_9a4f77c01dfc_22 (e : Evidence) :
    review check_9a4f77c01dfc_22 e = .met ↔ fulfilled check_9a4f77c01dfc_22 e :=
  met_iff check_9a4f77c01dfc_22 e
example : tests check_9a4f77c01dfc_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
