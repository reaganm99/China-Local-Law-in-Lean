import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第九条（节选）　管委会应当会同市规划和自然资源等部门，合理划定生态控制区域和城镇开发边界，编制三岔湖区域专项规划，并按照法定程序报批。
并列行为核对
-/
def check_fd93cda3a578_9 : Rule := ⟨"管委会", "会同市规划和自然资源等部门，合理划定生态控制区域和城镇开发边界，编制三岔湖区域专项规划", .none, "按照法定程序报批"⟩
theorem rule_fd93cda3a578_9 (e : Evidence) :
    review check_fd93cda3a578_9 e = .met ↔ fulfilled check_fd93cda3a578_9 e :=
  met_iff check_fd93cda3a578_9 e
example : tests check_fd93cda3a578_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第二十条（节选）　市和区（市）县发展改革、经信、财政等有关部门应当依法编制、动态调整并定期公布。
并列时效核对
-/
def check_aafa900937ca_20 : Rule := ⟨"市和区（市）县发展改革、经信、财政等有关部门", "依法编制、动态调整", .timing "定期", "公布"⟩
theorem rule_aafa900937ca_20 (e : Evidence) :
    review check_aafa900937ca_20 e = .met ↔ fulfilled check_aafa900937ca_20 e :=
  met_iff check_aafa900937ca_20 e
example : tests check_aafa900937ca_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第十七条（节选）　住房租赁企业、住房租赁经纪机构应当具备与其经营规模相适应的自有资金、从业人员和管理能力，健全住房租赁信息查验、财务管理、安全生产管理、个人信息保护、住房租赁档案管理、从业人员管理、客户投诉处理等内部管理制度并组织实施。
并列行为核对
-/
def check_5fd4f1b8ea7f_17 : Rule := ⟨"住房租赁企业、住房租赁经纪机构", "具备与其经营规模相适应的自有资金、从业人员和管理能力，健全住房租赁信息查验、财务管理、安全生产管理、个人信息保护、住房租赁档案管理、从业人员管理、客户投诉处理等内部管理制度", .none, "组织实施"⟩
theorem rule_5fd4f1b8ea7f_17 (e : Evidence) :
    review check_5fd4f1b8ea7f_17 e = .met ↔ fulfilled check_5fd4f1b8ea7f_17 e :=
  met_iff check_5fd4f1b8ea7f_17 e
example : tests check_5fd4f1b8ea7f_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第十四条（节选）　供水工程的勘察、设计、施工、监理应当由具备相应资质的单位承担，并遵守国家有关技术标准和规范。
并列行为核对
-/
def check_2b41c3236617_14 : Rule := ⟨"供水工程的勘察、设计、施工、监理", "由具备相应资质的单位承担", .none, "遵守国家有关技术标准和规范"⟩
theorem rule_2b41c3236617_14 (e : Evidence) :
    review check_2b41c3236617_14 e = .met ↔ fulfilled check_2b41c3236617_14 e :=
  met_iff check_2b41c3236617_14 e
example : tests check_2b41c3236617_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第十八条（节选）　园林绿化工程的设计、施工，应当执行园林绿化工程设计规范、施工规范，确保质量，并接受园林绿化主管部门及其委托单位的监督、检查和指导。
并列行为核对
-/
def check_09c8087cfe6e_18 : Rule := ⟨"园林绿化工程的设计、施工，", "执行园林绿化工程设计规范、施工规范，确保质量", .none, "接受园林绿化主管部门及其委托单位的监督、检查和指导"⟩
theorem rule_09c8087cfe6e_18 (e : Evidence) :
    review check_09c8087cfe6e_18 e = .met ↔ fulfilled check_09c8087cfe6e_18 e :=
  met_iff check_09c8087cfe6e_18 e
example : tests check_09c8087cfe6e_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第二十七条（节选）　经批准移植的树木，申请人应当将树木移植于适宜树木生长的绿地内，并严格执行树木移植操作规范，
并列行为核对
-/
def check_09c8087cfe6e_27 : Rule := ⟨"经批准移植的树木，申请人", "将树木移植于适宜树木生长的绿地内", .none, "严格执行树木移植操作规范"⟩
theorem rule_09c8087cfe6e_27 (e : Evidence) :
    review check_09c8087cfe6e_27 e = .met ↔ fulfilled check_09c8087cfe6e_27 e :=
  met_iff check_09c8087cfe6e_27 e
example : tests check_09c8087cfe6e_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第十七条（节选）　同一主体开发的结建式地下空间应当随其地表建筑一并取得地下空间建设用地使用权。
并列行为核对
-/
def check_0b453f2f8185_17 : Rule := ⟨"同一主体开发的结建式地下空间", "随其地表建筑一", .none, "取得地下空间建设用地使用权"⟩
theorem rule_0b453f2f8185_17 (e : Evidence) :
    review check_0b453f2f8185_17 e = .met ↔ fulfilled check_0b453f2f8185_17 e :=
  met_iff check_0b453f2f8185_17 e
example : tests check_0b453f2f8185_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第三十四条（节选）　列入市人民代表大会会议议程的法规案在交付表决前，提案人要求撤回的，应当说明理由，经大会主席团同意，并向大会报告，
并列行为核对
-/
def check_13842227fe27_34 : Rule := ⟨"列入市人民代表大会会议议程的法规案在交付表决前，提案人要求撤回的，", "说明理由，经大会主席团同意", .none, "向大会报告"⟩
theorem rule_13842227fe27_34 (e : Evidence) :
    review check_13842227fe27_34 e = .met ↔ fulfilled check_13842227fe27_34 e :=
  met_iff check_13842227fe27_34 e
example : tests check_13842227fe27_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第十一条（节选）　编制城市照明专项规划应当根据城市发展需要，兼顾城市自然地理风貌、历史人文特征、经济发展水平、夜间照明环境、市民需求和建设现状，划定城市照明重点建设区域、暗夜保护区域等，并对不同区域的照明效果和照明控制等提出分类规划要求。
并列行为核对
-/
def check_3c7f56a488ab_11 : Rule := ⟨"编制城市照明专项规划", "根据城市发展需要，兼顾城市自然地理风貌、历史人文特征、经济发展水平、夜间照明环境、市民需求和建设现状，划定城市照明重点建设区域、暗夜保护区域等", .none, "对不同区域的照明效果和照明控制等提出分类规划要求"⟩
theorem rule_3c7f56a488ab_11 (e : Evidence) :
    review check_3c7f56a488ab_11 e = .met ↔ fulfilled check_3c7f56a488ab_11 e :=
  met_iff check_3c7f56a488ab_11 e
example : tests check_3c7f56a488ab_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第三十七条（节选）　在已通过项目环境影响评价的城市轨道交通线路的两侧，建设噪声敏感建筑物，应当符合民用建筑隔声设计相关标准和要求，并按照规定间隔一定距离，
并列行为核对
-/
def check_41d7b33bcc53_37 : Rule := ⟨"在已通过项目环境影响评价的城市轨道交通线路的两侧，建设噪声敏感建筑物，", "符合民用建筑隔声设计相关标准和要求", .none, "按照规定间隔一定距离"⟩
theorem rule_41d7b33bcc53_37 (e : Evidence) :
    review check_41d7b33bcc53_37 e = .met ↔ fulfilled check_41d7b33bcc53_37 e :=
  met_iff check_41d7b33bcc53_37 e
example : tests check_41d7b33bcc53_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第十四条（节选）　集中式再生水利用设施应当配套建设输配水管网，并在取水口、排水口设置必要防护措施。
并列行为核对
-/
def check_c61c57343173_14 : Rule := ⟨"集中式再生水利用设施", "配套建设输配水管网", .none, "在取水口、排水口设置必要防护措施"⟩
theorem rule_c61c57343173_14 (e : Evidence) :
    review check_c61c57343173_14 e = .met ↔ fulfilled check_c61c57343173_14 e :=
  met_iff check_c61c57343173_14 e
example : tests check_c61c57343173_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第八条（节选）　市和区（市）县文物主管部门应当建立投诉、举报受理制度，及时查处相关违法行为、公布处理结果并对举报进行奖励。
并列行为核对
-/
def check_0dc2fec6ae05_8 : Rule := ⟨"市和区（市）县文物主管部门", "建立投诉、举报受理制度，及时查处相关违法行为、公布处理结果", .none, "对举报进行奖励"⟩
theorem rule_0dc2fec6ae05_8 (e : Evidence) :
    review check_0dc2fec6ae05_8 e = .met ↔ fulfilled check_0dc2fec6ae05_8 e :=
  met_iff check_0dc2fec6ae05_8 e
example : tests check_0dc2fec6ae05_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第四条（节选）　市和区(市)县人民政府应当把就业放在经济社会发展优先位置，把扩大就业作为经济和社会发展的重要目标纳人国民经济和社会发展规划，并制定促进就业的中长期规划和年度计划。
并列行为核对
-/
def check_b038cac912cf_4 : Rule := ⟨"市和区(市)县人民政府", "把就业放在经济社会发展优先位置，把扩大就业作为经济和社会发展的重要目标纳人国民经济和社会发展规划", .none, "制定促进就业的中长期规划和年度计划"⟩
theorem rule_b038cac912cf_4 (e : Evidence) :
    review check_b038cac912cf_4 e = .met ↔ fulfilled check_b038cac912cf_4 e :=
  met_iff check_b038cac912cf_4 e
example : tests check_b038cac912cf_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第四十七条（节选）　市和区(市)县人民政府应当建立被征地农民的失业保险制度并促进其就业。
并列行为核对
-/
def check_b038cac912cf_47 : Rule := ⟨"市和区(市)县人民政府", "建立被征地农民的失业保险制度", .none, "促进其就业"⟩
theorem rule_b038cac912cf_47 (e : Evidence) :
    review check_b038cac912cf_47 e = .met ↔ fulfilled check_b038cac912cf_47 e :=
  met_iff check_b038cac912cf_47 e
example : tests check_b038cac912cf_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第二十八条（节选）　依附城市道路设置的各类公共设施，应当集中设置在设施带内，并符合相关技术规范。
并列行为核对
-/
def check_9d62371b0773_28 : Rule := ⟨"依附城市道路设置的各类公共设施，", "集中设置在设施带内", .none, "符合相关技术规范"⟩
theorem rule_9d62371b0773_28 (e : Evidence) :
    review check_9d62371b0773_28 e = .met ↔ fulfilled check_9d62371b0773_28 e :=
  met_iff check_9d62371b0773_28 e
example : tests check_9d62371b0773_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第五条（节选）　产生建筑垃圾的单位和个人，应当承担处置建筑垃圾的责任，并按照有关规定交纳处置费用。
并列行为核对
-/
def check_56daf865b7ca_5 : Rule := ⟨"产生建筑垃圾的单位和个人，", "承担处置建筑垃圾的责任", .none, "按照有关规定交纳处置费用"⟩
theorem rule_56daf865b7ca_5 (e : Evidence) :
    review check_56daf865b7ca_5 e = .met ↔ fulfilled check_56daf865b7ca_5 e :=
  met_iff check_56daf865b7ca_5 e
example : tests check_56daf865b7ca_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第十六条（节选）　实施绿色施工的项目，建设单位应当将绿色施工相关费用纳入工程造价和招标文件，并明确建设工程绿色施工要求。
并列行为核对
-/
def check_d299359a93b4_16 : Rule := ⟨"实施绿色施工的项目，建设单位", "将绿色施工相关费用纳入工程造价和招标文件", .none, "明确建设工程绿色施工要求"⟩
theorem rule_d299359a93b4_16 (e : Evidence) :
    review check_d299359a93b4_16 e = .met ↔ fulfilled check_d299359a93b4_16 e :=
  met_iff check_d299359a93b4_16 e
example : tests check_d299359a93b4_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第八条（节选）　户外广告位和招牌位的设置应当符合专项规划要求并纳入建筑立面统一设计，
并列行为核对
-/
def check_1d3a7abe210d_8 : Rule := ⟨"户外广告位和招牌位的设置", "符合专项规划要求", .none, "纳入建筑立面统一设计"⟩
theorem rule_1d3a7abe210d_8 (e : Evidence) :
    review check_1d3a7abe210d_8 e = .met ↔ fulfilled check_1d3a7abe210d_8 e :=
  met_iff check_1d3a7abe210d_8 e
example : tests check_1d3a7abe210d_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文节选
第十四条（节选）　市和县（市、区）人民政府及有关部门应当推动有关证照的电子化应用，加强各类码、卡、证的服务融合，推动实现政务服务全流程网上办理、掌上办理，并保留必要的线下办事服务渠道，
并列行为核对
-/
def check_ebf144c54044_14 : Rule := ⟨"市和县（市、区）人民政府及有关部门", "推动有关证照的电子化应用，加强各类码、卡、证的服务融合，推动实现政务服务全流程网上办理、掌上办理", .none, "保留必要的线下办事服务渠道"⟩
theorem rule_ebf144c54044_14 (e : Evidence) :
    review check_ebf144c54044_14 e = .met ↔ fulfilled check_ebf144c54044_14 e :=
  met_iff check_ebf144c54044_14 e
example : tests check_ebf144c54044_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第三十五条（节选）　学校组织体育活动、竞赛，应当在安全的场所进行，并采取必要的安全防护措施。
并列行为核对
-/
def check_999769ae7558_35 : Rule := ⟨"学校组织体育活动、竞赛，", "在安全的场所进行", .none, "采取必要的安全防护措施"⟩
theorem rule_999769ae7558_35 (e : Evidence) :
    review check_999769ae7558_35 e = .met ↔ fulfilled check_999769ae7558_35 e :=
  met_iff check_999769ae7558_35 e
example : tests check_999769ae7558_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第十七条（节选）　本市应当统筹规划、建设、完善水环境、水生态、水文监测网络，并逐步实现生态环境、水行政、规划和自然资源、卫生健康等有关部门之间监测数据的共享。
并列行为核对
-/
def check_709a0cf85ff7_17 : Rule := ⟨"本市", "统筹规划、建设、完善水环境、水生态、水文监测网络", .none, "逐步实现生态环境、水行政、规划和自然资源、卫生健康等有关部门之间监测数据的共享"⟩
theorem rule_709a0cf85ff7_17 (e : Evidence) :
    review check_709a0cf85ff7_17 e = .met ↔ fulfilled check_709a0cf85ff7_17 e :=
  met_iff check_709a0cf85ff7_17 e
example : tests check_709a0cf85ff7_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第二十四条（节选）　法律援助机构对不属于本市受理范围的法律援助申请，应当告知申请人到有受理权的法律援助机构申请，并提供必要协助。
并列行为核对
-/
def check_05f22fa19209_24 : Rule := ⟨"法律援助机构对不属于本市受理范围的法律援助申请，", "告知申请人到有受理权的法律援助机构申请", .none, "提供必要协助"⟩
theorem rule_05f22fa19209_24 (e : Evidence) :
    review check_05f22fa19209_24 e = .met ↔ fulfilled check_05f22fa19209_24 e :=
  met_iff check_05f22fa19209_24 e
example : tests check_05f22fa19209_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第四十条（节选）　法律援助案件办结之日起三十日内，法律援助人员应当制作结案报告，并按照档案管理规定将法律援助过程中形成的法律文书、相关资料整理归档，
并列行为核对
-/
def check_05f22fa19209_40 : Rule := ⟨"法律援助案件办结之日起三十日内，法律援助人员", "制作结案报告", .none, "按照档案管理规定将法律援助过程中形成的法律文书、相关资料整理归档"⟩
theorem rule_05f22fa19209_40 (e : Evidence) :
    review check_05f22fa19209_40 e = .met ↔ fulfilled check_05f22fa19209_40 e :=
  met_iff check_05f22fa19209_40 e
example : tests check_05f22fa19209_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第二十三条（节选）　职业院校发布的招生广告、招生简章，应当真实合法，并报相应的教育、人社行政主管部门备案。
并列行为核对
-/
def check_76cf1a8fa0d1_23 : Rule := ⟨"职业院校发布的招生广告、招生简章，", "真实合法", .none, "报相应的教育、人社行政主管部门备案"⟩
theorem rule_76cf1a8fa0d1_23 (e : Evidence) :
    review check_76cf1a8fa0d1_23 e = .met ↔ fulfilled check_76cf1a8fa0d1_23 e :=
  met_iff check_76cf1a8fa0d1_23 e
example : tests check_76cf1a8fa0d1_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第二十三条（节选）　作出具体行政行为的，应当制作规范的法律文书，依法送达当事人，并告知当事人享有的权利。
并列行为核对
-/
def check_007131cf00a5_23 : Rule := ⟨"作出具体行政行为的，", "制作规范的法律文书，依法送达当事人", .none, "告知当事人享有的权利"⟩
theorem rule_007131cf00a5_23 (e : Evidence) :
    review check_007131cf00a5_23 e = .met ↔ fulfilled check_007131cf00a5_23 e :=
  met_iff check_007131cf00a5_23 e
example : tests check_007131cf00a5_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第十三条（节选）　邮政企业委托他人代办邮政普遍服务业务的，应当遵守关于经营邮政通信业务审批的规定，依法备案并接受邮政管理部门的监督。
并列行为核对
-/
def check_a05e978f9e4b_13 : Rule := ⟨"邮政企业委托他人代办邮政普遍服务业务的，", "遵守关于经营邮政通信业务审批的规定，依法备案", .none, "接受邮政管理部门的监督"⟩
theorem rule_a05e978f9e4b_13 (e : Evidence) :
    review check_a05e978f9e4b_13 e = .met ↔ fulfilled check_a05e978f9e4b_13 e :=
  met_iff check_a05e978f9e4b_13 e
example : tests check_a05e978f9e4b_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第十二条（节选）　食用农产品生产应当实行适期收获、屠宰、捕捞原则，并严格执行国家有关农业投入品使用安全间隔期和休药期的规定。
并列行为核对
-/
def check_1c42001855f0_12 : Rule := ⟨"食用农产品生产", "实行适期收获、屠宰、捕捞原则", .none, "严格执行国家有关农业投入品使用安全间隔期和休药期的规定"⟩
theorem rule_1c42001855f0_12 (e : Evidence) :
    review check_1c42001855f0_12 e = .met ↔ fulfilled check_1c42001855f0_12 e :=
  met_iff check_1c42001855f0_12 e
example : tests check_1c42001855f0_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
