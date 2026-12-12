import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第九条（节选）　《详细规划》应当根据景区、景点的不同要求和国家有关技术规范编制，确定基础设施、旅游设施、文化设施等建设项目的选址、布局与规模，并明确建设用地范围和规划设计条件。
并列行为核对
-/
def check_ecad950d4b36_9 : Rule := ⟨"《详细规划》", "根据景区、景点的不同要求和国家有关技术规范编制，确定基础设施、旅游设施、文化设施等建设项目的选址、布局与规模", .none, "明确建设用地范围和规划设计条件"⟩
theorem rule_ecad950d4b36_9 (e : Evidence) :
    review check_ecad950d4b36_9 e = .met ↔ fulfilled check_ecad950d4b36_9 e :=
  met_iff check_ecad950d4b36_9 e
example : tests check_ecad950d4b36_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第三十一条（节选）　非营运车辆应当按照三清山管委会规定的线路行驶，并在规定的地点停放。
并列行为核对
-/
def check_ecad950d4b36_31 : Rule := ⟨"非营运车辆", "按照三清山管委会规定的线路行驶", .none, "在规定的地点停放"⟩
theorem rule_ecad950d4b36_31 (e : Evidence) :
    review check_ecad950d4b36_31 e = .met ↔ fulfilled check_ecad950d4b36_31 e :=
  met_iff check_ecad950d4b36_31 e
example : tests check_ecad950d4b36_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第十八条（节选）　严格控制井冈山风景名胜区内居民住宅建设，确需新建的，应当在风景名胜区规划确定的住宅用地内，按照统一规划进行建设，并严格控制建设规模、用地面积和容积率。
并列行为核对
-/
def check_764ab554921e_18 : Rule := ⟨"严格控制井冈山风景名胜区内居民住宅建设，确需新建的，", "在风景名胜区规划确定的住宅用地内，按照统一规划进行建设", .none, "严格控制建设规模、用地面积和容积率"⟩
theorem rule_764ab554921e_18 (e : Evidence) :
    review check_764ab554921e_18 e = .met ↔ fulfilled check_764ab554921e_18 e :=
  met_iff check_764ab554921e_18 e
example : tests check_764ab554921e_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第三十七条（节选）　经营性人力资源服务机构应当在服务场所明示营业执照、服务项目、收费标准、监督机关和监督电话，并接受人力资源和社会保障、市场监督管理等部门的监督检查。
并列行为核对
-/
def check_c2c209d22cd7_37 : Rule := ⟨"经营性人力资源服务机构", "在服务场所明示营业执照、服务项目、收费标准、监督机关和监督电话", .none, "接受人力资源和社会保障、市场监督管理等部门的监督检查"⟩
theorem rule_c2c209d22cd7_37 (e : Evidence) :
    review check_c2c209d22cd7_37 e = .met ↔ fulfilled check_c2c209d22cd7_37 e :=
  met_iff check_c2c209d22cd7_37 e
example : tests check_c2c209d22cd7_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第四十七条（节选）　经营性人力资源服务机构应当在每年第一季度内，向其所在地的县级人民政府人力资源和社会保障主管部门提交上一年经营情况年度报告，并对报告的真实性、合法性负责。
并列行为核对
-/
def check_c2c209d22cd7_47 : Rule := ⟨"经营性人力资源服务机构", "在每年第一季度内，向其所在地的县级人民政府人力资源和社会保障主管部门提交上一年经营情况年度报告", .none, "对报告的真实性、合法性负责"⟩
theorem rule_c2c209d22cd7_47 (e : Evidence) :
    review check_c2c209d22cd7_47 e = .met ↔ fulfilled check_c2c209d22cd7_47 e :=
  met_iff check_c2c209d22cd7_47 e
example : tests check_c2c209d22cd7_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第三十六条（节选）　常务委员会会议审议通过的决定、决议以及其他议案，应当分别通知省人民政府、省高级人民法院、省人民检察院组织实施，并通过新闻媒介予以发布。
并列行为核对
-/
def check_5b9d75f7c1e4_36 : Rule := ⟨"常务委员会会议审议通过的决定、决议以及其他议案，", "分别通知省人民政府、省高级人民法院、省人民检察院组织实施", .none, "通过新闻媒介予以发布"⟩
theorem rule_5b9d75f7c1e4_36 (e : Evidence) :
    review check_5b9d75f7c1e4_36 e = .met ↔ fulfilled check_5b9d75f7c1e4_36 e :=
  met_iff check_5b9d75f7c1e4_36 e
example : tests check_5b9d75f7c1e4_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第四十条（节选）　企业工会经费收支情况和资产管理情况应当接受上级和同级工会经费审查委员会审查，并且定期向工会会员（代表）大会和上一级工会委员会报告，
并列时效核对
-/
def check_12f2dd1ceadb_40 : Rule := ⟨"企业工会经费收支情况和资产管理情况", "接受上级和同级工会经费审查委员会审查", .timing "定期", "向工会会员（代表）大会和上一级工会委员会报告"⟩
theorem rule_12f2dd1ceadb_40 (e : Evidence) :
    review check_12f2dd1ceadb_40 e = .met ↔ fulfilled check_12f2dd1ceadb_40 e :=
  met_iff check_12f2dd1ceadb_40 e
example : tests check_12f2dd1ceadb_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第五十二条（节选）　县级以上人民政府有关部门应当对接国家监管规则和标准体系，依法依规建立完善地方监管规则和标准体系，并向社会公开；
并列公开核对
-/
def check_abfeea60a4d5_52 : Rule := ⟨"县级以上人民政府有关部门", "对接国家监管规则和标准体系，依法依规建立完善地方监管规则和标准体系", .audience "向社会", "公开"⟩
theorem rule_abfeea60a4d5_52 (e : Evidence) :
    review check_abfeea60a4d5_52 e = .met ↔ fulfilled check_abfeea60a4d5_52 e :=
  met_iff check_abfeea60a4d5_52 e
example : tests check_abfeea60a4d5_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《江西省促进散装水泥和预拌混凝土发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4bbd3573463
原文节选
第十二条（节选）　运送散装水泥和预拌混凝土应当使用专用运输车辆，并保持车况良好、车身清洁，
并列行为核对
-/
def check_e9342f51833b_12 : Rule := ⟨"运送散装水泥和预拌混凝土", "使用专用运输车辆", .none, "保持车况良好、车身清洁"⟩
theorem rule_e9342f51833b_12 (e : Evidence) :
    review check_e9342f51833b_12 e = .met ↔ fulfilled check_e9342f51833b_12 e :=
  met_iff check_e9342f51833b_12 e
example : tests check_e9342f51833b_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49
原文节选
第七条（节选）　有条件的应当设置专用电话和专门场所，并向社会公布举报电话号码。
并列公开核对
-/
def check_a748fcf009d4_7 : Rule := ⟨"有条件的", "设置专用电话和专门场所", .audience "向社会", "公布举报电话号码"⟩
theorem rule_a748fcf009d4_7 (e : Evidence) :
    review check_a748fcf009d4_7 e = .met ↔ fulfilled check_a748fcf009d4_7 e :=
  met_iff check_a748fcf009d4_7 e
example : tests check_a748fcf009d4_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《江西省厂务公开条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa3cb4b3b57
原文节选
第五条（节选）　县级以上地方工会和产业工会应当承担推行厂务公开的日常工作，并协助同级人民政府有关部门指导、协调、监督和检查厂务公开工作。
并列行为核对
-/
def check_414b86f3c3b1_5 : Rule := ⟨"县级以上地方工会和产业工会", "承担推行厂务公开的日常工作", .none, "协助同级人民政府有关部门指导、协调、监督和检查厂务公开工作"⟩
theorem rule_414b86f3c3b1_5 (e : Evidence) :
    review check_414b86f3c3b1_5 e = .met ↔ fulfilled check_414b86f3c3b1_5 e :=
  met_iff check_414b86f3c3b1_5 e
example : tests check_414b86f3c3b1_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第四十六条（节选）　国家安全机关工作人员依法采取征用措施的，应当经国家安全机关负责人批准，制作征用决定书，并记录交接情况。
并列行为核对
-/
def check_a2d805f53855_46 : Rule := ⟨"国家安全机关工作人员依法采取征用措施的，", "经国家安全机关负责人批准，制作征用决定书", .none, "记录交接情况"⟩
theorem rule_a2d805f53855_46 (e : Evidence) :
    review check_a2d805f53855_46 e = .met ↔ fulfilled check_a2d805f53855_46 e :=
  met_iff check_a2d805f53855_46 e
example : tests check_a2d805f53855_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文节选
第十三条（节选）　对国家所有和集体所有的古树名木，县级人民政府在设立保护牌时应当明确养护责任单位，并予以登记和公告。
并列行为核对
-/
def check_eebe8a9883e1_13 : Rule := ⟨"对国家所有和集体所有的古树名木，县级人民政府在设立保护牌时", "明确养护责任单位", .none, "予以登记和公告"⟩
theorem rule_eebe8a9883e1_13 (e : Evidence) :
    review check_eebe8a9883e1_13 e = .met ↔ fulfilled check_eebe8a9883e1_13 e :=
  met_iff check_eebe8a9883e1_13 e
example : tests check_eebe8a9883e1_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee26c52df2
原文节选
第四条（节选）　人民代表大会常务委员会讨论、决定重大事项的情况，应当向本级人民代表大会报告，接受其监督，并向社会公开。
并列公开核对
-/
def check_fb2e093ab1c9_4 : Rule := ⟨"人民代表大会常务委员会讨论、决定重大事项的情况，", "向本级人民代表大会报告，接受其监督", .audience "向社会", "公开"⟩
theorem rule_fb2e093ab1c9_4 (e : Evidence) :
    review check_fb2e093ab1c9_4 e = .met ↔ fulfilled check_fb2e093ab1c9_4 e :=
  met_iff check_fb2e093ab1c9_4 e
example : tests check_fb2e093ab1c9_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第九条（节选）　地质灾害防治规划应当经专家论证通过后报本级人民政府批准实施，并报上一级人民政府地质灾害防治主管部门备案。
并列行为核对
-/
def check_7ae6630cecfb_9 : Rule := ⟨"地质灾害防治规划", "经专家论证通过后报本级人民政府批准实施", .none, "报上一级人民政府地质灾害防治主管部门备案"⟩
theorem rule_7ae6630cecfb_9 (e : Evidence) :
    review check_7ae6630cecfb_9 e = .met ↔ fulfilled check_7ae6630cecfb_9 e :=
  met_iff check_7ae6630cecfb_9 e
example : tests check_7ae6630cecfb_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第二十三条（节选）　地质灾害危险性评估单位应当取得国家规定的资质，按照资质等级和技术规范开展评估业务，并对评估结果负责。
并列行为核对
-/
def check_7ae6630cecfb_23 : Rule := ⟨"地质灾害危险性评估单位", "取得国家规定的资质，按照资质等级和技术规范开展评估业务", .none, "对评估结果负责"⟩
theorem rule_7ae6630cecfb_23 (e : Evidence) :
    review check_7ae6630cecfb_23 e = .met ↔ fulfilled check_7ae6630cecfb_23 e :=
  met_iff check_7ae6630cecfb_23 e
example : tests check_7ae6630cecfb_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第三十条（节选）　矿山开采应当设置废石、废渣、泥土等专门存放地，并采取围挡、施工便道喷淋洒水等防尘措施。
并列行为核对
-/
def check_22c0a992b1de_30 : Rule := ⟨"矿山开采", "设置废石、废渣、泥土等专门存放地", .none, "采取围挡、施工便道喷淋洒水等防尘措施"⟩
theorem rule_22c0a992b1de_30 (e : Evidence) :
    review check_22c0a992b1de_30 e = .met ↔ fulfilled check_22c0a992b1de_30 e :=
  met_iff check_22c0a992b1de_30 e
example : tests check_22c0a992b1de_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第二十三条（节选）　保险人、保险代理人应当积极参与教育行业风险管理服务体系建设，定期为学校提供风险诊断、风险排查、风险化解等风险管理服务，及时提供安全风险隐患排查结果并协助学校消除安全隐患，
并列行为核对
-/
def check_16bc05201aec_23 : Rule := ⟨"保险人、保险代理人", "积极参与教育行业风险管理服务体系建设，定期为学校提供风险诊断、风险排查、风险化解等风险管理服务，及时提供安全风险隐患排查结果", .none, "协助学校消除安全隐患"⟩
theorem rule_16bc05201aec_23 (e : Evidence) :
    review check_16bc05201aec_23 e = .met ↔ fulfilled check_16bc05201aec_23 e :=
  met_iff check_16bc05201aec_23 e
example : tests check_16bc05201aec_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第八条（节选）　县级以上人民政府应当根据国民经济和社会发展规划制定安全生产规划，并组织实施；
并列行为核对
-/
def check_3dc590c7f321_8 : Rule := ⟨"县级以上人民政府", "根据国民经济和社会发展规划制定安全生产规划", .none, "组织实施"⟩
theorem rule_3dc590c7f321_8 (e : Evidence) :
    review check_3dc590c7f321_8 e = .met ↔ fulfilled check_3dc590c7f321_8 e :=
  met_iff check_3dc590c7f321_8 e
example : tests check_3dc590c7f321_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第二十三条（节选）　不具备设置条件的，应当委托具有法定资格的中介机构代理记账，并配备专人负责本单位日常货币的收支和保管，
并列行为核对
-/
def check_306f0468118d_23 : Rule := ⟨"不具备设置条件的，", "委托具有法定资格的中介机构代理记账", .none, "配备专人负责本单位日常货币的收支和保管"⟩
theorem rule_306f0468118d_23 (e : Evidence) :
    review check_306f0468118d_23 e = .met ↔ fulfilled check_306f0468118d_23 e :=
  met_iff check_306f0468118d_23 e
example : tests check_306f0468118d_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第七条（节选）　代表提出法规案，应当同时提出法规草案文本及其说明，并提供必要的相关资料。
并列行为核对
-/
def check_edbfb52739d6_7 : Rule := ⟨"代表提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的相关资料"⟩
theorem rule_edbfb52739d6_7 (e : Evidence) :
    review check_edbfb52739d6_7 e = .met ↔ fulfilled check_edbfb52739d6_7 e :=
  met_iff check_edbfb52739d6_7 e
example : tests check_edbfb52739d6_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第二十五条（节选）　代表对答复不满意的，有关机关、组织应当再作研究办理，并在收到代表反馈意见后一个月内作出书面答复。
并列行为核对
-/
def check_edbfb52739d6_25 : Rule := ⟨"代表对答复不满意的，有关机关、组织", "再作研究办理", .none, "在收到代表反馈意见后一个月内作出书面答复"⟩
theorem rule_edbfb52739d6_25 (e : Evidence) :
    review check_edbfb52739d6_25 e = .met ↔ fulfilled check_edbfb52739d6_25 e :=
  met_iff check_edbfb52739d6_25 e
example : tests check_edbfb52739d6_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第三十七条（节选）　县级以上人民政府农村土地承包经营管理部门和乡（镇）人民政府，应当为土地承包经营权流转创造条件，提供便利，并加强对土地承包经营权流转的监督，
并列行为核对
-/
def check_e091b4510f99_37 : Rule := ⟨"县级以上人民政府农村土地承包经营管理部门和乡（镇）人民政府，", "为土地承包经营权流转创造条件，提供便利", .none, "加强对土地承包经营权流转的监督"⟩
theorem rule_e091b4510f99_37 (e : Evidence) :
    review check_e091b4510f99_37 e = .met ↔ fulfilled check_e091b4510f99_37 e :=
  met_iff check_e091b4510f99_37 e
example : tests check_e091b4510f99_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第七条（节选）　常务委员会行使监督职权的情况，应当向本级人民代表大会报告，接受监督并向社会公开。
并列公开核对
-/
def check_269aa5382a83_7 : Rule := ⟨"常务委员会行使监督职权的情况，", "向本级人民代表大会报告，接受监督", .audience "向社会", "公开"⟩
theorem rule_269aa5382a83_7 (e : Evidence) :
    review check_269aa5382a83_7 e = .met ↔ fulfilled check_269aa5382a83_7 e :=
  met_iff check_269aa5382a83_7 e
example : tests check_269aa5382a83_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第十二条（节选）　汉语文出版物中国家通用语言文字的使用应当纳入出版物质量检查考评体系，并对出版物编辑、校对质量进行监督和检查。
并列行为核对
-/
def check_5347b250296c_12 : Rule := ⟨"汉语文出版物中国家通用语言文字的使用", "纳入出版物质量检查考评体系", .none, "对出版物编辑、校对质量进行监督和检查"⟩
theorem rule_5347b250296c_12 (e : Evidence) :
    review check_5347b250296c_12 e = .met ↔ fulfilled check_5347b250296c_12 e :=
  met_iff check_5347b250296c_12 e
example : tests check_5347b250296c_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第九条（节选）　选举领导小组应当将依法提出的全部候选人名单，交居民小组酝酿，根据较多数居民小组的意见确定正式候选人，并在正式举行选举的前三日按姓氏笔画顺序张榜公布。
并列行为核对
-/
def check_cd1eb8dfc463_9 : Rule := ⟨"选举领导小组", "将依法提出的全部候选人名单，交居民小组酝酿，根据较多数居民小组的意见确定正式候选人", .none, "在正式举行选举的前三日按姓氏笔画顺序张榜公布"⟩
theorem rule_cd1eb8dfc463_9 (e : Evidence) :
    review check_cd1eb8dfc463_9 e = .met ↔ fulfilled check_cd1eb8dfc463_9 e :=
  met_iff check_cd1eb8dfc463_9 e
example : tests check_cd1eb8dfc463_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第十二条（节选）　本省各级人民代表大会的代表中，应当保证有适当数量的妇女代表，并按照国家规定逐步提高妇女代表的比例。
并列行为核对
-/
def check_59500a935225_12 : Rule := ⟨"本省各级人民代表大会的代表中，", "保证有适当数量的妇女代表", .none, "按照国家规定逐步提高妇女代表的比例"⟩
theorem rule_59500a935225_12 (e : Evidence) :
    review check_59500a935225_12 e = .met ↔ fulfilled check_59500a935225_12 e :=
  met_iff check_59500a935225_12 e
example : tests check_59500a935225_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第六条（节选）　凡从事教育教学工作的人员，应当具备《教师法》规定的相应学历，并依法取得教师资格。
并列依据核对
-/
def check_653be1cb680f_6 : Rule := ⟨"凡从事教育教学工作的人员，", "具备《教师法》规定的相应学历", .legalBasis "依法", "取得教师资格"⟩
theorem rule_653be1cb680f_6 (e : Evidence) :
    review check_653be1cb680f_6 e = .met ↔ fulfilled check_653be1cb680f_6 e :=
  met_iff check_653be1cb680f_6 e
example : tests check_653be1cb680f_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第十八条（节选）　广播、电视、报刊、通信、互联网、电子广告牌等媒体向社会传播的气象预报和灾害性天气警报，必须使用气象主管机构所属的气象台站直接提供的适时气象信息，并标明发布时间和气象台站的名称。
并列行为核对
-/
def check_f9cd050fb1b9_18 : Rule := ⟨"广播、电视、报刊、通信、互联网、电子广告牌等媒体向社会传播的气象预报和灾害性天气警报，", "使用气象主管机构所属的气象台站直接提供的适时气象信息", .none, "标明发布时间和气象台站的名称"⟩
theorem rule_f9cd050fb1b9_18 (e : Evidence) :
    review check_f9cd050fb1b9_18 e = .met ↔ fulfilled check_f9cd050fb1b9_18 e :=
  met_iff check_f9cd050fb1b9_18 e
example : tests check_f9cd050fb1b9_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第二十条（节选）　在原有植被条件好、水土流失轻微的五度以上的坡地上整地造林，应当尽量保留原有植被，并采取相应的水土保持措施。
并列行为核对
-/
def check_9635c3aa9001_20 : Rule := ⟨"在原有植被条件好、水土流失轻微的五度以上的坡地上整地造林，", "尽量保留原有植被", .none, "采取相应的水土保持措施"⟩
theorem rule_9635c3aa9001_20 (e : Evidence) :
    review check_9635c3aa9001_20 e = .met ↔ fulfilled check_9635c3aa9001_20 e :=
  met_iff check_9635c3aa9001_20 e
example : tests check_9635c3aa9001_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第十八条（节选）　应当在交易场所的显著位置公布投诉电话和地址，及时处理消费者投诉，并督促经营者合法经营。
并列行为核对
-/
def check_35382b1984c0_18 : Rule := ⟨"", "在交易场所的显著位置公布投诉电话和地址，及时处理消费者投诉", .none, "督促经营者合法经营"⟩
theorem rule_35382b1984c0_18 (e : Evidence) :
    review check_35382b1984c0_18 e = .met ↔ fulfilled check_35382b1984c0_18 e :=
  met_iff check_35382b1984c0_18 e
example : tests check_35382b1984c0_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第二十九条（节选）　造成衣物损坏、串染色、遗失的，经营者应当退还收取的费用，并承担赔偿责任。
并列行为核对
-/
def check_35382b1984c0_29 : Rule := ⟨"造成衣物损坏、串染色、遗失的，经营者", "退还收取的费用", .none, "承担赔偿责任"⟩
theorem rule_35382b1984c0_29 (e : Evidence) :
    review check_35382b1984c0_29 e = .met ↔ fulfilled check_35382b1984c0_29 e :=
  met_iff check_35382b1984c0_29 e
example : tests check_35382b1984c0_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第二十条（节选）　煤矿发生伤亡事故，应当按照有关法律、行政法规的规定，及时如实向上一级人民政府、省煤矿安全监察机构及其他有关部门报告，并立即采取有效措施，
并列时效核对
-/
def check_837e4969f6ce_20 : Rule := ⟨"煤矿发生伤亡事故，", "按照有关法律、行政法规的规定，及时如实向上一级人民政府、省煤矿安全监察机构及其他有关部门报告", .timing "立即", "采取有效措施"⟩
theorem rule_837e4969f6ce_20 (e : Evidence) :
    review check_837e4969f6ce_20 e = .met ↔ fulfilled check_837e4969f6ce_20 e :=
  met_iff check_837e4969f6ce_20 e
example : tests check_837e4969f6ce_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第十九条（节选）　每年募捐活动的情况，应当向同级人民政府报告，并接受同级人民政府的检查、监督。
并列行为核对
-/
def check_161d08e058a3_19 : Rule := ⟨"每年募捐活动的情况，", "向同级人民政府报告", .none, "接受同级人民政府的检查、监督"⟩
theorem rule_161d08e058a3_19 (e : Evidence) :
    review check_161d08e058a3_19 e = .met ↔ fulfilled check_161d08e058a3_19 e :=
  met_iff check_161d08e058a3_19 e
example : tests check_161d08e058a3_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第十二条（节选）　用能单位应当配合有关部门的节能监督检查，如实说明情况并提供相关材料。
并列行为核对
-/
def check_c18e0e5a40f5_12 : Rule := ⟨"用能单位", "配合有关部门的节能监督检查，如实说明情况", .none, "提供相关材料"⟩
theorem rule_c18e0e5a40f5_12 (e : Evidence) :
    review check_c18e0e5a40f5_12 e = .met ↔ fulfilled check_c18e0e5a40f5_12 e :=
  met_iff check_c18e0e5a40f5_12 e
example : tests check_c18e0e5a40f5_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第十八条（节选）　跨县狩猎，应当取得狩猎地的县级人民政府野生动物主管部门的同意，并接受其检查监督。
并列行为核对
-/
def check_ef334dbfde52_18 : Rule := ⟨"跨县狩猎，", "取得狩猎地的县级人民政府野生动物主管部门的同意", .none, "接受其检查监督"⟩
theorem rule_ef334dbfde52_18 (e : Evidence) :
    review check_ef334dbfde52_18 e = .met ↔ fulfilled check_ef334dbfde52_18 e :=
  met_iff check_ef334dbfde52_18 e
example : tests check_ef334dbfde52_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第三十一条（节选）　学前教育、初等教育和中等教育学校应当建立家长学校，并通过家长会、家访、家长开放日、家长接待日等形式，
并列行为核对
-/
def check_54b4d3be4eb1_31 : Rule := ⟨"学前教育、初等教育和中等教育学校", "建立家长学校", .none, "通过家长会、家访、家长开放日、家长接待日等形式"⟩
theorem rule_54b4d3be4eb1_31 (e : Evidence) :
    review check_54b4d3be4eb1_31 e = .met ↔ fulfilled check_54b4d3be4eb1_31 e :=
  met_iff check_54b4d3be4eb1_31 e
example : tests check_54b4d3be4eb1_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第二十二条（节选）　县级人民政府征兵办公室应当在新兵离开本地的前一日，与接兵部队办理完新兵及其档案材料的交接手续，并协助接兵部队把新兵安全、按时送到指定地点。
并列行为核对
-/
def check_b1f4b07838ae_22 : Rule := ⟨"县级人民政府征兵办公室", "在新兵离开本地的前一日，与接兵部队办理完新兵及其档案材料的交接手续", .none, "协助接兵部队把新兵安全、按时送到指定地点"⟩
theorem rule_b1f4b07838ae_22 (e : Evidence) :
    review check_b1f4b07838ae_22 e = .met ↔ fulfilled check_b1f4b07838ae_22 e :=
  met_iff check_b1f4b07838ae_22 e
example : tests check_b1f4b07838ae_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第八条（节选）　处理涉及个人信息的数据应当具有明确、合理的目的，遵循最小必要和合理期限原则，采取对个人权益影响最小的方式，并遵守法律、法规规定的个人信息处理规则，
并列行为核对
-/
def check_bd71bb2d39e5_8 : Rule := ⟨"处理涉及个人信息的数据", "具有明确、合理的目的，遵循最小必要和合理期限原则，采取对个人权益影响最小的方式", .none, "遵守法律、法规规定的个人信息处理规则"⟩
theorem rule_bd71bb2d39e5_8 (e : Evidence) :
    review check_bd71bb2d39e5_8 e = .met ↔ fulfilled check_bd71bb2d39e5_8 e :=
  met_iff check_bd71bb2d39e5_8 e
example : tests check_bd71bb2d39e5_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第二十六条（节选）　承担旅游运输的客运车辆、船舶，应当投保法定的强制保险，符合保障人身、财产安全的要求，配备具有相应资质的驾驶员、船员和具有行驶记录功能的卫星定位装置、座位安全带、消防、救生等安全设施设备，并在醒目位置设置旅游咨询和投诉电话的中外文标识。
并列行为核对
-/
def check_eaf6eb99cbef_26 : Rule := ⟨"承担旅游运输的客运车辆、船舶，", "投保法定的强制保险，符合保障人身、财产安全的要求，配备具有相应资质的驾驶员、船员和具有行驶记录功能的卫星定位装置、座位安全带、消防、救生等安全设施设备", .none, "在醒目位置设置旅游咨询和投诉电话的中外文标识"⟩
theorem rule_eaf6eb99cbef_26 (e : Evidence) :
    review check_eaf6eb99cbef_26 e = .met ↔ fulfilled check_eaf6eb99cbef_26 e :=
  met_iff check_eaf6eb99cbef_26 e
example : tests check_eaf6eb99cbef_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第二十八条（节选）　旅游者自发组织自驾、徒步、骑行等旅游活动的，召集者、组织者应当具备必要的导向与联络、应急与救护等工具和设备，并告知可能危及旅游者人身、财产安全的注意事项。
并列行为核对
-/
def check_eaf6eb99cbef_28 : Rule := ⟨"旅游者自发组织自驾、徒步、骑行等旅游活动的，召集者、组织者", "具备必要的导向与联络、应急与救护等工具和设备", .none, "告知可能危及旅游者人身、财产安全的注意事项"⟩
theorem rule_eaf6eb99cbef_28 (e : Evidence) :
    review check_eaf6eb99cbef_28 e = .met ↔ fulfilled check_eaf6eb99cbef_28 e :=
  met_iff check_eaf6eb99cbef_28 e
example : tests check_eaf6eb99cbef_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第九条（节选）　无线电频率使用人对国家分配使用的无线电专用频率，应当制定相应的使用方案并报省无线电管理机构备案。
并列行为核对
-/
def check_7afb6123e475_9 : Rule := ⟨"无线电频率使用人对国家分配使用的无线电专用频率，", "制定相应的使用方案", .none, "报省无线电管理机构备案"⟩
theorem rule_7afb6123e475_9 (e : Evidence) :
    review check_7afb6123e475_9 e = .met ↔ fulfilled check_7afb6123e475_9 e :=
  met_iff check_7afb6123e475_9 e
example : tests check_7afb6123e475_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第二十四条（节选）　建设射电天文台、气象雷达站、机场等需要电磁环境特殊保护的项目，项目建设单位应当在确定工程选址前对其选址进行电磁兼容分析和论证，并征求无线电管理机构的意见；
并列行为核对
-/
def check_7afb6123e475_24 : Rule := ⟨"建设射电天文台、气象雷达站、机场等需要电磁环境特殊保护的项目，项目建设单位", "在确定工程选址前对其选址进行电磁兼容分析和论证", .none, "征求无线电管理机构的意见"⟩
theorem rule_7afb6123e475_24 (e : Evidence) :
    review check_7afb6123e475_24 e = .met ↔ fulfilled check_7afb6123e475_24 e :=
  met_iff check_7afb6123e475_24 e
example : tests check_7afb6123e475_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第十九条（节选）　地方标准、团体标准、企业标准应当按照国务院标准化主管部门制定并公布的编号规则进行编号。
并列行为核对
-/
def check_21da0d8f9015_19 : Rule := ⟨"地方标准、团体标准、企业标准", "按照国务院标准化主管部门制定", .none, "公布的编号规则进行编号"⟩
theorem rule_21da0d8f9015_19 (e : Evidence) :
    review check_21da0d8f9015_19 e = .met ↔ fulfilled check_21da0d8f9015_19 e :=
  met_iff check_21da0d8f9015_19 e
example : tests check_21da0d8f9015_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第五十二条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当依法接受和配合档案主管部门的监督检查，对检查发现的问题及时予以改正，并将整改情况书面报告档案主管部门。
并列行为核对
-/
def check_df63097d177b_52 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", "依法接受和配合档案主管部门的监督检查，对检查发现的问题及时予以改正", .none, "将整改情况书面报告档案主管部门"⟩
theorem rule_df63097d177b_52 (e : Evidence) :
    review check_df63097d177b_52 e = .met ↔ fulfilled check_df63097d177b_52 e :=
  met_iff check_df63097d177b_52 e
example : tests check_df63097d177b_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第十七条（节选）　编制森林公园总体规划，应当组织专家、有关部门进行论证，并听取公众意见。
并列行为核对
-/
def check_afc61c98027f_17 : Rule := ⟨"编制森林公园总体规划，", "组织专家、有关部门进行论证", .none, "听取公众意见"⟩
theorem rule_afc61c98027f_17 (e : Evidence) :
    review check_afc61c98027f_17 e = .met ↔ fulfilled check_afc61c98027f_17 e :=
  met_iff check_afc61c98027f_17 e
example : tests check_afc61c98027f_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第二十一条（节选）　森林防火重点期内，森林、林木、林地的经营单位和个人应当设置森林防火警示宣传标志，并对进入其经营范围的人员进行森林防火安全宣传。
并列行为核对
-/
def check_06fceebdb4c2_21 : Rule := ⟨"森林防火重点期内，森林、林木、林地的经营单位和个人", "设置森林防火警示宣传标志", .none, "对进入其经营范围的人员进行森林防火安全宣传"⟩
theorem rule_06fceebdb4c2_21 (e : Evidence) :
    review check_06fceebdb4c2_21 e = .met ↔ fulfilled check_06fceebdb4c2_21 e :=
  met_iff check_06fceebdb4c2_21 e
example : tests check_06fceebdb4c2_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第三十条（节选）　扑救森林火灾，应当坚持以人为本、科学扑救，全力救助遇险人员，及时疏散、撤离受火灾威胁的群众，并做好火灾扑救人员的安全防护，
并列行为核对
-/
def check_06fceebdb4c2_30 : Rule := ⟨"扑救森林火灾，", "坚持以人为本、科学扑救，全力救助遇险人员，及时疏散、撤离受火灾威胁的群众", .none, "做好火灾扑救人员的安全防护"⟩
theorem rule_06fceebdb4c2_30 (e : Evidence) :
    review check_06fceebdb4c2_30 e = .met ↔ fulfilled check_06fceebdb4c2_30 e :=
  met_iff check_06fceebdb4c2_30 e
example : tests check_06fceebdb4c2_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第四十一条（节选）　各级人民政府及其医疗保障主管部门对符合医疗救助条件的困难残疾人、重度残疾人，应当按照医疗救助政策给予救助，并逐步提高救助标准，
并列行为核对
-/
def check_2d81521eaaf1_41 : Rule := ⟨"各级人民政府及其医疗保障主管部门对符合医疗救助条件的困难残疾人、重度残疾人，", "按照医疗救助政策给予救助", .none, "逐步提高救助标准"⟩
theorem rule_2d81521eaaf1_41 (e : Evidence) :
    review check_2d81521eaaf1_41 e = .met ↔ fulfilled check_2d81521eaaf1_41 e :=
  met_iff check_2d81521eaaf1_41 e
example : tests check_2d81521eaaf1_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第四十二条（节选）　设区的市、县（市、区）人民政府及其有关部门应当为符合保障性住房申请条件的城镇残疾人家庭优先安排保障性住房，并在住房分配上对生活不便的残疾人给予照顾；
并列行为核对
-/
def check_2d81521eaaf1_42 : Rule := ⟨"设区的市、县（市、区）人民政府及其有关部门", "为符合保障性住房申请条件的城镇残疾人家庭优先安排保障性住房", .none, "在住房分配上对生活不便的残疾人给予照顾"⟩
theorem rule_2d81521eaaf1_42 (e : Evidence) :
    review check_2d81521eaaf1_42 e = .met ↔ fulfilled check_2d81521eaaf1_42 e :=
  met_iff check_2d81521eaaf1_42 e
example : tests check_2d81521eaaf1_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第三十九条（节选）　气象灾害应急处置工作结束后，灾害发生地县级以上人民政府应当组织有关部门、单位对气象灾害进行调查与评估，完善气象灾害防御规划和应急预案，制定恢复重建计划，并向上一级人民政府报告，
并列行为核对
-/
def check_161f3c56700e_39 : Rule := ⟨"气象灾害应急处置工作结束后，灾害发生地县级以上人民政府", "组织有关部门、单位对气象灾害进行调查与评估，完善气象灾害防御规划和应急预案，制定恢复重建计划", .none, "向上一级人民政府报告"⟩
theorem rule_161f3c56700e_39 (e : Evidence) :
    review check_161f3c56700e_39 e = .met ↔ fulfilled check_161f3c56700e_39 e :=
  met_iff check_161f3c56700e_39 e
example : tests check_161f3c56700e_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第二十四条（节选）　对水利工程管理范围内未征收的土地，应当依法征收，并办理确权发证手续。
并列行为核对
-/
def check_1719c6a94816_24 : Rule := ⟨"对水利工程管理范围内未征收的土地，", "依法征收", .none, "办理确权发证手续"⟩
theorem rule_1719c6a94816_24 (e : Evidence) :
    review check_1719c6a94816_24 e = .met ↔ fulfilled check_1719c6a94816_24 e :=
  met_iff check_1719c6a94816_24 e
example : tests check_1719c6a94816_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第二十六条（节选）　危险货物港口经营人还应当在其作业场所设置通信、报警装置，并保证其处于适用状态。
并列行为核对
-/
def check_44737141bb83_26 : Rule := ⟨"危险货物港口经营人还", "在其作业场所设置通信、报警装置", .none, "保证其处于适用状态"⟩
theorem rule_44737141bb83_26 (e : Evidence) :
    review check_44737141bb83_26 e = .met ↔ fulfilled check_44737141bb83_26 e :=
  met_iff check_44737141bb83_26 e
example : tests check_44737141bb83_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第十九条（节选）　跨越河道的桥梁和栈桥等建筑物的梁底必须高于设计洪水位，并按照防洪的要求留有一定的超高；
并列行为核对
-/
def check_228549236539_19 : Rule := ⟨"跨越河道的桥梁和栈桥等建筑物的梁底", "高于设计洪水位", .none, "按照防洪的要求留有一定的超高"⟩
theorem rule_228549236539_19 (e : Evidence) :
    review check_228549236539_19 e = .met ↔ fulfilled check_228549236539_19 e :=
  met_iff check_228549236539_19 e
example : tests check_228549236539_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第四十一条（节选）　在河道管理范围内采砂，必须持有河道采砂许可证，并向发放河道采砂许可证的机关缴纳河道砂石资源费。
并列行为核对
-/
def check_228549236539_41 : Rule := ⟨"在河道管理范围内采砂，", "持有河道采砂许可证", .none, "向发放河道采砂许可证的机关缴纳河道砂石资源费"⟩
theorem rule_228549236539_41 (e : Evidence) :
    review check_228549236539_41 e = .met ↔ fulfilled check_228549236539_41 e :=
  met_iff check_228549236539_41 e
example : tests check_228549236539_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第十四条（节选）　渡船更新改造应当由具有相应资质的船舶修造企业承担，并申请船舶检验机构依法检验。
并列行为核对
-/
def check_d7b5c707d80f_14 : Rule := ⟨"渡船更新改造", "由具有相应资质的船舶修造企业承担", .none, "申请船舶检验机构依法检验"⟩
theorem rule_d7b5c707d80f_14 (e : Evidence) :
    review check_d7b5c707d80f_14 e = .met ↔ fulfilled check_d7b5c707d80f_14 e :=
  met_iff check_d7b5c707d80f_14 e
example : tests check_d7b5c707d80f_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第二十七条（节选）　对具有饮用水水源地功能的湖泊，县级以上人民政府应当按照规定划定饮用水水源保护区，设立相关保护标志，并建立饮用水水源地安全评估制度，
并列行为核对
-/
def check_9fd83f97aa05_27 : Rule := ⟨"对具有饮用水水源地功能的湖泊，县级以上人民政府", "按照规定划定饮用水水源保护区，设立相关保护标志", .none, "建立饮用水水源地安全评估制度"⟩
theorem rule_9fd83f97aa05_27 (e : Evidence) :
    review check_9fd83f97aa05_27 e = .met ↔ fulfilled check_9fd83f97aa05_27 e :=
  met_iff check_9fd83f97aa05_27 e
example : tests check_9fd83f97aa05_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第三十七条（节选）　建设单位在房屋交付时，应当向购房人提供房屋质量保证书和房屋使用说明书，并按照国家规定的保修期限和保修范围，
并列行为核对
-/
def check_6f620ce6e5e2_37 : Rule := ⟨"建设单位在房屋交付时，", "向购房人提供房屋质量保证书和房屋使用说明书", .none, "按照国家规定的保修期限和保修范围"⟩
theorem rule_6f620ce6e5e2_37 (e : Evidence) :
    review check_6f620ce6e5e2_37 e = .met ↔ fulfilled check_6f620ce6e5e2_37 e :=
  met_iff check_6f620ce6e5e2_37 e
example : tests check_6f620ce6e5e2_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第四十八条（节选）　物业服务企业应当按照物业服务合同的约定提供物业服务，并按照县级以上人民政府相关主管部门的规定实行明码标价，
并列行为核对
-/
def check_6f620ce6e5e2_48 : Rule := ⟨"物业服务企业", "按照物业服务合同的约定提供物业服务", .none, "按照县级以上人民政府相关主管部门的规定实行明码标价"⟩
theorem rule_6f620ce6e5e2_48 (e : Evidence) :
    review check_6f620ce6e5e2_48 e = .met ↔ fulfilled check_6f620ce6e5e2_48 e :=
  met_iff check_6f620ce6e5e2_48 e
example : tests check_6f620ce6e5e2_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第二十条（节选）　特种设备使用单位在机场、车站、码头、商场、学校、幼儿园、医院、体育场馆、展览馆、公园、旅游景区等公众聚集场所进行作业，可能危及公共安全的，应当指派人员进行现场安全管理，设置安全隔离区和明显的安全警示标志，并采取必要的防范措施，
并列行为核对
-/
def check_b111b306bc3f_20 : Rule := ⟨"特种设备使用单位在机场、车站、码头、商场、学校、幼儿园、医院、体育场馆、展览馆、公园、旅游景区等公众聚集场所进行作业，可能危及公共安全的，", "指派人员进行现场安全管理，设置安全隔离区和明显的安全警示标志", .none, "采取必要的防范措施"⟩
theorem rule_b111b306bc3f_20 (e : Evidence) :
    review check_b111b306bc3f_20 e = .met ↔ fulfilled check_b111b306bc3f_20 e :=
  met_iff check_b111b306bc3f_20 e
example : tests check_b111b306bc3f_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第三十条（节选）　电梯制造单位应当在机场、车站、码头、商场、学校、幼儿园、医院、体育场馆、展览馆等公众聚集场所新装乘客电梯中配备具有运行参数采集和网络远程传输功能的监测装置，并向电梯使用管理人免费开放电梯运行故障监测信号接口，
并列行为核对
-/
def check_b111b306bc3f_30 : Rule := ⟨"电梯制造单位", "在机场、车站、码头、商场、学校、幼儿园、医院、体育场馆、展览馆等公众聚集场所新装乘客电梯中配备具有运行参数采集和网络远程传输功能的监测装置", .none, "向电梯使用管理人免费开放电梯运行故障监测信号接口"⟩
theorem rule_b111b306bc3f_30 (e : Evidence) :
    review check_b111b306bc3f_30 e = .met ↔ fulfilled check_b111b306bc3f_30 e :=
  met_iff check_b111b306bc3f_30 e
example : tests check_b111b306bc3f_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第十二条（节选）　建设单位应当按照规定组织编报环境影响评价文件（包括环境影响报告书、环境影响报告表和环境影响登记表，下同），报有审批权的环保部门批准并取得环境影响评价批准文件。
并列行为核对
-/
def check_d9d8aef24565_12 : Rule := ⟨"建设单位", "按照规定组织编报环境影响评价文件（包括环境影响报告书、环境影响报告表和环境影响登记表，下同），报有审批权的环保部门批准", .none, "取得环境影响评价批准文件"⟩
theorem rule_d9d8aef24565_12 (e : Evidence) :
    review check_d9d8aef24565_12 e = .met ↔ fulfilled check_d9d8aef24565_12 e :=
  met_iff check_d9d8aef24565_12 e
example : tests check_d9d8aef24565_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第十四条（节选）　排放水污染物、主要大气污染物的单位，应当按照国家的有关规定，取得排污许可证，并按照排污许可证规定的要求排放污染物。
并列行为核对
-/
def check_d9d8aef24565_14 : Rule := ⟨"排放水污染物、主要大气污染物的单位，", "按照国家的有关规定，取得排污许可证", .none, "按照排污许可证规定的要求排放污染物"⟩
theorem rule_d9d8aef24565_14 (e : Evidence) :
    review check_d9d8aef24565_14 e = .met ↔ fulfilled check_d9d8aef24565_14 e :=
  met_iff check_d9d8aef24565_14 e
example : tests check_d9d8aef24565_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第三十一条（节选）　工业园区、开发区应当配套建设污水集中处理设施及其配套管网，并保证污水达标排放。
并列行为核对
-/
def check_d9d8aef24565_31 : Rule := ⟨"工业园区、开发区", "配套建设污水集中处理设施及其配套管网", .none, "保证污水达标排放"⟩
theorem rule_d9d8aef24565_31 (e : Evidence) :
    review check_d9d8aef24565_31 e = .met ↔ fulfilled check_d9d8aef24565_31 e :=
  met_iff check_d9d8aef24565_31 e
example : tests check_d9d8aef24565_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第十二条（节选）　省人民政府住房和城乡建设、发展改革主管部门应当按照国家生活垃圾专项规划，结合全省人口、地域、生活垃圾处理目标，编制省级生活垃圾专项规划，并依法向社会公布。
并列依据核对
-/
def check_65e1f07e5d9b_12 : Rule := ⟨"省人民政府住房和城乡建设、发展改革主管部门", "按照国家生活垃圾专项规划，结合全省人口、地域、生活垃圾处理目标，编制省级生活垃圾专项规划", .legalBasis "依法", "向社会公布"⟩
theorem rule_65e1f07e5d9b_12 (e : Evidence) :
    review check_65e1f07e5d9b_12 e = .met ↔ fulfilled check_65e1f07e5d9b_12 e :=
  met_iff check_65e1f07e5d9b_12 e
example : tests check_65e1f07e5d9b_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第十二条（节选）　矿产资源规划应当划定本行政区域矿产资源禁采区、限采区的范围，并予以公告。
并列行为核对
-/
def check_bf45389dc0e3_12 : Rule := ⟨"矿产资源规划", "划定本行政区域矿产资源禁采区、限采区的范围", .none, "予以公告"⟩
theorem rule_bf45389dc0e3_12 (e : Evidence) :
    review check_bf45389dc0e3_12 e = .met ↔ fulfilled check_bf45389dc0e3_12 e :=
  met_iff check_bf45389dc0e3_12 e
example : tests check_bf45389dc0e3_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第十六条（节选）　娱乐场所和经营服务场所应当对本单位从业人员进行实名登记和禁毒知识培训，并在显著位置设置禁毒警示标语标牌、公布禁毒举报电话。
并列行为核对
-/
def check_e7b1b9dea823_16 : Rule := ⟨"娱乐场所和经营服务场所", "对本单位从业人员进行实名登记和禁毒知识培训", .none, "在显著位置设置禁毒警示标语标牌、公布禁毒举报电话"⟩
theorem rule_e7b1b9dea823_16 (e : Evidence) :
    review check_e7b1b9dea823_16 e = .met ↔ fulfilled check_e7b1b9dea823_16 e :=
  met_iff check_e7b1b9dea823_16 e
example : tests check_e7b1b9dea823_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第二十条（节选）　应当加强科普组织建设，提高科普队伍的整体素质，改善科普工作者的工作条件，并加强对理论研究的组织和指导，
并列行为核对
-/
def check_3e9b7ef3c1a1_20 : Rule := ⟨"", "加强科普组织建设，提高科普队伍的整体素质，改善科普工作者的工作条件", .none, "加强对理论研究的组织和指导"⟩
theorem rule_3e9b7ef3c1a1_20 (e : Evidence) :
    review check_3e9b7ef3c1a1_20 e = .met ↔ fulfilled check_3e9b7ef3c1a1_20 e :=
  met_iff check_3e9b7ef3c1a1_20 e
example : tests check_3e9b7ef3c1a1_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第六条（节选）　从事统计工作的人员，应当具备与其从事的统计工作相适应的专业知识和业务能力，并接受统计机构和有关部门的专业知识培训。
并列行为核对
-/
def check_a56f8a6a5c0d_6 : Rule := ⟨"从事统计工作的人员，", "具备与其从事的统计工作相适应的专业知识和业务能力", .none, "接受统计机构和有关部门的专业知识培训"⟩
theorem rule_a56f8a6a5c0d_6 (e : Evidence) :
    review check_a56f8a6a5c0d_6 e = .met ↔ fulfilled check_a56f8a6a5c0d_6 e :=
  met_iff check_a56f8a6a5c0d_6 e
example : tests check_a56f8a6a5c0d_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第二十五条（节选）　从事国家规定实行就业准入职业的劳动者，应当根据本章规定的条件，向考核鉴定机构申请考核鉴定，并依法申领职业资格证书。
并列依据核对
-/
def check_1ca409835cf5_25 : Rule := ⟨"从事国家规定实行就业准入职业的劳动者，", "根据本章规定的条件，向考核鉴定机构申请考核鉴定", .legalBasis "依法", "申领职业资格证书"⟩
theorem rule_1ca409835cf5_25 (e : Evidence) :
    review check_1ca409835cf5_25 e = .met ↔ fulfilled check_1ca409835cf5_25 e :=
  met_iff check_1ca409835cf5_25 e
example : tests check_1ca409835cf5_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第二十七条（节选）　对行政执法监督中核实的行政执法问题，行政执法监督机构应当督促有关行政执法机关予以纠正并落实行政执法责任追究制度；
并列行为核对
-/
def check_a6f93a69e05a_27 : Rule := ⟨"对行政执法监督中核实的行政执法问题，行政执法监督机构", "督促有关行政执法机关予以纠正", .none, "落实行政执法责任追究制度"⟩
theorem rule_a6f93a69e05a_27 (e : Evidence) :
    review check_a6f93a69e05a_27 e = .met ↔ fulfilled check_a6f93a69e05a_27 e :=
  met_iff check_a6f93a69e05a_27 e
example : tests check_a6f93a69e05a_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第十七条（节选）　法定计量检定机构、计量公正服务机构和经依法计量认证的检验、检测机构在计量考核、认证有效期内，应当符合考核、认证条件，并按照规定接受年度审核。
并列行为核对
-/
def check_43fb2cfbb66b_17 : Rule := ⟨"法定计量检定机构、计量公正服务机构和经依法计量认证的检验、检测机构在计量考核、认证有效期内，", "符合考核、认证条件", .none, "按照规定接受年度审核"⟩
theorem rule_43fb2cfbb66b_17 (e : Evidence) :
    review check_43fb2cfbb66b_17 e = .met ↔ fulfilled check_43fb2cfbb66b_17 e :=
  met_iff check_43fb2cfbb66b_17 e
example : tests check_43fb2cfbb66b_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第三十三条（节选）　从事货运经营，应当依法取得营业执照和道路运输经营许可证，并在许可的经营范围内从事经营活动。
并列行为核对
-/
def check_27675f8628bd_33 : Rule := ⟨"从事货运经营，", "依法取得营业执照和道路运输经营许可证", .none, "在许可的经营范围内从事经营活动"⟩
theorem rule_27675f8628bd_33 (e : Evidence) :
    review check_27675f8628bd_33 e = .met ↔ fulfilled check_27675f8628bd_33 e :=
  met_iff check_27675f8628bd_33 e
example : tests check_27675f8628bd_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第四十条（节选）　危险货物托运人应当委托具有道路危险货物运输资质的经营者承运，严格按照国家有关规定包装，设置明显标志，并向承运人说明危险货物的品名、性质、数量、危害、应急处置方法等情况。
并列行为核对
-/
def check_27675f8628bd_40 : Rule := ⟨"危险货物托运人", "委托具有道路危险货物运输资质的经营者承运，严格按照国家有关规定包装，设置明显标志", .none, "向承运人说明危险货物的品名、性质、数量、危害、应急处置方法等情况"⟩
theorem rule_27675f8628bd_40 (e : Evidence) :
    review check_27675f8628bd_40 e = .met ↔ fulfilled check_27675f8628bd_40 e :=
  met_iff check_27675f8628bd_40 e
example : tests check_27675f8628bd_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第四十一条（节选）　从事道路运输站（场）经营、机动车维修经营及机动车驾驶员培训，应当依法取得营业执照和道路运输经营许可证，并在许可的经营范围内从事经营活动。
并列行为核对
-/
def check_27675f8628bd_41 : Rule := ⟨"从事道路运输站（场）经营、机动车维修经营及机动车驾驶员培训，", "依法取得营业执照和道路运输经营许可证", .none, "在许可的经营范围内从事经营活动"⟩
theorem rule_27675f8628bd_41 (e : Evidence) :
    review check_27675f8628bd_41 e = .met ↔ fulfilled check_27675f8628bd_41 e :=
  met_iff check_27675f8628bd_41 e
example : tests check_27675f8628bd_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第十六条（节选）　遗体捐献实施前，捐献执行人应当按照捐献意愿及时通知红十字会，并协助办理捐献有关事项；
并列行为核对
-/
def check_81daaf1c6ef2_16 : Rule := ⟨"遗体捐献实施前，捐献执行人", "按照捐献意愿及时通知红十字会", .none, "协助办理捐献有关事项"⟩
theorem rule_81daaf1c6ef2_16 (e : Evidence) :
    review check_81daaf1c6ef2_16 e = .met ↔ fulfilled check_81daaf1c6ef2_16 e :=
  met_iff check_81daaf1c6ef2_16 e
example : tests check_81daaf1c6ef2_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第二十二条（节选）　船舶燃料供受和散装液体等具有污染危害性货物装卸、过驳作业的，作业双方应当在作业前对相关防污染措施进行确认，按照规定填写防污染检查表，并在作业过程中落实防污染措施。
并列行为核对
-/
def check_9105903affcf_22 : Rule := ⟨"船舶燃料供受和散装液体等具有污染危害性货物装卸、过驳作业的，作业双方", "在作业前对相关防污染措施进行确认，按照规定填写防污染检查表", .none, "在作业过程中落实防污染措施"⟩
theorem rule_9105903affcf_22 (e : Evidence) :
    review check_9105903affcf_22 e = .met ↔ fulfilled check_9105903affcf_22 e :=
  met_iff check_9105903affcf_22 e
example : tests check_9105903affcf_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第二十七条（节选）　龙虎山管委会和龟峰管委会应当合理核定各景区、景点的游客容量和游览路线，设置规范的地名标志、路标和说明标识，做好游客的疏导工作，并加强对导游、船工等服务人员的管理。
并列行为核对
-/
def check_f49e4e0b1b01_27 : Rule := ⟨"龙虎山管委会和龟峰管委会", "合理核定各景区、景点的游客容量和游览路线，设置规范的地名标志、路标和说明标识，做好游客的疏导工作", .none, "加强对导游、船工等服务人员的管理"⟩
theorem rule_f49e4e0b1b01_27 (e : Evidence) :
    review check_f49e4e0b1b01_27 e = .met ↔ fulfilled check_f49e4e0b1b01_27 e :=
  met_iff check_f49e4e0b1b01_27 e
example : tests check_f49e4e0b1b01_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第三十条（节选）　鄱阳湖周边度假村、旅游宾馆、饭店等应当安装污水处理设施，并确保达标排放。
并列行为核对
-/
def check_ec50cc93b5b7_30 : Rule := ⟨"鄱阳湖周边度假村、旅游宾馆、饭店等", "安装污水处理设施", .none, "确保达标排放"⟩
theorem rule_ec50cc93b5b7_30 (e : Evidence) :
    review check_ec50cc93b5b7_30 e = .met ↔ fulfilled check_ec50cc93b5b7_30 e :=
  met_iff check_ec50cc93b5b7_30 e
example : tests check_ec50cc93b5b7_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
