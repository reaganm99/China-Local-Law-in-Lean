import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第十七条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_578ea3df8164_17 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_578ea3df8164_17 (e : Evidence) :
    review check_578ea3df8164_17 e = .met ↔ fulfilled check_578ea3df8164_17 e :=
  met_iff check_578ea3df8164_17 e
example : tests check_578ea3df8164_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第三十七条（节选）　城市管理行政主管部门、街道办事处、镇（乡）人民政府，应当按照规划在街巷、居住区设置公共信息栏，供市民发布信息，并负责日常管理和保洁。
并列行为核对
-/
def check_2b7615f24642_37 : Rule := ⟨"城市管理行政主管部门、街道办事处、镇（乡）人民政府，", "按照规划在街巷、居住区设置公共信息栏，供市民发布信息", .none, "负责日常管理和保洁"⟩
theorem rule_2b7615f24642_37 (e : Evidence) :
    review check_2b7615f24642_37 e = .met ↔ fulfilled check_2b7615f24642_37 e :=
  met_iff check_2b7615f24642_37 e
example : tests check_2b7615f24642_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第五十七条（节选）　产生医疗废物的医疗卫生机构应当委托具有环境卫生资质单位实施收集、清运和集中处理，并在市级以上人民政府指定的地点消纳处理，
并列行为核对
-/
def check_2b7615f24642_57 : Rule := ⟨"产生医疗废物的医疗卫生机构", "委托具有环境卫生资质单位实施收集、清运和集中处理", .none, "在市级以上人民政府指定的地点消纳处理"⟩
theorem rule_2b7615f24642_57 (e : Evidence) :
    review check_2b7615f24642_57 e = .met ↔ fulfilled check_2b7615f24642_57 e :=
  met_iff check_2b7615f24642_57 e
example : tests check_2b7615f24642_57 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第二十条（节选）　市、县（市、区）人民政府及有关部门应当积极创造条件，逐步扩大向居住证持有人提供公共服务和便利的范围、提高相应标准，并定期向社会公布。
并列时效核对
-/
def check_6a37607592b5_20 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "积极创造条件，逐步扩大向居住证持有人提供公共服务和便利的范围、提高相应标准", .timing "定期", "向社会公布"⟩
theorem rule_6a37607592b5_20 (e : Evidence) :
    review check_6a37607592b5_20 e = .met ↔ fulfilled check_6a37607592b5_20 e :=
  met_iff check_6a37607592b5_20 e
example : tests check_6a37607592b5_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第十八条（节选）　与市政设施连接的专用道路、桥涵、照明设施，产权单位应当按照市政设施养护维修的技术规范养护、维修，并接受市政设施行政主管部门的监督管理。
并列行为核对
-/
def check_5357dddde63f_18 : Rule := ⟨"与市政设施连接的专用道路、桥涵、照明设施，产权单位", "按照市政设施养护维修的技术规范养护、维修", .none, "接受市政设施行政主管部门的监督管理"⟩
theorem rule_5357dddde63f_18 (e : Evidence) :
    review check_5357dddde63f_18 e = .met ↔ fulfilled check_5357dddde63f_18 e :=
  met_iff check_5357dddde63f_18 e
example : tests check_5357dddde63f_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第十七条（节选）　市级精神文明建设指导机构及其委托的单位，应当按照国家规定的标准，将信息数据录入志愿服务信息系统平台，并逐步实现志愿者实名注册、志愿服务记录与查询、志愿服务记录异地转移接续、志愿服务组织管理、志愿服务需求发布和项目对接的信息化管理。
并列行为核对
-/
def check_b4b6f1ff7d0c_17 : Rule := ⟨"市级精神文明建设指导机构及其委托的单位，", "按照国家规定的标准，将信息数据录入志愿服务信息系统平台", .none, "逐步实现志愿者实名注册、志愿服务记录与查询、志愿服务记录异地转移接续、志愿服务组织管理、志愿服务需求发布和项目对接的信息化管理"⟩
theorem rule_b4b6f1ff7d0c_17 (e : Evidence) :
    review check_b4b6f1ff7d0c_17 e = .met ↔ fulfilled check_b4b6f1ff7d0c_17 e :=
  met_iff check_b4b6f1ff7d0c_17 e
example : tests check_b4b6f1ff7d0c_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市新型墙体材料与建筑保温材料促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962
原文节选
第九条（节选）　新型墙体材料与建筑保温材料经营单位应当严格执行进货验收制度，建立进货台账和销售台账，并向买受人提供产品合格证和使用说明书。
并列行为核对
-/
def check_7c5832d1aa36_9 : Rule := ⟨"新型墙体材料与建筑保温材料经营单位", "严格执行进货验收制度，建立进货台账和销售台账", .none, "向买受人提供产品合格证和使用说明书"⟩
theorem rule_7c5832d1aa36_9 (e : Evidence) :
    review check_7c5832d1aa36_9 e = .met ↔ fulfilled check_7c5832d1aa36_9 e :=
  met_iff check_7c5832d1aa36_9 e
example : tests check_7c5832d1aa36_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市新型墙体材料与建筑保温材料促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962
原文节选
第十三条（节选）　房地产开发企业销售商品房，应当向买受人明示所售商品房的能源消耗指标、节能措施和保护要求、保温工程保修期等文字信息，并在房屋买卖合同、住宅质量保证书和住宅使用说明书中载明上述信息，
并列行为核对
-/
def check_7c5832d1aa36_13 : Rule := ⟨"房地产开发企业销售商品房，", "向买受人明示所售商品房的能源消耗指标、节能措施和保护要求、保温工程保修期等文字信息", .none, "在房屋买卖合同、住宅质量保证书和住宅使用说明书中载明上述信息"⟩
theorem rule_7c5832d1aa36_13 (e : Evidence) :
    review check_7c5832d1aa36_13 e = .met ↔ fulfilled check_7c5832d1aa36_13 e :=
  met_iff check_7c5832d1aa36_13 e
example : tests check_7c5832d1aa36_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第十六条（节选）　村（居）民委员会和学校、医院、社区、工矿企业、建筑工地等应当明确一名以上气象信息员，并负责传递预警信息，
并列行为核对
-/
def check_f1b305a135e4_16 : Rule := ⟨"村（居）民委员会和学校、医院、社区、工矿企业、建筑工地等", "明确一名以上气象信息员", .none, "负责传递预警信息"⟩
theorem rule_f1b305a135e4_16 (e : Evidence) :
    review check_f1b305a135e4_16 e = .met ↔ fulfilled check_f1b305a135e4_16 e :=
  met_iff check_f1b305a135e4_16 e
example : tests check_f1b305a135e4_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第十八条（节选）　市、县级人民政府应当组织有关部门制定气象探测环境和设施保护专项规划，划定气象探测环境保护范围并设立显著警示标志，
并列行为核对
-/
def check_f1b305a135e4_18 : Rule := ⟨"市、县级人民政府", "组织有关部门制定气象探测环境和设施保护专项规划，划定气象探测环境保护范围", .none, "设立显著警示标志"⟩
theorem rule_f1b305a135e4_18 (e : Evidence) :
    review check_f1b305a135e4_18 e = .met ↔ fulfilled check_f1b305a135e4_18 e :=
  met_iff check_f1b305a135e4_18 e
example : tests check_f1b305a135e4_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第二十一条（节选）　灾害性天气警报和气象灾害预警信号应当直接从气象主管机构所属的气象台（站）获得，并标明发布气象台（站）的名称和发布时间。
并列行为核对
-/
def check_f1b305a135e4_21 : Rule := ⟨"灾害性天气警报和气象灾害预警信号", "直接从气象主管机构所属的气象台（站）获得", .none, "标明发布气象台（站）的名称和发布时间"⟩
theorem rule_f1b305a135e4_21 (e : Evidence) :
    review check_f1b305a135e4_21 e = .met ↔ fulfilled check_f1b305a135e4_21 e :=
  met_iff check_f1b305a135e4_21 e
example : tests check_f1b305a135e4_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第十条（节选）　在滏阳河及两侧建设水工程，其工程可行性研究报告报请批准前，市和县（区）人民政府水行政主管部门应当按照管理权限对水工程的建设是否符合滏阳河河道治理规划进行审查并签署意见。
并列行为核对
-/
def check_f146e5a771be_10 : Rule := ⟨"在滏阳河及两侧建设水工程，其工程可行性研究报告报请批准前，市和县（区）人民政府水行政主管部门", "按照管理权限对水工程的建设是否符合滏阳河河道治理规划进行审查", .none, "签署意见"⟩
theorem rule_f146e5a771be_10 (e : Evidence) :
    review check_f146e5a771be_10 e = .met ↔ fulfilled check_f146e5a771be_10 e :=
  met_iff check_f146e5a771be_10 e
example : tests check_f146e5a771be_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第二十四条（节选）　取用滏阳河水，应当报经市人民政府水行政主管部门审查批准，领取取水许可证，并按规定缴纳用水费用。
并列行为核对
-/
def check_f146e5a771be_24 : Rule := ⟨"取用滏阳河水，", "报经市人民政府水行政主管部门审查批准，领取取水许可证", .none, "按规定缴纳用水费用"⟩
theorem rule_f146e5a771be_24 (e : Evidence) :
    review check_f146e5a771be_24 e = .met ↔ fulfilled check_f146e5a771be_24 e :=
  met_iff check_f146e5a771be_24 e
example : tests check_f146e5a771be_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第十九条（节选）　举办大型商业、文化、体育、教育、公益等人员聚集活动，活动场所及附近公共厕所不能满足如厕需求的，举办者应当设置环保移动公共厕所，按照标准做好保洁服务，并在活动结束后及时撤除。
并列行为核对
-/
def check_6106e8ddad70_19 : Rule := ⟨"举办大型商业、文化、体育、教育、公益等人员聚集活动，活动场所及附近公共厕所不能满足如厕需求的，举办者", "设置环保移动公共厕所，按照标准做好保洁服务", .none, "在活动结束后及时撤除"⟩
theorem rule_6106e8ddad70_19 (e : Evidence) :
    review check_6106e8ddad70_19 e = .met ↔ fulfilled check_6106e8ddad70_19 e :=
  met_iff check_6106e8ddad70_19 e
example : tests check_6106e8ddad70_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第三十一条（节选）　电梯检验机构及其从业人员应当依法开展检验、安全评估工作，客观、公正、及时出具检验报告，并且对检验结果和鉴定结论负责。
并列行为核对
-/
def check_27b225a0a9f6_31 : Rule := ⟨"电梯检验机构及其从业人员", "依法开展检验、安全评估工作，客观、公正、及时出具检验报告", .none, "对检验结果和鉴定结论负责"⟩
theorem rule_27b225a0a9f6_31 (e : Evidence) :
    review check_27b225a0a9f6_31 e = .met ↔ fulfilled check_27b225a0a9f6_31 e :=
  met_iff check_27b225a0a9f6_31 e
example : tests check_27b225a0a9f6_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
原文节选
第十四条（节选）　列入名录的陶瓷文化资源仍在生产、使用的，所有人、管理人和使用人应当建立生产、使用档案，合理利用，并采取有效保护措施，
并列行为核对
-/
def check_d3dc80683c58_14 : Rule := ⟨"列入名录的陶瓷文化资源仍在生产、使用的，所有人、管理人和使用人", "建立生产、使用档案，合理利用", .none, "采取有效保护措施"⟩
theorem rule_d3dc80683c58_14 (e : Evidence) :
    review check_d3dc80683c58_14 e = .met ↔ fulfilled check_d3dc80683c58_14 e :=
  met_iff check_d3dc80683c58_14 e
example : tests check_d3dc80683c58_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb
原文节选
第十六条（节选）　预防单位及其部门负责人进行年度述职时，应当把预防职务犯罪工作列为一项内容，接受民主评议，并将述职评议结果归入人事档案。
并列行为核对
-/
def check_a6cfcb8bb40d_16 : Rule := ⟨"预防单位及其部门负责人进行年度述职时，", "把预防职务犯罪工作列为一项内容，接受民主评议", .none, "将述职评议结果归入人事档案"⟩
theorem rule_a6cfcb8bb40d_16 (e : Evidence) :
    review check_a6cfcb8bb40d_16 e = .met ↔ fulfilled check_a6cfcb8bb40d_16 e :=
  met_iff check_a6cfcb8bb40d_16 e
example : tests check_a6cfcb8bb40d_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
