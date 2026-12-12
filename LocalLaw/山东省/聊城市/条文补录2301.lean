import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第八条（节选）　市、县（市、区）人民政府教育和体育部门应当推行国家体育锻炼标准，健全国民体质监测服务体系，定期组织开展国民体质监测，并将监测结果向社会公布。
并列行为核对
-/
def check_b5d95046d618_8 : Rule := ⟨"市、县（市、区）人民政府教育和体育部门", "推行国家体育锻炼标准，健全国民体质监测服务体系，定期组织开展国民体质监测", .none, "将监测结果向社会公布"⟩
theorem rule_b5d95046d618_8 (e : Evidence) :
    review check_b5d95046d618_8 e = .met ↔ fulfilled check_b5d95046d618_8 e :=
  met_iff check_b5d95046d618_8 e
example : tests check_b5d95046d618_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第四十五条（节选）　对可能危及消费者人身安全的体育经营项目，经营者应当向消费者作出明确警示和真实说明，配备相应的专业技术人员，并采取相应的防范措施防止危险发生。
并列行为核对
-/
def check_b5d95046d618_45 : Rule := ⟨"对可能危及消费者人身安全的体育经营项目，经营者", "向消费者作出明确警示和真实说明，配备相应的专业技术人员", .none, "采取相应的防范措施防止危险发生"⟩
theorem rule_b5d95046d618_45 (e : Evidence) :
    review check_b5d95046d618_45 e = .met ↔ fulfilled check_b5d95046d618_45 e :=
  met_iff check_b5d95046d618_45 e
example : tests check_b5d95046d618_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第十六条（节选）　供热企业从事供热经营活动，应当依法取得供热经营许可证，并按照相关规定从事供热经营活动。
并列行为核对
-/
def check_4e48627bf47d_16 : Rule := ⟨"供热企业从事供热经营活动，", "依法取得供热经营许可证", .none, "按照相关规定从事供热经营活动"⟩
theorem rule_4e48627bf47d_16 (e : Evidence) :
    review check_4e48627bf47d_16 e = .met ↔ fulfilled check_4e48627bf47d_16 e :=
  met_iff check_4e48627bf47d_16 e
example : tests check_4e48627bf47d_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第五十二条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参考资料。
并列行为核对
-/
def check_8cc1596624e5_52 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参考资料"⟩
theorem rule_8cc1596624e5_52 (e : Evidence) :
    review check_8cc1596624e5_52 e = .met ↔ fulfilled check_8cc1596624e5_52 e :=
  met_iff check_8cc1596624e5_52 e
example : tests check_8cc1596624e5_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文节选
第二十二条（节选）　市、县（市、区）人民政府古树名木主管部门应当建立健全古树名木损害投诉、举报制度，公布投诉、举报方式，及时受理相关投诉、举报，并依法予以查处。
并列依据核对
-/
def check_2933b2590f2b_22 : Rule := ⟨"市、县（市、区）人民政府古树名木主管部门", "建立健全古树名木损害投诉、举报制度，公布投诉、举报方式，及时受理相关投诉、举报", .legalBasis "依法", "予以查处"⟩
theorem rule_2933b2590f2b_22 (e : Evidence) :
    review check_2933b2590f2b_22 e = .met ↔ fulfilled check_2933b2590f2b_22 e :=
  met_iff check_2933b2590f2b_22 e
example : tests check_2933b2590f2b_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第四十二条（节选）　工程监理单位应当在审核施工方案时，将防治扬尘设施、措施作为施工方案的必备内容严格审核把关，并严格履行防治扬尘的现场监理责任。
并列行为核对
-/
def check_f51297b3b9c9_42 : Rule := ⟨"工程监理单位", "在审核施工方案时，将防治扬尘设施、措施作为施工方案的必备内容严格审核把关", .none, "严格履行防治扬尘的现场监理责任"⟩
theorem rule_f51297b3b9c9_42 (e : Evidence) :
    review check_f51297b3b9c9_42 e = .met ↔ fulfilled check_f51297b3b9c9_42 e :=
  met_iff check_f51297b3b9c9_42 e
example : tests check_f51297b3b9c9_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第二十四条（节选）　新建、改建、扩建城乡基础设施、居住小区等建设项目，应当同步规划建设雨水收集利用和污水处理回用设施，并采取雨污分流等措施，
并列行为核对
-/
def check_c05b328b2e02_24 : Rule := ⟨"新建、改建、扩建城乡基础设施、居住小区等建设项目，", "同步规划建设雨水收集利用和污水处理回用设施", .none, "采取雨污分流等措施"⟩
theorem rule_c05b328b2e02_24 (e : Evidence) :
    review check_c05b328b2e02_24 e = .met ↔ fulfilled check_c05b328b2e02_24 e :=
  met_iff check_c05b328b2e02_24 e
example : tests check_c05b328b2e02_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第三十一条（节选）　规模化畜禽养殖场应当配套建设粪便污水贮存、处理、利用设施，实施雨污分流和粪便污水资源化利用，并保证外排污水达标排放。
并列行为核对
-/
def check_c05b328b2e02_31 : Rule := ⟨"规模化畜禽养殖场", "配套建设粪便污水贮存、处理、利用设施，实施雨污分流和粪便污水资源化利用", .none, "保证外排污水达标排放"⟩
theorem rule_c05b328b2e02_31 (e : Evidence) :
    review check_c05b328b2e02_31 e = .met ↔ fulfilled check_c05b328b2e02_31 e :=
  met_iff check_c05b328b2e02_31 e
example : tests check_c05b328b2e02_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第三十六条（节选）　使用东阿岩溶地下水的区域，应当建设第二水源，并逐步建设东阿岩溶地下水、第二水源分别供水系统，
并列行为核对
-/
def check_c05b328b2e02_36 : Rule := ⟨"使用东阿岩溶地下水的区域，", "建设第二水源", .none, "逐步建设东阿岩溶地下水、第二水源分别供水系统"⟩
theorem rule_c05b328b2e02_36 (e : Evidence) :
    review check_c05b328b2e02_36 e = .met ↔ fulfilled check_c05b328b2e02_36 e :=
  met_iff check_c05b328b2e02_36 e
example : tests check_c05b328b2e02_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第四十条（节选）　市、县（市、区）人民政府水行政主管部门应当会同有关部门，编制本行政区域地下水超采综合治理方案，明确地下水压采目标和措施并组织实施。
并列行为核对
-/
def check_c05b328b2e02_40 : Rule := ⟨"市、县（市、区）人民政府水行政主管部门", "会同有关部门，编制本行政区域地下水超采综合治理方案，明确地下水压采目标和措施", .none, "组织实施"⟩
theorem rule_c05b328b2e02_40 (e : Evidence) :
    review check_c05b328b2e02_40 e = .met ↔ fulfilled check_c05b328b2e02_40 e :=
  met_iff check_c05b328b2e02_40 e
example : tests check_c05b328b2e02_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第五十条（节选）　市、县（市、区）人民政府应当对新建和已建成的人工湿地，明确运营管理主体，并将财政投资的人工湿地运营管理经费纳入预算。
并列行为核对
-/
def check_c05b328b2e02_50 : Rule := ⟨"市、县（市、区）人民政府", "对新建和已建成的人工湿地，明确运营管理主体", .none, "将财政投资的人工湿地运营管理经费纳入预算"⟩
theorem rule_c05b328b2e02_50 (e : Evidence) :
    review check_c05b328b2e02_50 e = .met ↔ fulfilled check_c05b328b2e02_50 e :=
  met_iff check_c05b328b2e02_50 e
example : tests check_c05b328b2e02_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第四十六条（节选）　物业服务区域内共用部位、共用设施设备存在安全隐患时，物业服务人应当设置明显的警示标志，采取具体防范措施，及时告知业主委员会，并向有关部门报告。
并列行为核对
-/
def check_1d5ed61d42c6_46 : Rule := ⟨"物业服务区域内共用部位、共用设施设备存在安全隐患时，物业服务人", "设置明显的警示标志，采取具体防范措施，及时告知业主委员会", .none, "向有关部门报告"⟩
theorem rule_1d5ed61d42c6_46 (e : Evidence) :
    review check_1d5ed61d42c6_46 e = .met ↔ fulfilled check_1d5ed61d42c6_46 e :=
  met_iff check_1d5ed61d42c6_46 e
example : tests check_1d5ed61d42c6_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
