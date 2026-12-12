import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第七条（节选）　市、县教育行政部门应当按照公平、公开和有利于就近入学的原则，合理拟定学区划分方案，报本级人民政府批准实施，并向社会公布，
并列公开核对
-/
def check_97cce4475a5f_7 : Rule := ⟨"市、县教育行政部门", "按照公平、公开和有利于就近入学的原则，合理拟定学区划分方案，报本级人民政府批准实施", .audience "向社会", "公布"⟩
theorem rule_97cce4475a5f_7 (e : Evidence) :
    review check_97cce4475a5f_7 e = .met ↔ fulfilled check_97cce4475a5f_7 e :=
  met_iff check_97cce4475a5f_7 e
example : tests check_97cce4475a5f_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第二十八条（节选）　向常务委员会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_98337048664b_28 : Rule := ⟨"向常务委员会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_98337048664b_28 (e : Evidence) :
    review check_98337048664b_28 e = .met ↔ fulfilled check_98337048664b_28 e :=
  met_iff check_98337048664b_28 e
example : tests check_98337048664b_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文节选
第七条（节选）　省、市、县人力资源社会保障主管部门应当会同同级工会和工商业联合会、企业家协会等企业方面代表建立劳动关系三方协商机制，协商并研究解决涉及企业民主管理的重大问题。
并列行为核对
-/
def check_4b53a8c74d37_7 : Rule := ⟨"省、市、县人力资源社会保障主管部门", "会同同级工会和工商业联合会、企业家协会等企业方面代表建立劳动关系三方协商机制，协商", .none, "研究解决涉及企业民主管理的重大问题"⟩
theorem rule_4b53a8c74d37_7 (e : Evidence) :
    review check_4b53a8c74d37_7 e = .met ↔ fulfilled check_4b53a8c74d37_7 e :=
  met_iff check_4b53a8c74d37_7 e
example : tests check_4b53a8c74d37_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第十四条（节选）　制定涉及市场主体经济活动政策的，应当强化政策沟通和预期引导，依法依规履行政策调整程序，根据实际设置合理过渡期，并加强政策发布和解读引导。
并列行为核对
-/
def check_88c94f584724_14 : Rule := ⟨"制定涉及市场主体经济活动政策的，", "强化政策沟通和预期引导，依法依规履行政策调整程序，根据实际设置合理过渡期", .none, "加强政策发布和解读引导"⟩
theorem rule_88c94f584724_14 (e : Evidence) :
    review check_88c94f584724_14 e = .met ↔ fulfilled check_88c94f584724_14 e :=
  met_iff check_88c94f584724_14 e
example : tests check_88c94f584724_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第七十六条（节选）　省、市、县人民政府应当加快推进养老服务领域社会信用体系建设，加强养老服务信用信息的记录、归集、共享和披露，并将信用信息作为享受扶持保障政策的参考依据，
并列行为核对
-/
def check_a83ad8cdf931_76 : Rule := ⟨"省、市、县人民政府", "加快推进养老服务领域社会信用体系建设，加强养老服务信用信息的记录、归集、共享和披露", .none, "将信用信息作为享受扶持保障政策的参考依据"⟩
theorem rule_a83ad8cdf931_76 (e : Evidence) :
    review check_a83ad8cdf931_76 e = .met ↔ fulfilled check_a83ad8cdf931_76 e :=
  met_iff check_a83ad8cdf931_76 e
example : tests check_a83ad8cdf931_76 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
原文节选
第十六条（节选）　省级农业机械试验鉴定机构对委托鉴定的农业机械，应当按照省级以上农业机械化行政主管部门公布的农业机械产品试验鉴定大纲进行检测，作出技术评价，并将技术评价结果报省农业机械化行政主管部门审查。
并列行为核对
-/
def check_fe950581c609_16 : Rule := ⟨"省级农业机械试验鉴定机构对委托鉴定的农业机械，", "按照省级以上农业机械化行政主管部门公布的农业机械产品试验鉴定大纲进行检测，作出技术评价", .none, "将技术评价结果报省农业机械化行政主管部门审查"⟩
theorem rule_fe950581c609_16 (e : Evidence) :
    review check_fe950581c609_16 e = .met ↔ fulfilled check_fe950581c609_16 e :=
  met_iff check_fe950581c609_16 e
example : tests check_fe950581c609_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第三十七条（节选）　农业承包合同仲裁委员会应当连同合同纠纷一并作出裁决。
并列行为核对
-/
def check_77494c24e603_37 : Rule := ⟨"农业承包合同仲裁委员会", "连同合同纠纷一", .none, "作出裁决"⟩
theorem rule_77494c24e603_37 (e : Evidence) :
    review check_77494c24e603_37 e = .met ↔ fulfilled check_77494c24e603_37 e :=
  met_iff check_77494c24e603_37 e
example : tests check_77494c24e603_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第三十一条（节选）　食品加工、生鲜超市、农贸市场、农产品批发市场、餐饮服务等产生、收集厨余垃圾的单位和其他生产经营者，应当按照规定单独收集、存放厨余垃圾，并交由具备相应资质条件的单位进行无害化处理。
并列行为核对
-/
def check_4ccffeecb6d9_31 : Rule := ⟨"食品加工、生鲜超市、农贸市场、农产品批发市场、餐饮服务等产生、收集厨余垃圾的单位和其他生产经营者，", "按照规定单独收集、存放厨余垃圾", .none, "交由具备相应资质条件的单位进行无害化处理"⟩
theorem rule_4ccffeecb6d9_31 (e : Evidence) :
    review check_4ccffeecb6d9_31 e = .met ↔ fulfilled check_4ccffeecb6d9_31 e :=
  met_iff check_4ccffeecb6d9_31 e
example : tests check_4ccffeecb6d9_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第十二条（节选）　用于地温空调的地下水取水工程，取水井与注水井的位置应当在同一含水层位，并保持合理的数量和间距，
并列行为核对
-/
def check_696461d51eb4_12 : Rule := ⟨"用于地温空调的地下水取水工程，取水井与注水井的位置", "在同一含水层位", .none, "保持合理的数量和间距"⟩
theorem rule_696461d51eb4_12 (e : Evidence) :
    review check_696461d51eb4_12 e = .met ↔ fulfilled check_696461d51eb4_12 e :=
  met_iff check_696461d51eb4_12 e
example : tests check_696461d51eb4_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第十六条（节选）　直接取用地下水（含地温空调取水、回灌）的单位和个人，应当安装符合国家规定的取水计量设施，并定期检查维修，
并列时效核对
-/
def check_696461d51eb4_16 : Rule := ⟨"直接取用地下水（含地温空调取水、回灌）的单位和个人，", "安装符合国家规定的取水计量设施", .timing "定期", "检查维修"⟩
theorem rule_696461d51eb4_16 (e : Evidence) :
    review check_696461d51eb4_16 e = .met ↔ fulfilled check_696461d51eb4_16 e :=
  met_iff check_696461d51eb4_16 e
example : tests check_696461d51eb4_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第十条（节选）　供热工程的勘察、设计、施工、监理，应当由具有相应资质的单位承担，并执行国家有关技术标准和规范。
并列行为核对
-/
def check_0020b69fd860_10 : Rule := ⟨"供热工程的勘察、设计、施工、监理，", "由具有相应资质的单位承担", .none, "执行国家有关技术标准和规范"⟩
theorem rule_0020b69fd860_10 (e : Evidence) :
    review check_0020b69fd860_10 e = .met ↔ fulfilled check_0020b69fd860_10 e :=
  met_iff check_0020b69fd860_10 e
example : tests check_0020b69fd860_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第二十一条（节选）　市、县人民政府及其有关部门应当对历史文化街区风貌进行整治，在尊重街区整体格局和风貌的前提下进行创新性的更新改造、持续利用，并建立城市更新专项规划与建设管理相融合的城市设计管理体系，
并列行为核对
-/
def check_5989b6e871b5_21 : Rule := ⟨"市、县人民政府及其有关部门", "对历史文化街区风貌进行整治，在尊重街区整体格局和风貌的前提下进行创新性的更新改造、持续利用", .none, "建立城市更新专项规划与建设管理相融合的城市设计管理体系"⟩
theorem rule_5989b6e871b5_21 (e : Evidence) :
    review check_5989b6e871b5_21 e = .met ↔ fulfilled check_5989b6e871b5_21 e :=
  met_iff check_5989b6e871b5_21 e
example : tests check_5989b6e871b5_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第三十三条（节选）　城镇绿化行政主管部门应当对城镇规划区范围内的古树名木进行普查、鉴定、定级、登记、编号，并建立档案，
并列行为核对
-/
def check_6dc80aa549da_33 : Rule := ⟨"城镇绿化行政主管部门", "对城镇规划区范围内的古树名木进行普查、鉴定、定级、登记、编号", .none, "建立档案"⟩
theorem rule_6dc80aa549da_33 (e : Evidence) :
    review check_6dc80aa549da_33 e = .met ↔ fulfilled check_6dc80aa549da_33 e :=
  met_iff check_6dc80aa549da_33 e
example : tests check_6dc80aa549da_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第四十一条（节选）　从事房屋建筑、市政基础设施建设、建筑物拆除、河道整治等活动产生扬尘污染的，施工单位应当按照规定将作业时间、作业地点、排放扬尘污染物的种类及其防治措施等，向所在地负责监督管理扬尘污染防治的主管部门备案，并制定扬尘污染防治实施方案，
并列行为核对
-/
def check_c35d5f74b45e_41 : Rule := ⟨"从事房屋建筑、市政基础设施建设、建筑物拆除、河道整治等活动产生扬尘污染的，施工单位", "按照规定将作业时间、作业地点、排放扬尘污染物的种类及其防治措施等，向所在地负责监督管理扬尘污染防治的主管部门备案", .none, "制定扬尘污染防治实施方案"⟩
theorem rule_c35d5f74b45e_41 (e : Evidence) :
    review check_c35d5f74b45e_41 e = .met ↔ fulfilled check_c35d5f74b45e_41 e :=
  met_iff check_c35d5f74b45e_41 e
example : tests check_c35d5f74b45e_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第五十一条（节选）　排放油烟的餐饮服务业经营者和单位食堂应当安装油烟净化设施并保持正常运行，
并列行为核对
-/
def check_c35d5f74b45e_51 : Rule := ⟨"排放油烟的餐饮服务业经营者和单位食堂", "安装油烟净化设施", .none, "保持正常运行"⟩
theorem rule_c35d5f74b45e_51 (e : Evidence) :
    review check_c35d5f74b45e_51 e = .met ↔ fulfilled check_c35d5f74b45e_51 e :=
  met_iff check_c35d5f74b45e_51 e
example : tests check_c35d5f74b45e_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第三十条（节选）　省、市、县人民政府应当安排一定款项作为见义勇为基金，并将其纳入年度财政预算，
并列行为核对
-/
def check_d780a4c143d3_30 : Rule := ⟨"省、市、县人民政府", "安排一定款项作为见义勇为基金", .none, "将其纳入年度财政预算"⟩
theorem rule_d780a4c143d3_30 (e : Evidence) :
    review check_d780a4c143d3_30 e = .met ↔ fulfilled check_d780a4c143d3_30 e :=
  met_iff check_d780a4c143d3_30 e
example : tests check_d780a4c143d3_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第十条（节选）　省、市、县人民政府应当设立安全生产专项资金，并纳入年度财政预算，
并列行为核对
-/
def check_bc112a34703f_10 : Rule := ⟨"省、市、县人民政府", "设立安全生产专项资金", .none, "纳入年度财政预算"⟩
theorem rule_bc112a34703f_10 (e : Evidence) :
    review check_bc112a34703f_10 e = .met ↔ fulfilled check_bc112a34703f_10 e :=
  met_iff check_bc112a34703f_10 e
example : tests check_bc112a34703f_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国国家通用语言文字法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810cd6f5136
原文节选
第十二条（节选）　机关、社会团体、学校、新闻媒体和公共服务行业应当组织相关人员进行规范汉字的培训，并按照国家有关规定组织测试。
并列行为核对
-/
def check_0473f72108c5_12 : Rule := ⟨"机关、社会团体、学校、新闻媒体和公共服务行业", "组织相关人员进行规范汉字的培训", .none, "按照国家有关规定组织测试"⟩
theorem rule_0473f72108c5_12 (e : Evidence) :
    review check_0473f72108c5_12 e = .met ↔ fulfilled check_0473f72108c5_12 e :=
  met_iff check_0473f72108c5_12 e
example : tests check_0473f72108c5_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
原文节选
第四条（节选）　县级以上人民政府应当根据国务院制定的中国妇女发展纲要，制定本行政区域的妇女发展规划，并将其纳入国民经济和社会发展计划；
并列行为核对
-/
def check_41c4ef9adeeb_4 : Rule := ⟨"县级以上人民政府", "根据国务院制定的中国妇女发展纲要，制定本行政区域的妇女发展规划", .none, "将其纳入国民经济和社会发展计划"⟩
theorem rule_41c4ef9adeeb_4 (e : Evidence) :
    review check_41c4ef9adeeb_4 e = .met ↔ fulfilled check_41c4ef9adeeb_4 e :=
  met_iff check_41c4ef9adeeb_4 e
example : tests check_41c4ef9adeeb_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第三十条（节选）　县级以上各级总工会应当参与劳动模范和先进生产（工作）者待遇政策的制定，并督促有关部门和单位落实劳动模范和先进生产（工作）者的待遇。
并列行为核对
-/
def check_d70e081f13f4_30 : Rule := ⟨"县级以上各级总工会", "参与劳动模范和先进生产（工作）者待遇政策的制定", .none, "督促有关部门和单位落实劳动模范和先进生产（工作）者的待遇"⟩
theorem rule_d70e081f13f4_30 (e : Evidence) :
    review check_d70e081f13f4_30 e = .met ↔ fulfilled check_d70e081f13f4_30 e :=
  met_iff check_d70e081f13f4_30 e
example : tests check_d70e081f13f4_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第十五条（节选）　省、市、县人民政府应当将适合未成年人的文化体育活动场所和设施建设纳入本地区社会发展总体规划并保证实施。
并列行为核对
-/
def check_af323d6bc0c2_15 : Rule := ⟨"省、市、县人民政府", "将适合未成年人的文化体育活动场所和设施建设纳入本地区社会发展总体规划", .none, "保证实施"⟩
theorem rule_af323d6bc0c2_15 (e : Evidence) :
    review check_af323d6bc0c2_15 e = .met ↔ fulfilled check_af323d6bc0c2_15 e :=
  met_iff check_af323d6bc0c2_15 e
example : tests check_af323d6bc0c2_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第十九条（节选）　省、市人民政府对输出水资源的自治县给予的经济补偿应当高于其他地区，并依法建立长效合理的补偿机制。
并列依据核对
-/
def check_4d8ffbd0de34_19 : Rule := ⟨"省、市人民政府对输出水资源的自治县给予的经济补偿", "高于其他地区", .legalBasis "依法", "建立长效合理的补偿机制"⟩
theorem rule_4d8ffbd0de34_19 (e : Evidence) :
    review check_4d8ffbd0de34_19 e = .met ↔ fulfilled check_4d8ffbd0de34_19 e :=
  met_iff check_4d8ffbd0de34_19 e
example : tests check_4d8ffbd0de34_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第三十三条（节选）　省、市的教育、科技、卫生等部门应当组织其他地区的教育、工程技术、医疗卫生等专业人员，定期对口支援自治县，并组织自治县的教育、工程技术、医疗卫生等专业人员到发达地区进行培训。
并列行为核对
-/
def check_4d8ffbd0de34_33 : Rule := ⟨"省、市的教育、科技、卫生等部门", "组织其他地区的教育、工程技术、医疗卫生等专业人员，定期对口支援自治县", .none, "组织自治县的教育、工程技术、医疗卫生等专业人员到发达地区进行培训"⟩
theorem rule_4d8ffbd0de34_33 (e : Evidence) :
    review check_4d8ffbd0de34_33 e = .met ↔ fulfilled check_4d8ffbd0de34_33 e :=
  met_iff check_4d8ffbd0de34_33 e
example : tests check_4d8ffbd0de34_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
原文节选
第十二条（节选）　广播、电视、报纸、电信等媒体传播气象预报和灾害性天气警报，必须使用由当地气象主管机构所属气象台站直接提供的适时气象信息，并标明发布时间和气象台站名称。
并列行为核对
-/
def check_65e28550e7d9_12 : Rule := ⟨"广播、电视、报纸、电信等媒体传播气象预报和灾害性天气警报，", "使用由当地气象主管机构所属气象台站直接提供的适时气象信息", .none, "标明发布时间和气象台站名称"⟩
theorem rule_65e28550e7d9_12 (e : Evidence) :
    review check_65e28550e7d9_12 e = .met ↔ fulfilled check_65e28550e7d9_12 e :=
  met_iff check_65e28550e7d9_12 e
example : tests check_65e28550e7d9_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
原文节选
第十四条（节选）　红十字会接受用于人道主义救助和公益事业的捐赠物资，依法享受税收优惠，有关部门应当按照国家规定优先办理运输和放行等相关手续，并协助红十字会做好捐赠物资的转运工作。
并列行为核对
-/
def check_1a986b50da23_14 : Rule := ⟨"红十字会接受用于人道主义救助和公益事业的捐赠物资，依法享受税收优惠，有关部门", "按照国家规定优先办理运输和放行等相关手续", .none, "协助红十字会做好捐赠物资的转运工作"⟩
theorem rule_1a986b50da23_14 (e : Evidence) :
    review check_1a986b50da23_14 e = .met ↔ fulfilled check_1a986b50da23_14 e :=
  met_iff check_1a986b50da23_14 e
example : tests check_1a986b50da23_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第二十七条（节选）　外国人在我省境内从事狩猎活动，必须在经批准的对外国人开放的狩猎场所进行，并遵守中国的法律、法规。
并列行为核对
-/
def check_031e4642103b_27 : Rule := ⟨"外国人在我省境内从事狩猎活动，", "在经批准的对外国人开放的狩猎场所进行", .none, "遵守中国的法律、法规"⟩
theorem rule_031e4642103b_27 (e : Evidence) :
    review check_031e4642103b_27 e = .met ↔ fulfilled check_031e4642103b_27 e :=
  met_iff check_031e4642103b_27 e
example : tests check_031e4642103b_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第十一条（节选）　农村劳动力输出地和输入地所在的市、县人民政府应当互相配合，建立信息共享和联动机制，共同为农村劳动者进城就业创造平等便利条件，并完善农村劳动者户籍管理、子女就学、公共卫生、住房租购和社会保险等制度。
并列行为核对
-/
def check_baf4a6cf44c1_11 : Rule := ⟨"农村劳动力输出地和输入地所在的市、县人民政府", "互相配合，建立信息共享和联动机制，共同为农村劳动者进城就业创造平等便利条件", .none, "完善农村劳动者户籍管理、子女就学、公共卫生、住房租购和社会保险等制度"⟩
theorem rule_baf4a6cf44c1_11 (e : Evidence) :
    review check_baf4a6cf44c1_11 e = .met ↔ fulfilled check_baf4a6cf44c1_11 e :=
  met_iff check_baf4a6cf44c1_11 e
example : tests check_baf4a6cf44c1_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第二十一条（节选）　因建筑施工、挖掘道路等原因，需要移动固定公共交通设施的，必须经市政公用设施管理单位同意，并按照规定缴纳赔偿费。
并列行为核对
-/
def check_af4bfef039e4_21 : Rule := ⟨"因建筑施工、挖掘道路等原因，需要移动固定公共交通设施的，", "经市政公用设施管理单位同意", .none, "按照规定缴纳赔偿费"⟩
theorem rule_af4bfef039e4_21 (e : Evidence) :
    review check_af4bfef039e4_21 e = .met ↔ fulfilled check_af4bfef039e4_21 e :=
  met_iff check_af4bfef039e4_21 e
example : tests check_af4bfef039e4_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第十五条（节选）　省、市、县人民政府应当采取措施，保障散居少数民族适龄儿童完成九年义务教育，并对家庭困难的散居少数民族学生接受高中教育和高等教育提供帮助。
并列行为核对
-/
def check_9c78eff26d9c_15 : Rule := ⟨"省、市、县人民政府", "采取措施，保障散居少数民族适龄儿童完成九年义务教育", .none, "对家庭困难的散居少数民族学生接受高中教育和高等教育提供帮助"⟩
theorem rule_9c78eff26d9c_15 (e : Evidence) :
    review check_9c78eff26d9c_15 e = .met ↔ fulfilled check_9c78eff26d9c_15 e :=
  met_iff check_9c78eff26d9c_15 e
example : tests check_9c78eff26d9c_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第四十二条（节选）　市、县人民政府应当在重要节假日、旅游高峰期前，对区域旅游客量和道路承载能力进行评估，根据需要制定并公布车辆分流通行方案，
并列行为核对
-/
def check_590508e1bd80_42 : Rule := ⟨"市、县人民政府", "在重要节假日、旅游高峰期前，对区域旅游客量和道路承载能力进行评估，根据需要制定", .none, "公布车辆分流通行方案"⟩
theorem rule_590508e1bd80_42 (e : Evidence) :
    review check_590508e1bd80_42 e = .met ↔ fulfilled check_590508e1bd80_42 e :=
  met_iff check_590508e1bd80_42 e
example : tests check_590508e1bd80_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第二十五条（节选）　省、市、县人民政府应当鼓励和支持农民专业合作社等社会组织和个人采取承包、投资入股等方式参与荒山、荒沟、荒丘、荒滩的水土流失治理，明确治理的范围、标准、期限等，并在资金、技术等方面予以扶持。
并列行为核对
-/
def check_f7223c0aa50d_25 : Rule := ⟨"省、市、县人民政府", "鼓励和支持农民专业合作社等社会组织和个人采取承包、投资入股等方式参与荒山、荒沟、荒丘、荒滩的水土流失治理，明确治理的范围、标准、期限等", .none, "在资金、技术等方面予以扶持"⟩
theorem rule_f7223c0aa50d_25 (e : Evidence) :
    review check_f7223c0aa50d_25 e = .met ↔ fulfilled check_f7223c0aa50d_25 e :=
  met_iff check_f7223c0aa50d_25 e
example : tests check_f7223c0aa50d_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第三条（节选）　省、市、县（含县级市、区，下同）人民政府应当加强对测绘地理信息工作的领导，并将基础测绘纳入国民经济和社会发展规划，
并列行为核对
-/
def check_fa85c2912a87_3 : Rule := ⟨"省、市、县（含县级市、区，下同）人民政府", "加强对测绘地理信息工作的领导", .none, "将基础测绘纳入国民经济和社会发展规划"⟩
theorem rule_fa85c2912a87_3 (e : Evidence) :
    review check_fa85c2912a87_3 e = .met ↔ fulfilled check_fa85c2912a87_3 e :=
  met_iff check_fa85c2912a87_3 e
example : tests check_fa85c2912a87_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第十六条（节选）　从事地理国情监测的单位应当按照国家统一的规范和标准，监测、统计和分析地理国情，并对地理国情监测成果质量负责。
并列行为核对
-/
def check_fa85c2912a87_16 : Rule := ⟨"从事地理国情监测的单位", "按照国家统一的规范和标准，监测、统计和分析地理国情", .none, "对地理国情监测成果质量负责"⟩
theorem rule_fa85c2912a87_16 (e : Evidence) :
    review check_fa85c2912a87_16 e = .met ↔ fulfilled check_fa85c2912a87_16 e :=
  met_iff check_fa85c2912a87_16 e
example : tests check_fa85c2912a87_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第十条（节选）　海洋渔业船舶应当按照规定进行标识、显示号灯和号型，安装安全通信导航、船位监测、消防、救生等设施设备并确保处于良好运行状态，
并列行为核对
-/
def check_5b40b9fb44f8_10 : Rule := ⟨"海洋渔业船舶", "按照规定进行标识、显示号灯和号型，安装安全通信导航、船位监测、消防、救生等设施设备", .none, "确保处于良好运行状态"⟩
theorem rule_5b40b9fb44f8_10 (e : Evidence) :
    review check_5b40b9fb44f8_10 e = .met ↔ fulfilled check_5b40b9fb44f8_10 e :=
  met_iff check_5b40b9fb44f8_10 e
example : tests check_5b40b9fb44f8_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文节选
第九条（节选）　委托人对涉案物品委托估价，应当提交《估价委托书》，并提供有关资料。
并列行为核对
-/
def check_a171c15d6162_9 : Rule := ⟨"委托人对涉案物品委托估价，", "提交《估价委托书》", .none, "提供有关资料"⟩
theorem rule_a171c15d6162_9 (e : Evidence) :
    review check_a171c15d6162_9 e = .met ↔ fulfilled check_a171c15d6162_9 e :=
  met_iff check_a171c15d6162_9 e
example : tests check_a171c15d6162_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第十三条（节选）　清真食品生产经营单位和个人，应当制定清真食品的生产、采集、收购、加工、储存、运输、陈列、供应、销售、检验等环节的管理制度和措施并加强管理。
并列行为核对
-/
def check_1fad915e71b0_13 : Rule := ⟨"清真食品生产经营单位和个人，", "制定清真食品的生产、采集、收购、加工、储存、运输、陈列、供应、销售、检验等环节的管理制度和措施", .none, "加强管理"⟩
theorem rule_1fad915e71b0_13 (e : Evidence) :
    review check_1fad915e71b0_13 e = .met ↔ fulfilled check_1fad915e71b0_13 e :=
  met_iff check_1fad915e71b0_13 e
example : tests check_1fad915e71b0_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文节选
第十一条（节选）　设计、制造、改造渔业船舶的单位和个人，应当符合国家规定的条件，并遵守国家渔业船舶技术规则。
并列行为核对
-/
def check_31a9e93aeb2b_11 : Rule := ⟨"设计、制造、改造渔业船舶的单位和个人，", "符合国家规定的条件", .none, "遵守国家渔业船舶技术规则"⟩
theorem rule_31a9e93aeb2b_11 (e : Evidence) :
    review check_31a9e93aeb2b_11 e = .met ↔ fulfilled check_31a9e93aeb2b_11 e :=
  met_iff check_31a9e93aeb2b_11 e
example : tests check_31a9e93aeb2b_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第七条（节选）　林业草原主管部门和其他有关部门应当公布举报、控告方式，对举报、控告依法及时处理，并依法保护举报人、控告人的合法权益。
并列依据核对
-/
def check_bf7631348d3d_7 : Rule := ⟨"林业草原主管部门和其他有关部门", "公布举报、控告方式，对举报、控告依法及时处理", .legalBasis "依法", "保护举报人、控告人的合法权益"⟩
theorem rule_bf7631348d3d_7 (e : Evidence) :
    review check_bf7631348d3d_7 e = .met ↔ fulfilled check_bf7631348d3d_7 e :=
  met_iff check_bf7631348d3d_7 e
example : tests check_bf7631348d3d_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第六十七条（节选）　经营所得应当单独分类列账，独立核算，每半年公布一次经营所得收支情况，并接受业主监督。
并列行为核对
-/
def check_c717c743a0b1_67 : Rule := ⟨"经营所得", "单独分类列账，独立核算，每半年公布一次经营所得收支情况", .none, "接受业主监督"⟩
theorem rule_c717c743a0b1_67 (e : Evidence) :
    review check_c717c743a0b1_67 e = .met ↔ fulfilled check_c717c743a0b1_67 e :=
  met_iff check_c717c743a0b1_67 e
example : tests check_c717c743a0b1_67 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第六条（节选）　电梯生产、经营、使用、维护保养等单位应当依法建立健全电梯安全责任制度，按照国家有关规定配备电梯安全管理人员、检测人员和作业人员，并按规定对其进行安全教育和技能培训。
并列行为核对
-/
def check_e5f1bc90fe6c_6 : Rule := ⟨"电梯生产、经营、使用、维护保养等单位", "依法建立健全电梯安全责任制度，按照国家有关规定配备电梯安全管理人员、检测人员和作业人员", .none, "按规定对其进行安全教育和技能培训"⟩
theorem rule_e5f1bc90fe6c_6 (e : Evidence) :
    review check_e5f1bc90fe6c_6 e = .met ↔ fulfilled check_e5f1bc90fe6c_6 e :=
  met_iff check_e5f1bc90fe6c_6 e
example : tests check_e5f1bc90fe6c_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第三十一条（节选）　省外企业在我省行政区域内从事电梯维护保养业务和本省企业在省内跨市从事电梯维护保养业务的，应当在业务所在地设置固定的办事场所，配备专业人员和仪器设备，并书面告知业务所在地市市场监督管理部门。
并列方式核对
-/
def check_e5f1bc90fe6c_31 : Rule := ⟨"省外企业在我省行政区域内从事电梯维护保养业务和本省企业在省内跨市从事电梯维护保养业务的，", "在业务所在地设置固定的办事场所，配备专业人员和仪器设备", .form "书面", "告知业务所在地市市场监督管理部门"⟩
theorem rule_e5f1bc90fe6c_31 (e : Evidence) :
    review check_e5f1bc90fe6c_31 e = .met ↔ fulfilled check_e5f1bc90fe6c_31 e :=
  met_iff check_e5f1bc90fe6c_31 e
example : tests check_e5f1bc90fe6c_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .detailMissing,
     .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第三十条（节选）　省、市、县人民政府及其有关部门、负责矛盾纠纷多元预防化解指导工作的机构、司法机关，应当运用互联网、大数据、人工智能等技术手段，预测、筛选、排查矛盾纠纷，并对排查的矛盾纠纷实行信息共享。
并列行为核对
-/
def check_6eb7027b236e_30 : Rule := ⟨"省、市、县人民政府及其有关部门、负责矛盾纠纷多元预防化解指导工作的机构、司法机关，", "运用互联网、大数据、人工智能等技术手段，预测、筛选、排查矛盾纠纷", .none, "对排查的矛盾纠纷实行信息共享"⟩
theorem rule_6eb7027b236e_30 (e : Evidence) :
    review check_6eb7027b236e_30 e = .met ↔ fulfilled check_6eb7027b236e_30 e :=
  met_iff check_6eb7027b236e_30 e
example : tests check_6eb7027b236e_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第四十三条（节选）　人力资源社会保障行政部门应当对拖欠职工工资和社会保险费的用人单位及其法定代表人、主要负责人、投资人按不良信用行为记录在案，并通报行业主管部门和社会征信管理机构、市场监督管理、银行等相关单位；
并列行为核对
-/
def check_8c9a21e0286c_43 : Rule := ⟨"人力资源社会保障行政部门", "对拖欠职工工资和社会保险费的用人单位及其法定代表人、主要负责人、投资人按不良信用行为记录在案", .none, "通报行业主管部门和社会征信管理机构、市场监督管理、银行等相关单位"⟩
theorem rule_8c9a21e0286c_43 (e : Evidence) :
    review check_8c9a21e0286c_43 e = .met ↔ fulfilled check_8c9a21e0286c_43 e :=
  met_iff check_8c9a21e0286c_43 e
example : tests check_8c9a21e0286c_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第六条（节选）　节约用水主管部门应当建立浪费行为举报投诉制度，公布举报投诉方式，及时处理举报投诉，并向举报人反馈处理结果。
并列行为核对
-/
def check_cb89febb3c18_6 : Rule := ⟨"节约用水主管部门", "建立浪费行为举报投诉制度，公布举报投诉方式，及时处理举报投诉", .none, "向举报人反馈处理结果"⟩
theorem rule_cb89febb3c18_6 (e : Evidence) :
    review check_cb89febb3c18_6 e = .met ↔ fulfilled check_cb89febb3c18_6 e :=
  met_iff check_cb89febb3c18_6 e
example : tests check_cb89febb3c18_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第十一条（节选）　计量检定机构、产品质量检验机构和计量公正服务机构在计量考核、认证有效期内，必须符合原考核、认证条件，并按照规定申请复查。
并列行为核对
-/
def check_f7b27afeea21_11 : Rule := ⟨"计量检定机构、产品质量检验机构和计量公正服务机构在计量考核、认证有效期内，", "符合原考核、认证条件", .none, "按照规定申请复查"⟩
theorem rule_f7b27afeea21_11 (e : Evidence) :
    review check_f7b27afeea21_11 e = .met ↔ fulfilled check_f7b27afeea21_11 e :=
  met_iff check_f7b27afeea21_11 e
example : tests check_f7b27afeea21_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第十七条（节选）　出海船舶应当依照法律、法规和国家有关规定刷写船名船号，并保持清晰。
并列行为核对
-/
def check_3f707828146f_17 : Rule := ⟨"出海船舶", "依照法律、法规和国家有关规定刷写船名船号", .none, "保持清晰"⟩
theorem rule_3f707828146f_17 (e : Evidence) :
    review check_3f707828146f_17 e = .met ↔ fulfilled check_3f707828146f_17 e :=
  met_iff check_3f707828146f_17 e
example : tests check_3f707828146f_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第十九条（节选）　驻辽金融管理部门发现可能引发系统性区域性金融风险、严重影响社会稳定的突发事件，应当按照国家有关规定及时向上级管理部门报告，并通报省人民政府。
并列行为核对
-/
def check_319c27a2b260_19 : Rule := ⟨"驻辽金融管理部门发现可能引发系统性区域性金融风险、严重影响社会稳定的突发事件，", "按照国家有关规定及时向上级管理部门报告", .none, "通报省人民政府"⟩
theorem rule_319c27a2b260_19 (e : Evidence) :
    review check_319c27a2b260_19 e = .met ↔ fulfilled check_319c27a2b260_19 e :=
  met_iff check_319c27a2b260_19 e
example : tests check_319c27a2b260_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第八条（节选）　各级防震减灾规划应当纳入国民经济和社会发展总体规划，并做好防震减灾规划与其他各相关规划之间的衔接，
并列行为核对
-/
def check_9b485d3d8e26_8 : Rule := ⟨"各级防震减灾规划", "纳入国民经济和社会发展总体规划", .none, "做好防震减灾规划与其他各相关规划之间的衔接"⟩
theorem rule_9b485d3d8e26_8 (e : Evidence) :
    review check_9b485d3d8e26_8 e = .met ↔ fulfilled check_9b485d3d8e26_8 e :=
  met_iff check_9b485d3d8e26_8 e
example : tests check_9b485d3d8e26_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第十四条（节选）　对本级人民政府批准、公布的代表性项目，文化主管部门应当组织制定保护规划，对省级以上代表性项目予以重点保护，并对保护规划的实施情况进行监督检查，
并列行为核对
-/
def check_2465e5b3a339_14 : Rule := ⟨"对本级人民政府批准、公布的代表性项目，文化主管部门", "组织制定保护规划，对省级以上代表性项目予以重点保护", .none, "对保护规划的实施情况进行监督检查"⟩
theorem rule_2465e5b3a339_14 (e : Evidence) :
    review check_2465e5b3a339_14 e = .met ↔ fulfilled check_2465e5b3a339_14 e :=
  met_iff check_2465e5b3a339_14 e
example : tests check_2465e5b3a339_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第四十一条（节选）　省、市、县人民代表大会常务委员会应当在审查和批准决算时，听取和审议本级人民政府关于上一年度本级预算执行和其他财政收支的审计工作报告，并在每年年末听取和审议本级人民政府关于上一年度本级预算执行和其他财政收支审计查出问题整改情况的报告。
并列行为核对
-/
def check_1310e570443d_41 : Rule := ⟨"省、市、县人民代表大会常务委员会", "在审查和批准决算时，听取和审议本级人民政府关于上一年度本级预算执行和其他财政收支的审计工作报告", .none, "在每年年末听取和审议本级人民政府关于上一年度本级预算执行和其他财政收支审计查出问题整改情况的报告"⟩
theorem rule_1310e570443d_41 (e : Evidence) :
    review check_1310e570443d_41 e = .met ↔ fulfilled check_1310e570443d_41 e :=
  met_iff check_1310e570443d_41 e
example : tests check_1310e570443d_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
