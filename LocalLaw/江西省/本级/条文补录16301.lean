import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第四十二条（节选）　违反本条例第二十七条规定的，除依法承担民事责任外，由省、设区的市人民政府管理专利工作的部门依照下列规定处理：（一）违反第一项规定的，责令行为人立即停止制造或者使用该专利方法，销毁制造侵权产品的专用设备、模具，并且不得销售、使用尚未售出的侵权产品或者未经许可使用专利方法直接获得的产品，不得以任何形式将该产品投放市场。（二）违反第二项规定的，责令行为人立即停止销售或者许诺销售，并且不得使用尚未售出的侵权产品或者以任何形式将其投放市场。
按引导语核对前两项的归属
-/
def check_a0df11f840b3_42 : Rule :=
  ⟨"违反本条例第二十七条规定的，除依法承担民事责任外，由省、设区的市人民政府管理专利工作的部门依照下列规定处理", .member, "违反第一项规定的，责令行为人立即停止制造或者使用该专利方法，销毁制造侵权产品的专用设备、模具，并且不得销售、使用尚未售出的侵权产品或者未经许可使用专利方法直接获得的产品，不得以任何形式将该产品投放市场", "违反第二项规定的，责令行为人立即停止销售或者许诺销售，并且不得使用尚未售出的侵权产品或者以任何形式将其投放市场"⟩
theorem rule_a0df11f840b3_42 (e : Evidence) (i : Position) :
    review check_a0df11f840b3_42 e i = .listed ↔
    e.applies check_a0df11f840b3_42 i (words check_a0df11f840b3_42 i) = .yes ∧
    e.fact check_a0df11f840b3_42 i (words check_a0df11f840b3_42 i) = .yes :=
  positive_iff check_a0df11f840b3_42 e i
example : tests check_a0df11f840b3_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第五十三条（节选）　依法开展下列与中医药有关的评审、评估、鉴定活动，应当成立中医药评审、评估、鉴定的专门组织，或者以中医药专家为主组织开展：（一）中医药专业技术资格评审；（二）中医药科研项目的立项评审、中期考核、成果鉴定；
按引导语核对前两项的归属
-/
def check_6d8b49744c72_53 : Rule :=
  ⟨"依法开展下列与中医药有关的评审、评估、鉴定活动，应当成立中医药评审、评估、鉴定的专门组织，或者以中医药专家为主组织开展", .member, "中医药专业技术资格评审", "中医药科研项目的立项评审、中期考核、成果鉴定"⟩
theorem rule_6d8b49744c72_53 (e : Evidence) (i : Position) :
    review check_6d8b49744c72_53 e i = .listed ↔
    e.applies check_6d8b49744c72_53 i (words check_6d8b49744c72_53 i) = .yes ∧
    e.fact check_6d8b49744c72_53 i (words check_6d8b49744c72_53 i) = .yes :=
  positive_iff check_6d8b49744c72_53 e i
example : tests check_6d8b49744c72_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第十条（节选）　实施产品质量监督检验依照下列依据：（一）国家标准、行业标准、地方标准或者依法备案的企业标准；（二）产品应当具备的使用性能，但是对产品存在使用性能的瑕疵作出说明的除外；
按引导语核对前两项的归属
-/
def check_4fa737f7272e_10 : Rule :=
  ⟨"实施产品质量监督检验依照下列依据", .member, "国家标准、行业标准、地方标准或者依法备案的企业标准", "产品应当具备的使用性能，但是对产品存在使用性能的瑕疵作出说明的除外"⟩
theorem rule_4fa737f7272e_10 (e : Evidence) (i : Position) :
    review check_4fa737f7272e_10 e i = .listed ↔
    e.applies check_4fa737f7272e_10 i (words check_4fa737f7272e_10 i) = .yes ∧
    e.fact check_4fa737f7272e_10 i (words check_4fa737f7272e_10 i) = .yes :=
  positive_iff check_4fa737f7272e_10 e i
example : tests check_4fa737f7272e_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省人民代表大会常务委员会关于政府规章设定罚款限额的规定》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0e45163ae4
原文节选
第三条（节选）　政府规章设定罚款限额按下列规定执行：（一）对公民违反行政管理秩序的行为，设定罚款不超过五百元，但对直接关系人身健康、生命财产安全以及直接涉及国家安全、生态环境保护、历史文化保护、有限自然资源开发利用方面的违反行政管理秩序的行为，从事经营活动的，设定罚款不超过五万元；非经营活动的，设定罚款不超过三万元。（二）对法人或者其他组织违反行政管理秩序的行为，设定罚款不超过三万元，但对直接关系人身健康、生命财产安全以及直接涉及国家安全、生态环境保护、历史文化保护、有限自然资源开发利用方面的违反行政管理秩序的行为，从事经营活动的，设定罚款不超过二十万元；非经营活动的，设定罚款不超过十万元。
按引导语核对前两项的归属
-/
def check_e2e202db301c_3 : Rule :=
  ⟨"政府规章设定罚款限额按下列规定执行", .member, "对公民违反行政管理秩序的行为，设定罚款不超过五百元，但对直接关系人身健康、生命财产安全以及直接涉及国家安全、生态环境保护、历史文化保护、有限自然资源开发利用方面的违反行政管理秩序的行为，从事经营活动的，设定罚款不超过五万元；非经营活动的，设定罚款不超过三万元", "对法人或者其他组织违反行政管理秩序的行为，设定罚款不超过三万元，但对直接关系人身健康、生命财产安全以及直接涉及国家安全、生态环境保护、历史文化保护、有限自然资源开发利用方面的违反行政管理秩序的行为，从事经营活动的，设定罚款不超过二十万元；非经营活动的，设定罚款不超过十万元"⟩
theorem rule_e2e202db301c_3 (e : Evidence) (i : Position) :
    review check_e2e202db301c_3 e i = .listed ↔
    e.applies check_e2e202db301c_3 i (words check_e2e202db301c_3 i) = .yes ∧
    e.fact check_e2e202db301c_3 i (words check_e2e202db301c_3 i) = .yes :=
  positive_iff check_e2e202db301c_3 e i
example : tests check_e2e202db301c_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa60c153b76
原文节选
第九条（节选）　常委会组成人员因故不能出席会议，需按照下列程序办理请假手续：（一）不能出席会议或者不能出席全体会议、联组会议的，一般应当在会议召开三个工作日前向常委会办公厅提出，报常委会主任或者主持日常工作的副主任批准。（二）会议期间，不能出席分组会议两次以上的，一般应当在会议召开半天前向常委会办公厅提出，报常委会主持日常工作的副主任批准；临时不能出席分组会议的，经本组召集人批准后报常委会办公厅备案。
按引导语核对前两项的归属
-/
def check_5ba45952ac7b_9 : Rule :=
  ⟨"常委会组成人员因故不能出席会议，需按照下列程序办理请假手续", .member, "不能出席会议或者不能出席全体会议、联组会议的，一般应当在会议召开三个工作日前向常委会办公厅提出，报常委会主任或者主持日常工作的副主任批准", "会议期间，不能出席分组会议两次以上的，一般应当在会议召开半天前向常委会办公厅提出，报常委会主持日常工作的副主任批准；临时不能出席分组会议的，经本组召集人批准后报常委会办公厅备案"⟩
theorem rule_5ba45952ac7b_9 (e : Evidence) (i : Position) :
    review check_5ba45952ac7b_9 e i = .listed ↔
    e.applies check_5ba45952ac7b_9 i (words check_5ba45952ac7b_9 i) = .yes ∧
    e.fact check_5ba45952ac7b_9 i (words check_5ba45952ac7b_9 i) = .yes :=
  positive_iff check_5ba45952ac7b_9 e i
example : tests check_5ba45952ac7b_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第四十四条（节选）　企业违反本条例规定，有下列侵犯职工劳动权益情形的，企业工会应当代表职工与企业交涉，要求企业采取措施予以改正；企业应当予以研究处理，并向企业工会作出答复；企业拒不改正的，企业工会可以请求当地人民政府依法作出处理：（一）克扣、擅自降低或者无故拖欠职工工资报酬的；（二）不提供劳动安全卫生条件的；
按引导语核对前两项的归属
-/
def check_12f2dd1ceadb_44 : Rule :=
  ⟨"企业违反本条例规定，有下列侵犯职工劳动权益情形的，企业工会应当代表职工与企业交涉，要求企业采取措施予以改正；企业应当予以研究处理，并向企业工会作出答复；企业拒不改正的，企业工会可以请求当地人民政府依法作出处理", .member, "克扣、擅自降低或者无故拖欠职工工资报酬的", "不提供劳动安全卫生条件的"⟩
theorem rule_12f2dd1ceadb_44 (e : Evidence) (i : Position) :
    review check_12f2dd1ceadb_44 e i = .listed ↔
    e.applies check_12f2dd1ceadb_44 i (words check_12f2dd1ceadb_44 i) = .yes ∧
    e.fact check_12f2dd1ceadb_44 i (words check_12f2dd1ceadb_44 i) = .yes :=
  positive_iff check_12f2dd1ceadb_44 e i
example : tests check_12f2dd1ceadb_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第六十七条（节选）　机关、单位及其工作人员在优化营商环境工作中，有下列情形之一的，由有关部门责令改正；情节严重的，依法追究责任：（一）擅自改变依法作出的规划、行政决定的；（二）未按照法定权限制定、实施招商引资优惠政策的；
按引导语核对前两项的归属
-/
def check_abfeea60a4d5_67 : Rule :=
  ⟨"机关、单位及其工作人员在优化营商环境工作中，有下列情形之一的，由有关部门责令改正；情节严重的，依法追究责任", .member, "擅自改变依法作出的规划、行政决定的", "未按照法定权限制定、实施招商引资优惠政策的"⟩
theorem rule_abfeea60a4d5_67 (e : Evidence) (i : Position) :
    review check_abfeea60a4d5_67 e i = .listed ↔
    e.applies check_abfeea60a4d5_67 i (words check_abfeea60a4d5_67 i) = .yes ∧
    e.fact check_abfeea60a4d5_67 i (words check_abfeea60a4d5_67 i) = .yes :=
  positive_iff check_abfeea60a4d5_67 e i
example : tests check_abfeea60a4d5_67 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第六十八条（节选）　对在优化营商环境工作中出现失误或者偏差，符合下列容错情形、条件之一的，应当予以免责或者减轻责任：（一）符合国家和本省决策部署精神，有利于改革创新和发展大局的；（二）在法治框架内先行先试的；
按引导语核对前两项的归属
-/
def check_abfeea60a4d5_68 : Rule :=
  ⟨"对在优化营商环境工作中出现失误或者偏差，符合下列容错情形、条件之一的，应当予以免责或者减轻责任", .member, "符合国家和本省决策部署精神，有利于改革创新和发展大局的", "在法治框架内先行先试的"⟩
theorem rule_abfeea60a4d5_68 (e : Evidence) (i : Position) :
    review check_abfeea60a4d5_68 e i = .listed ↔
    e.applies check_abfeea60a4d5_68 i (words check_abfeea60a4d5_68 i) = .yes ∧
    e.fact check_abfeea60a4d5_68 i (words check_abfeea60a4d5_68 i) = .yes :=
  positive_iff check_abfeea60a4d5_68 e i
example : tests check_abfeea60a4d5_68 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第二十五条（节选）　在传统村落保护范围内禁止进行下列违反保护发展规划的活动：（一）开山、采石、取土、开矿、毁林开荒、填湖造地等破坏传统格局和历史风貌的活动；（二）占用保护发展规划确定保留的园林绿地、河湖水域、塔桥亭阁、堤坝涵洞、道路等；
按引导语核对前两项禁止事项
-/
def check_ec49ceb88006_25 : Rule :=
  ⟨"在传统村落保护范围内禁止进行下列违反保护发展规划的活动", .ban, "开山、采石、取土、开矿、毁林开荒、填湖造地等破坏传统格局和历史风貌的活动", "占用保护发展规划确定保留的园林绿地、河湖水域、塔桥亭阁、堤坝涵洞、道路等"⟩
theorem rule_ec49ceb88006_25 (e : Evidence) (i : Position) :
    review check_ec49ceb88006_25 e i = .prohibited ↔
    e.applies check_ec49ceb88006_25 i (words check_ec49ceb88006_25 i) = .yes ∧
    e.fact check_ec49ceb88006_25 i (words check_ec49ceb88006_25 i) = .yes :=
  positive_iff check_ec49ceb88006_25 e i
example : tests check_ec49ceb88006_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第二十五条（节选）　科技成果完成方和他方合作进行科技成果转化，属技术开发性质的，转化后知识产权的归属与分享，由合同约定；合同未作约定的，按下列规定办理：（一）转化前未就该项成果申请专利的，转化后申请专利的权利，归合作转化各方共有。（二）转化前完成方已就该项成果申请专利，专利批准后，其他合作方有实施的权利；合作转化作出重大创新，构成一项新的发明创造的，就该新发明创造申请专利的权利归合作各方共有。
按引导语核对前两项的归属
-/
def check_496b06ea21d0_25 : Rule :=
  ⟨"科技成果完成方和他方合作进行科技成果转化，属技术开发性质的，转化后知识产权的归属与分享，由合同约定；合同未作约定的，按下列规定办理", .member, "转化前未就该项成果申请专利的，转化后申请专利的权利，归合作转化各方共有", "转化前完成方已就该项成果申请专利，专利批准后，其他合作方有实施的权利；合作转化作出重大创新，构成一项新的发明创造的，就该新发明创造申请专利的权利归合作各方共有"⟩
theorem rule_496b06ea21d0_25 (e : Evidence) (i : Position) :
    review check_496b06ea21d0_25 e i = .listed ↔
    e.applies check_496b06ea21d0_25 i (words check_496b06ea21d0_25 i) = .yes ∧
    e.fact check_496b06ea21d0_25 i (words check_496b06ea21d0_25 i) = .yes :=
  positive_iff check_496b06ea21d0_25 e i
example : tests check_496b06ea21d0_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第七条（节选）　证明书持证人由军人遗属协商确定，协商结果以书面形式告知发证机关；协商不成的，按照下列顺序核发：（一）父母（抚养人）；（二）配偶；
按引导语核对前两项的归属
-/
def check_4fc0fa2ae057_7 : Rule :=
  ⟨"证明书持证人由军人遗属协商确定，协商结果以书面形式告知发证机关；协商不成的，按照下列顺序核发", .member, "父母（抚养人）", "配偶"⟩
theorem rule_4fc0fa2ae057_7 (e : Evidence) (i : Position) :
    review check_4fc0fa2ae057_7 e i = .listed ↔
    e.applies check_4fc0fa2ae057_7 i (words check_4fc0fa2ae057_7 i) = .yes ∧
    e.fact check_4fc0fa2ae057_7 i (words check_4fc0fa2ae057_7 i) = .yes :=
  positive_iff check_4fc0fa2ae057_7 e i
example : tests check_4fc0fa2ae057_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第三十五条（节选）　对下列抚恤优待对象，其户籍所在地的县级人民政府应当优先纳入城乡社会救助制度保障范围，给予适当救助：（一）依靠定期抚恤金生活仍有困难的烈士遗属、因公牺牲军人遗属、病故军人遗属；（二）依靠残疾抚恤金生活仍有困难的残疾军人；
按引导语核对前两项的归属
-/
def check_4fc0fa2ae057_35 : Rule :=
  ⟨"对下列抚恤优待对象，其户籍所在地的县级人民政府应当优先纳入城乡社会救助制度保障范围，给予适当救助", .member, "依靠定期抚恤金生活仍有困难的烈士遗属、因公牺牲军人遗属、病故军人遗属", "依靠残疾抚恤金生活仍有困难的残疾军人"⟩
theorem rule_4fc0fa2ae057_35 (e : Evidence) (i : Position) :
    review check_4fc0fa2ae057_35 e i = .listed ↔
    e.applies check_4fc0fa2ae057_35 i (words check_4fc0fa2ae057_35 i) = .yes ∧
    e.fact check_4fc0fa2ae057_35 i (words check_4fc0fa2ae057_35 i) = .yes :=
  positive_iff check_4fc0fa2ae057_35 e i
example : tests check_4fc0fa2ae057_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第三十七条（节选）　农民专业合作社享受下列税收优惠：（一）销售本社成员生产的农产品视同农业生产者销售自产农产品，免征增值税；（二）增值税一般纳税人从农民专业合作社购进的免税农产品，可以按照国家规定的扣除率计算抵扣增值税进项税额；
按引导语核对前两项的归属
-/
def check_b3e0c991adfe_37 : Rule :=
  ⟨"农民专业合作社享受下列税收优惠", .member, "销售本社成员生产的农产品视同农业生产者销售自产农产品，免征增值税", "增值税一般纳税人从农民专业合作社购进的免税农产品，可以按照国家规定的扣除率计算抵扣增值税进项税额"⟩
theorem rule_b3e0c991adfe_37 (e : Evidence) (i : Position) :
    review check_b3e0c991adfe_37 e i = .listed ↔
    e.applies check_b3e0c991adfe_37 i (words check_b3e0c991adfe_37 i) = .yes ∧
    e.fact check_b3e0c991adfe_37 i (words check_b3e0c991adfe_37 i) = .yes :=
  positive_iff check_b3e0c991adfe_37 e i
example : tests check_b3e0c991adfe_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第四十五条（节选）　农民专业合作社理事长、理事及其他管理人员有下列行为之一，给本社造成损失的，应当承担赔偿责任；构成犯罪的，依法追究刑事责任：（一）强迫农民或者其他单位、组织、个人，设立、加入或者退出农民专业合作社的；（二）侵占、挪用或者私分本社资产的；
按引导语核对前两项的归属
-/
def check_b3e0c991adfe_45 : Rule :=
  ⟨"农民专业合作社理事长、理事及其他管理人员有下列行为之一，给本社造成损失的，应当承担赔偿责任；构成犯罪的，依法追究刑事责任", .member, "强迫农民或者其他单位、组织、个人，设立、加入或者退出农民专业合作社的", "侵占、挪用或者私分本社资产的"⟩
theorem rule_b3e0c991adfe_45 (e : Evidence) (i : Position) :
    review check_b3e0c991adfe_45 e i = .listed ↔
    e.applies check_b3e0c991adfe_45 i (words check_b3e0c991adfe_45 i) = .yes ∧
    e.fact check_b3e0c991adfe_45 i (words check_b3e0c991adfe_45 i) = .yes :=
  positive_iff check_b3e0c991adfe_45 e i
example : tests check_b3e0c991adfe_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第十二条（节选）　任何出版物不得含有下列内容：（一）反对宪法确定的基本原则的；（二）危害国家统一、主权和领土完整的；
按引导语核对前两项禁止事项
-/
def check_246ea1019564_12 : Rule :=
  ⟨"任何出版物不得含有下列内容", .ban, "反对宪法确定的基本原则的", "危害国家统一、主权和领土完整的"⟩
theorem rule_246ea1019564_12 (e : Evidence) (i : Position) :
    review check_246ea1019564_12 e i = .prohibited ↔
    e.applies check_246ea1019564_12 i (words check_246ea1019564_12 i) = .yes ∧
    e.fact check_246ea1019564_12 i (words check_246ea1019564_12 i) = .yes :=
  positive_iff check_246ea1019564_12 e i
example : tests check_246ea1019564_12 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第五十四条（节选）　本条例下列用语的含义：（一）发行，包括总发行、批发、零售、出租、展销、分销等活动。（二）出版单位，包括报社、期刊社、图书出版社、音像出版社、电子出版物出版社等；法人出版报纸、期刊，不设立报社、期刊社的，其设立的报纸、期刊编辑部视为出版单位。
按引导语核对前两项的归属
-/
def check_246ea1019564_54 : Rule :=
  ⟨"本条例下列用语的含义", .member, "发行，包括总发行、批发、零售、出租、展销、分销等活动", "出版单位，包括报社、期刊社、图书出版社、音像出版社、电子出版物出版社等；法人出版报纸、期刊，不设立报社、期刊社的，其设立的报纸、期刊编辑部视为出版单位"⟩
theorem rule_246ea1019564_54 (e : Evidence) (i : Position) :
    review check_246ea1019564_54 e i = .listed ↔
    e.applies check_246ea1019564_54 i (words check_246ea1019564_54 i) = .yes ∧
    e.fact check_246ea1019564_54 i (words check_246ea1019564_54 i) = .yes :=
  positive_iff check_246ea1019564_54 e i
example : tests check_246ea1019564_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第十七条（节选）　对职业介绍机构的下列违法行为，人力资源和社会保障主管部门应当依法进行查处：（一）未经批准从事职业介绍活动的；（二）超出核准的业务范围经营的；
按引导语核对前两项的归属
-/
def check_03cd4416a7de_17 : Rule :=
  ⟨"对职业介绍机构的下列违法行为，人力资源和社会保障主管部门应当依法进行查处", .member, "未经批准从事职业介绍活动的", "超出核准的业务范围经营的"⟩
theorem rule_03cd4416a7de_17 (e : Evidence) (i : Position) :
    review check_03cd4416a7de_17 e i = .listed ↔
    e.applies check_03cd4416a7de_17 i (words check_03cd4416a7de_17 i) = .yes ∧
    e.fact check_03cd4416a7de_17 i (words check_03cd4416a7de_17 i) = .yes :=
  positive_iff check_03cd4416a7de_17 e i
example : tests check_03cd4416a7de_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第五十九条（节选）　医疗纠纷人民调解员违反本条例规定，有下列行为之一的，由医疗纠纷人民调解委员会给予批评教育、责令改正，情节严重的，依法予以解聘；构成犯罪的，依法追究刑事责任：（一）偏袒一方当事人的；（二）侮辱当事人的；
按引导语核对前两项的归属
-/
def check_6bc161365c4e_59 : Rule :=
  ⟨"医疗纠纷人民调解员违反本条例规定，有下列行为之一的，由医疗纠纷人民调解委员会给予批评教育、责令改正，情节严重的，依法予以解聘；构成犯罪的，依法追究刑事责任", .member, "偏袒一方当事人的", "侮辱当事人的"⟩
theorem rule_6bc161365c4e_59 (e : Evidence) (i : Position) :
    review check_6bc161365c4e_59 e i = .listed ↔
    e.applies check_6bc161365c4e_59 i (words check_6bc161365c4e_59 i) = .yes ∧
    e.fact check_6bc161365c4e_59 i (words check_6bc161365c4e_59 i) = .yes :=
  positive_iff check_6bc161365c4e_59 e i
example : tests check_6bc161365c4e_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第六十一条（节选）　县级以上人民政府卫生健康主管部门违反本条例规定，有下列情形之一的，由上级行政机关或者有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）发现医疗机构、医务人员执业中的违法行为不予查处的；（二）收到医疗纠纷行政调解申请后不依法及时处理的；
按引导语核对前两项的归属
-/
def check_6bc161365c4e_61 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门违反本条例规定，有下列情形之一的，由上级行政机关或者有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "发现医疗机构、医务人员执业中的违法行为不予查处的", "收到医疗纠纷行政调解申请后不依法及时处理的"⟩
theorem rule_6bc161365c4e_61 (e : Evidence) (i : Position) :
    review check_6bc161365c4e_61 e i = .listed ↔
    e.applies check_6bc161365c4e_61 i (words check_6bc161365c4e_61 i) = .yes ∧
    e.fact check_6bc161365c4e_61 i (words check_6bc161365c4e_61 i) = .yes :=
  positive_iff check_6bc161365c4e_61 e i
example : tests check_6bc161365c4e_61 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第十五条（节选）　下列行为不属于侵犯商业秘密的行为：（一）独立发现或者自行研发；（二）对从公开渠道取得的产品进行拆卸、测绘、分析等获得该产品的有关技术信息；
按引导语核对前两项的归属
-/
def check_d7b7cc1a341d_15 : Rule :=
  ⟨"下列行为不属于侵犯商业秘密的行为", .member, "独立发现或者自行研发", "对从公开渠道取得的产品进行拆卸、测绘、分析等获得该产品的有关技术信息"⟩
theorem rule_d7b7cc1a341d_15 (e : Evidence) (i : Position) :
    review check_d7b7cc1a341d_15 e i = .listed ↔
    e.applies check_d7b7cc1a341d_15 i (words check_d7b7cc1a341d_15 i) = .yes ∧
    e.fact check_d7b7cc1a341d_15 i (words check_d7b7cc1a341d_15 i) = .yes :=
  positive_iff check_d7b7cc1a341d_15 e i
example : tests check_d7b7cc1a341d_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第三十一条（节选）　城乡规划确定的下列用地，禁止擅自改变用途：(一)铁路、公路、港口、机场、道路、轨道交通、绿地；(二)输配电设施及输电线路走廊、通信设施、广播电视设施、邮政设施、气象观测场及探测设施、水文监测设施、地震监测台站、管道设施、永久性测量标志；
按引导语核对前两项禁止事项
-/
def check_e1b3cf9d3cad_31 : Rule :=
  ⟨"城乡规划确定的下列用地，禁止擅自改变用途", .ban, "铁路、公路、港口、机场、道路、轨道交通、绿地", "输配电设施及输电线路走廊、通信设施、广播电视设施、邮政设施、气象观测场及探测设施、水文监测设施、地震监测台站、管道设施、永久性测量标志"⟩
theorem rule_e1b3cf9d3cad_31 (e : Evidence) (i : Position) :
    review check_e1b3cf9d3cad_31 e i = .prohibited ↔
    e.applies check_e1b3cf9d3cad_31 i (words check_e1b3cf9d3cad_31 i) = .yes ∧
    e.fact check_e1b3cf9d3cad_31 i (words check_e1b3cf9d3cad_31 i) = .yes :=
  positive_iff check_e1b3cf9d3cad_31 e i
example : tests check_e1b3cf9d3cad_31 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第二十一条（节选）　以划拨方式取得的土地使用权申请转让时，除下列情形外，有批准权的人民政府应当批准：（一）社会公共利益建设另有需要的；（二）转让用途不符合城市规划的；
按引导语核对前两项的归属
-/
def check_0a05f7f7fd9a_21 : Rule :=
  ⟨"以划拨方式取得的土地使用权申请转让时，除下列情形外，有批准权的人民政府应当批准", .member, "社会公共利益建设另有需要的", "转让用途不符合城市规划的"⟩
theorem rule_0a05f7f7fd9a_21 (e : Evidence) (i : Position) :
    review check_0a05f7f7fd9a_21 e i = .listed ↔
    e.applies check_0a05f7f7fd9a_21 i (words check_0a05f7f7fd9a_21 i) = .yes ∧
    e.fact check_0a05f7f7fd9a_21 i (words check_0a05f7f7fd9a_21 i) = .yes :=
  positive_iff check_0a05f7f7fd9a_21 e i
example : tests check_0a05f7f7fd9a_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第十四条（节选）　下列产生挥发性有机物废气的活动，应当使用低挥发性有机物含量的原料和工艺，按照规定在密闭空间或者设备中进行，并安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放：（一）石油炼制与石油化工、煤炭化工等含挥发性有机物原料的生产；（二）燃油、溶剂的储存、运输和销售；
按引导语核对前两项的归属
-/
def check_22c0a992b1de_14 : Rule :=
  ⟨"下列产生挥发性有机物废气的活动，应当使用低挥发性有机物含量的原料和工艺，按照规定在密闭空间或者设备中进行，并安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放", .member, "石油炼制与石油化工、煤炭化工等含挥发性有机物原料的生产", "燃油、溶剂的储存、运输和销售"⟩
theorem rule_22c0a992b1de_14 (e : Evidence) (i : Position) :
    review check_22c0a992b1de_14 e i = .listed ↔
    e.applies check_22c0a992b1de_14 i (words check_22c0a992b1de_14 i) = .yes ∧
    e.fact check_22c0a992b1de_14 i (words check_22c0a992b1de_14 i) = .yes :=
  positive_iff check_22c0a992b1de_14 e i
example : tests check_22c0a992b1de_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第二十三条（节选）　房屋建筑、市政基础设施建设、城市规划区内水利工程施工和道路建设工程施工现场应当采取下列防尘措施：（一）建设工程开工前，施工单位应当按照标准在施工现场周边设置围挡，并对围挡进行维护。（二）施工单位应当在施工现场出入口公示施工现场负责人、环保监督员、扬尘污染主要控制措施、举报电话等信息。
按引导语核对前两项义务
-/
def check_22c0a992b1de_23 : Rule :=
  ⟨"房屋建筑、市政基础设施建设、城市规划区内水利工程施工和道路建设工程施工现场应当采取下列防尘措施", .must, "建设工程开工前，施工单位应当按照标准在施工现场周边设置围挡，并对围挡进行维护", "施工单位应当在施工现场出入口公示施工现场负责人、环保监督员、扬尘污染主要控制措施、举报电话等信息"⟩
theorem rule_22c0a992b1de_23 (e : Evidence) (i : Position) :
    review check_22c0a992b1de_23 e i = .fulfilled ↔
    e.applies check_22c0a992b1de_23 i (words check_22c0a992b1de_23 i) = .yes ∧
    e.fact check_22c0a992b1de_23 i (words check_22c0a992b1de_23 i) = .yes :=
  positive_iff check_22c0a992b1de_23 e i
example : tests check_22c0a992b1de_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第八十一条（节选）　本条例中下列用语的含义：（一）排污单位，是指向大气排放污染物的企业事业单位以及个体工商户。（二）重点大气污染物，是指国家和省人民政府根据改善大气环境质量的需要，作为约束性指标纳入国民经济和社会发展规划，确定实施排放总量控制和削减的大气污染物，如二氧化硫、氮氧化物等。
按引导语核对前两项的归属
-/
def check_22c0a992b1de_81 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "排污单位，是指向大气排放污染物的企业事业单位以及个体工商户", "重点大气污染物，是指国家和省人民政府根据改善大气环境质量的需要，作为约束性指标纳入国民经济和社会发展规划，确定实施排放总量控制和削减的大气污染物，如二氧化硫、氮氧化物等"⟩
theorem rule_22c0a992b1de_81 (e : Evidence) (i : Position) :
    review check_22c0a992b1de_81 e i = .listed ↔
    e.applies check_22c0a992b1de_81 i (words check_22c0a992b1de_81 i) = .yes ∧
    e.fact check_22c0a992b1de_81 i (words check_22c0a992b1de_81 i) = .yes :=
  positive_iff check_22c0a992b1de_81 e i
example : tests check_22c0a992b1de_81 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第四十四条（节选）　因下列情形之一造成的学生人身伤害事故，学校应当依法承担相应责任：（一）学校的校舍、场地和其他公共设施，以及学校提供给学生使用的学具、教育教学和生活设施设备不符合国家、行业的质量标准或者安全要求的；（二）学校的安全保卫、消防和设施设备管理等安全管理制度有疏漏，或者管理混乱，存在明显安全隐患，未及时发现并采取措施的；
按引导语核对前两项的归属
-/
def check_16bc05201aec_44 : Rule :=
  ⟨"因下列情形之一造成的学生人身伤害事故，学校应当依法承担相应责任", .member, "学校的校舍、场地和其他公共设施，以及学校提供给学生使用的学具、教育教学和生活设施设备不符合国家、行业的质量标准或者安全要求的", "学校的安全保卫、消防和设施设备管理等安全管理制度有疏漏，或者管理混乱，存在明显安全隐患，未及时发现并采取措施的"⟩
theorem rule_16bc05201aec_44 (e : Evidence) (i : Position) :
    review check_16bc05201aec_44 e i = .listed ↔
    e.applies check_16bc05201aec_44 i (words check_16bc05201aec_44 i) = .yes ∧
    e.fact check_16bc05201aec_44 i (words check_16bc05201aec_44 i) = .yes :=
  positive_iff check_16bc05201aec_44 e i
example : tests check_16bc05201aec_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第四十五条（节选）　因下列情形之一造成的学生人身伤害事故，学校已履行了教育、管理职责，且行为并无不当的，不承担责任：（一）地震、雷击、台风、洪水等不可抗力造成的；（二）因学生自杀、自伤等自身故意或者身体疾病造成的；
按引导语核对前两项的归属
-/
def check_16bc05201aec_45 : Rule :=
  ⟨"因下列情形之一造成的学生人身伤害事故，学校已履行了教育、管理职责，且行为并无不当的，不承担责任", .member, "地震、雷击、台风、洪水等不可抗力造成的", "因学生自杀、自伤等自身故意或者身体疾病造成的"⟩
theorem rule_16bc05201aec_45 (e : Evidence) (i : Position) :
    review check_16bc05201aec_45 e i = .listed ↔
    e.applies check_16bc05201aec_45 i (words check_16bc05201aec_45 i) = .yes ∧
    e.fact check_16bc05201aec_45 i (words check_16bc05201aec_45 i) = .yes :=
  positive_iff check_16bc05201aec_45 e i
example : tests check_16bc05201aec_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第五十三条（节选）　学校有下列情形之一的,由教育主管部门或者其他有关部门责令改正；情节严重的，对学校主要负责人和其他直接责任人员给予处分：（一）未建立健全安全管理制度，未落实安全管理和学生人身伤害事故预防措施；（二）拒绝或者不配合有关部门依法实施安全监督管理职责的；
按引导语核对前两项的归属
-/
def check_16bc05201aec_53 : Rule :=
  ⟨"学校有下列情形之一的,由教育主管部门或者其他有关部门责令改正；情节严重的，对学校主要负责人和其他直接责任人员给予处分", .member, "未建立健全安全管理制度，未落实安全管理和学生人身伤害事故预防措施", "拒绝或者不配合有关部门依法实施安全监督管理职责的"⟩
theorem rule_16bc05201aec_53 (e : Evidence) (i : Position) :
    review check_16bc05201aec_53 e i = .listed ↔
    e.applies check_16bc05201aec_53 i (words check_16bc05201aec_53 i) = .yes ∧
    e.fact check_16bc05201aec_53 i (words check_16bc05201aec_53 i) = .yes :=
  positive_iff check_16bc05201aec_53 e i
example : tests check_16bc05201aec_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第三十六条（节选）　违反本办法规定，有下列行为之一的，由其所在单位或者上级机关责令改正，给予批评教育或者行政处分；违反《中华人民共和国治安管理处罚法》规定的，由公安机关给予治安处罚；构成犯罪的，依法追究刑事责任：(一)有义务协助代表执行代表职务而拒绝履行义务的；(二)阻碍代表依法执行代表职务的；
按引导语核对前两项的归属
-/
def check_edbfb52739d6_36 : Rule :=
  ⟨"违反本办法规定，有下列行为之一的，由其所在单位或者上级机关责令改正，给予批评教育或者行政处分；违反《中华人民共和国治安管理处罚法》规定的，由公安机关给予治安处罚；构成犯罪的，依法追究刑事责任", .member, "有义务协助代表执行代表职务而拒绝履行义务的", "阻碍代表依法执行代表职务的"⟩
theorem rule_edbfb52739d6_36 (e : Evidence) (i : Position) :
    review check_edbfb52739d6_36 e i = .listed ↔
    e.applies check_edbfb52739d6_36 i (words check_edbfb52739d6_36 i) = .yes ∧
    e.fact check_edbfb52739d6_36 i (words check_edbfb52739d6_36 i) = .yes :=
  positive_iff check_edbfb52739d6_36 e i
example : tests check_edbfb52739d6_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第五十条（节选）　违反本办法规定，国家机关及其工作人员利用职权有下列行为之一的，由上级主管部门责令其限期改正；拒不改正的，由上级机关或者所在单位对直接负责的主管人员和其他直接责任人员予以处分；给当事人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：（一）干涉土地承包经营，擅自变更、解除承包经营合同或者干涉承包经营当事人依法享有的生产经营自主权的；（二）强迫或者阻碍承包经营当事人进行土地承包经营权互换、转让或者土地经营权流转的；
按引导语核对前两项的归属
-/
def check_e091b4510f99_50 : Rule :=
  ⟨"违反本办法规定，国家机关及其工作人员利用职权有下列行为之一的，由上级主管部门责令其限期改正；拒不改正的，由上级机关或者所在单位对直接负责的主管人员和其他直接责任人员予以处分；给当事人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任", .member, "干涉土地承包经营，擅自变更、解除承包经营合同或者干涉承包经营当事人依法享有的生产经营自主权的", "强迫或者阻碍承包经营当事人进行土地承包经营权互换、转让或者土地经营权流转的"⟩
theorem rule_e091b4510f99_50 (e : Evidence) (i : Position) :
    review check_e091b4510f99_50 e i = .listed ↔
    e.applies check_e091b4510f99_50 i (words check_e091b4510f99_50 i) = .yes ∧
    e.fact check_e091b4510f99_50 i (words check_e091b4510f99_50 i) = .yes :=
  positive_iff check_e091b4510f99_50 e i
example : tests check_e091b4510f99_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第五十四条（节选）　依照《土地管理法》第七十四条的规定处以罚款的，由县级以上人民政府自然资源主管部门按照下列标准执行：（一）非法转让永久基本农田的，处以违法所得百分之四十以上百分之五十以下的罚款；（二）非法转让永久基本农田以外的耕地的，处以违法所得百分之三十以上百分之四十以下的罚款；
按引导语核对前两项的归属
-/
def check_a99591739121_54 : Rule :=
  ⟨"依照《土地管理法》第七十四条的规定处以罚款的，由县级以上人民政府自然资源主管部门按照下列标准执行", .member, "非法转让永久基本农田的，处以违法所得百分之四十以上百分之五十以下的罚款", "非法转让永久基本农田以外的耕地的，处以违法所得百分之三十以上百分之四十以下的罚款"⟩
theorem rule_a99591739121_54 (e : Evidence) (i : Position) :
    review check_a99591739121_54 e i = .listed ↔
    e.applies check_a99591739121_54 i (words check_a99591739121_54 i) = .yes ∧
    e.fact check_a99591739121_54 i (words check_a99591739121_54 i) = .yes :=
  positive_iff check_a99591739121_54 e i
example : tests check_a99591739121_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第五十五条（节选）　依照《土地管理法》第八十二条的规定处以罚款的，由县级以上人民政府自然资源主管部门按照下列标准执行：（一）非法出让、转让使用权或者出租的土地属于永久基本农田的，处以违法所得百分之二十五以上百分之三十以下的罚款；（二）非法出让、转让使用权或者出租的土地属于永久基本农田以外的耕地的，处以违法所得百分之二十以上百分之二十五以下的罚款；
按引导语核对前两项的归属
-/
def check_a99591739121_55 : Rule :=
  ⟨"依照《土地管理法》第八十二条的规定处以罚款的，由县级以上人民政府自然资源主管部门按照下列标准执行", .member, "非法出让、转让使用权或者出租的土地属于永久基本农田的，处以违法所得百分之二十五以上百分之三十以下的罚款", "非法出让、转让使用权或者出租的土地属于永久基本农田以外的耕地的，处以违法所得百分之二十以上百分之二十五以下的罚款"⟩
theorem rule_a99591739121_55 (e : Evidence) (i : Position) :
    review check_a99591739121_55 e i = .listed ↔
    e.applies check_a99591739121_55 i (words check_a99591739121_55 i) = .yes ∧
    e.fact check_a99591739121_55 i (words check_a99591739121_55 i) = .yes :=
  positive_iff check_a99591739121_55 e i
example : tests check_a99591739121_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第五十六条（节选）　依照《土地管理法》第七十五条的规定处以罚款的，由县级以上人民政府自然资源、农业农村主管部门根据职责权限，按照下列标准执行：（一）占用永久基本农田的，罚款额为耕地开垦费的八倍以上十倍以下；（二）占用永久基本农田以外的耕地的，罚款额为耕地开垦费的五倍以上八倍以下。
按引导语核对前两项的归属
-/
def check_a99591739121_56 : Rule :=
  ⟨"依照《土地管理法》第七十五条的规定处以罚款的，由县级以上人民政府自然资源、农业农村主管部门根据职责权限，按照下列标准执行", .member, "占用永久基本农田的，罚款额为耕地开垦费的八倍以上十倍以下", "占用永久基本农田以外的耕地的，罚款额为耕地开垦费的五倍以上八倍以下"⟩
theorem rule_a99591739121_56 (e : Evidence) (i : Position) :
    review check_a99591739121_56 e i = .listed ↔
    e.applies check_a99591739121_56 i (words check_a99591739121_56 i) = .yes ∧
    e.fact check_a99591739121_56 i (words check_a99591739121_56 i) = .yes :=
  positive_iff check_a99591739121_56 e i
example : tests check_a99591739121_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第五十七条（节选）　依照《土地管理法》第七十六条的规定，处以罚款的，由县级以上人民政府自然资源主管部门按照下列标准执行：（一）拒不复垦的土地为永久基本农田的，罚款额为土地复垦费的四倍以上五倍以下；（二）拒不复垦的土地为永久基本农田以外的耕地的，罚款额为土地复垦费的三倍以上四倍以下；
按引导语核对前两项的归属
-/
def check_a99591739121_57 : Rule :=
  ⟨"依照《土地管理法》第七十六条的规定，处以罚款的，由县级以上人民政府自然资源主管部门按照下列标准执行", .member, "拒不复垦的土地为永久基本农田的，罚款额为土地复垦费的四倍以上五倍以下", "拒不复垦的土地为永久基本农田以外的耕地的，罚款额为土地复垦费的三倍以上四倍以下"⟩
theorem rule_a99591739121_57 (e : Evidence) (i : Position) :
    review check_a99591739121_57 e i = .listed ↔
    e.applies check_a99591739121_57 i (words check_a99591739121_57 i) = .yes ∧
    e.fact check_a99591739121_57 i (words check_a99591739121_57 i) = .yes :=
  positive_iff check_a99591739121_57 e i
example : tests check_a99591739121_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第五十八条（节选）　依照《土地管理法》第七十七条的规定，处以罚款的，由县级以上人民政府自然资源主管部门按照下列标准执行：（一）占用永久基本农田的，罚款额为每平方米八百元以上一千元以下；（二）占用永久基本农田以外的耕地的，罚款额为每平方米六百元以上八百元以下；
按引导语核对前两项的归属
-/
def check_a99591739121_58 : Rule :=
  ⟨"依照《土地管理法》第七十七条的规定，处以罚款的，由县级以上人民政府自然资源主管部门按照下列标准执行", .member, "占用永久基本农田的，罚款额为每平方米八百元以上一千元以下", "占用永久基本农田以外的耕地的，罚款额为每平方米六百元以上八百元以下"⟩
theorem rule_a99591739121_58 (e : Evidence) (i : Position) :
    review check_a99591739121_58 e i = .listed ↔
    e.applies check_a99591739121_58 i (words check_a99591739121_58 i) = .yes ∧
    e.fact check_a99591739121_58 i (words check_a99591739121_58 i) = .yes :=
  positive_iff check_a99591739121_58 e i
example : tests check_a99591739121_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第十四条（节选）　国有资金占控股或者主导地位的依法必须进行招标的项目，应当公开招标；但有下列情形之一的，可以邀请招标：（一）技术复杂、有特殊要求或者受自然环境限制，只有少量潜在投标人可供选择；（二）采用公开招标方式的费用占项目合同金额的比例过大。
按引导语核对前两项的归属
-/
def check_db8c38cd5f79_14 : Rule :=
  ⟨"国有资金占控股或者主导地位的依法必须进行招标的项目，应当公开招标；但有下列情形之一的，可以邀请招标", .member, "技术复杂、有特殊要求或者受自然环境限制，只有少量潜在投标人可供选择", "采用公开招标方式的费用占项目合同金额的比例过大"⟩
theorem rule_db8c38cd5f79_14 (e : Evidence) (i : Position) :
    review check_db8c38cd5f79_14 e i = .listed ↔
    e.applies check_db8c38cd5f79_14 i (words check_db8c38cd5f79_14 i) = .yes ∧
    e.fact check_db8c38cd5f79_14 i (words check_db8c38cd5f79_14 i) = .yes :=
  positive_iff check_db8c38cd5f79_14 e i
example : tests check_db8c38cd5f79_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第十六条（节选）　有下列情形之一的，不适宜进行招标的项目，可以不招标：（一）涉及国家安全、国家秘密或者抢险救灾的；（二）属于利用扶贫资金实行以工代赈、需要使用农民工的；
按引导语核对前两项的归属
-/
def check_db8c38cd5f79_16 : Rule :=
  ⟨"有下列情形之一的，不适宜进行招标的项目，可以不招标", .member, "涉及国家安全、国家秘密或者抢险救灾的", "属于利用扶贫资金实行以工代赈、需要使用农民工的"⟩
theorem rule_db8c38cd5f79_16 (e : Evidence) (i : Position) :
    review check_db8c38cd5f79_16 e i = .listed ↔
    e.applies check_db8c38cd5f79_16 i (words check_db8c38cd5f79_16 i) = .yes ∧
    e.fact check_db8c38cd5f79_16 i (words check_db8c38cd5f79_16 i) = .yes :=
  positive_iff check_db8c38cd5f79_16 e i
example : tests check_db8c38cd5f79_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第三十三条（节选）　下列人员不得担任评标委员会成员，已经担任的应当更换：（一）投标单位或者组织的负责人以及参加投标的工作人员的近亲属；（二）项目主管部门或者有关行政监督部门的人员；
按引导语核对前两项的归属
-/
def check_db8c38cd5f79_33 : Rule :=
  ⟨"下列人员不得担任评标委员会成员，已经担任的应当更换", .member, "投标单位或者组织的负责人以及参加投标的工作人员的近亲属", "项目主管部门或者有关行政监督部门的人员"⟩
theorem rule_db8c38cd5f79_33 (e : Evidence) (i : Position) :
    review check_db8c38cd5f79_33 e i = .listed ↔
    e.applies check_db8c38cd5f79_33 i (words check_db8c38cd5f79_33 i) = .yes ∧
    e.fact check_db8c38cd5f79_33 i (words check_db8c38cd5f79_33 i) = .yes :=
  positive_iff check_db8c38cd5f79_33 e i
example : tests check_db8c38cd5f79_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第三十七条（节选）　评标委员会在评标过程中，发现投标人有下列情形之一的，应当否决其投标：（一）投标人不符合国家或者招标文件规定的资格条件；（二）投标报价低于成本或者高于招标文件设定的最高投标限价；
按引导语核对前两项的归属
-/
def check_db8c38cd5f79_37 : Rule :=
  ⟨"评标委员会在评标过程中，发现投标人有下列情形之一的，应当否决其投标", .member, "投标人不符合国家或者招标文件规定的资格条件", "投标报价低于成本或者高于招标文件设定的最高投标限价"⟩
theorem rule_db8c38cd5f79_37 (e : Evidence) (i : Position) :
    review check_db8c38cd5f79_37 e i = .listed ↔
    e.applies check_db8c38cd5f79_37 i (words check_db8c38cd5f79_37 i) = .yes ∧
    e.fact check_db8c38cd5f79_37 i (words check_db8c38cd5f79_37 i) = .yes :=
  positive_iff check_db8c38cd5f79_37 e i
example : tests check_db8c38cd5f79_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第十条（节选）　对患有下列严重疾病或者接触致畸性物质，妊娠可能危及孕妇生命或者可能严重影响孕妇健康和胎儿正常发育的，医疗、保健机构应当予以医学指导和必要的医学检查：（一）患有严重的心、肝、肺、肾疾病和糖尿病等妊娠合并症或者严重的妊娠并发症；（二）患有严重精神性疾病；
按引导语核对前两项的归属
-/
def check_930992925cd6_10 : Rule :=
  ⟨"对患有下列严重疾病或者接触致畸性物质，妊娠可能危及孕妇生命或者可能严重影响孕妇健康和胎儿正常发育的，医疗、保健机构应当予以医学指导和必要的医学检查", .member, "患有严重的心、肝、肺、肾疾病和糖尿病等妊娠合并症或者严重的妊娠并发症", "患有严重精神性疾病"⟩
theorem rule_930992925cd6_10 (e : Evidence) (i : Position) :
    review check_930992925cd6_10 e i = .listed ↔
    e.applies check_930992925cd6_10 i (words check_930992925cd6_10 i) = .yes ∧
    e.fact check_930992925cd6_10 i (words check_930992925cd6_10 i) = .yes :=
  positive_iff check_930992925cd6_10 e i
example : tests check_930992925cd6_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第三十六条（节选）　本办法下列用语的含义是：（一）气象设施，是指气象探测设施、气象信息专用传输设施、大型气象专用技术装备等。（二）气象探测，是指利用科技手段对大气和近地层的大气物理过程、现象及其化学性质等进行的系统观察和测量。
按引导语核对前两项的归属
-/
def check_f9cd050fb1b9_36 : Rule :=
  ⟨"本办法下列用语的含义是", .member, "气象设施，是指气象探测设施、气象信息专用传输设施、大型气象专用技术装备等", "气象探测，是指利用科技手段对大气和近地层的大气物理过程、现象及其化学性质等进行的系统观察和测量"⟩
theorem rule_f9cd050fb1b9_36 (e : Evidence) (i : Position) :
    review check_f9cd050fb1b9_36 e i = .listed ↔
    e.applies check_f9cd050fb1b9_36 i (words check_f9cd050fb1b9_36 i) = .yes ∧
    e.fact check_f9cd050fb1b9_36 i (words check_f9cd050fb1b9_36 i) = .yes :=
  positive_iff check_f9cd050fb1b9_36 e i
example : tests check_f9cd050fb1b9_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第二十四条（节选）　经营者不得有下列欺诈行为：（一）销售掺杂、掺假、以假充真、以次充好、以旧充新、短尺少秤、以不合格冒充合格的商品；（二）以虚假的清仓价、甩卖价、优惠价、最低价等欺骗性价格销售商品；
按引导语核对前两项禁止事项
-/
def check_35382b1984c0_24 : Rule :=
  ⟨"经营者不得有下列欺诈行为", .ban, "销售掺杂、掺假、以假充真、以次充好、以旧充新、短尺少秤、以不合格冒充合格的商品", "以虚假的清仓价、甩卖价、优惠价、最低价等欺骗性价格销售商品"⟩
theorem rule_35382b1984c0_24 (e : Evidence) (i : Position) :
    review check_35382b1984c0_24 e i = .prohibited ↔
    e.applies check_35382b1984c0_24 i (words check_35382b1984c0_24 i) = .yes ∧
    e.fact check_35382b1984c0_24 i (words check_35382b1984c0_24 i) = .yes :=
  positive_iff check_35382b1984c0_24 e i
example : tests check_35382b1984c0_24 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第十四条（节选）　矿山作业人员在安全生产方面有下列权利和义务：（一）学习和遵守矿山安全法律、法规，执行安全生产规程和企业安全规章制度；（二）制止违章作业，拒绝违章指挥；
按引导语核对前两项的归属
-/
def check_ff68e9000a86_14 : Rule :=
  ⟨"矿山作业人员在安全生产方面有下列权利和义务", .member, "学习和遵守矿山安全法律、法规，执行安全生产规程和企业安全规章制度", "制止违章作业，拒绝违章指挥"⟩
theorem rule_ff68e9000a86_14 (e : Evidence) (i : Position) :
    review check_ff68e9000a86_14 e i = .listed ↔
    e.applies check_ff68e9000a86_14 i (words check_ff68e9000a86_14 i) = .yes ∧
    e.fact check_ff68e9000a86_14 i (words check_ff68e9000a86_14 i) = .yes :=
  positive_iff check_ff68e9000a86_14 e i
example : tests check_ff68e9000a86_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第十八条（节选）　红十字会经费的主要来源：（一）红十字会会员缴纳的会费；（二）接受国内外组织和个人捐赠的款物；
按引导语核对前两项的归属
-/
def check_161d08e058a3_18 : Rule :=
  ⟨"红十字会经费的主要来源", .member, "红十字会会员缴纳的会费", "接受国内外组织和个人捐赠的款物"⟩
theorem rule_161d08e058a3_18 (e : Evidence) (i : Position) :
    review check_161d08e058a3_18 e i = .listed ↔
    e.applies check_161d08e058a3_18 i (words check_161d08e058a3_18 i) = .yes ∧
    e.fact check_161d08e058a3_18 i (words check_161d08e058a3_18 i) = .yes :=
  positive_iff check_161d08e058a3_18 e i
example : tests check_161d08e058a3_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第四十三条（节选）　下列机动车在道路上行驶，应当遵守相应的限速规定：（一）手扶拖拉机最高时速为二十公里，其他拖拉机最高时速为四十公里；（二）三轮汽车、轮式专用机械车、轻便摩托车最高时速为四十公里；
按引导语核对前两项的归属
-/
def check_618dfc6ecd17_43 : Rule :=
  ⟨"下列机动车在道路上行驶，应当遵守相应的限速规定", .member, "手扶拖拉机最高时速为二十公里，其他拖拉机最高时速为四十公里", "三轮汽车、轮式专用机械车、轻便摩托车最高时速为四十公里"⟩
theorem rule_618dfc6ecd17_43 (e : Evidence) (i : Position) :
    review check_618dfc6ecd17_43 e i = .listed ↔
    e.applies check_618dfc6ecd17_43 i (words check_618dfc6ecd17_43 i) = .yes ∧
    e.fact check_618dfc6ecd17_43 i (words check_618dfc6ecd17_43 i) = .yes :=
  positive_iff check_618dfc6ecd17_43 e i
example : tests check_618dfc6ecd17_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第五十一条（节选）　机动车在道路上临时停车的，应当遵守下列规定：（一）按顺行方向，车身右侧贴近道路边缘停靠。（二）夜间或者遇风、雨、雪、雾等低能见度气象条件时开启危险报警闪光灯、示廓灯和前后位灯。
按引导语核对前两项义务
-/
def check_618dfc6ecd17_51 : Rule :=
  ⟨"机动车在道路上临时停车的，应当遵守下列规定", .must, "按顺行方向，车身右侧贴近道路边缘停靠", "夜间或者遇风、雨、雪、雾等低能见度气象条件时开启危险报警闪光灯、示廓灯和前后位灯"⟩
theorem rule_618dfc6ecd17_51 (e : Evidence) (i : Position) :
    review check_618dfc6ecd17_51 e i = .fulfilled ↔
    e.applies check_618dfc6ecd17_51 i (words check_618dfc6ecd17_51 i) = .yes ∧
    e.fact check_618dfc6ecd17_51 i (words check_618dfc6ecd17_51 i) = .yes :=
  positive_iff check_618dfc6ecd17_51 e i
example : tests check_618dfc6ecd17_51 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第五十六条（节选）　机动车在高速公路上行驶，应当遵守下列规定：（一）除警车、消防车、救护车、工程救险车、清障车执行紧急任务或者车辆故障等确需在路肩或者应急车道上行驶、停车的情况外，不得在路肩或者应急车道上行驶或者停车。（二）发生故障时，不得占用行驶车道检修车辆；确实无法正常行驶的，由交通运输主管部门统一管理的清障施救队伍派出救援车、清障车拖曳、牵引。
按引导语核对前两项的归属
-/
def check_618dfc6ecd17_56 : Rule :=
  ⟨"机动车在高速公路上行驶，应当遵守下列规定", .member, "除警车、消防车、救护车、工程救险车、清障车执行紧急任务或者车辆故障等确需在路肩或者应急车道上行驶、停车的情况外，不得在路肩或者应急车道上行驶或者停车", "发生故障时，不得占用行驶车道检修车辆；确实无法正常行驶的，由交通运输主管部门统一管理的清障施救队伍派出救援车、清障车拖曳、牵引"⟩
theorem rule_618dfc6ecd17_56 (e : Evidence) (i : Position) :
    review check_618dfc6ecd17_56 e i = .listed ↔
    e.applies check_618dfc6ecd17_56 i (words check_618dfc6ecd17_56 i) = .yes ∧
    e.fact check_618dfc6ecd17_56 i (words check_618dfc6ecd17_56 i) = .yes :=
  positive_iff check_618dfc6ecd17_56 e i
example : tests check_618dfc6ecd17_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第八十七条（节选）　机动车驾驶人有下列行为之一的，处二百元罚款：（一）违反限制通行、禁止通行规定的；（二）违反超车规定的；
按引导语核对前两项的归属
-/
def check_618dfc6ecd17_87 : Rule :=
  ⟨"机动车驾驶人有下列行为之一的，处二百元罚款", .member, "违反限制通行、禁止通行规定的", "违反超车规定的"⟩
theorem rule_618dfc6ecd17_87 (e : Evidence) (i : Position) :
    review check_618dfc6ecd17_87 e i = .listed ↔
    e.applies check_618dfc6ecd17_87 i (words check_618dfc6ecd17_87 i) = .yes ∧
    e.fact check_618dfc6ecd17_87 i (words check_618dfc6ecd17_87 i) = .yes :=
  positive_iff check_618dfc6ecd17_87 e i
example : tests check_618dfc6ecd17_87 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第三条（节选）　本办法规定保护的野生动物是指：（一）国务院批准并公布的国家重点保护的陆生、水生野生动物；（二）省人民政府批准并公布的省级重点保护的陆生、水生野生动物；
按引导语核对前两项的归属
-/
def check_ef334dbfde52_3 : Rule :=
  ⟨"本办法规定保护的野生动物是指", .member, "国务院批准并公布的国家重点保护的陆生、水生野生动物", "省人民政府批准并公布的省级重点保护的陆生、水生野生动物"⟩
theorem rule_ef334dbfde52_3 (e : Evidence) (i : Position) :
    review check_ef334dbfde52_3 e i = .listed ↔
    e.applies check_ef334dbfde52_3 i (words check_ef334dbfde52_3 i) = .yes ∧
    e.fact check_ef334dbfde52_3 i (words check_ef334dbfde52_3 i) = .yes :=
  positive_iff check_ef334dbfde52_3 e i
example : tests check_ef334dbfde52_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第十五条（节选）　具有下列情况之一，主管机关在决定许可时或者决定许可后，可以变更原申请或者原许可举行集会、游行、示威的时间、地点、路线，或限制其使用的车辆、音响设备和有关物品的规格，并及时通知其负责人：（一）在交通高峰路段、高峰时间内举行集会、游行、示威的；（二）在同一时间、地点、路线已有他人申请举行集会、游行、示威并已获许可的；
按引导语核对前两项的归属
-/
def check_406dceff1c4c_15 : Rule :=
  ⟨"具有下列情况之一，主管机关在决定许可时或者决定许可后，可以变更原申请或者原许可举行集会、游行、示威的时间、地点、路线，或限制其使用的车辆、音响设备和有关物品的规格，并及时通知其负责人", .member, "在交通高峰路段、高峰时间内举行集会、游行、示威的", "在同一时间、地点、路线已有他人申请举行集会、游行、示威并已获许可的"⟩
theorem rule_406dceff1c4c_15 (e : Evidence) (i : Position) :
    review check_406dceff1c4c_15 e i = .listed ↔
    e.applies check_406dceff1c4c_15 i (words check_406dceff1c4c_15 i) = .yes ∧
    e.fact check_406dceff1c4c_15 i (words check_406dceff1c4c_15 i) = .yes :=
  positive_iff check_406dceff1c4c_15 e i
example : tests check_406dceff1c4c_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第二十四条（节选）　游行、示威队伍行进中遇有下列意外情况之一的，人民警察现场负责人可以临时改变队伍的行进路线：（一）发生重大交通事故或交通堵塞的；（二）发生重大治安、刑事案件的；
按引导语核对前两项的归属
-/
def check_406dceff1c4c_24 : Rule :=
  ⟨"游行、示威队伍行进中遇有下列意外情况之一的，人民警察现场负责人可以临时改变队伍的行进路线", .member, "发生重大交通事故或交通堵塞的", "发生重大治安、刑事案件的"⟩
theorem rule_406dceff1c4c_24 (e : Evidence) (i : Position) :
    review check_406dceff1c4c_24 e i = .listed ↔
    e.applies check_406dceff1c4c_24 i (words check_406dceff1c4c_24 i) = .yes ∧
    e.fact check_406dceff1c4c_24 i (words check_406dceff1c4c_24 i) = .yes :=
  positive_iff check_406dceff1c4c_24 e i
example : tests check_406dceff1c4c_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第十一条（节选）　生产经营者在同一地区、同一时间、同一档次，经营同一品种与质量的商品和服务时，有下列所得之一的为暴利：(一)超过市场平均价格合理幅度的所得；(二)超过平均差价率合理幅度的所得；
按引导语核对前两项的归属
-/
def check_c771d5297f5d_11 : Rule :=
  ⟨"生产经营者在同一地区、同一时间、同一档次，经营同一品种与质量的商品和服务时，有下列所得之一的为暴利", .member, "超过市场平均价格合理幅度的所得", "超过平均差价率合理幅度的所得"⟩
theorem rule_c771d5297f5d_11 (e : Evidence) (i : Position) :
    review check_c771d5297f5d_11 e i = .listed ↔
    e.applies check_c771d5297f5d_11 i (words check_c771d5297f5d_11 i) = .yes ∧
    e.fact check_c771d5297f5d_11 i (words check_c771d5297f5d_11 i) = .yes :=
  positive_iff check_c771d5297f5d_11 e i
example : tests check_c771d5297f5d_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第二十六条（节选）　禁止广播电台、电视台播放有下列内容的节目：（一）危害国家统一、主权和领土完整的；（二）危害国家安全、荣誉和利益的；
按引导语核对前两项禁止事项
-/
def check_3c7c0a43d31e_26 : Rule :=
  ⟨"禁止广播电台、电视台播放有下列内容的节目", .ban, "危害国家统一、主权和领土完整的", "危害国家安全、荣誉和利益的"⟩
theorem rule_3c7c0a43d31e_26 (e : Evidence) (i : Position) :
    review check_3c7c0a43d31e_26 e i = .prohibited ↔
    e.applies check_3c7c0a43d31e_26 i (words check_3c7c0a43d31e_26 i) = .yes ∧
    e.fact check_3c7c0a43d31e_26 i (words check_3c7c0a43d31e_26 i) = .yes :=
  positive_iff check_3c7c0a43d31e_26 e i
example : tests check_3c7c0a43d31e_26 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第三十三条（节选）　违反本条例规定，有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：(一)为逃避服兵役的公民提供便利的；(二)泄露征兵工作秘密的；
按引导语核对前两项的归属
-/
def check_b1f4b07838ae_33 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "为逃避服兵役的公民提供便利的", "泄露征兵工作秘密的"⟩
theorem rule_b1f4b07838ae_33 (e : Evidence) (i : Position) :
    review check_b1f4b07838ae_33 e i = .listed ↔
    e.applies check_b1f4b07838ae_33 i (words check_b1f4b07838ae_33 i) = .yes ∧
    e.fact check_b1f4b07838ae_33 i (words check_b1f4b07838ae_33 i) = .yes :=
  positive_iff check_b1f4b07838ae_33 e i
example : tests check_b1f4b07838ae_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第十条（节选）　未成年人的父母或者其他监护人应当承担家庭教育主体责任，针对不同年龄段未成年人的身心发展特点，以下列内容为指引，开展家庭教育：（一）教育未成年人爱党、爱国、爱人民、爱集体、爱社会主义，树立维护国家统一的观念，铸牢中华民族共同体意识，培养家国情怀；（二）教育未成年人传承中华优秀传统文化，崇德向善、尊老爱幼、热爱家庭、勤俭节约、团结互助、诚信友爱、遵纪守法，培养其良好社会公德、家庭美德、个人品德意识和法治意识；
按引导语核对前两项的归属
-/
def check_83579ad42747_10 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当承担家庭教育主体责任，针对不同年龄段未成年人的身心发展特点，以下列内容为指引，开展家庭教育", .member, "教育未成年人爱党、爱国、爱人民、爱集体、爱社会主义，树立维护国家统一的观念，铸牢中华民族共同体意识，培养家国情怀", "教育未成年人传承中华优秀传统文化，崇德向善、尊老爱幼、热爱家庭、勤俭节约、团结互助、诚信友爱、遵纪守法，培养其良好社会公德、家庭美德、个人品德意识和法治意识"⟩
theorem rule_83579ad42747_10 (e : Evidence) (i : Position) :
    review check_83579ad42747_10 e i = .listed ↔
    e.applies check_83579ad42747_10 i (words check_83579ad42747_10 i) = .yes ∧
    e.fact check_83579ad42747_10 i (words check_83579ad42747_10 i) = .yes :=
  positive_iff check_83579ad42747_10 e i
example : tests check_83579ad42747_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第四十二条（节选）　从事机动车排气污染防治的有关主管部门及其工作人员，违反本条例规定，有下列行为之一的，由其所在部门或者其上级主管机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不按照规定办理机动车注册、转移登记的；（二）对机动车环保检验机构及其检验行为，不履行监督管理职责，情节严重的；
按引导语核对前两项的归属
-/
def check_3ba297b75882_42 : Rule :=
  ⟨"从事机动车排气污染防治的有关主管部门及其工作人员，违反本条例规定，有下列行为之一的，由其所在部门或者其上级主管机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "不按照规定办理机动车注册、转移登记的", "对机动车环保检验机构及其检验行为，不履行监督管理职责，情节严重的"⟩
theorem rule_3ba297b75882_42 (e : Evidence) (i : Position) :
    review check_3ba297b75882_42 e i = .listed ↔
    e.applies check_3ba297b75882_42 i (words check_3ba297b75882_42 i) = .yes ∧
    e.fact check_3ba297b75882_42 i (words check_3ba297b75882_42 i) = .yes :=
  positive_iff check_3ba297b75882_42 e i
example : tests check_3ba297b75882_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第三十六条（节选）　省人民政府标准化主管部门应当会同有关部门发布本省标准化白皮书，公布下列内容：（一）标准化工作总体情况；（二）地方标准的制定实施情况；
按引导语核对前两项的归属
-/
def check_21da0d8f9015_36 : Rule :=
  ⟨"省人民政府标准化主管部门应当会同有关部门发布本省标准化白皮书，公布下列内容", .member, "标准化工作总体情况", "地方标准的制定实施情况"⟩
theorem rule_21da0d8f9015_36 (e : Evidence) (i : Position) :
    review check_21da0d8f9015_36 e i = .listed ↔
    e.applies check_21da0d8f9015_36 i (words check_21da0d8f9015_36 i) = .yes ∧
    e.fact check_21da0d8f9015_36 i (words check_21da0d8f9015_36 i) = .yes :=
  positive_iff check_21da0d8f9015_36 e i
example : tests check_21da0d8f9015_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第二十六条（节选）　武夷山国家公园一般控制区在承担保护功能的基础上，兼顾科研、教育、生态旅游以及园区居民生产生活等公众服务功能，禁止下列情形以外的其他人为活动：（一）核心保护区允许开展的活动；（二）原住居民和其他合法权益主体在国土空间规划确定的生产生活区域内，开展必要的生产生活活动；
按引导语核对前两项的归属
-/
def check_48e7f3ed55fa_26 : Rule :=
  ⟨"武夷山国家公园一般控制区在承担保护功能的基础上，兼顾科研、教育、生态旅游以及园区居民生产生活等公众服务功能，禁止下列情形以外的其他人为活动", .member, "核心保护区允许开展的活动", "原住居民和其他合法权益主体在国土空间规划确定的生产生活区域内，开展必要的生产生活活动"⟩
theorem rule_48e7f3ed55fa_26 (e : Evidence) (i : Position) :
    review check_48e7f3ed55fa_26 e i = .listed ↔
    e.applies check_48e7f3ed55fa_26 i (words check_48e7f3ed55fa_26 i) = .yes ∧
    e.fact check_48e7f3ed55fa_26 i (words check_48e7f3ed55fa_26 i) = .yes :=
  positive_iff check_48e7f3ed55fa_26 e i
example : tests check_48e7f3ed55fa_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第十二条（节选）　各级人民政府及有关部门在法定权限内制定、实施下列政策或者履行相关职责，应当平等对待民营经济组织，不得对民营经济组织进行限制或者设置隐性条件：（一）各类规划、产业政策的制定和实施；（二）资质资格等行政许可，项目申报的办理；
按引导语核对前两项的归属
-/
def check_5d38638ae8f6_12 : Rule :=
  ⟨"各级人民政府及有关部门在法定权限内制定、实施下列政策或者履行相关职责，应当平等对待民营经济组织，不得对民营经济组织进行限制或者设置隐性条件", .member, "各类规划、产业政策的制定和实施", "资质资格等行政许可，项目申报的办理"⟩
theorem rule_5d38638ae8f6_12 (e : Evidence) (i : Position) :
    review check_5d38638ae8f6_12 e i = .listed ↔
    e.applies check_5d38638ae8f6_12 i (words check_5d38638ae8f6_12 i) = .yes ∧
    e.fact check_5d38638ae8f6_12 i (words check_5d38638ae8f6_12 i) = .yes :=
  positive_iff check_5d38638ae8f6_12 e i
example : tests check_5d38638ae8f6_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第二十九条（节选）　在水利工程管理范围内，禁止任何单位和个人从事下列活动：（一）在行洪、排涝的河道和渠道内设置影响行洪和输水的障碍物或者种植林木和高秆作物；（二）倾倒、堆放影响水利工程安全或者正常运行的废弃物；
按引导语核对前两项禁止事项
-/
def check_1719c6a94816_29 : Rule :=
  ⟨"在水利工程管理范围内，禁止任何单位和个人从事下列活动", .ban, "在行洪、排涝的河道和渠道内设置影响行洪和输水的障碍物或者种植林木和高秆作物", "倾倒、堆放影响水利工程安全或者正常运行的废弃物"⟩
theorem rule_1719c6a94816_29 (e : Evidence) (i : Position) :
    review check_1719c6a94816_29 e i = .prohibited ↔
    e.applies check_1719c6a94816_29 i (words check_1719c6a94816_29 i) = .yes ∧
    e.fact check_1719c6a94816_29 i (words check_1719c6a94816_29 i) = .yes :=
  positive_iff check_1719c6a94816_29 e i
example : tests check_1719c6a94816_29 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第十二条（节选）　下列区域为禁采区：（一）河道防洪工程、河道和航道整治工程、水库枢纽、水文观测设施、水质监测设施、航道设施、涵闸以及取水、排水、水电站等水工程安全保护范围；（二）河道顶冲段、险工、险段、护堤地；
按引导语核对前两项的归属
-/
def check_7414f8ad09ff_12 : Rule :=
  ⟨"下列区域为禁采区", .member, "河道防洪工程、河道和航道整治工程、水库枢纽、水文观测设施、水质监测设施、航道设施、涵闸以及取水、排水、水电站等水工程安全保护范围", "河道顶冲段、险工、险段、护堤地"⟩
theorem rule_7414f8ad09ff_12 (e : Evidence) (i : Position) :
    review check_7414f8ad09ff_12 e i = .listed ↔
    e.applies check_7414f8ad09ff_12 i (words check_7414f8ad09ff_12 i) = .yes ∧
    e.fact check_7414f8ad09ff_12 i (words check_7414f8ad09ff_12 i) = .yes :=
  positive_iff check_7414f8ad09ff_12 e i
example : tests check_7414f8ad09ff_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第四十条（节选）　各级人民政府和有关部门及其工作人员有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不执行已批准的河道采砂规划，擅自修改河道采砂规划或者违反河道采砂规划批准采砂的；（二）不按照规定实施河道采砂许可或者核签河道砂石采运管理单等其他相关证件的；
按引导语核对前两项的归属
-/
def check_7414f8ad09ff_40 : Rule :=
  ⟨"各级人民政府和有关部门及其工作人员有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "不执行已批准的河道采砂规划，擅自修改河道采砂规划或者违反河道采砂规划批准采砂的", "不按照规定实施河道采砂许可或者核签河道砂石采运管理单等其他相关证件的"⟩
theorem rule_7414f8ad09ff_40 (e : Evidence) (i : Position) :
    review check_7414f8ad09ff_40 e i = .listed ↔
    e.applies check_7414f8ad09ff_40 i (words check_7414f8ad09ff_40 i) = .yes ∧
    e.fact check_7414f8ad09ff_40 i (words check_7414f8ad09ff_40 i) = .yes :=
  positive_iff check_7414f8ad09ff_40 e i
example : tests check_7414f8ad09ff_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第五条（节选）　法制宣传教育的基本任务：（一）普及宪法和法律、法规基本知识，教育广大公民依法行使公民权利，履行公民义务；（二）增强国家公务员特别是担任各级领导职务的公务员的法制观念，提高依法决策、依法行政、依法管理的水平；
按引导语核对前两项的归属
-/
def check_cfff438c4e64_5 : Rule :=
  ⟨"法制宣传教育的基本任务", .member, "普及宪法和法律、法规基本知识，教育广大公民依法行使公民权利，履行公民义务", "增强国家公务员特别是担任各级领导职务的公务员的法制观念，提高依法决策、依法行政、依法管理的水平"⟩
theorem rule_cfff438c4e64_5 (e : Evidence) (i : Position) :
    review check_cfff438c4e64_5 e i = .listed ↔
    e.applies check_cfff438c4e64_5 i (words check_cfff438c4e64_5 i) = .yes ∧
    e.fact check_cfff438c4e64_5 i (words check_cfff438c4e64_5 i) = .yes :=
  positive_iff check_cfff438c4e64_5 e i
example : tests check_cfff438c4e64_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第二十二条（节选）　法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况：（一）无固定生活来源的未成年人、老年人、残疾人等特定群体；（二）社会救助、司法救助或者优抚对象；
按引导语核对前两项的归属
-/
def check_95320414b178_22 : Rule :=
  ⟨"法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况", .member, "无固定生活来源的未成年人、老年人、残疾人等特定群体", "社会救助、司法救助或者优抚对象"⟩
theorem rule_95320414b178_22 (e : Evidence) (i : Position) :
    review check_95320414b178_22 e i = .listed ↔
    e.applies check_95320414b178_22 i (words check_95320414b178_22 i) = .yes ∧
    e.fact check_95320414b178_22 i (words check_95320414b178_22 i) = .yes :=
  positive_iff check_95320414b178_22 e i
example : tests check_95320414b178_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第十五条（节选）　消防救援机构应当履行下列消防工作职责：（一）贯彻执行消防法律、法规、规章和技术规范、技术标准；（二）开展消防宣传教育，组织指导消防安全培训；
按引导语核对前两项义务
-/
def check_af7a4912421b_15 : Rule :=
  ⟨"消防救援机构应当履行下列消防工作职责", .must, "贯彻执行消防法律、法规、规章和技术规范、技术标准", "开展消防宣传教育，组织指导消防安全培训"⟩
theorem rule_af7a4912421b_15 (e : Evidence) (i : Position) :
    review check_af7a4912421b_15 e i = .fulfilled ↔
    e.applies check_af7a4912421b_15 i (words check_af7a4912421b_15 i) = .yes ∧
    e.fact check_af7a4912421b_15 i (words check_af7a4912421b_15 i) = .yes :=
  positive_iff check_af7a4912421b_15 e i
example : tests check_af7a4912421b_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第十九条（节选）　消防救援机构依法确定的消防安全重点单位，除应当履行本条例第十八条规定的职责外，还应当履行下列消防安全职责：（一）确定消防安全管理人，组织实施本单位的消防安全管理工作；（二）建立消防档案，确定消防安全重点部位，设置防火标志，实行严格管理；
按引导语核对前两项义务
-/
def check_af7a4912421b_19 : Rule :=
  ⟨"消防救援机构依法确定的消防安全重点单位，除应当履行本条例第十八条规定的职责外，还应当履行下列消防安全职责", .must, "确定消防安全管理人，组织实施本单位的消防安全管理工作", "建立消防档案，确定消防安全重点部位，设置防火标志，实行严格管理"⟩
theorem rule_af7a4912421b_19 (e : Evidence) (i : Position) :
    review check_af7a4912421b_19 e i = .fulfilled ↔
    e.applies check_af7a4912421b_19 i (words check_af7a4912421b_19 i) = .yes ∧
    e.fact check_af7a4912421b_19 i (words check_af7a4912421b_19 i) = .yes :=
  positive_iff check_af7a4912421b_19 e i
example : tests check_af7a4912421b_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第二十三条（节选）　公民应当履行下列消防安全义务：（一）遵守消防法律、法规、规章和有关消防安全规定；（二）安全用火、用电、用油、用气；
按引导语核对前两项义务
-/
def check_af7a4912421b_23 : Rule :=
  ⟨"公民应当履行下列消防安全义务", .must, "遵守消防法律、法规、规章和有关消防安全规定", "安全用火、用电、用油、用气"⟩
theorem rule_af7a4912421b_23 (e : Evidence) (i : Position) :
    review check_af7a4912421b_23 e i = .fulfilled ↔
    e.applies check_af7a4912421b_23 i (words check_af7a4912421b_23 i) = .yes ∧
    e.fact check_af7a4912421b_23 i (words check_af7a4912421b_23 i) = .yes :=
  positive_iff check_af7a4912421b_23 e i
example : tests check_af7a4912421b_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第五十条（节选）　下列人员应当接受消防安全教育培训：（一）机关、团体、企业、事业等单位消防安全责任人、消防安全管理人员；（二）专（兼）职消防队员；
按引导语核对前两项的归属
-/
def check_af7a4912421b_50 : Rule :=
  ⟨"下列人员应当接受消防安全教育培训", .member, "机关、团体、企业、事业等单位消防安全责任人、消防安全管理人员", "专（兼）职消防队员"⟩
theorem rule_af7a4912421b_50 (e : Evidence) (i : Position) :
    review check_af7a4912421b_50 e i = .listed ↔
    e.applies check_af7a4912421b_50 i (words check_af7a4912421b_50 i) = .yes ∧
    e.fact check_af7a4912421b_50 i (words check_af7a4912421b_50 i) = .yes :=
  positive_iff check_af7a4912421b_50 e i
example : tests check_af7a4912421b_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第二十二条（节选）　价格主管部门的涉案物品价格鉴证人员违反本条例规定，有下列情形之一的，依法给予处分；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：（一）价格鉴证人员应当回避而不回避的；（二）参与影响价格鉴证工作正常进行的活动，作出虚假鉴证结论的；
按引导语核对前两项的归属
-/
def check_d005060d1f86_22 : Rule :=
  ⟨"价格主管部门的涉案物品价格鉴证人员违反本条例规定，有下列情形之一的，依法给予处分；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任", .member, "价格鉴证人员应当回避而不回避的", "参与影响价格鉴证工作正常进行的活动，作出虚假鉴证结论的"⟩
theorem rule_d005060d1f86_22 (e : Evidence) (i : Position) :
    review check_d005060d1f86_22 e i = .listed ↔
    e.applies check_d005060d1f86_22 i (words check_d005060d1f86_22 i) = .yes ∧
    e.fact check_d005060d1f86_22 i (words check_d005060d1f86_22 i) = .yes :=
  positive_iff check_d005060d1f86_22 e i
example : tests check_d005060d1f86_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第二十三条（节选）　市、县、市辖区人民政府的渡口主管部门和乡、镇人民政府的职责：（一）组织实施渡口管理法规，督促并帮助所属渡口建立安全生产责任制；（二）拟订、上报和组织实施渡口发展规划和船舶更新改造计划；
按引导语核对前两项义务
-/
def check_d7b5c707d80f_23 : Rule :=
  ⟨"市、县、市辖区人民政府的渡口主管部门和乡、镇人民政府的职责", .must, "组织实施渡口管理法规，督促并帮助所属渡口建立安全生产责任制", "拟订、上报和组织实施渡口发展规划和船舶更新改造计划"⟩
theorem rule_d7b5c707d80f_23 (e : Evidence) (i : Position) :
    review check_d7b5c707d80f_23 e i = .fulfilled ↔
    e.applies check_d7b5c707d80f_23 i (words check_d7b5c707d80f_23 i) = .yes ∧
    e.fact check_d7b5c707d80f_23 i (words check_d7b5c707d80f_23 i) = .yes :=
  positive_iff check_d7b5c707d80f_23 e i
example : tests check_d7b5c707d80f_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第十五条（节选）　具备下列条件之一的湿地，应当建立湿地自然保护区：（一）代表不同类型的典型天然湿地；（二）具有生物多样性丰富特征或者珍稀、濒危野生生物物种集中分布的湿地；
按引导语核对前两项的归属
-/
def check_017f367cf7cb_15 : Rule :=
  ⟨"具备下列条件之一的湿地，应当建立湿地自然保护区", .member, "代表不同类型的典型天然湿地", "具有生物多样性丰富特征或者珍稀、濒危野生生物物种集中分布的湿地"⟩
theorem rule_017f367cf7cb_15 (e : Evidence) (i : Position) :
    review check_017f367cf7cb_15 e i = .listed ↔
    e.applies check_017f367cf7cb_15 i (words check_017f367cf7cb_15 i) = .yes ∧
    e.fact check_017f367cf7cb_15 i (words check_017f367cf7cb_15 i) = .yes :=
  positive_iff check_017f367cf7cb_15 e i
example : tests check_017f367cf7cb_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第三十四条（节选）　新建房屋符合下列条件后，建设单位方可办理物业交付手续：（一）建设工程竣工验收合格，取得自然资源、住房和城乡建设、人防等部门出具的认可或者准许使用文件，并经县级以上人民政府住房和城乡建设主管部门备案；（二）供水、排水、供电、供气、供热、通信、公共照明、有线电视等设施设备按照规划设计要求建成且达到国家、本省有关建设标准，供水、供电、供气、供热已安装独立计量表具；
按引导语核对前两项的归属
-/
def check_6f620ce6e5e2_34 : Rule :=
  ⟨"新建房屋符合下列条件后，建设单位方可办理物业交付手续", .member, "建设工程竣工验收合格，取得自然资源、住房和城乡建设、人防等部门出具的认可或者准许使用文件，并经县级以上人民政府住房和城乡建设主管部门备案", "供水、排水、供电、供气、供热、通信、公共照明、有线电视等设施设备按照规划设计要求建成且达到国家、本省有关建设标准，供水、供电、供气、供热已安装独立计量表具"⟩
theorem rule_6f620ce6e5e2_34 (e : Evidence) (i : Position) :
    review check_6f620ce6e5e2_34 e i = .listed ↔
    e.applies check_6f620ce6e5e2_34 i (words check_6f620ce6e5e2_34 i) = .yes ∧
    e.fact check_6f620ce6e5e2_34 i (words check_6f620ce6e5e2_34 i) = .yes :=
  positive_iff check_6f620ce6e5e2_34 e i
example : tests check_6f620ce6e5e2_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第八十一条（节选）　本条例规定的面积和人数，按照下列方式计算：（一）专有部分面积，按照不动产登记簿记载的面积计算；尚未进行物权登记的，暂时按照测绘机构的实测面积计算；尚未进行实测的，暂时按照房屋买卖合同记载的面积计算。（二）业主人数，按照专有部分的数量计算，一个专有部分按照一人计算。但建设单位尚未出售或者虽已出售但尚未交付的部分，以及同一买受人拥有一个以上专有部分的，按照一人计算。
按引导语核对前两项的归属
-/
def check_6f620ce6e5e2_81 : Rule :=
  ⟨"本条例规定的面积和人数，按照下列方式计算", .member, "专有部分面积，按照不动产登记簿记载的面积计算；尚未进行物权登记的，暂时按照测绘机构的实测面积计算；尚未进行实测的，暂时按照房屋买卖合同记载的面积计算", "业主人数，按照专有部分的数量计算，一个专有部分按照一人计算。但建设单位尚未出售或者虽已出售但尚未交付的部分，以及同一买受人拥有一个以上专有部分的，按照一人计算"⟩
theorem rule_6f620ce6e5e2_81 (e : Evidence) (i : Position) :
    review check_6f620ce6e5e2_81 e i = .listed ↔
    e.applies check_6f620ce6e5e2_81 i (words check_6f620ce6e5e2_81 i) = .yes ∧
    e.fact check_6f620ce6e5e2_81 i (words check_6f620ce6e5e2_81 i) = .yes :=
  positive_iff check_6f620ce6e5e2_81 e i
example : tests check_6f620ce6e5e2_81 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第三十三条（节选）　电梯使用管理人是电梯使用安全管理的首负责任人，对电梯日常使用安全负责，除遵守本条例第二章第三节规定外，还应当遵守下列规定：（一）一个物业管理区域至少配备一名电梯安全管理人员。（二）确保电梯紧急报警装置正常使用和电梯运行期间值班人员在岗，并对值班人员进行电梯安全使用管理的教育和培训。
按引导语核对前两项义务
-/
def check_b111b306bc3f_33 : Rule :=
  ⟨"电梯使用管理人是电梯使用安全管理的首负责任人，对电梯日常使用安全负责，除遵守本条例第二章第三节规定外，还应当遵守下列规定", .must, "一个物业管理区域至少配备一名电梯安全管理人员", "确保电梯紧急报警装置正常使用和电梯运行期间值班人员在岗，并对值班人员进行电梯安全使用管理的教育和培训"⟩
theorem rule_b111b306bc3f_33 (e : Evidence) (i : Position) :
    review check_b111b306bc3f_33 e i = .fulfilled ↔
    e.applies check_b111b306bc3f_33 i (words check_b111b306bc3f_33 i) = .yes ∧
    e.fact check_b111b306bc3f_33 i (words check_b111b306bc3f_33 i) = .yes :=
  positive_iff check_b111b306bc3f_33 e i
example : tests check_b111b306bc3f_33 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第四十五条（节选）　县级以上人民政府特种设备安全监督管理部门应当对下列情形进行现场检查：（一）接到举报、投诉或者取得涉嫌违法证据的；（二）特种设备发生安全事故或者发现存在安全事故隐患的；
按引导语核对前两项的归属
-/
def check_b111b306bc3f_45 : Rule :=
  ⟨"县级以上人民政府特种设备安全监督管理部门应当对下列情形进行现场检查", .member, "接到举报、投诉或者取得涉嫌违法证据的", "特种设备发生安全事故或者发现存在安全事故隐患的"⟩
theorem rule_b111b306bc3f_45 (e : Evidence) (i : Position) :
    review check_b111b306bc3f_45 e i = .listed ↔
    e.applies check_b111b306bc3f_45 i (words check_b111b306bc3f_45 i) = .yes ∧
    e.fact check_b111b306bc3f_45 i (words check_b111b306bc3f_45 i) = .yes :=
  positive_iff check_b111b306bc3f_45 e i
example : tests check_b111b306bc3f_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第四十条（节选）　违反本条例第十九条、第二十条规定，有下列行为之一的，由县级以上人民政府卫生健康主管部门责令改正；构成违反治安管理行为的，由公安机关依法予以处罚：（一）擅自拆除或者迁移固定献血点；（二）干扰或者妨碍固定献血点正常工作；
按引导语核对前两项的归属
-/
def check_4cf6228e3d8f_40 : Rule :=
  ⟨"违反本条例第十九条、第二十条规定，有下列行为之一的，由县级以上人民政府卫生健康主管部门责令改正；构成违反治安管理行为的，由公安机关依法予以处罚", .member, "擅自拆除或者迁移固定献血点", "干扰或者妨碍固定献血点正常工作"⟩
theorem rule_4cf6228e3d8f_40 (e : Evidence) (i : Position) :
    review check_4cf6228e3d8f_40 e i = .listed ↔
    e.applies check_4cf6228e3d8f_40 i (words check_4cf6228e3d8f_40 i) = .yes ∧
    e.fact check_4cf6228e3d8f_40 i (words check_4cf6228e3d8f_40 i) = .yes :=
  positive_iff check_4cf6228e3d8f_40 e i
example : tests check_4cf6228e3d8f_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第四条（节选）　社会科学普及的主要内容包括：（一）马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想；（二）中国共产党的路线方针政策；
按引导语核对前两项的归属
-/
def check_3812f88f3c4d_4 : Rule :=
  ⟨"社会科学普及的主要内容包括", .member, "马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想", "中国共产党的路线方针政策"⟩
theorem rule_3812f88f3c4d_4 (e : Evidence) (i : Position) :
    review check_3812f88f3c4d_4 e i = .listed ↔
    e.applies check_3812f88f3c4d_4 i (words check_3812f88f3c4d_4 i) = .yes ∧
    e.fact check_3812f88f3c4d_4 i (words check_3812f88f3c4d_4 i) = .yes :=
  positive_iff check_3812f88f3c4d_4 e i
example : tests check_3812f88f3c4d_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第十一条（节选）　除本条例第十条规定的以外，下列事项由省人民代表大会常务委员会制定地方性法规：（一）为执行法律、行政法规的规定，需要根据本省实际情况作出具体规定的事项；（二）属于地方性事务需要制定法规的事项；
按引导语核对前两项的归属
-/
def check_797d3d25c0f4_11 : Rule :=
  ⟨"除本条例第十条规定的以外，下列事项由省人民代表大会常务委员会制定地方性法规", .member, "为执行法律、行政法规的规定，需要根据本省实际情况作出具体规定的事项", "属于地方性事务需要制定法规的事项"⟩
theorem rule_797d3d25c0f4_11 (e : Evidence) (i : Position) :
    review check_797d3d25c0f4_11 e i = .listed ↔
    e.applies check_797d3d25c0f4_11 i (words check_797d3d25c0f4_11 i) = .yes ∧
    e.fact check_797d3d25c0f4_11 i (words check_797d3d25c0f4_11 i) = .yes :=
  positive_iff check_797d3d25c0f4_11 e i
example : tests check_797d3d25c0f4_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第二十九条（节选）　县级以上人民政府统计机构或者有关部门有下列行为之一的，由本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；对负有责任的领导人员和直接责任人员，由任免机关或者监察机关依法给予处分：（一）未经批准或者备案擅自组织实施统计调查的；（二）未经批准或者备案擅自变更统计调查制度的内容的；
按引导语核对前两项的归属
-/
def check_a56f8a6a5c0d_29 : Rule :=
  ⟨"县级以上人民政府统计机构或者有关部门有下列行为之一的，由本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；对负有责任的领导人员和直接责任人员，由任免机关或者监察机关依法给予处分", .member, "未经批准或者备案擅自组织实施统计调查的", "未经批准或者备案擅自变更统计调查制度的内容的"⟩
theorem rule_a56f8a6a5c0d_29 (e : Evidence) (i : Position) :
    review check_a56f8a6a5c0d_29 e i = .listed ↔
    e.applies check_a56f8a6a5c0d_29 i (words check_a56f8a6a5c0d_29 i) = .yes ∧
    e.fact check_a56f8a6a5c0d_29 i (words check_a56f8a6a5c0d_29 i) = .yes :=
  positive_iff check_a56f8a6a5c0d_29 e i
example : tests check_a56f8a6a5c0d_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第十九条（节选）　职工代表的义务：（一）学习有关法律、法规、政策，提高参与管理的能力。（二）代表和维护职工的合法权益，如实反映职工群众的意见和要求，认真执行职工代表大会的决议，做好职工代表大会交办的各项工作。
按引导语核对前两项的归属
-/
def check_e4717c4274ad_19 : Rule :=
  ⟨"职工代表的义务", .member, "学习有关法律、法规、政策，提高参与管理的能力", "代表和维护职工的合法权益，如实反映职工群众的意见和要求，认真执行职工代表大会的决议，做好职工代表大会交办的各项工作"⟩
theorem rule_e4717c4274ad_19 (e : Evidence) (i : Position) :
    review check_e4717c4274ad_19 e i = .listed ↔
    e.applies check_e4717c4274ad_19 i (words check_e4717c4274ad_19 i) = .yes ∧
    e.fact check_e4717c4274ad_19 i (words check_e4717c4274ad_19 i) = .yes :=
  positive_iff check_e4717c4274ad_19 e i
example : tests check_e4717c4274ad_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第六条（节选）　血防区县级以上人民政府其他有关部门按照下列规定，履行相关的血防工作职责：（一）发展改革主管部门负责将血防及其科研机构所需基本建设投资按照分级管理的原则列入基本建设计划。（二）财政主管部门负责研究制定有关财政支持政策，加强对血防经费的监督管理。
按引导语核对前两项义务
-/
def check_aa4bd11ffd86_6 : Rule :=
  ⟨"血防区县级以上人民政府其他有关部门按照下列规定，履行相关的血防工作职责", .must, "发展改革主管部门负责将血防及其科研机构所需基本建设投资按照分级管理的原则列入基本建设计划", "财政主管部门负责研究制定有关财政支持政策，加强对血防经费的监督管理"⟩
theorem rule_aa4bd11ffd86_6 (e : Evidence) (i : Position) :
    review check_aa4bd11ffd86_6 e i = .fulfilled ↔
    e.applies check_aa4bd11ffd86_6 i (words check_aa4bd11ffd86_6 i) = .yes ∧
    e.fact check_aa4bd11ffd86_6 i (words check_aa4bd11ffd86_6 i) = .yes :=
  positive_iff check_aa4bd11ffd86_6 e i
example : tests check_aa4bd11ffd86_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第二十五条（节选）　对涉及重大问题或者行政执法机关未按照行政执法监督督办函要求履职、未按照行政执法监督意见书要求纠正的，行政执法监督机构根据不同情形提出下列处理建议，报本级人民政府决定；本级人民政府决定纠正的，制发行政执法监督决定书予以纠正：（一）责令限期履行职责；（二）责令自行撤销或者变更行政执法行为；
按引导语核对前两项的归属
-/
def check_a6f93a69e05a_25 : Rule :=
  ⟨"对涉及重大问题或者行政执法机关未按照行政执法监督督办函要求履职、未按照行政执法监督意见书要求纠正的，行政执法监督机构根据不同情形提出下列处理建议，报本级人民政府决定；本级人民政府决定纠正的，制发行政执法监督决定书予以纠正", .member, "责令限期履行职责", "责令自行撤销或者变更行政执法行为"⟩
theorem rule_a6f93a69e05a_25 (e : Evidence) (i : Position) :
    review check_a6f93a69e05a_25 e i = .listed ↔
    e.applies check_a6f93a69e05a_25 i (words check_a6f93a69e05a_25 i) = .yes ∧
    e.fact check_a6f93a69e05a_25 i (words check_a6f93a69e05a_25 i) = .yes :=
  positive_iff check_a6f93a69e05a_25 e i
example : tests check_a6f93a69e05a_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第八十四条（节选）　本条例下列用语的含义：（一）班线客运，是指营运客车在城乡道路上按照固定的线路、时间、站点、班次运行的一种客运方式。（二）包车客运，是指以运送团体旅客为目的，将客车包租给用户安排使用，提供驾驶劳务，按照约定的起讫点和线路行驶，根据行驶里程或者包用时间计费并统一支付费用的一种客运方式。
按引导语核对前两项的归属
-/
def check_27675f8628bd_84 : Rule :=
  ⟨"本条例下列用语的含义", .member, "班线客运，是指营运客车在城乡道路上按照固定的线路、时间、站点、班次运行的一种客运方式", "包车客运，是指以运送团体旅客为目的，将客车包租给用户安排使用，提供驾驶劳务，按照约定的起讫点和线路行驶，根据行驶里程或者包用时间计费并统一支付费用的一种客运方式"⟩
theorem rule_27675f8628bd_84 (e : Evidence) (i : Position) :
    review check_27675f8628bd_84 e i = .listed ↔
    e.applies check_27675f8628bd_84 i (words check_27675f8628bd_84 i) = .yes ∧
    e.fact check_27675f8628bd_84 i (words check_27675f8628bd_84 i) = .yes :=
  positive_iff check_27675f8628bd_84 e i
example : tests check_27675f8628bd_84 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省鄱阳湖流域总磷污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287
原文节选
第十六条（节选）　鄱阳湖流域滨湖地区县级以上人民政府及其有关部门还应当实行下列总磷污染防治措施：（一）在湖泊总磷浓度严重超标的地区，应当在影响湖泊水质的汇水区，采取措施削减化肥用量，禁止使用含磷洗涤剂，全面清理投饵、投肥养殖，实行人放天养，退渔还湖；（二）以水源保护区、城乡结合部、乡镇人民政府所在地、中心村等人口集中区域为重点，加快推进农村生活污水治理和资源化利用；
按引导语核对前两项的归属
-/
def check_cee3b18c0e6e_16 : Rule :=
  ⟨"鄱阳湖流域滨湖地区县级以上人民政府及其有关部门还应当实行下列总磷污染防治措施", .member, "在湖泊总磷浓度严重超标的地区，应当在影响湖泊水质的汇水区，采取措施削减化肥用量，禁止使用含磷洗涤剂，全面清理投饵、投肥养殖，实行人放天养，退渔还湖", "以水源保护区、城乡结合部、乡镇人民政府所在地、中心村等人口集中区域为重点，加快推进农村生活污水治理和资源化利用"⟩
theorem rule_cee3b18c0e6e_16 (e : Evidence) (i : Position) :
    review check_cee3b18c0e6e_16 e i = .listed ↔
    e.applies check_cee3b18c0e6e_16 i (words check_cee3b18c0e6e_16 i) = .yes ∧
    e.fact check_cee3b18c0e6e_16 i (words check_cee3b18c0e6e_16 i) = .yes :=
  positive_iff check_cee3b18c0e6e_16 e i
example : tests check_cee3b18c0e6e_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第二十六条（节选）　下列工程必须进行地震安全性评价，并根据地震安全性评价结果，确定抗震设防要求：（一）交通工程1.单孔跨径大于一百五十米或者墩高八十米及以上的特大桥梁，跨越大江大河或者三千米以上的隧道，城市轨道交通，城市道路中悬索桥、斜拉桥以及在市政交通网络中占关键地位、承担交通量大的大跨度桥；2.铁路、公路干线上的大中城市火车站与铁路枢纽工程、一级汽车客运站；3.新建、扩建民用航空机场，五千吨级以上港口工程。（二）能源工程1.国家、省、设区的市电力调度中心；2.单机容量三百兆瓦以上或者规划容量八百兆瓦以上的火力发电厂；3.单机容量一百兆瓦以上或者总装机容量三百兆瓦以上的水力发电厂、抽水蓄能电站；4.枢纽变电站（所）和五百千伏以上变电站（所）、五百千伏以上线路大跨越塔；5.十亿立方米以上的大型水库和I级挡水坝。
按引导语核对前两项的归属
-/
def check_ee0c0e3e8790_26 : Rule :=
  ⟨"下列工程必须进行地震安全性评价，并根据地震安全性评价结果，确定抗震设防要求", .member, "交通工程1.单孔跨径大于一百五十米或者墩高八十米及以上的特大桥梁，跨越大江大河或者三千米以上的隧道，城市轨道交通，城市道路中悬索桥、斜拉桥以及在市政交通网络中占关键地位、承担交通量大的大跨度桥；2.铁路、公路干线上的大中城市火车站与铁路枢纽工程、一级汽车客运站；3.新建、扩建民用航空机场，五千吨级以上港口工程", "能源工程1.国家、省、设区的市电力调度中心；2.单机容量三百兆瓦以上或者规划容量八百兆瓦以上的火力发电厂；3.单机容量一百兆瓦以上或者总装机容量三百兆瓦以上的水力发电厂、抽水蓄能电站；4.枢纽变电站（所）和五百千伏以上变电站（所）、五百千伏以上线路大跨越塔；5.十亿立方米以上的大型水库和I级挡水坝"⟩
theorem rule_ee0c0e3e8790_26 (e : Evidence) (i : Position) :
    review check_ee0c0e3e8790_26 e i = .listed ↔
    e.applies check_ee0c0e3e8790_26 i (words check_ee0c0e3e8790_26 i) = .yes ∧
    e.fact check_ee0c0e3e8790_26 i (words check_ee0c0e3e8790_26 i) = .yes :=
  positive_iff check_ee0c0e3e8790_26 e i
example : tests check_ee0c0e3e8790_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第三十条（节选）　已经建成的下列建设工程，未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的，其所有权人应当按照国家有关规定进行抗震性能鉴定，并采取必要的抗震加固措施：（一）重大建设工程；（二）可能发生严重次生灾害的建设工程；
按引导语核对前两项的归属
-/
def check_ee0c0e3e8790_30 : Rule :=
  ⟨"已经建成的下列建设工程，未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的，其所有权人应当按照国家有关规定进行抗震性能鉴定，并采取必要的抗震加固措施", .member, "重大建设工程", "可能发生严重次生灾害的建设工程"⟩
theorem rule_ee0c0e3e8790_30 (e : Evidence) (i : Position) :
    review check_ee0c0e3e8790_30 e i = .listed ↔
    e.applies check_ee0c0e3e8790_30 i (words check_ee0c0e3e8790_30 i) = .yes ∧
    e.fact check_ee0c0e3e8790_30 i (words check_ee0c0e3e8790_30 i) = .yes :=
  positive_iff check_ee0c0e3e8790_30 e i
example : tests check_ee0c0e3e8790_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第十条（节选）　食品小作坊、小餐饮、小食杂店和食品小摊贩生产经营食品应当符合国家规定和食品安全要求，并遵守下列规定：（一）食品原料、食品添加剂符合国家规定和食品安全要求，按照国家标准和规定使用食品添加剂；（二）用水符合国家规定的生活饮用水卫生标准；
按引导语核对前两项义务
-/
def check_b335a1bc4d0c_10 : Rule :=
  ⟨"食品小作坊、小餐饮、小食杂店和食品小摊贩生产经营食品应当符合国家规定和食品安全要求，并遵守下列规定", .must, "食品原料、食品添加剂符合国家规定和食品安全要求，按照国家标准和规定使用食品添加剂", "用水符合国家规定的生活饮用水卫生标准"⟩
theorem rule_b335a1bc4d0c_10 (e : Evidence) (i : Position) :
    review check_b335a1bc4d0c_10 e i = .fulfilled ↔
    e.applies check_b335a1bc4d0c_10 i (words check_b335a1bc4d0c_10 i) = .yes ∧
    e.fact check_b335a1bc4d0c_10 i (words check_b335a1bc4d0c_10 i) = .yes :=
  positive_iff check_b335a1bc4d0c_10 e i
example : tests check_b335a1bc4d0c_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
