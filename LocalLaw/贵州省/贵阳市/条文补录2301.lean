import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《贵阳市产业工人队伍服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060d399bd0189
原文节选
第十六条（节选）　工会应当推广运用创新工作室等载体，开展技术革新、技术创新、技术攻关、技术创造和其他群众性创新活动，并对产业工人的创新活动给予必要的支持。
并列行为核对
-/
def check_4877aba88b40_16 : Rule := ⟨"工会", "推广运用创新工作室等载体，开展技术革新、技术创新、技术攻关、技术创造和其他群众性创新活动", .none, "对产业工人的创新活动给予必要的支持"⟩
theorem rule_4877aba88b40_16 (e : Evidence) :
    review check_4877aba88b40_16 e = .met ↔ fulfilled check_4877aba88b40_16 e :=
  met_iff check_4877aba88b40_16 e
example : tests check_4877aba88b40_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文节选
第二十二条（节选）　住房租赁经纪机构、住房租赁企业发布的房源信息应当真实、合法，并将从业人员执业卡信息在其发布的信息中注明。
并列行为核对
-/
def check_ced654bb83db_22 : Rule := ⟨"住房租赁经纪机构、住房租赁企业发布的房源信息", "真实、合法", .none, "将从业人员执业卡信息在其发布的信息中注明"⟩
theorem rule_ced654bb83db_22 (e : Evidence) :
    review check_ced654bb83db_22 e = .met ↔ fulfilled check_ced654bb83db_22 e :=
  met_iff check_ced654bb83db_22 e
example : tests check_ced654bb83db_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文节选
第二十三条（节选）　市人民政府价格主管部门应当每3年对住宅区配套建设的停车场机动车停放服务收费标准进行调查，并向社会公布，
并列公开核对
-/
def check_c803c10c221d_23 : Rule := ⟨"市人民政府价格主管部门", "每3年对住宅区配套建设的停车场机动车停放服务收费标准进行调查", .audience "向社会", "公布"⟩
theorem rule_c803c10c221d_23 (e : Evidence) :
    review check_c803c10c221d_23 e = .met ↔ fulfilled check_c803c10c221d_23 e :=
  met_iff check_c803c10c221d_23 e
example : tests check_c803c10c221d_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文节选
第十四条（节选）　南明河流域严格实行排污许可制度，生态环境主管部门应当每月对南明河干流、支流的水质进行监测，并公布监测结果。
并列行为核对
-/
def check_2ff558437581_14 : Rule := ⟨"南明河流域严格实行排污许可制度，生态环境主管部门", "每月对南明河干流、支流的水质进行监测", .none, "公布监测结果"⟩
theorem rule_2ff558437581_14 (e : Evidence) :
    review check_2ff558437581_14 e = .met ↔ fulfilled check_2ff558437581_14 e :=
  met_iff check_2ff558437581_14 e
example : tests check_2ff558437581_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第十四条（节选）　行业主管部门、用水单位应当做好计划用水统计工作，建立健全用水原始记录和统计台账，并且定期向城市节水主管部门报送节约用水统计报表。
并列时效核对
-/
def check_09ed195d39de_14 : Rule := ⟨"行业主管部门、用水单位", "做好计划用水统计工作，建立健全用水原始记录和统计台账", .timing "定期", "向城市节水主管部门报送节约用水统计报表"⟩
theorem rule_09ed195d39de_14 (e : Evidence) :
    review check_09ed195d39de_14 e = .met ↔ fulfilled check_09ed195d39de_14 e :=
  met_iff check_09ed195d39de_14 e
example : tests check_09ed195d39de_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第四十三条（节选）　综合开发收益，应当依法纳入市国有资本经营预算管理，特许经营权协议有约定的按照约定执行，并接受市财政、审计部门的监督。
并列行为核对
-/
def check_eb030e4753ed_43 : Rule := ⟨"综合开发收益，", "依法纳入市国有资本经营预算管理，特许经营权协议有约定的按照约定执行", .none, "接受市财政、审计部门的监督"⟩
theorem rule_eb030e4753ed_43 (e : Evidence) :
    review check_eb030e4753ed_43 e = .met ↔ fulfilled check_eb030e4753ed_43 e :=
  met_iff check_eb030e4753ed_43 e
example : tests check_eb030e4753ed_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第十二条（节选）　各级人民政府和管委会应当按照划定的环境监管网格实施管理，建立责任清单，明确责任单位和责任人，并且向社会公示。
并列公开核对
-/
def check_660c78b131a2_12 : Rule := ⟨"各级人民政府和管委会", "按照划定的环境监管网格实施管理，建立责任清单，明确责任单位和责任人", .audience "向社会", "公示"⟩
theorem rule_660c78b131a2_12 (e : Evidence) :
    review check_660c78b131a2_12 e = .met ↔ fulfilled check_660c78b131a2_12 e :=
  met_iff check_660c78b131a2_12 e
example : tests check_660c78b131a2_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第十五条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者应当安装主要大气污染物排放自动监测设备并且保证正常运行，
并列行为核对
-/
def check_660c78b131a2_15 : Rule := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者", "安装主要大气污染物排放自动监测设备", .none, "保证正常运行"⟩
theorem rule_660c78b131a2_15 (e : Evidence) :
    review check_660c78b131a2_15 e = .met ↔ fulfilled check_660c78b131a2_15 e :=
  met_iff check_660c78b131a2_15 e
example : tests check_660c78b131a2_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第二十二条（节选）　因特殊情况需要提前挖掘的，应当经县级以上人民政府批准，按照本办法第二十一条的规定办理审批手续，并且缴纳３倍的挖掘修复费。
并列行为核对
-/
def check_4af20b95db40_22 : Rule := ⟨"因特殊情况需要提前挖掘的，", "经县级以上人民政府批准，按照本办法第二十一条的规定办理审批手续", .none, "缴纳３倍的挖掘修复费"⟩
theorem rule_4af20b95db40_22 (e : Evidence) :
    review check_4af20b95db40_22 e = .met ↔ fulfilled check_4af20b95db40_22 e :=
  met_iff check_4af20b95db40_22 e
example : tests check_4af20b95db40_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市志愿服务保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf2835796cbe
原文节选
第十一条（节选）　志愿服务组织、提供志愿服务的其他组织应当依法建立志愿者服务管理制度，在志愿者提供服务过程中给予指导、协调、监督，并建立服务对象对志愿者的服务质量反馈机制。
并列行为核对
-/
def check_ef55b5288561_11 : Rule := ⟨"志愿服务组织、提供志愿服务的其他组织", "依法建立志愿者服务管理制度，在志愿者提供服务过程中给予指导、协调、监督", .none, "建立服务对象对志愿者的服务质量反馈机制"⟩
theorem rule_ef55b5288561_11 (e : Evidence) :
    review check_ef55b5288561_11 e = .met ↔ fulfilled check_ef55b5288561_11 e :=
  met_iff check_ef55b5288561_11 e
example : tests check_ef55b5288561_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第十七条（节选）　确需在湿地公园引入外来物种的，湿地公园管理机构应当依法报有关主管部门审批，并且建立外来物种的信息系统，
并列行为核对
-/
def check_c73f9a51d1e1_17 : Rule := ⟨"确需在湿地公园引入外来物种的，湿地公园管理机构", "依法报有关主管部门审批", .none, "建立外来物种的信息系统"⟩
theorem rule_c73f9a51d1e1_17 (e : Evidence) :
    review check_c73f9a51d1e1_17 e = .met ↔ fulfilled check_c73f9a51d1e1_17 e :=
  met_iff check_c73f9a51d1e1_17 e
example : tests check_c73f9a51d1e1_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文节选
第三十三条（节选）　利用财政性资金设立的科研机构、高等学校应当制定转化科技成果收益分配和内部管理制度，并在本单位公开；
并列行为核对
-/
def check_8cbb6ac70293_33 : Rule := ⟨"利用财政性资金设立的科研机构、高等学校", "制定转化科技成果收益分配和内部管理制度", .none, "在本单位公开"⟩
theorem rule_8cbb6ac70293_33 (e : Evidence) :
    review check_8cbb6ac70293_33 e = .met ↔ fulfilled check_8cbb6ac70293_33 e :=
  met_iff check_8cbb6ac70293_33 e
example : tests check_8cbb6ac70293_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第十七条（节选）　绿化工程设计方案，应当依法委托具有相应资质的设计单位编制，并符合绿化专项规划和相关设计规范、技术标准。
并列行为核对
-/
def check_43158a6b936e_17 : Rule := ⟨"绿化工程设计方案，", "依法委托具有相应资质的设计单位编制", .none, "符合绿化专项规划和相关设计规范、技术标准"⟩
theorem rule_43158a6b936e_17 (e : Evidence) :
    review check_43158a6b936e_17 e = .met ↔ fulfilled check_43158a6b936e_17 e :=
  met_iff check_43158a6b936e_17 e
example : tests check_43158a6b936e_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第十七条（节选）　街道办事处应当了解掌握辖区有关民生保障需求，组织落实相关规定，为辖区居民提供便捷服务，并配合做好社会救助和帮扶工作，
并列行为核对
-/
def check_84d00649208b_17 : Rule := ⟨"街道办事处", "了解掌握辖区有关民生保障需求，组织落实相关规定，为辖区居民提供便捷服务", .none, "配合做好社会救助和帮扶工作"⟩
theorem rule_84d00649208b_17 (e : Evidence) :
    review check_84d00649208b_17 e = .met ↔ fulfilled check_84d00649208b_17 e :=
  met_iff check_84d00649208b_17 e
example : tests check_84d00649208b_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第二十八条（节选）　街道办事处应当使用市社会治理指挥调度平台加强网格化服务管理，并对该平台反馈的问题及时解决，
并列行为核对
-/
def check_84d00649208b_28 : Rule := ⟨"街道办事处", "使用市社会治理指挥调度平台加强网格化服务管理", .none, "对该平台反馈的问题及时解决"⟩
theorem rule_84d00649208b_28 (e : Evidence) :
    review check_84d00649208b_28 e = .met ↔ fulfilled check_84d00649208b_28 e :=
  met_iff check_84d00649208b_28 e
example : tests check_84d00649208b_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第二十二条（节选）　青岩古镇保护范围内建设电力、通信、有线电视、供排水、消防、燃气等设施，对保护对象可能造成影响的，施工单位应当采取保护措施，并告知古镇管理机构派员到场指导和监督。
并列行为核对
-/
def check_d95d3177fdf7_22 : Rule := ⟨"青岩古镇保护范围内建设电力、通信、有线电视、供排水、消防、燃气等设施，对保护对象可能造成影响的，施工单位", "采取保护措施", .none, "告知古镇管理机构派员到场指导和监督"⟩
theorem rule_d95d3177fdf7_22 (e : Evidence) :
    review check_d95d3177fdf7_22 e = .met ↔ fulfilled check_d95d3177fdf7_22 e :=
  met_iff check_d95d3177fdf7_22 e
example : tests check_d95d3177fdf7_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第二十七条（节选）　制定、修改有关综保区管理服务的政策、制度，应当公开征求意见，并且按照程序公布实施。
并列行为核对
-/
def check_61a23c41406f_27 : Rule := ⟨"制定、修改有关综保区管理服务的政策、制度，", "公开征求意见", .none, "按照程序公布实施"⟩
theorem rule_61a23c41406f_27 (e : Evidence) :
    review check_61a23c41406f_27 e = .met ↔ fulfilled check_61a23c41406f_27 e :=
  met_iff check_61a23c41406f_27 e
example : tests check_61a23c41406f_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
