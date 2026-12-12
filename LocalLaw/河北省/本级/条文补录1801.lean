import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第十二条（节选）　省人民政府有关部门，各片区所在地设区的市、县（市、区）人民政府有关部门，雄安新区管委会有关工作机构应当按照各自职责，支持自贸试验区改革创新，
依明示要求办理
-/
def check_655c23a0381a_12 : Rule := ⟨"省人民政府有关部门，各片区所在地设区的市、县（市、区）人民政府有关部门，雄安新区管委会有关工作机构", .instruction, "按照各自职责", "支持自贸试验区改革创新"⟩
theorem rule_655c23a0381a_12 (e : Evidence) :
    review check_655c23a0381a_12 e = .missing ↔ gap check_655c23a0381a_12 e :=
  gap_iff check_655c23a0381a_12 e
example : tests check_655c23a0381a_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第十八条（节选）　森林、林木、林地的经营单位和个人应当按照林业和草原主管部门的规定，建立健全森林草原防火责任制，
依明示要求办理
-/
def check_53829ec33b70_18 : Rule := ⟨"森林、林木、林地的经营单位和个人", .instruction, "按照林业和草原主管部门的规定", "建立健全森林草原防火责任制"⟩
theorem rule_53829ec33b70_18 (e : Evidence) :
    review check_53829ec33b70_18 e = .missing ↔ gap check_53829ec33b70_18 e :=
  gap_iff check_53829ec33b70_18 e
example : tests check_53829ec33b70_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第十五条（节选）　省人民政府自然资源、住房城乡建设、农业农村等部门应当按照职责分工，制定村庄规划编制导则、农村住房建筑导则和村庄风貌改造提升导则，
依明示要求办理
-/
def check_8d090338a9f8_15 : Rule := ⟨"省人民政府自然资源、住房城乡建设、农业农村等部门", .instruction, "按照职责分工", "制定村庄规划编制导则、农村住房建筑导则和村庄风貌改造提升导则"⟩
theorem rule_8d090338a9f8_15 (e : Evidence) :
    review check_8d090338a9f8_15 e = .missing ↔ gap check_8d090338a9f8_15 e :=
  gap_iff check_8d090338a9f8_15 e
example : tests check_8d090338a9f8_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第十九条（节选）　各级工商业联合会应当按照法律法规和章程规定，协助政府及其有关部门开展优化营商环境的服务和指导工作，
依明示要求办理
-/
def check_3fa898fd068d_19 : Rule := ⟨"各级工商业联合会", .instruction, "按照法律法规和章程规定", "协助政府及其有关部门开展优化营商环境的服务和指导工作"⟩
theorem rule_3fa898fd068d_19 (e : Evidence) :
    review check_3fa898fd068d_19 e = .missing ↔ gap check_3fa898fd068d_19 e :=
  gap_iff check_3fa898fd068d_19 e
example : tests check_3fa898fd068d_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第二十条（节选）　设区的市、县级人民政府应当结合本地实际，安排供热政策性补贴资金，
结合特定情况办理
-/
def check_cd7fc4f3f073_20 : Rule := ⟨"设区的市、县级人民政府", .consider, "结合本地实际", "安排供热政策性补贴资金"⟩
theorem rule_cd7fc4f3f073_20 (e : Evidence) :
    review check_cd7fc4f3f073_20 e = .missing ↔ gap check_cd7fc4f3f073_20 e :=
  gap_iff check_cd7fc4f3f073_20 e
example : tests check_cd7fc4f3f073_20 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第三十条（节选）　省和具备条件的设区的市、县（市、区）人民政府应当按照国家有关规定，设立以财政性资金为引导，
依明示要求办理
-/
def check_71bf86719977_30 : Rule := ⟨"省和具备条件的设区的市、县（市、区）人民政府", .instruction, "按照国家有关规定", "设立以财政性资金为引导"⟩
theorem rule_71bf86719977_30 (e : Evidence) :
    review check_71bf86719977_30 e = .missing ↔ gap check_71bf86719977_30 e :=
  gap_iff check_71bf86719977_30 e
example : tests check_71bf86719977_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第二十二条（节选）　设区的市、县级人民政府应当按照绿色建筑标准，有序推动既有民用建筑绿色改造。
依明示要求办理
-/
def check_a3771ea957b4_22 : Rule := ⟨"设区的市、县级人民政府", .instruction, "按照绿色建筑标准", "有序推动既有民用建筑绿色改造"⟩
theorem rule_a3771ea957b4_22 (e : Evidence) :
    review check_a3771ea957b4_22 e = .missing ↔ gap check_a3771ea957b4_22 e :=
  gap_iff check_a3771ea957b4_22 e
example : tests check_a3771ea957b4_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第五条（节选）　发展改革、科技、工业和信息化、公安、国家安全、财政、政务服务、通信主管部门等有关部门应当按照职责分工，负责信息化相关工作。
依明示要求办理
-/
def check_c9b994ca9f88_5 : Rule := ⟨"发展改革、科技、工业和信息化、公安、国家安全、财政、政务服务、通信主管部门等有关部门", .instruction, "按照职责分工", "负责信息化相关工作"⟩
theorem rule_c9b994ca9f88_5 (e : Evidence) :
    review check_c9b994ca9f88_5 e = .missing ↔ gap check_c9b994ca9f88_5 e :=
  gap_iff check_c9b994ca9f88_5 e
example : tests check_c9b994ca9f88_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第四十七条（节选）　开展老年教育应当根据老年人的特点和学习需求，制定教学计划，
根据实际情况办理
-/
def check_12d8829bab6e_47 : Rule := ⟨"开展老年教育", .circumstance, "根据老年人的特点和学习需求", "制定教学计划"⟩
theorem rule_12d8829bab6e_47 (e : Evidence) :
    review check_12d8829bab6e_47 e = .missing ↔ gap check_12d8829bab6e_47 e :=
  gap_iff check_12d8829bab6e_47 e
example : tests check_12d8829bab6e_47 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第三十二条（节选）　受水区设区的市、县级人民政府应当根据当地经济社会发展情况和用水需求，组织建设引调水工程、地表水厂以及配水管网，
根据实际情况办理
-/
def check_2d3df403292f_32 : Rule := ⟨"受水区设区的市、县级人民政府", .circumstance, "根据当地经济社会发展情况和用水需求", "组织建设引调水工程、地表水厂以及配水管网"⟩
theorem rule_2d3df403292f_32 (e : Evidence) :
    review check_2d3df403292f_32 e = .missing ↔ gap check_2d3df403292f_32 e :=
  gap_iff check_2d3df403292f_32 e
example : tests check_2d3df403292f_32 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第九条（节选）　国家机关、企业事业单位及其他组织应当按照国家、本省发展循环经济的有关规定，建立健全管理制度，
依明示要求办理
-/
def check_7403c2f65118_9 : Rule := ⟨"国家机关、企业事业单位及其他组织", .instruction, "按照国家、本省发展循环经济的有关规定", "建立健全管理制度"⟩
theorem rule_7403c2f65118_9 (e : Evidence) :
    review check_7403c2f65118_9 e = .missing ↔ gap check_7403c2f65118_9 e :=
  gap_iff check_7403c2f65118_9 e
example : tests check_7403c2f65118_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第三十八条（节选）　设区的市、县（市、区）人民政府及其有关部门应当根据循环经济发展规划，统筹建设本区域的再生资源加工利用聚集区，
依明示要求办理
-/
def check_7403c2f65118_38 : Rule := ⟨"设区的市、县（市、区）人民政府及其有关部门", .instruction, "根据循环经济发展规划", "统筹建设本区域的再生资源加工利用聚集区"⟩
theorem rule_7403c2f65118_38 (e : Evidence) :
    review check_7403c2f65118_38 e = .missing ↔ gap check_7403c2f65118_38 e :=
  gap_iff check_7403c2f65118_38 e
example : tests check_7403c2f65118_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第七条（节选）　登记管理机关、业务主管部门应当按照各自职责，加强对哲学社会科学类社会组织的指导服务、监督管理，
依明示要求办理
-/
def check_c6ceb3512dff_7 : Rule := ⟨"登记管理机关、业务主管部门", .instruction, "按照各自职责", "加强对哲学社会科学类社会组织的指导服务、监督管理"⟩
theorem rule_c6ceb3512dff_7 (e : Evidence) :
    review check_c6ceb3512dff_7 e = .missing ↔ gap check_c6ceb3512dff_7 e :=
  gap_iff check_c6ceb3512dff_7 e
example : tests check_c6ceb3512dff_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第十二条（节选）　省社会科学基金项目管理应当按照公开、公平、公正的原则，实行宏观引导、自主申请、平等竞争、同行评审、择优支持。
依明示要求办理
-/
def check_c6ceb3512dff_12 : Rule := ⟨"省社会科学基金项目管理", .instruction, "按照公开、公平、公正的原则", "实行宏观引导、自主申请、平等竞争、同行评审、择优支持"⟩
theorem rule_c6ceb3512dff_12 (e : Evidence) :
    review check_c6ceb3512dff_12 e = .missing ↔ gap check_c6ceb3512dff_12 e :=
  gap_iff check_c6ceb3512dff_12 e
example : tests check_c6ceb3512dff_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第七条（节选）　发展改革、工业和信息化、自然资源、住房城乡建设、交通运输、农业农村、商务、卫生健康、水行政、应急管理、市场监督管理、城市管理、行政审批、邮政等部门应当按照各自职责，做好固体废物污染环境防治的监督管理工作。
依明示要求办理
-/
def check_9283ed4b6456_7 : Rule := ⟨"发展改革、工业和信息化、自然资源、住房城乡建设、交通运输、农业农村、商务、卫生健康、水行政、应急管理、市场监督管理、城市管理、行政审批、邮政等部门", .instruction, "按照各自职责", "做好固体废物污染环境防治的监督管理工作"⟩
theorem rule_9283ed4b6456_7 (e : Evidence) :
    review check_9283ed4b6456_7 e = .missing ↔ gap check_9283ed4b6456_7 e :=
  gap_iff check_9283ed4b6456_7 e
example : tests check_9283ed4b6456_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第二十八条（节选）　省人民政府、省高级人民法院、省人民检察院应当结合各自的工作实际，加强同省人大代表的联系。
结合特定情况办理
-/
def check_595d2e57a812_28 : Rule := ⟨"省人民政府、省高级人民法院、省人民检察院", .consider, "结合各自的工作实际", "加强同省人大代表的联系"⟩
theorem rule_595d2e57a812_28 (e : Evidence) :
    review check_595d2e57a812_28 e = .missing ↔ gap check_595d2e57a812_28 e :=
  gap_iff check_595d2e57a812_28 e
example : tests check_595d2e57a812_28 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第三十一条（节选）　省人民政府、省高级人民法院、省人民检察院应当按照法律、法规的规定，认真办理代表提出的建议、批评和意见。
依明示要求办理
-/
def check_595d2e57a812_31 : Rule := ⟨"省人民政府、省高级人民法院、省人民检察院", .instruction, "按照法律、法规的规定", "认真办理代表提出的建议、批评和意见"⟩
theorem rule_595d2e57a812_31 (e : Evidence) :
    review check_595d2e57a812_31 e = .missing ↔ gap check_595d2e57a812_31 e :=
  gap_iff check_595d2e57a812_31 e
example : tests check_595d2e57a812_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286361cb226a
原文节选
第十六条（节选）　司法行政、文化、新闻、出版、广播、电影、电视等部门和单位，应当根据国防教育的需要，制定规划，
根据实际情况办理
-/
def check_a614a187900b_16 : Rule := ⟨"司法行政、文化、新闻、出版、广播、电影、电视等部门和单位，", .circumstance, "根据国防教育的需要", "制定规划"⟩
theorem rule_a614a187900b_16 (e : Evidence) :
    review check_a614a187900b_16 e = .missing ↔ gap check_a614a187900b_16 e :=
  gap_iff check_a614a187900b_16 e
example : tests check_a614a187900b_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第三十八条（节选）　实施风险管控、修复活动前，土壤污染责任人、土地使用权人应当根据实际情况，采取移除污染源、防止污染扩散、实施安全隔离等措施。
根据实际情况办理
-/
def check_81c1a6dd6b79_38 : Rule := ⟨"实施风险管控、修复活动前，土壤污染责任人、土地使用权人", .circumstance, "根据实际情况", "采取移除污染源、防止污染扩散、实施安全隔离等措施"⟩
theorem rule_81c1a6dd6b79_38 (e : Evidence) :
    review check_81c1a6dd6b79_38 e = .missing ↔ gap check_81c1a6dd6b79_38 e :=
  gap_iff check_81c1a6dd6b79_38 e
example : tests check_81c1a6dd6b79_38 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第五十一条（节选）　对安全利用类和严格管控类农用地地块，土壤污染责任人应当按照国家有关规定以及土壤污染风险评估报告的要求，采取相应的风险管控措施，
依明示要求办理
-/
def check_81c1a6dd6b79_51 : Rule := ⟨"对安全利用类和严格管控类农用地地块，土壤污染责任人", .instruction, "按照国家有关规定以及土壤污染风险评估报告的要求", "采取相应的风险管控措施"⟩
theorem rule_81c1a6dd6b79_51 (e : Evidence) :
    review check_81c1a6dd6b79_51 e = .missing ↔ gap check_81c1a6dd6b79_51 e :=
  gap_iff check_81c1a6dd6b79_51 e
example : tests check_81c1a6dd6b79_51 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第九十二条（节选）　省、设区的市、自治县人民代表大会常务委员会应当按照政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责的要求，加强立法工作队伍和立法能力建设。
依明示要求办理
-/
def check_acb76ce5812d_92 : Rule := ⟨"省、设区的市、自治县人民代表大会常务委员会", .instruction, "按照政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责的要求", "加强立法工作队伍和立法能力建设"⟩
theorem rule_acb76ce5812d_92 (e : Evidence) :
    review check_acb76ce5812d_92 e = .missing ↔ gap check_acb76ce5812d_92 e :=
  gap_iff check_acb76ce5812d_92 e
example : tests check_acb76ce5812d_92 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第十一条（节选）　地方铁路建设应当按照谁投资、谁受益、谁承担风险的原则，鼓励多元化投资进行地方铁路建设和从事地方铁路运营。
依明示要求办理
-/
def check_7f664a7cd69b_11 : Rule := ⟨"地方铁路建设", .instruction, "按照谁投资、谁受益、谁承担风险的原则", "鼓励多元化投资进行地方铁路建设和从事地方铁路运营"⟩
theorem rule_7f664a7cd69b_11 (e : Evidence) :
    review check_7f664a7cd69b_11 e = .missing ↔ gap check_7f664a7cd69b_11 e :=
  gap_iff check_7f664a7cd69b_11 e
example : tests check_7f664a7cd69b_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第十五条（节选）　新建、改建、扩建建设项目应当按照国家和本省有关规定，配套建设生活垃圾分类收集设施，
依明示要求办理
-/
def check_8b9a2175b1ed_15 : Rule := ⟨"新建、改建、扩建建设项目", .instruction, "按照国家和本省有关规定", "配套建设生活垃圾分类收集设施"⟩
theorem rule_8b9a2175b1ed_15 (e : Evidence) :
    review check_8b9a2175b1ed_15 e = .missing ↔ gap check_8b9a2175b1ed_15 e :=
  gap_iff check_8b9a2175b1ed_15 e
example : tests check_8b9a2175b1ed_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第二十七条（节选）　设区的市、县（市、区）人民政府生活垃圾管理部门应当按照国家和本省有关规定，制定生活垃圾分类收集容器、设施设置规范，
依明示要求办理
-/
def check_8b9a2175b1ed_27 : Rule := ⟨"设区的市、县（市、区）人民政府生活垃圾管理部门", .instruction, "按照国家和本省有关规定", "制定生活垃圾分类收集容器、设施设置规范"⟩
theorem rule_8b9a2175b1ed_27 (e : Evidence) :
    review check_8b9a2175b1ed_27 e = .missing ↔ gap check_8b9a2175b1ed_27 e :=
  gap_iff check_8b9a2175b1ed_27 e
example : tests check_8b9a2175b1ed_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第十六条（节选）　编制镇总体规划应当按照有利于农业生产、方便农民生活的要求，确定镇域内村庄布点，
依明示要求办理
-/
def check_0713ee63705a_16 : Rule := ⟨"编制镇总体规划", .instruction, "按照有利于农业生产、方便农民生活的要求", "确定镇域内村庄布点"⟩
theorem rule_0713ee63705a_16 (e : Evidence) :
    review check_0713ee63705a_16 e = .missing ↔ gap check_0713ee63705a_16 e :=
  gap_iff check_0713ee63705a_16 e
example : tests check_0713ee63705a_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第二十九条（节选）　城市、县、镇人民政府应当根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，制定近期建设规划，
依明示要求办理
-/
def check_0713ee63705a_29 : Rule := ⟨"城市、县、镇人民政府", .instruction, "根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划", "制定近期建设规划"⟩
theorem rule_0713ee63705a_29 (e : Evidence) :
    review check_0713ee63705a_29 e = .missing ↔ gap check_0713ee63705a_29 e :=
  gap_iff check_0713ee63705a_29 e
example : tests check_0713ee63705a_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第十七条（节选）　设区的市、县（市）人民政府城市地下管线行业主管部门应当根据城市地下管网综合规划和地下管线专项规划，提出城市地下管线年度建设计划，
依明示要求办理
-/
def check_18369956bb4f_17 : Rule := ⟨"设区的市、县（市）人民政府城市地下管线行业主管部门", .instruction, "根据城市地下管网综合规划和地下管线专项规划", "提出城市地下管线年度建设计划"⟩
theorem rule_18369956bb4f_17 (e : Evidence) :
    review check_18369956bb4f_17 e = .missing ↔ gap check_18369956bb4f_17 e :=
  gap_iff check_18369956bb4f_17 e
example : tests check_18369956bb4f_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第四十九条（节选）　向大气排放汞、铅、铬、镉、类金属砷等污染物的企业事业单位和其他生产经营者，应当依照国家和本省相关标准要求，采取有效措施，
依明示要求办理
-/
def check_72943cdb3206_49 : Rule := ⟨"向大气排放汞、铅、铬、镉、类金属砷等污染物的企业事业单位和其他生产经营者，", .instruction, "依照国家和本省相关标准要求", "采取有效措施"⟩
theorem rule_72943cdb3206_49 (e : Evidence) :
    review check_72943cdb3206_49 e = .missing ↔ gap check_72943cdb3206_49 e :=
  gap_iff check_72943cdb3206_49 e
example : tests check_72943cdb3206_49 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第三十条（节选）　学校、幼儿园应当根据女学生生理发展阶段的特点，开展有针对性的性别知识以及预防性侵犯教育，
根据实际情况办理
-/
def check_efb3addc320f_30 : Rule := ⟨"学校、幼儿园", .circumstance, "根据女学生生理发展阶段的特点", "开展有针对性的性别知识以及预防性侵犯教育"⟩
theorem rule_efb3addc320f_30 (e : Evidence) :
    review check_efb3addc320f_30 e = .missing ↔ gap check_efb3addc320f_30 e :=
  gap_iff check_efb3addc320f_30 e
example : tests check_efb3addc320f_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第三十七条（节选）　女职工较多的用人单位应当根据国家有关规定，建立孕妇休息室、哺乳室等设施。
依明示要求办理
-/
def check_efb3addc320f_37 : Rule := ⟨"女职工较多的用人单位", .instruction, "根据国家有关规定", "建立孕妇休息室、哺乳室等设施"⟩
theorem rule_efb3addc320f_37 (e : Evidence) :
    review check_efb3addc320f_37 e = .missing ↔ gap check_efb3addc320f_37 e :=
  gap_iff check_efb3addc320f_37 e
example : tests check_efb3addc320f_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第十六条（节选）　宗教院校应当根据本宗教传承需要、办学条件和核定的办学规模，制定招生简章。
根据实际情况办理
-/
def check_111af4b3a8ea_16 : Rule := ⟨"宗教院校", .circumstance, "根据本宗教传承需要、办学条件和核定的办学规模", "制定招生简章"⟩
theorem rule_111af4b3a8ea_16 (e : Evidence) :
    review check_111af4b3a8ea_16 e = .missing ↔ gap check_111af4b3a8ea_16 e :=
  gap_iff check_111af4b3a8ea_16 e
example : tests check_111af4b3a8ea_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第六条（节选）　各级工会、共产主义青年团、妇女联合会、工商业联合会、残疾人联合会和其他社会组织，应当按照各自职责，协助本级人民政府开展促进就业工作，
依明示要求办理
-/
def check_72cbf271705b_6 : Rule := ⟨"各级工会、共产主义青年团、妇女联合会、工商业联合会、残疾人联合会和其他社会组织，", .instruction, "按照各自职责", "协助本级人民政府开展促进就业工作"⟩
theorem rule_72cbf271705b_6 (e : Evidence) :
    review check_72cbf271705b_6 e = .missing ↔ gap check_72cbf271705b_6 e :=
  gap_iff check_72cbf271705b_6 e
example : tests check_72cbf271705b_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第三十四条（节选）　国有博物馆、文物保管所及收藏文物的图书馆、档案馆等文物收藏单位应当依照国家有关规定，配备专门的库房、专职技术人员，
依明示要求办理
-/
def check_b2b559d2d279_34 : Rule := ⟨"国有博物馆、文物保管所及收藏文物的图书馆、档案馆等文物收藏单位", .instruction, "依照国家有关规定", "配备专门的库房、专职技术人员"⟩
theorem rule_b2b559d2d279_34 (e : Evidence) :
    review check_b2b559d2d279_34 e = .missing ↔ gap check_b2b559d2d279_34 e :=
  gap_iff check_b2b559d2d279_34 e
example : tests check_b2b559d2d279_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第三十七条（节选）　货运机动车载运超限的不可解体载运物应当按照公安机关交通管理部门的要求，采取保障交通安全的措施，
依明示要求办理
-/
def check_50416c5d08e1_37 : Rule := ⟨"货运机动车载运超限的不可解体载运物", .instruction, "按照公安机关交通管理部门的要求", "采取保障交通安全的措施"⟩
theorem rule_50416c5d08e1_37 (e : Evidence) :
    review check_50416c5d08e1_37 e = .missing ↔ gap check_50416c5d08e1_37 e :=
  gap_iff check_50416c5d08e1_37 e
example : tests check_50416c5d08e1_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第五十八条（节选）　县级以上人民政府及其有关部门应当按照优化传统服务与创新数字服务并行的原则，制定和完善老年人、残疾人等运用数字技术困难群体在出行、就医、消费、文娱、办事等方面的服务保障措施，
依明示要求办理
-/
def check_85c95cf21135_58 : Rule := ⟨"县级以上人民政府及其有关部门", .instruction, "按照优化传统服务与创新数字服务并行的原则", "制定和完善老年人、残疾人等运用数字技术困难群体在出行、就医、消费、文娱、办事等方面的服务保障措施"⟩
theorem rule_85c95cf21135_58 (e : Evidence) :
    review check_85c95cf21135_58 e = .missing ↔ gap check_85c95cf21135_58 e :=
  gap_iff check_85c95cf21135_58 e
example : tests check_85c95cf21135_58 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第七条（节选）　省、设区的市和旅游资源丰富的县级人民政府应当按照国民经济和社会发展规划要求，组织编制本行政区域的旅游发展规划，
依明示要求办理
-/
def check_a2d6edecef1c_7 : Rule := ⟨"省、设区的市和旅游资源丰富的县级人民政府", .instruction, "按照国民经济和社会发展规划要求", "组织编制本行政区域的旅游发展规划"⟩
theorem rule_a2d6edecef1c_7 (e : Evidence) :
    review check_a2d6edecef1c_7 e = .missing ↔ gap check_a2d6edecef1c_7 e :=
  gap_iff check_a2d6edecef1c_7 e
example : tests check_a2d6edecef1c_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第四十六条（节选）　档案馆和机关、团体、企业事业单位和其他组织应当按照国家信息系统安全等级保护等要求，建立健全档案信息系统、档案数字资源安全保密防护体系，
依明示要求办理
-/
def check_eba6ccc7c2d7_46 : Rule := ⟨"档案馆和机关、团体、企业事业单位和其他组织", .instruction, "按照国家信息系统安全等级保护等要求", "建立健全档案信息系统、档案数字资源安全保密防护体系"⟩
theorem rule_eba6ccc7c2d7_46 (e : Evidence) :
    review check_eba6ccc7c2d7_46 e = .missing ↔ gap check_eba6ccc7c2d7_46 e :=
  gap_iff check_eba6ccc7c2d7_46 e
example : tests check_eba6ccc7c2d7_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第五十条（节选）　档案馆和机关、团体、企业事业单位应当按照国家有关规定，建立健全档案数字资源检测、备份、迁移、恢复等工作机制，
依明示要求办理
-/
def check_eba6ccc7c2d7_50 : Rule := ⟨"档案馆和机关、团体、企业事业单位", .instruction, "按照国家有关规定", "建立健全档案数字资源检测、备份、迁移、恢复等工作机制"⟩
theorem rule_eba6ccc7c2d7_50 (e : Evidence) :
    review check_eba6ccc7c2d7_50 e = .missing ↔ gap check_eba6ccc7c2d7_50 e :=
  gap_iff check_eba6ccc7c2d7_50 e
example : tests check_eba6ccc7c2d7_50 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第二十四条（节选）　托儿所、幼儿园应当按照国家和省有关规定，做好儿童保健工作。
依明示要求办理
-/
def check_78aeaaba71f9_24 : Rule := ⟨"托儿所、幼儿园", .instruction, "按照国家和省有关规定", "做好儿童保健工作"⟩
theorem rule_78aeaaba71f9_24 (e : Evidence) :
    review check_78aeaaba71f9_24 e = .missing ↔ gap check_78aeaaba71f9_24 e :=
  gap_iff check_78aeaaba71f9_24 e
example : tests check_78aeaaba71f9_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第二十四条（节选）　采取有偿转让经营权方式经营的，民用机场运营人应当按照国务院民用航空主管部门的规定，遵循公平竞争、满足大众消费需求的原则，
依明示要求办理
-/
def check_31b9e74b77e8_24 : Rule := ⟨"采取有偿转让经营权方式经营的，民用机场运营人", .instruction, "按照国务院民用航空主管部门的规定", "遵循公平竞争、满足大众消费需求的原则"⟩
theorem rule_31b9e74b77e8_24 (e : Evidence) :
    review check_31b9e74b77e8_24 e = .missing ↔ gap check_31b9e74b77e8_24 e :=
  gap_iff check_31b9e74b77e8_24 e
example : tests check_31b9e74b77e8_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第二十七条（节选）　省、设区的市人民政府应当结合本地实际，加大运输机场建设、航线培育等方面的扶持力度。
结合特定情况办理
-/
def check_31b9e74b77e8_27 : Rule := ⟨"省、设区的市人民政府", .consider, "结合本地实际", "加大运输机场建设、航线培育等方面的扶持力度"⟩
theorem rule_31b9e74b77e8_27 (e : Evidence) :
    review check_31b9e74b77e8_27 e = .missing ↔ gap check_31b9e74b77e8_27 e :=
  gap_iff check_31b9e74b77e8_27 e
example : tests check_31b9e74b77e8_27 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第二十八条（节选）　县级以上人民政府应当根据本地区发展实际，采取措施支持通用航空产业发展，
根据实际情况办理
-/
def check_31b9e74b77e8_28 : Rule := ⟨"县级以上人民政府", .circumstance, "根据本地区发展实际", "采取措施支持通用航空产业发展"⟩
theorem rule_31b9e74b77e8_28 (e : Evidence) :
    review check_31b9e74b77e8_28 e = .missing ↔ gap check_31b9e74b77e8_28 e :=
  gap_iff check_31b9e74b77e8_28 e
example : tests check_31b9e74b77e8_28 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第十八条（节选）　省、设区的市人民政府气象主管机构应当根据本行政区域内气候资源监测、调查情况，定期向社会公开发布包括基本气候概况、主要气候事件、气候影响评价等内容的气候公报。
根据实际情况办理
-/
def check_bae668b900a5_18 : Rule := ⟨"省、设区的市人民政府气象主管机构", .circumstance, "根据本行政区域内气候资源监测、调查情况", "定期向社会公开发布包括基本气候概况、主要气候事件、气候影响评价等内容的气候公报"⟩
theorem rule_bae668b900a5_18 (e : Evidence) :
    review check_bae668b900a5_18 e = .missing ↔ gap check_bae668b900a5_18 e :=
  gap_iff check_bae668b900a5_18 e
example : tests check_bae668b900a5_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第十三条（节选）　气象探测设备应当按照国家有关规定，定期开展计量检定。
依明示要求办理
-/
def check_e597296f2b7a_13 : Rule := ⟨"气象探测设备", .instruction, "按照国家有关规定", "定期开展计量检定"⟩
theorem rule_e597296f2b7a_13 (e : Evidence) :
    review check_e597296f2b7a_13 e = .missing ↔ gap check_e597296f2b7a_13 e :=
  gap_iff check_e597296f2b7a_13 e
example : tests check_e597296f2b7a_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第十三条（节选）　设区的市、县（市、区）人民政府应当按照水生态环境保护规划确定的水生态环境质量改善目标的要求，制定限期达标规划，
依明示要求办理
-/
def check_2fc163dd2369_13 : Rule := ⟨"设区的市、县（市、区）人民政府", .instruction, "按照水生态环境保护规划确定的水生态环境质量改善目标的要求", "制定限期达标规划"⟩
theorem rule_2fc163dd2369_13 (e : Evidence) :
    review check_2fc163dd2369_13 e = .missing ↔ gap check_2fc163dd2369_13 e :=
  gap_iff check_2fc163dd2369_13 e
example : tests check_2fc163dd2369_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第三十六条（节选）　船舶以及有关作业单位从事有水污染风险的作业活动，应当按照法律法规、标准和国务院有关部门的规定，采取有效措施，
依明示要求办理
-/
def check_2fc163dd2369_36 : Rule := ⟨"船舶以及有关作业单位从事有水污染风险的作业活动，", .instruction, "按照法律法规、标准和国务院有关部门的规定", "采取有效措施"⟩
theorem rule_2fc163dd2369_36 (e : Evidence) :
    review check_2fc163dd2369_36 e = .missing ↔ gap check_2fc163dd2369_36 e :=
  gap_iff check_2fc163dd2369_36 e
example : tests check_2fc163dd2369_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第三十二条（节选）　张家口市、承德市人民政府应当按照首都水源涵养功能区和京津冀生态环境支撑区建设要求，采取水土保持、地下水超采综合治理、多源引水、保护湿地等措施，
依明示要求办理
-/
def check_35e914854612_32 : Rule := ⟨"张家口市、承德市人民政府", .instruction, "按照首都水源涵养功能区和京津冀生态环境支撑区建设要求", "采取水土保持、地下水超采综合治理、多源引水、保护湿地等措施"⟩
theorem rule_35e914854612_32 (e : Evidence) :
    review check_35e914854612_32 e = .missing ↔ gap check_35e914854612_32 e :=
  gap_iff check_35e914854612_32 e
example : tests check_35e914854612_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第六条（节选）　省和沿海的设区的市、县（市、区）人民政府应当依照国家和本省有关规定，保障公安边防治安执法经费，
依明示要求办理
-/
def check_5fe9abf6c46b_6 : Rule := ⟨"省和沿海的设区的市、县（市、区）人民政府", .instruction, "依照国家和本省有关规定", "保障公安边防治安执法经费"⟩
theorem rule_5fe9abf6c46b_6 (e : Evidence) :
    review check_5fe9abf6c46b_6 e = .missing ↔ gap check_5fe9abf6c46b_6 e :=
  gap_iff check_5fe9abf6c46b_6 e
example : tests check_5fe9abf6c46b_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第三十六条（节选）　人力资源和社会保障、民政等部门应当结合进城务工人员、失业人员、老年人、残疾人等群体的需求和特点，开展劳动权益保障、就业扶持、防范养老诈骗等方面的法治宣传教育，
结合特定情况办理
-/
def check_413d8c4abd9b_36 : Rule := ⟨"人力资源和社会保障、民政等部门", .consider, "结合进城务工人员、失业人员、老年人、残疾人等群体的需求和特点", "开展劳动权益保障、就业扶持、防范养老诈骗等方面的法治宣传教育"⟩
theorem rule_413d8c4abd9b_36 (e : Evidence) :
    review check_413d8c4abd9b_36 e = .missing ↔ gap check_413d8c4abd9b_36 e :=
  gap_iff check_413d8c4abd9b_36 e
example : tests check_413d8c4abd9b_36 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第六十二条（节选）　火灾事故发生后，负责调查处理的人民政府应当根据事故具体情况，成立由消防救援机构牵头，
根据实际情况办理
-/
def check_7f6d626aee9b_62 : Rule := ⟨"火灾事故发生后，负责调查处理的人民政府", .circumstance, "根据事故具体情况", "成立由消防救援机构牵头"⟩
theorem rule_7f6d626aee9b_62 (e : Evidence) :
    review check_7f6d626aee9b_62 e = .missing ↔ gap check_7f6d626aee9b_62 e :=
  gap_iff check_7f6d626aee9b_62 e
example : tests check_7f6d626aee9b_62 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文节选
第八条（节选）　价格主管部门、司法机关、相关行政机关应当按照数字政府建设要求，建立健全价格认定跨部门网上协同机制，
依明示要求办理
-/
def check_a2ba1dbb9968_8 : Rule := ⟨"价格主管部门、司法机关、相关行政机关", .instruction, "按照数字政府建设要求", "建立健全价格认定跨部门网上协同机制"⟩
theorem rule_a2ba1dbb9968_8 (e : Evidence) :
    review check_a2ba1dbb9968_8 e = .missing ↔ gap check_a2ba1dbb9968_8 e :=
  gap_iff check_a2ba1dbb9968_8 e
example : tests check_a2ba1dbb9968_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第六条（节选）　港口经营人应当依照有关环境保护法律法规规定，完善环境保护责任制度，
依明示要求办理
-/
def check_abfd3a490c9c_6 : Rule := ⟨"港口经营人", .instruction, "依照有关环境保护法律法规规定", "完善环境保护责任制度"⟩
theorem rule_abfd3a490c9c_6 (e : Evidence) :
    review check_abfd3a490c9c_6 e = .missing ↔ gap check_abfd3a490c9c_6 e :=
  gap_iff check_abfd3a490c9c_6 e
example : tests check_abfd3a490c9c_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第三十九条（节选）　在港口从事船舶修造、拆解、打捞等作业活动的单位，应当按照国家有关规范和标准，配备相应的污染防治设施、设备和器材，
依明示要求办理
-/
def check_abfd3a490c9c_39 : Rule := ⟨"在港口从事船舶修造、拆解、打捞等作业活动的单位，", .instruction, "按照国家有关规范和标准", "配备相应的污染防治设施、设备和器材"⟩
theorem rule_abfd3a490c9c_39 (e : Evidence) :
    review check_abfd3a490c9c_39 e = .missing ↔ gap check_abfd3a490c9c_39 e :=
  gap_iff check_abfd3a490c9c_39 e
example : tests check_abfd3a490c9c_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第四十五条（节选）　县级以上燃气管理、市场监督管理、交通运输、公安等有关部门应当按照各自职责，加强对燃气经营、燃气使用和燃气设备设施安全状况等的监督检查，
依明示要求办理
-/
def check_b321c6bf1871_45 : Rule := ⟨"县级以上燃气管理、市场监督管理、交通运输、公安等有关部门", .instruction, "按照各自职责", "加强对燃气经营、燃气使用和燃气设备设施安全状况等的监督检查"⟩
theorem rule_b321c6bf1871_45 (e : Evidence) :
    review check_b321c6bf1871_45 e = .missing ↔ gap check_b321c6bf1871_45 e :=
  gap_iff check_b321c6bf1871_45 e
example : tests check_b321c6bf1871_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第十七条（节选）　县级以上人民政府及其有关部门应当根据电力发展规划，采取多种措施开发电源，
依明示要求办理
-/
def check_7cba8fe9d43a_17 : Rule := ⟨"县级以上人民政府及其有关部门", .instruction, "根据电力发展规划", "采取多种措施开发电源"⟩
theorem rule_7cba8fe9d43a_17 (e : Evidence) :
    review check_7cba8fe9d43a_17 e = .missing ↔ gap check_7cba8fe9d43a_17 e :=
  gap_iff check_7cba8fe9d43a_17 e
example : tests check_7cba8fe9d43a_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第二十五条（节选）　供电企业与电源、储能等项目业主应当按照平等互利、协商一致的原则，签订并网协议，
依明示要求办理
-/
def check_7cba8fe9d43a_25 : Rule := ⟨"供电企业与电源、储能等项目业主", .instruction, "按照平等互利、协商一致的原则", "签订并网协议"⟩
theorem rule_7cba8fe9d43a_25 (e : Evidence) :
    review check_7cba8fe9d43a_25 e = .missing ↔ gap check_7cba8fe9d43a_25 e :=
  gap_iff check_7cba8fe9d43a_25 e
example : tests check_7cba8fe9d43a_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第三十一条（节选）　各设区的市、县级人民政府电力管理部门应当根据上级有序用电方案，组织编制本级有序用电方案。
依明示要求办理
-/
def check_7cba8fe9d43a_31 : Rule := ⟨"各设区的市、县级人民政府电力管理部门", .instruction, "根据上级有序用电方案", "组织编制本级有序用电方案"⟩
theorem rule_7cba8fe9d43a_31 (e : Evidence) :
    review check_7cba8fe9d43a_31 e = .missing ↔ gap check_7cba8fe9d43a_31 e :=
  gap_iff check_7cba8fe9d43a_31 e
example : tests check_7cba8fe9d43a_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第九条（节选）　省人民政府农业农村、林业草原主管部门应当根据国家部署和本省实际需要，组织开展种质资源普查和调查，
根据实际情况办理
-/
def check_072129e34398_9 : Rule := ⟨"省人民政府农业农村、林业草原主管部门", .circumstance, "根据国家部署和本省实际需要", "组织开展种质资源普查和调查"⟩
theorem rule_072129e34398_9 (e : Evidence) :
    review check_072129e34398_9 e = .missing ↔ gap check_072129e34398_9 e :=
  gap_iff check_072129e34398_9 e
example : tests check_072129e34398_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第十二条（节选）　各级文化、新闻出版、广播电视、商业、公安及其他有关行政主管部门，应当根据本地区科普工作总体规划，确定各自的工作任务，
依明示要求办理
-/
def check_a84fe293e96d_12 : Rule := ⟨"各级文化、新闻出版、广播电视、商业、公安及其他有关行政主管部门，", .instruction, "根据本地区科普工作总体规划", "确定各自的工作任务"⟩
theorem rule_a84fe293e96d_12 (e : Evidence) :
    review check_a84fe293e96d_12 e = .missing ↔ gap check_a84fe293e96d_12 e :=
  gap_iff check_a84fe293e96d_12 e
example : tests check_a84fe293e96d_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第十七条（节选）　规划和建设项目应当按照国家和本省规定，开展水资源论证，
依明示要求办理
-/
def check_353a25516855_17 : Rule := ⟨"规划和建设项目", .instruction, "按照国家和本省规定", "开展水资源论证"⟩
theorem rule_353a25516855_17 (e : Evidence) :
    review check_353a25516855_17 e = .missing ↔ gap check_353a25516855_17 e :=
  gap_iff check_353a25516855_17 e
example : tests check_353a25516855_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第四十条（节选）　重点用能单位应当按照国家和本省规定的标准和程序，开展能源审计工作。
依明示要求办理
-/
def check_4c37fd95da13_40 : Rule := ⟨"重点用能单位", .instruction, "按照国家和本省规定的标准和程序", "开展能源审计工作"⟩
theorem rule_4c37fd95da13_40 (e : Evidence) :
    review check_4c37fd95da13_40 e = .missing ↔ gap check_4c37fd95da13_40 e :=
  gap_iff check_4c37fd95da13_40 e
example : tests check_4c37fd95da13_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第十三条（节选）　公安机关、人民检察院、人民法院、司法行政、教育、人力资源和社会保障、民政、社会工作等部门以及共产主义青年团、妇女联合会等人民团体应当根据需要，加强未成年人社会工作专业人员培养、使用和志愿服务队伍建设。
根据实际情况办理
-/
def check_b7359f663cf3_13 : Rule := ⟨"公安机关、人民检察院、人民法院、司法行政、教育、人力资源和社会保障、民政、社会工作等部门以及共产主义青年团、妇女联合会等人民团体", .circumstance, "根据需要", "加强未成年人社会工作专业人员培养、使用和志愿服务队伍建设"⟩
theorem rule_b7359f663cf3_13 (e : Evidence) :
    review check_b7359f663cf3_13 e = .missing ↔ gap check_b7359f663cf3_13 e :=
  gap_iff check_b7359f663cf3_13 e
example : tests check_b7359f663cf3_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第二十四条（节选）　各级人民政府及有关部门、司法机关、共产主义青年团、妇女联合会、法学会等人民团体、有关社会组织应当结合实际，组织、举办多种形式的预防未成年人犯罪宣传教育活动。
结合特定情况办理
-/
def check_b7359f663cf3_24 : Rule := ⟨"各级人民政府及有关部门、司法机关、共产主义青年团、妇女联合会、法学会等人民团体、有关社会组织", .consider, "结合实际", "组织、举办多种形式的预防未成年人犯罪宣传教育活动"⟩
theorem rule_b7359f663cf3_24 (e : Evidence) :
    review check_b7359f663cf3_24 e = .missing ↔ gap check_b7359f663cf3_24 e :=
  gap_iff check_b7359f663cf3_24 e
example : tests check_b7359f663cf3_24 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第十三条（节选）　风景名胜区总体规划应当根据风景名胜资源的保护和利用要求，明确风景名胜区详细规划的编制范围和风景名胜区外围保护地带范围。
依明示要求办理
-/
def check_f177ee929501_13 : Rule := ⟨"风景名胜区总体规划", .instruction, "根据风景名胜资源的保护和利用要求", "明确风景名胜区详细规划的编制范围和风景名胜区外围保护地带范围"⟩
theorem rule_f177ee929501_13 (e : Evidence) :
    review check_f177ee929501_13 e = .missing ↔ gap check_f177ee929501_13 e :=
  gap_iff check_f177ee929501_13 e
example : tests check_f177ee929501_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第二十一条（节选）　活动结束后，活动组织单位应当按照风景名胜区管理机构的要求，及时清理场地，
依明示要求办理
-/
def check_f177ee929501_21 : Rule := ⟨"活动结束后，活动组织单位", .instruction, "按照风景名胜区管理机构的要求", "及时清理场地"⟩
theorem rule_f177ee929501_21 (e : Evidence) :
    review check_f177ee929501_21 e = .missing ↔ gap check_f177ee929501_21 e :=
  gap_iff check_f177ee929501_21 e
example : tests check_f177ee929501_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第三十七条（节选）　县级以上人民政府市场监督管理部门应当按照小作坊、小餐饮、小摊点的食品安全年度监督管理计划，制定实施方案，
依明示要求办理
-/
def check_aa22771d1c87_37 : Rule := ⟨"县级以上人民政府市场监督管理部门", .instruction, "按照小作坊、小餐饮、小摊点的食品安全年度监督管理计划", "制定实施方案"⟩
theorem rule_aa22771d1c87_37 (e : Evidence) :
    review check_aa22771d1c87_37 e = .missing ↔ gap check_aa22771d1c87_37 e :=
  gap_iff check_aa22771d1c87_37 e
example : tests check_aa22771d1c87_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第二十一条（节选）　雄安新区应当按照国家和省有关规定，建设创新型雄安，
依明示要求办理
-/
def check_c3cbbfd622d8_21 : Rule := ⟨"雄安新区", .instruction, "按照国家和省有关规定", "建设创新型雄安"⟩
theorem rule_c3cbbfd622d8_21 (e : Evidence) :
    review check_c3cbbfd622d8_21 e = .missing ↔ gap check_c3cbbfd622d8_21 e :=
  gap_iff check_c3cbbfd622d8_21 e
example : tests check_c3cbbfd622d8_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第四十五条（节选）　省人民政府、雄安新区管理委员会应当按照河北雄安新区总体规划、防洪专项规划等要求，坚持流域防洪体系建设与雄安新区发展布局相结合，
依明示要求办理
-/
def check_907bf1a50a3d_45 : Rule := ⟨"省人民政府、雄安新区管理委员会", .instruction, "按照河北雄安新区总体规划、防洪专项规划等要求", "坚持流域防洪体系建设与雄安新区发展布局相结合"⟩
theorem rule_907bf1a50a3d_45 (e : Evidence) :
    review check_907bf1a50a3d_45 e = .missing ↔ gap check_907bf1a50a3d_45 e :=
  gap_iff check_907bf1a50a3d_45 e
example : tests check_907bf1a50a3d_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第四十八条（节选）　白洋淀流域县级以上人民政府应当按照蓄滞洪区建设与管理要求，加快蓄滞洪区安全建设，
依明示要求办理
-/
def check_907bf1a50a3d_48 : Rule := ⟨"白洋淀流域县级以上人民政府", .instruction, "按照蓄滞洪区建设与管理要求", "加快蓄滞洪区安全建设"⟩
theorem rule_907bf1a50a3d_48 (e : Evidence) :
    review check_907bf1a50a3d_48 e = .missing ↔ gap check_907bf1a50a3d_48 e :=
  gap_iff check_907bf1a50a3d_48 e
example : tests check_907bf1a50a3d_48 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第十二条（节选）　衡水市、自然保护区内县级人民政府应当按照自然保护区总体规划，调整城市功能布局，
依明示要求办理
-/
def check_98953e5f8e97_12 : Rule := ⟨"衡水市、自然保护区内县级人民政府", .instruction, "按照自然保护区总体规划", "调整城市功能布局"⟩
theorem rule_98953e5f8e97_12 (e : Evidence) :
    review check_98953e5f8e97_12 e = .missing ↔ gap check_98953e5f8e97_12 e :=
  gap_iff check_98953e5f8e97_12 e
example : tests check_98953e5f8e97_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
