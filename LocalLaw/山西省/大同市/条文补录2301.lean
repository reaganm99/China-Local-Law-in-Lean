import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第五十条（节选）　没有乡、镇财政的，应当列入县（区）财政预算，并保证及时到位，
并列行为核对
-/
def check_5b8472ceeae1_50 : Rule := ⟨"没有乡、镇财政的，", "列入县（区）财政预算", .none, "保证及时到位"⟩
theorem rule_5b8472ceeae1_50 (e : Evidence) :
    review check_5b8472ceeae1_50 e = .met ↔ fulfilled check_5b8472ceeae1_50 e :=
  met_iff check_5b8472ceeae1_50 e
example : tests check_5b8472ceeae1_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第六条（节选）　市人民代表大会常务委员会行使监督职权的情况，应当向市人民代表大会报告，并接受监督。
并列行为核对
-/
def check_d204bd00ac2f_6 : Rule := ⟨"市人民代表大会常务委员会行使监督职权的情况，", "向市人民代表大会报告", .none, "接受监督"⟩
theorem rule_d204bd00ac2f_6 (e : Evidence) :
    review check_d204bd00ac2f_6 e = .met ↔ fulfilled check_d204bd00ac2f_6 e :=
  met_iff check_d204bd00ac2f_6 e
example : tests check_d204bd00ac2f_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第七条（节选）　市人民代表大会常务委员会行使监督职权的情况，应当向社会公开，并接受监督。
并列行为核对
-/
def check_d204bd00ac2f_7 : Rule := ⟨"市人民代表大会常务委员会行使监督职权的情况，", "向社会公开", .none, "接受监督"⟩
theorem rule_d204bd00ac2f_7 (e : Evidence) :
    review check_d204bd00ac2f_7 e = .met ↔ fulfilled check_d204bd00ac2f_7 e :=
  met_iff check_d204bd00ac2f_7 e
example : tests check_d204bd00ac2f_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第五十二条（节选）　视察前应当组织视察人员学习掌握视察相关的法律法规和相关知识，并提供必要的学习资料和服务。
并列行为核对
-/
def check_d204bd00ac2f_52 : Rule := ⟨"视察前", "组织视察人员学习掌握视察相关的法律法规和相关知识", .none, "提供必要的学习资料和服务"⟩
theorem rule_d204bd00ac2f_52 (e : Evidence) :
    review check_d204bd00ac2f_52 e = .met ↔ fulfilled check_d204bd00ac2f_52 e :=
  met_iff check_d204bd00ac2f_52 e
example : tests check_d204bd00ac2f_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第七十四条（节选）　市人民代表大会常务委员会听取和审议专项工作报告的年度计划及具体承办部门，经主任会议通过，应当印发常务委员会组成人员并向社会公布。
并列公开核对
-/
def check_d204bd00ac2f_74 : Rule := ⟨"市人民代表大会常务委员会听取和审议专项工作报告的年度计划及具体承办部门，经主任会议通过，", "印发常务委员会组成人员", .audience "向社会", "公布"⟩
theorem rule_d204bd00ac2f_74 (e : Evidence) :
    review check_d204bd00ac2f_74 e = .met ↔ fulfilled check_d204bd00ac2f_74 e :=
  met_iff check_d204bd00ac2f_74 e
example : tests check_d204bd00ac2f_74 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第七十五条（节选）　市人民代表大会常务委员会年度执法检查计划，经主任会议通过，应当印发常务委员会组成人员并向社会公布。
并列公开核对
-/
def check_d204bd00ac2f_75 : Rule := ⟨"市人民代表大会常务委员会年度执法检查计划，经主任会议通过，", "印发常务委员会组成人员", .audience "向社会", "公布"⟩
theorem rule_d204bd00ac2f_75 (e : Evidence) :
    review check_d204bd00ac2f_75 e = .met ↔ fulfilled check_d204bd00ac2f_75 e :=
  met_iff check_d204bd00ac2f_75 e
example : tests check_d204bd00ac2f_75 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第七十八条（节选）　市人民代表大会常务委员会听取和审议专项工作报告建议议题，应当在常务委员会会议召开的十五日前向社会公布，并征求公众对专项工作的意见。
并列行为核对
-/
def check_d204bd00ac2f_78 : Rule := ⟨"市人民代表大会常务委员会听取和审议专项工作报告建议议题，", "在常务委员会会议召开的十五日前向社会公布", .none, "征求公众对专项工作的意见"⟩
theorem rule_d204bd00ac2f_78 (e : Evidence) :
    review check_d204bd00ac2f_78 e = .met ↔ fulfilled check_d204bd00ac2f_78 e :=
  met_iff check_d204bd00ac2f_78 e
example : tests check_d204bd00ac2f_78 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711
原文节选
第十四条（节选）　市人大常委会的决议、决定，交由市人民政府、市中级人民法院、市人民检察院办理的，承办机关应当认真办理，并在两个月内向市人大常委会报告办理情况。
并列行为核对
-/
def check_3a216cf20964_14 : Rule := ⟨"市人大常委会的决议、决定，交由市人民政府、市中级人民法院、市人民检察院办理的，承办机关", "认真办理", .none, "在两个月内向市人大常委会报告办理情况"⟩
theorem rule_3a216cf20964_14 (e : Evidence) :
    review check_3a216cf20964_14 e = .met ↔ fulfilled check_3a216cf20964_14 e :=
  met_iff check_3a216cf20964_14 e
example : tests check_3a216cf20964_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第四十一条（节选）　提名人、推荐候选人的主体应当书面向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。
并列行为核对
-/
def check_c1021ec9d121_41 : Rule := ⟨"提名人、推荐候选人的主体", "书面向会议介绍候选人的基本情况", .none, "对代表提出的问题作必要的说明"⟩
theorem rule_c1021ec9d121_41 (e : Evidence) :
    review check_c1021ec9d121_41 e = .met ↔ fulfilled check_c1021ec9d121_41 e :=
  met_iff check_c1021ec9d121_41 e
example : tests check_c1021ec9d121_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第十一条（节选）　制定地方性法规的议案，应当提交该议案的法规草案文本及其说明，并提供必要的相关资料。
并列行为核对
-/
def check_d7a4c312e6e7_11 : Rule := ⟨"制定地方性法规的议案，", "提交该议案的法规草案文本及其说明", .none, "提供必要的相关资料"⟩
theorem rule_d7a4c312e6e7_11 (e : Evidence) :
    review check_d7a4c312e6e7_11 e = .met ↔ fulfilled check_d7a4c312e6e7_11 e :=
  met_iff check_d7a4c312e6e7_11 e
example : tests check_d7a4c312e6e7_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第四十二条（节选）　承办单位应当认真研究，主动征求代表意见，在三个月内办理完毕，并将办理情况再次书面答复代表，
并列行为核对
-/
def check_d7a4c312e6e7_42 : Rule := ⟨"承办单位", "认真研究，主动征求代表意见，在三个月内办理完毕", .none, "将办理情况再次书面答复代表"⟩
theorem rule_d7a4c312e6e7_42 (e : Evidence) :
    review check_d7a4c312e6e7_42 e = .met ↔ fulfilled check_d7a4c312e6e7_42 e :=
  met_iff check_d7a4c312e6e7_42 e
example : tests check_d7a4c312e6e7_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第五条（节选）　地方立法所需费用，应当列入市本级财政预算，并予以保障。
并列行为核对
-/
def check_96651660d287_5 : Rule := ⟨"地方立法所需费用，", "列入市本级财政预算", .none, "予以保障"⟩
theorem rule_96651660d287_5 (e : Evidence) :
    review check_96651660d287_5 e = .met ↔ fulfilled check_96651660d287_5 e :=
  met_iff check_96651660d287_5 e
example : tests check_96651660d287_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第五十条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的资料。
并列行为核对
-/
def check_96651660d287_50 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的资料"⟩
theorem rule_96651660d287_50 (e : Evidence) :
    review check_96651660d287_50 e = .met ↔ fulfilled check_96651660d287_50 e :=
  met_iff check_96651660d287_50 e
example : tests check_96651660d287_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第七条（节选）　新建、改建、扩建供热工程，应当符合城市供热规划和近期建设计划，办理有关基本建设审批手续，并向市供热主管部门备案。
并列行为核对
-/
def check_972a537b5bc5_7 : Rule := ⟨"新建、改建、扩建供热工程，", "符合城市供热规划和近期建设计划，办理有关基本建设审批手续", .none, "向市供热主管部门备案"⟩
theorem rule_972a537b5bc5_7 (e : Evidence) :
    review check_972a537b5bc5_7 e = .met ↔ fulfilled check_972a537b5bc5_7 e :=
  met_iff check_972a537b5bc5_7 e
example : tests check_972a537b5bc5_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第九条（节选）　供热工程的设计、施工和监理，应当由具有相应资质等级的单位承担，并严格执行国家和省有关技术标准和技术规范。
并列行为核对
-/
def check_972a537b5bc5_9 : Rule := ⟨"供热工程的设计、施工和监理，", "由具有相应资质等级的单位承担", .none, "严格执行国家和省有关技术标准和技术规范"⟩
theorem rule_972a537b5bc5_9 (e : Evidence) :
    review check_972a537b5bc5_9 e = .met ↔ fulfilled check_972a537b5bc5_9 e :=
  met_iff check_972a537b5bc5_9 e
example : tests check_972a537b5bc5_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第十八条（节选）　日用水量在十立方米以上和经市城市节约用水行政主管部门确定为进行水平衡测试的用水户，应当进行水平衡测试，并定期进行复测。
并列时效核对
-/
def check_f0669015943f_18 : Rule := ⟨"日用水量在十立方米以上和经市城市节约用水行政主管部门确定为进行水平衡测试的用水户，", "进行水平衡测试", .timing "定期", "进行复测"⟩
theorem rule_f0669015943f_18 (e : Evidence) :
    review check_f0669015943f_18 e = .met ↔ fulfilled check_f0669015943f_18 e :=
  met_iff check_f0669015943f_18 e
example : tests check_f0669015943f_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第十二条（节选）　排放大气污染物的企业事业单位和其他生产经营者，应当取得排污许可证并按照排污许可证的规定排放大气污染物，
并列行为核对
-/
def check_6937638dab03_12 : Rule := ⟨"排放大气污染物的企业事业单位和其他生产经营者，", "取得排污许可证", .none, "按照排污许可证的规定排放大气污染物"⟩
theorem rule_6937638dab03_12 (e : Evidence) :
    review check_6937638dab03_12 e = .met ↔ fulfilled check_6937638dab03_12 e :=
  met_iff check_6937638dab03_12 e
example : tests check_6937638dab03_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第二十八条（节选）　排放油烟的餐饮、娱乐等服务业经营者，应当安装油烟净化设施并保持正常使用，
并列行为核对
-/
def check_6937638dab03_28 : Rule := ⟨"排放油烟的餐饮、娱乐等服务业经营者，", "安装油烟净化设施", .none, "保持正常使用"⟩
theorem rule_6937638dab03_28 (e : Evidence) :
    review check_6937638dab03_28 e = .met ↔ fulfilled check_6937638dab03_28 e :=
  met_iff check_6937638dab03_28 e
example : tests check_6937638dab03_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第十九条（节选）　执法人员进入学校执行公务，应当出示有效证件，并通知学校有关负责人。
并列行为核对
-/
def check_ad8cd816021b_19 : Rule := ⟨"执法人员进入学校执行公务，", "出示有效证件", .none, "通知学校有关负责人"⟩
theorem rule_ad8cd816021b_19 (e : Evidence) :
    review check_ad8cd816021b_19 e = .met ↔ fulfilled check_ad8cd816021b_19 e :=
  met_iff check_ad8cd816021b_19 e
example : tests check_ad8cd816021b_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第十六条（节选）　市政设施养护、维修施工现场应当设置规范的警示标志，标明施工期限，并采取安全防护措施，
并列行为核对
-/
def check_945a181b61ed_16 : Rule := ⟨"市政设施养护、维修施工现场", "设置规范的警示标志，标明施工期限", .none, "采取安全防护措施"⟩
theorem rule_945a181b61ed_16 (e : Evidence) :
    review check_945a181b61ed_16 e = .met ↔ fulfilled check_945a181b61ed_16 e :=
  met_iff check_945a181b61ed_16 e
example : tests check_945a181b61ed_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第四十五条（节选）　损坏城市照明设施的，责任者应当采取应急保护措施，防止事故扩大，及时报告市政设施主管部门及有关单位，并依法承担赔偿责任。
并列依据核对
-/
def check_945a181b61ed_45 : Rule := ⟨"损坏城市照明设施的，责任者", "采取应急保护措施，防止事故扩大，及时报告市政设施主管部门及有关单位", .legalBasis "依法", "承担赔偿责任"⟩
theorem rule_945a181b61ed_45 (e : Evidence) :
    review check_945a181b61ed_45 e = .met ↔ fulfilled check_945a181b61ed_45 e :=
  met_iff check_945a181b61ed_45 e
example : tests check_945a181b61ed_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第十一条（节选）　房屋拆除应当由具备保证安全生产条件的建筑施工企业承担，并采取有效的安全防护措施。
并列行为核对
-/
def check_163982b22200_11 : Rule := ⟨"房屋拆除", "由具备保证安全生产条件的建筑施工企业承担", .none, "采取有效的安全防护措施"⟩
theorem rule_163982b22200_11 (e : Evidence) :
    review check_163982b22200_11 e = .met ↔ fulfilled check_163982b22200_11 e :=
  met_iff check_163982b22200_11 e
example : tests check_163982b22200_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第十六条（节选）　开采煤炭、石墨、石料等自然资源活动，应当坚持生态效益和经济效益相统一，并按照谁破坏谁修复的原则落实修复责任。
并列行为核对
-/
def check_d55b51104188_16 : Rule := ⟨"开采煤炭、石墨、石料等自然资源活动，", "坚持生态效益和经济效益相统一", .none, "按照谁破坏谁修复的原则落实修复责任"⟩
theorem rule_d55b51104188_16 (e : Evidence) :
    review check_d55b51104188_16 e = .met ↔ fulfilled check_d55b51104188_16 e :=
  met_iff check_d55b51104188_16 e
example : tests check_d55b51104188_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第九条（节选）　预拌混凝土生产企业及其预拌混凝土搅拌站，应当按照本市散装水泥和预拌混凝土发展规划的规定设立，并向市散装水泥和预拌混凝土管理机构备案。
并列行为核对
-/
def check_7eb7bb3d4109_9 : Rule := ⟨"预拌混凝土生产企业及其预拌混凝土搅拌站，", "按照本市散装水泥和预拌混凝土发展规划的规定设立", .none, "向市散装水泥和预拌混凝土管理机构备案"⟩
theorem rule_7eb7bb3d4109_9 (e : Evidence) :
    review check_7eb7bb3d4109_9 e = .met ↔ fulfilled check_7eb7bb3d4109_9 e :=
  met_iff check_7eb7bb3d4109_9 e
example : tests check_7eb7bb3d4109_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第十八条（节选）　散装水泥和预拌混凝土专用车辆应当采取防漏保洁措施，并保持车况良好、车身整洁，
并列行为核对
-/
def check_7eb7bb3d4109_18 : Rule := ⟨"散装水泥和预拌混凝土专用车辆", "采取防漏保洁措施", .none, "保持车况良好、车身整洁"⟩
theorem rule_7eb7bb3d4109_18 (e : Evidence) :
    review check_7eb7bb3d4109_18 e = .met ↔ fulfilled check_7eb7bb3d4109_18 e :=
  met_iff check_7eb7bb3d4109_18 e
example : tests check_7eb7bb3d4109_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
原文节选
第十九条（节选）　在文瀛湖景区从事经营活动，应当在指定的区域、地点依法经营，并遵守景区的有关管理规定。
并列行为核对
-/
def check_49f911ba85e6_19 : Rule := ⟨"在文瀛湖景区从事经营活动，", "在指定的区域、地点依法经营", .none, "遵守景区的有关管理规定"⟩
theorem rule_49f911ba85e6_19 (e : Evidence) :
    review check_49f911ba85e6_19 e = .met ↔ fulfilled check_49f911ba85e6_19 e :=
  met_iff check_49f911ba85e6_19 e
example : tests check_49f911ba85e6_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第二十二条（节选）　旅游经营者从事旅游经营业务，应当制作和保存完整的业务档案，按照国家有关规定向市、县（区）人民政府旅游主管部门和统计主管部门报送统计报表，并保证其真实性、准确性和完整性。
并列行为核对
-/
def check_6749ea80942f_22 : Rule := ⟨"旅游经营者从事旅游经营业务，", "制作和保存完整的业务档案，按照国家有关规定向市、县（区）人民政府旅游主管部门和统计主管部门报送统计报表", .none, "保证其真实性、准确性和完整性"⟩
theorem rule_6749ea80942f_22 (e : Evidence) :
    review check_6749ea80942f_22 e = .met ↔ fulfilled check_6749ea80942f_22 e :=
  met_iff check_6749ea80942f_22 e
example : tests check_6749ea80942f_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第三十一条（节选）　市、县（区）人民政府旅游主管部门应当会同文物、规划和自然资源、农业农村等有关部门，对本行政区域内的旅游资源进行普查、分类、评价，建立旅游资源数据库，并定期进行更新。
并列时效核对
-/
def check_6749ea80942f_31 : Rule := ⟨"市、县（区）人民政府旅游主管部门", "会同文物、规划和自然资源、农业农村等有关部门，对本行政区域内的旅游资源进行普查、分类、评价，建立旅游资源数据库", .timing "定期", "进行更新"⟩
theorem rule_6749ea80942f_31 (e : Evidence) :
    review check_6749ea80942f_31 e = .met ↔ fulfilled check_6749ea80942f_31 e :=
  met_iff check_6749ea80942f_31 e
example : tests check_6749ea80942f_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第五条（节选）　市、县（区）人民政府应当在财政预算中安排专项资金扶持智慧城市建设和管理，并建立智慧城市发展投资融资机制，
并列行为核对
-/
def check_e5835f755be7_5 : Rule := ⟨"市、县（区）人民政府", "在财政预算中安排专项资金扶持智慧城市建设和管理", .none, "建立智慧城市发展投资融资机制"⟩
theorem rule_e5835f755be7_5 (e : Evidence) :
    review check_e5835f755be7_5 e = .met ↔ fulfilled check_e5835f755be7_5 e :=
  met_iff check_e5835f755be7_5 e
example : tests check_e5835f755be7_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文节选
第八条（节选）　储油库、加油（气）站应当加装油气回收装置并采取其他防护措施，
并列行为核对
-/
def check_cdff58aa8f4d_8 : Rule := ⟨"储油库、加油（气）站", "加装油气回收装置", .none, "采取其他防护措施"⟩
theorem rule_cdff58aa8f4d_8 (e : Evidence) :
    review check_cdff58aa8f4d_8 e = .met ↔ fulfilled check_cdff58aa8f4d_8 e :=
  met_iff check_cdff58aa8f4d_8 e
example : tests check_cdff58aa8f4d_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第三十二条（节选）　新建、改建、扩建城乡基础设施、居住小区、商业住宅、办公用房等建设项目，应当同步规划建设雨水收集利用和污水处理回用设施，并采取雨污分流等措施，
并列行为核对
-/
def check_e3b261dde8e6_32 : Rule := ⟨"新建、改建、扩建城乡基础设施、居住小区、商业住宅、办公用房等建设项目，", "同步规划建设雨水收集利用和污水处理回用设施", .none, "采取雨污分流等措施"⟩
theorem rule_e3b261dde8e6_32 (e : Evidence) :
    review check_e3b261dde8e6_32 e = .met ↔ fulfilled check_e3b261dde8e6_32 e :=
  met_iff check_e3b261dde8e6_32 e
example : tests check_e3b261dde8e6_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第十七条（节选）　市、县（区）人民政府住房和城乡建设主管部门应当按照海绵城市建设技术标准和海绵城市建设承诺内容对建设项目进行监督管理和服务，并参与海绵城市建设项目的竣工验收，
并列行为核对
-/
def check_f1fbfd5b9a98_17 : Rule := ⟨"市、县（区）人民政府住房和城乡建设主管部门", "按照海绵城市建设技术标准和海绵城市建设承诺内容对建设项目进行监督管理和服务", .none, "参与海绵城市建设项目的竣工验收"⟩
theorem rule_f1fbfd5b9a98_17 (e : Evidence) :
    review check_f1fbfd5b9a98_17 e = .met ↔ fulfilled check_f1fbfd5b9a98_17 e :=
  met_iff check_f1fbfd5b9a98_17 e
example : tests check_f1fbfd5b9a98_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第十一条（节选）　新建、改建、扩建燃煤项目应当配套建设除尘、脱硫、脱硝等设施并保持正常使用。
并列行为核对
-/
def check_712ad7bfcee8_11 : Rule := ⟨"新建、改建、扩建燃煤项目", "配套建设除尘、脱硫、脱硝等设施", .none, "保持正常使用"⟩
theorem rule_712ad7bfcee8_11 (e : Evidence) :
    review check_712ad7bfcee8_11 e = .met ↔ fulfilled check_712ad7bfcee8_11 e :=
  met_iff check_712ad7bfcee8_11 e
example : tests check_712ad7bfcee8_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第十二条（节选）　划设禁燃区和禁煤区，应当充分论证，听取专家、学者的意见，并通过新闻媒体广泛征集社会公众的意见。
并列行为核对
-/
def check_712ad7bfcee8_12 : Rule := ⟨"划设禁燃区和禁煤区，", "充分论证，听取专家、学者的意见", .none, "通过新闻媒体广泛征集社会公众的意见"⟩
theorem rule_712ad7bfcee8_12 (e : Evidence) :
    review check_712ad7bfcee8_12 e = .met ↔ fulfilled check_712ad7bfcee8_12 e :=
  met_iff check_712ad7bfcee8_12 e
example : tests check_712ad7bfcee8_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第三十四条（节选）　实行政府指导价的，价格主管部门应当会同物业管理主管部门，根据物业的类型、服务内容、服务等级和物价指数变动情况，制定相应等级的最高限价，并向社会公布。
并列公开核对
-/
def check_e3545483c009_34 : Rule := ⟨"实行政府指导价的，价格主管部门", "会同物业管理主管部门，根据物业的类型、服务内容、服务等级和物价指数变动情况，制定相应等级的最高限价", .audience "向社会", "公布"⟩
theorem rule_e3545483c009_34 (e : Evidence) :
    review check_e3545483c009_34 e = .met ↔ fulfilled check_e3545483c009_34 e :=
  met_iff check_e3545483c009_34 e
example : tests check_e3545483c009_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
